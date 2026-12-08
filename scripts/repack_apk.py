#!/usr/bin/env python3
import argparse
import os
import zipfile


def repack(src_apk: str, dex_dir: str, patched_so: str, out_raw: str) -> None:
    replacements = {
        "classes8.dex": os.path.join(dex_dir, "classes8.dex"),
        "classes9.dex": os.path.join(dex_dir, "classes9.dex"),
        "classes13.dex": os.path.join(dex_dir, "classes13.dex"),
        "classes27.dex": os.path.join(dex_dir, "classes27.dex"),
        "classes35.dex": os.path.join(dex_dir, "classes35.dex"),
        "lib/arm64-v8a/libbiliroamingx.so": patched_so,
    }
    new_entries = {
        "classes41.dex": os.path.join(dex_dir, "classes41.dex"),
    }

    for name, path in list(replacements.items()) + list(new_entries.items()):
        if not os.path.isfile(path):
            raise FileNotFoundError(f"Missing required artifact for {name}: {path}")

    copied = 0
    replaced = 0
    skipped_sig = 0

    with zipfile.ZipFile(src_apk, "r") as zin, zipfile.ZipFile(out_raw, "w") as zout:
        for info in zin.infolist():
            name = info.filename
            # Strip old v1 JAR signature files if present
            if name.startswith("META-INF/") and (
                name.endswith(".SF") or name.endswith(".RSA") or name.endswith(".DSA")
                or name.endswith(".EC") or name == "META-INF/MANIFEST.MF"
            ):
                skipped_sig += 1
                continue

            if name in replacements:
                new_info = zipfile.ZipInfo(filename=name, date_time=info.date_time)
                new_info.compress_type = info.compress_type
                new_info.external_attr = info.external_attr
                with open(replacements[name], "rb") as f:
                    zout.writestr(new_info, f.read(), compress_type=info.compress_type)
                replaced += 1
            else:
                new_info = zipfile.ZipInfo(filename=name, date_time=info.date_time)
                new_info.compress_type = info.compress_type
                new_info.external_attr = info.external_attr
                new_info.extra = info.extra
                new_info.comment = info.comment
                zout.writestr(new_info, zin.read(name), compress_type=info.compress_type)
                copied += 1

        for name, path in new_entries.items():
            new_info = zipfile.ZipInfo(filename=name, date_time=(2026, 12, 9, 7, 0, 0))
            new_info.compress_type = zipfile.ZIP_DEFLATED
            with open(path, "rb") as f:
                zout.writestr(new_info, f.read(), compress_type=zipfile.ZIP_DEFLATED)

    print(
        f"Repacked {out_raw}: copied={copied}, replaced={replaced}, "
        f"added={len(new_entries)}, stripped_sig={skipped_sig}"
    )


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--src-apk", required=True)
    ap.add_argument("--dex-dir", required=True)
    ap.add_argument("--patched-so", required=True)
    ap.add_argument("--out-raw", required=True)
    args = ap.parse_args()
    repack(args.src_apk, args.dex_dir, args.patched_so, args.out_raw)
