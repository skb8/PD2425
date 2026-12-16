#!/usr/bin/env python3
"""Check PD2425 stock-derived framing, not secure-boot or runtime compatibility."""
import argparse
import hashlib
from pathlib import Path
import struct
import sys

PAGE = 4096
MAX_STOCK_IMAGE = 192 * 1024 * 1024
LZ4_LEGACY = b"\x02\x21\x4c\x18"

def check(path):
    size = path.stat().st_size
    with path.open("rb") as f:
        header = f.read(PAGE)
        if len(header) != PAGE or header[:8] != b"ANDROID!":
            raise ValueError("not an Android boot-format image")
        kernel, ramdisk = struct.unpack_from("<II", header, 8)
        header_size, version, signature = (
            struct.unpack_from("<I", header, offset)[0] for offset in (20, 40, 1580)
        )
        if (header_size, version, kernel, signature) != (1584, 4, 0, 0):
            raise ValueError("expected header v4 (1584 bytes), zero kernel and zero GKI signature")
        padded_ramdisk = (ramdisk + PAGE - 1) // PAGE * PAGE
        if not (4 < ramdisk and PAGE + padded_ramdisk <= size <= MAX_STOCK_IMAGE):
            raise ValueError("ramdisk truncated, missing, or larger than the stock-image size bound")
        if f.read(4) != LZ4_LEGACY:
            raise ValueError("expected a legacy LZ4 ramdisk")
        f.seek(0)
        sha256 = hashlib.file_digest(f, "sha256").hexdigest()
    print(f"{path}: bytes={size} ramdisk_bytes={ramdisk} sha256={sha256}")
    print("Framing only. AVB acceptance, slot topology, kernel/userspace compatibility and device functions are unverified.")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("image", type=Path)
    try:
        check(parser.parse_args().image)
    except (OSError, ValueError) as err:
        sys.exit(f"Image check failed: {err}")
