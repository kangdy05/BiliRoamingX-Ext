#!/usr/bin/env python3
import argparse
import os
import sys
import zipfile


def main() -> None:
    p = argparse.ArgumentParser(description="Losslessly repack APK with patched DEXes and libbiliroamingx.so")
    p.add_argument("--src", required=True, help="Original APK path")
    p.add_argument("--dex-dir", required=True, help="Directory containing patched classes{6,9,15,25,30,35}.dex")
    p.add_argument("--lib-dir", required=True, help="Directory containing patched libbiliroamingx.so")
    p.add_argument("--out", required=True, help="Output raw unsigned APK path")
    args = p.parse_args()

    replacements = {
        "classes6.dex": os.path.join(args.dex_dir, "classes6.dex"),
        "classes9.dex": os.path.join(args.dex_dir, "classes9.dex"),
        "classes15.dex": os.path.join(args.dex_dir, "classes15.dex"),
        "classes25.dex": os.path.join(args.dex_dir, "classes25.dex"),
        "classes30.dex": os.path.join(args.dex_dir, "classes30.dex"),
        "lib/arm64-v8a/libbiliroamingx.so": os.path.join(args.lib_dir, "libbiliroamingx.so"),
    }
    new_entries = {
        "classes35.dex": os.path.join(args.dex_dir, "classes35.dex"),
    }

    for k, path in list(replacements.items()) + list(new_entries.items()):
        if not os.path.isfile(path) or os.path.getsize(path) == 0:
            sys.exit(f"Missing patched artifact for {k}: {path}")

    def is_old_sig(name: str) -> bool:
        if not name.startswith("META-INF/"):
            return False
        base = name[len("META-INF/") :]
        if "/" in base:
            return False
        upper = base.upper()
        return upper == "MANIFEST.MF" or upper.endswith((".SF", ".RSA", ".DSA", ".EC"))

    copied = replaced = skipped_sig = 0
    os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
    with zipfile.ZipFile(args.src, "r") as zin, zipfile.ZipFile(args.out, "w", allowZip64=True) as zout:
        for info in zin.infolist():
            name = info.filename
            if is_old_sig(name):
                skipped_sig += 1
                continue
            new_info = zipfile.ZipInfo(filename=name, date_time=info.date_time)
            new_info.compress_type = info.compress_type
            new_info.external_attr = info.external_attr
            new_info.create_system = info.create_system
            if name in replacements:
                with open(replacements[name], "rb") as f:
                    zout.writestr(new_info, f.read(), compress_type=info.compress_type)
                replaced += 1
            else:
                zout.writestr(new_info, zin.read(name), compress_type=info.compress_type)
                copied += 1

        for name, path in new_entries.items():
            new_info = zipfile.ZipInfo(filename=name, date_time=(2026, 12, 9, 5, 0, 0))
            new_info.compress_type = zipfile.ZIP_DEFLATED
            with open(path, "rb") as f:
                zout.writestr(new_info, f.read(), compress_type=zipfile.ZIP_DEFLATED)

    print(
        f"Repacked {args.out}: copied={copied}, replaced={replaced}, "
        f"added={len(new_entries)}, stripped_sig={skipped_sig}"
    )


if __name__ == "__main__":
    main()
