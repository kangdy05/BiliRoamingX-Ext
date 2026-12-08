#!/usr/bin/env bash
# Reproducible build script for Bilibili 9.16.1 (BiliRoamingX v1.28.2) + 4 Extension Features
# Usage:
#   SRC_APK=/path/to/哔哩哔哩_9.16.1.apk \
#   KEYSTORE=/path/to/your.ks \
#   KS_PASS=yourpassword \
#   OUT_APK=/path/to/哔哩哔哩_9.16.1_修改版.apk \
#   bash scripts/build.sh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SRC_APK="${SRC_APK:-/storage/emulated/0/Download/DSH-Go/bilibili/哔哩哔哩_9.16.1.apk}"
OUT_APK="${OUT_APK:-$ROOT_DIR/out/哔哩哔哩_9.16.1_修改版.apk}"
ANDROID_JAR="${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}"
KEYSTORE="${KEYSTORE:-}"
KS_PASS="${KS_PASS:-}"
WORK="${WORK:-$ROOT_DIR/build-work}"

for cmd in javac dalvik-exchange baksmali smali python3 unzip zipalign apksigner; do
    command -v "$cmd" >/dev/null 2>&1 || { echo "Missing required tool: $cmd" >&2; exit 1; }
done
[ -f "$SRC_APK" ] || { echo "SRC_APK not found: $SRC_APK" >&2; exit 1; }
[ -f "$ANDROID_JAR" ] || { echo "ANDROID_JAR not found: $ANDROID_JAR" >&2; exit 1; }

echo "==> [1/7] Prepare build workspace: $WORK"
rm -rf "$WORK"
mkdir -p "$WORK"/{orig-dex,orig-lib,patched-dex,patched-lib,ext-stubs-classes,ext-classes,ext-smali,test-classes}

echo "==> [2/7] Extract target DEXes & libbiliroamingx.so from original APK"
unzip -q -o "$SRC_APK" \
    classes6.dex classes9.dex classes15.dex classes25.dex classes30.dex \
    -d "$WORK/orig-dex"
unzip -q -o "$SRC_APK" lib/arm64-v8a/libbiliroamingx.so -d "$WORK/orig-lib"

echo "==> [3/7] Patch libbiliroamingx.so (remove 5.743s re-sign exit_group)"
python3 "$ROOT_DIR/patches/native/patch_libbiliroamingx.py" \
    "$WORK/orig-lib/lib/arm64-v8a/libbiliroamingx.so" \
    "$WORK/patched-lib/libbiliroamingx.so"

echo "==> [4/7] Generate compile-time stubs & compile ext-src Java 8 -> DEX"
python3 "$ROOT_DIR/scripts/gen_stubs.py" --work "$WORK" --apk "$SRC_APK"
find "$WORK/ext-stubs" -name '*.java' > "$WORK/stubs.list"
javac --release 8 -encoding UTF-8 -cp "$ANDROID_JAR" -d "$WORK/ext-stubs-classes" @"$WORK/stubs.list"

javac --release 8 -encoding UTF-8 \
    -cp "$ANDROID_JAR:$WORK/ext-stubs-classes" \
    -d "$WORK/ext-classes" \
    "$ROOT_DIR"/ext-src/app/revanced/bilibili/ext/*.java

dalvik-exchange --dex --min-sdk-version=24 \
    --output="$WORK/ext.dex" "$WORK/ext-classes"
baksmali d -a 24 -o "$WORK/ext-smali" "$WORK/ext.dex"

echo "==> [5/7] Run JVM unit tests (ProxySelfTest)"
javac --release 8 -encoding UTF-8 -cp "$WORK/ext-classes" -d "$WORK/test-classes" "$ROOT_DIR/ext-test/ProxySelfTest.java"
java -cp "$WORK/ext-classes:$WORK/test-classes" ProxySelfTest
if [ -f "$ROOT_DIR/ext-test/json.jar" ]; then
    javac --release 8 -encoding UTF-8 \
        -cp "$ROOT_DIR/ext-test/json.jar:$WORK/ext-classes:$WORK/ext-stubs-classes:$ANDROID_JAR" \
        -d "$WORK/test-classes" "$ROOT_DIR/ext-test/ExtFeaturesSelfTest.java"
    java -cp "$ROOT_DIR/ext-test/json.jar:$WORK/ext-classes:$WORK/ext-stubs-classes:$WORK/test-classes:$ANDROID_JAR" ExtFeaturesSelfTest
fi

echo "==> [6/7] Baksmali target DEXes, apply smali patches & reassemble DEX 6/9/15/25/30/35"
for d in 6 9 15 25 30; do
    echo "    baksmali classes${d}.dex ..."
    baksmali d -a 24 -o "$WORK/smali${d}" "$WORK/orig-dex/classes${d}.dex"
done

# Apply patched smali files:
# - classes6, classes9, classes30: replace in place
cp -a "$ROOT_DIR/patches/smali-patched/classes6/." "$WORK/smali6/"
cp -a "$ROOT_DIR/patches/smali-patched/classes9/." "$WORK/smali9/"
cp -a "$ROOT_DIR/patches/smali-patched/classes30/." "$WORK/smali30/"

# - classes15 & classes25 hit 65,535 method-ID limit -> relocate patched classes to classes35.dex
rm -f "$WORK/smali15/Cj1/L.smali"
rm -f "$WORK/smali25/com/bilibili/app/comm/supermenu/core/b\$c.smali"

mkdir -p "$WORK/smali35"
cp -a "$WORK/ext-smali/." "$WORK/smali35/"
cp -a "$ROOT_DIR/patches/smali-patched/classes35_relocated_from_classes15/." "$WORK/smali35/"
cp -a "$ROOT_DIR/patches/smali-patched/classes35_relocated_from_classes25/." "$WORK/smali35/"

for d in 6 9 15 25 30 35; do
    echo "    smali classes${d}.dex ..."
    smali a -a 24 -o "$WORK/patched-dex/classes${d}.dex" "$WORK/smali${d}"
done

echo "==> [7/7] Repack, zipalign (-p 4), and sign (v2+v3)"
python3 "$ROOT_DIR/scripts/repack_apk.py" \
    --src "$SRC_APK" \
    --dex-dir "$WORK/patched-dex" \
    --lib-dir "$WORK/patched-lib" \
    --out "$WORK/raw.apk"

zipalign -f -p 4 "$WORK/raw.apk" "$WORK/aligned.apk"
mkdir -p "$(dirname "$OUT_APK")"

if [ -n "$KEYSTORE" ] && [ -f "$KEYSTORE" ]; then
    apksigner sign \
        --ks "$KEYSTORE" \
        --ks-pass "pass:${KS_PASS}" \
        --v1-signing-enabled false \
        --v2-signing-enabled true \
        --v3-signing-enabled true \
        --out "$OUT_APK" \
        "$WORK/aligned.apk"
    apksigner verify --verbose --print-certs "$OUT_APK"
    echo "DONE! Signed APK: $OUT_APK"
else
    cp "$WORK/aligned.apk" "$OUT_APK"
    echo "DONE (UNSIGNED)! Supply KEYSTORE & KS_PASS env vars to sign. Output: $OUT_APK"
fi
