#!/usr/bin/env python3
"""
Binary patcher for lib/arm64-v8a/libbiliroamingx.so (BiliRoamingX PreBuild v1.28.7 / Bilibili 9.22.0).

Root cause of ~5.743s post-launch silent exit on re-signed APKs:
- kofua/lb.s() / lb.so() spawns detached worker thread 0xe940 via pthread_create (0xe81c)
  after 5 API signing invocations.
- Thread 0xe940 scans /proc/self/fd for the APK, reads APK Signing Block v2/v3 cert MD5,
  compares against official BiliRoamingX cert hash, and checks for Xposed artifacts.
- On mismatch in the main process, it calls syscall(__NR_nanosleep, {5s, 743000000ns})
  (timespec at .rodata 0x1d90) followed by syscall(__NR_exit_group, 0).

This patch preserves all legitimate native features (kofua/lb API signing, kofua/rr.c()
playback speed unlock, kofua/rr.d() Bilinet TLS hook) while disabling the resign/xposed
silent-exit trigger via both .data scheduling state and .text kill-branch bypasses.
"""
import hashlib
import os
import sys

# File offset = vaddr - 0x8000 for .data (vaddr 0x32350 -> file 0x2a350)
PATCHES = [
    # (file_offset, expected_orig_bytes, patched_bytes, description)
    (
        0x2A354,
        bytes.fromhex("00000000"),
        bytes.fromhex("01000000"),
        ".data 0x32354 worker_running = 1 (prevent lb.s() spawning check thread)",
    ),
    (
        0x2A358,
        bytes.fromhex("0000000000000000"),
        bytes.fromhex("ffffffffffffff7f"),
        ".data 0x32358 next_check_time = INT64_MAX",
    ),
    (
        0x2A360,
        bytes.fromhex("01000000"),
        bytes.fromhex("00000000"),
        ".data 0x32360 need_sig_check = 0",
    ),
    (
        0x1468C,
        bytes.fromhex("14030037"),  # tbnz w20, #0, 0x146ec
        bytes.fromhex("18000014"),  # b 0x146ec
        ".text 0x1468c tbnz -> b 0x146ec (bypass sig-check nanosleep+exit_group)",
    ),
    (
        0x14690,
        bytes.fromhex("b48357f8"),  # ldur x20, [x29, #-136]
        bytes.fromhex("17000014"),  # b 0x146ec
        ".text 0x14690 ldur -> b 0x146ec (bypass direct jump from 0x13e5c/0x13e94)",
    ),
    (
        0x15C28,
        bytes.fromhex("68ffff90"),  # adrp x8, 0x1000
        bytes.fromhex("0d000014"),  # b 0x15c5c
        ".text 0x15c28 adrp -> b 0x15c5c (bypass xposed-check nanosleep+exit_group)",
    ),
]


def patch_so(in_path: str, out_path: str) -> None:
    with open(in_path, "rb") as f:
        data = bytearray(f.read())

    orig_sha = hashlib.sha256(data).hexdigest()
    print(f"Input  {in_path}: {len(data)} bytes, sha256={orig_sha}")

    for off, expected, replacement, desc in PATCHES:
        actual = bytes(data[off : off + len(expected)])
        if actual != expected:
            raise RuntimeError(
                f"Mismatch at 0x{off:x} ({desc}): expected {expected.hex()}, got {actual.hex()}. "
                "This binary may be from a different BiliRoamingX version."
            )
        data[off : off + len(replacement)] = replacement
        print(f"  [OK] 0x{off:x} ({desc}): {expected.hex()} -> {replacement.hex()}")

    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "wb") as f:
        f.write(data)

    out_sha = hashlib.sha256(data).hexdigest()
    print(f"Output {out_path}: {len(data)} bytes, sha256={out_sha}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print(f"Usage: {sys.argv[0]} <orig_libbiliroamingx.so> <patched_libbiliroamingx.so>", file=sys.stderr)
        sys.exit(2)
    patch_so(sys.argv[1], sys.argv[2])
