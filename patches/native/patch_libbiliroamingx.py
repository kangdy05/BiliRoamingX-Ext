#!/usr/bin/env python3
"""
Binary patcher for lib/arm64-v8a/libbiliroamingx.so (BiliRoamingX PreBuild v1.28.2 / Bilibili 9.16.1).

Root cause of ~5s post-launch silent exit on re-signed APKs:
- kofua/lb.s() / lb.so() (0xe484) spawns detached worker thread 0xf014 via pthread_create (0xe888)
  after 5 API-signing calls.
- Thread 0xf014 inspects /proc/self/fd -> base.apk Signing Block, compares signer cert MD5 against
  hardcoded official PreBuild MD5 "d6cd98a96eee91706e8689ddffb9bf68", and calls Utils.c().
- On mismatch in the main process, it calls:
    syscall(__NR_nanosleep (101), {tv_sec=5, tv_nsec=743000000}, NULL)  # .rodata @ 0x1e20
    syscall(__NR_exit_group (94), 0)
- All legitimate native features (kofua/lb API signing, kofua/rr.c() playback speed unlock,
  kofua/rr.d() Bilinet TLS hook) remain completely intact.

Usage:
    python3 patch_libbiliroamingx.py <input_orig_libbiliroamingx.so> <output_patched_libbiliroamingx.so>
"""

import hashlib
import os
import struct
import sys


def patch_so(src_path: str, out_path: str) -> None:
    with open(src_path, "rb") as f:
        data = bytearray(f.read())

    def patch_at(offset: int, expected_hex: str, new_bytes: bytes, desc: str) -> None:
        cur = bytes(data[offset : offset + len(new_bytes)])
        exp = bytes.fromhex(expected_hex)
        if cur != exp:
            raise RuntimeError(
                f"Byte mismatch at 0x{offset:x} ({desc}): got {cur.hex()}, expected {exp.hex()}. "
                "Verify this is BiliRoamingX v1.28.2 arm64-v8a libbiliroamingx.so."
            )
        data[offset : offset + len(new_bytes)] = new_bytes
        print(f"  [OK] 0x{offset:05x} ({desc}): {cur.hex()} -> {new_bytes.hex()}")

    # 1. Disable worker thread 0xf014 scheduling in 0xe484 (.data vaddr 0x32b60 == file offset 0x2ab60)
    patch_at(0x2AB64, "00000000", struct.pack("<I", 1), ".data 0x32b64 worker_running = 1")
    patch_at(
        0x2AB68,
        "0000000000000000",
        struct.pack("<q", 0x7FFFFFFFFFFFFFFF),
        ".data 0x32b68 next_check_time = INT64_MAX",
    )
    patch_at(0x2AB70, "01000000", struct.pack("<I", 0), ".data 0x32b70 need_sig_check = 0")

    # 2. Defense-in-depth inside 0xf014: bypass both 5.743s nanosleep + exit_group(0) paths
    b_14edc = struct.pack("<I", 0x14000000 | (((0x14F3C - 0x14EDC) >> 2) & 0x3FFFFFF))
    b_14ee0 = struct.pack("<I", 0x14000000 | (((0x14F3C - 0x14EE0) >> 2) & 0x3FFFFFF))
    b_16314 = struct.pack("<I", 0x14000000 | (((0x16348 - 0x16314) >> 2) & 0x3FFFFFF))

    patch_at(0x14EDC, "14030037", b_14edc, ".text 0x14edc tbnz -> b 0x14f3c (bypass sig-check kill)")
    patch_at(0x14EE0, "b48355f8", b_14ee0, ".text 0x14ee0 ldur -> b 0x14f3c (bypass error-path kill)")
    patch_at(0x16314, "a1010054", b_16314, ".text 0x16314 b.ne -> b 0x16348 (bypass xposed-check kill)")

    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "wb") as f:
        f.write(data)

    print(
        f"Patched successfully -> {out_path} ({len(data)} bytes, "
        f"sha256={hashlib.sha256(data).hexdigest()})"
    )


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <orig_libbiliroamingx.so> <patched_libbiliroamingx.so>", file=sys.stderr)
        sys.exit(2)
    patch_so(sys.argv[1], sys.argv[2])
