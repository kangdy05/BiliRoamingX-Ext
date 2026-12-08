#!/usr/bin/env bash
# Reproducible build script for Bilibili 9.22.0 (BiliRoamingX v1.28.7) + 5 Extension Features
# Usage:
#   SRC_APK=/path/to/Bili-v9.22.0-x1.28.7@bb_show.apk \
#   KEYSTORE=/path/to/your.ks \
#   KS_PASS=yourpassword \
#   OUT_APK=/path/to/哔哩哔哩_9.22.0_修改版.apk \
#   bash scripts/build.sh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SRC_APK="${SRC_APK:?Please set SRC_APK=/path/to/Bili-v9.22.0-x1.28.7@bb_show.apk}"
OUT_APK="${OUT_APK:-$ROOT_DIR/哔哩哔哩_9.22.0_修改版.apk}"
KEYSTORE="${KEYSTORE:-}"
KS_PASS="${KS_PASS:-}"
ANDROID_JAR="${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}"
WORK="${WORK:-$(mktemp -d)}"

trap 'rm -rf "$WORK"' EXIT

for cmd in javac dalvik-exchange baksmali smali python3 unzip zipalign apksigner; do
    command -v "$cmd" >/dev/null 2>&1 || { echo "Missing required tool: $cmd" >&2; exit 1; }
done
[ -f "$SRC_APK" ] || { echo "SRC_APK not found: $SRC_APK" >&2; exit 1; }
[ -f "$ANDROID_JAR" ] || { echo "ANDROID_JAR not found: $ANDROID_JAR" >&2; exit 1; }

echo "==> [1/7] Extracting target DEXes and libbiliroamingx.so from base APK"
mkdir -p "$WORK"/{orig-dex,orig-lib,patched-dex,patched-lib,ext-stubs-classes,ext-classes,ext-smali,test-classes}
unzip -oq "$SRC_APK" \
    classes8.dex classes9.dex classes13.dex classes27.dex classes35.dex \
    -d "$WORK/orig-dex"
unzip -oqj "$SRC_APK" lib/arm64-v8a/libbiliroamingx.so -d "$WORK/orig-lib"

echo "==> [2/7] Patching libbiliroamingx.so (disable re-sign 5.743s silent exit)"
python3 "$ROOT_DIR/patches/native/patch_libbiliroamingx.py" \
    "$WORK/orig-lib/libbiliroamingx.so" \
    "$WORK/patched-lib/libbiliroamingx.so"

echo "==> [3/7] Generating compile stubs and compiling 5-feature Java extensions"
python3 "$ROOT_DIR/scripts/gen_stubs.py" "$WORK/ext-stubs"
find "$WORK/ext-stubs" -name "*.java" > "$WORK/stubs.list"
javac --release 8 -encoding UTF-8 -cp "$ANDROID_JAR" -d "$WORK/ext-stubs-classes" @"$WORK/stubs.list"

find "$ROOT_DIR/ext-src" -name "*.java" > "$WORK/ext.list"
javac --release 8 -encoding UTF-8 \
    -cp "$ANDROID_JAR:$WORK/ext-stubs-classes" \
    -d "$WORK/ext-classes" @"$WORK/ext.list"

echo "==> [4/7] Converting extension classes -> DEX 037 -> Smali"
dalvik-exchange --dex --min-sdk-version=24 \
    --output="$WORK/ext.dex" "$WORK/ext-classes"
baksmali d -a 24 -o "$WORK/ext-smali" "$WORK/ext.dex"

if [ -f "$ROOT_DIR/ext-test/json.jar" ] && [ "${SKIP_TESTS:-0}" != "1" ]; then
    echo "==> [5/7] Running JVM self-tests (Proxy + AI Subtitle + AutoCharge + AI SponsorBlock)"
    javac --release 8 -encoding UTF-8 \
        -cp "$ROOT_DIR/ext-test/json.jar:$WORK/ext-classes:$WORK/ext-stubs-classes:$ANDROID_JAR" \
        -d "$WORK/test-classes" \
        "$ROOT_DIR/ext-test/ExtFeaturesSelfTest.java" \
        "$ROOT_DIR/ext-test/ProxySelfTest.java"
    java -cp "$ROOT_DIR/ext-test/json.jar:$WORK/ext-classes:$WORK/ext-stubs-classes:$WORK/test-classes:$ANDROID_JAR" ExtFeaturesSelfTest
    java -cp "$ROOT_DIR/ext-test/json.jar:$WORK/ext-classes:$WORK/ext-stubs-classes:$WORK/test-classes:$ANDROID_JAR" ProxySelfTest
else
    echo "==> [5/7] Skipping JVM self-tests (json.jar absent or SKIP_TESTS=1)"
fi

echo "==> [6/7] Baksmali target DEXes, apply smali patches & reassemble DEX 8/9/13/27/35/41"
for d in 8 9 13 27 35; do
    echo "    baksmali classes${d}.dex ..."
    baksmali d -a 24 -o "$WORK/smali${d}" "$WORK/orig-dex/classes${d}.dex"
done

# Apply patched smali in place for DEXes with method headroom
cp -a "$ROOT_DIR/patches/smali-patched/classes13/." "$WORK/smali13/"
cp -a "$ROOT_DIR/patches/smali-patched/classes27/." "$WORK/smali27/"
cp -a "$ROOT_DIR/patches/smali-patched/classes35/." "$WORK/smali35/"

# Relocate classes8/am20 and classes9/OgvDownloadService into classes41.dex (classes9 is at 65,535 limit)
rm -f "$WORK/smali8/am20.smali"
rm -f "$WORK/smali9/com/bilibili/ship/theseus/ogv/intro/download/service/OgvDownloadService.smali"

mkdir -p "$WORK/smali41"
cp -a "$WORK/ext-smali/." "$WORK/smali41/"
cp -a "$ROOT_DIR/patches/smali-patched/classes41_relocated_from_classes8/." "$WORK/smali41/"
cp -a "$ROOT_DIR/patches/smali-patched/classes41_relocated_from_classes9/." "$WORK/smali41/"

for d in 8 9 13 27 35 41; do
    echo "    smali classes${d}.dex ..."
    smali a -a 24 -o "$WORK/patched-dex/classes${d}.dex" "$WORK/smali${d}"
done

echo "==> [7/7] Lossless repack, zipalign (-p 4), and sign (v2+v3)"
python3 "$ROOT_DIR/scripts/repack_apk.py" \
    --src-apk "$SRC_APK" \
    --dex-dir "$WORK/patched-dex" \
    --patched-so "$WORK/patched-lib/libbiliroamingx.so" \
    --out-raw "$WORK/raw.apk"

zipalign -p -f 4 "$WORK/raw.apk" "$WORK/aligned.apk"

if [ -n "$KEYSTORE" ] && [ -f "$KEYSTORE" ]; then
    apksigner sign \
        --ks "$KEYSTORE" \
        --ks-pass "pass:${KS_PASS}" \
        --key-pass "pass:${KS_PASS}" \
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
