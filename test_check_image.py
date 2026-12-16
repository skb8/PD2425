# SPDX-License-Identifier: Apache-2.0
"""Synthetic framing tests. These fixtures are not bootable images."""
import importlib.util
from pathlib import Path
import struct
import tempfile
import unittest

spec = importlib.util.spec_from_file_location("check_image", Path(__file__).with_name("check-image.py"))
image = importlib.util.module_from_spec(spec)
spec.loader.exec_module(image)


class ImageChecks(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.path = Path(self.temp.name) / "recovery.img"
        self.header = bytearray(image.PAGE)
        self.header[:8] = b"ANDROID!"
        for offset, value in ((12, 24), (20, 1584), (40, 4)):
            struct.pack_into("<I", self.header, offset, value)
        self.ramdisk = image.LZ4_LEGACY.ljust(image.PAGE, b"\0")

    def verify(self):
        self.path.write_bytes(self.header + self.ramdisk)
        image.check(self.path)

    def test_valid_framing(self):
        self.verify()

    def test_embedded_kernel_is_rejected(self):
        struct.pack_into("<I", self.header, 8, 1)
        with self.assertRaisesRegex(ValueError, "zero kernel"):
            self.verify()

    def test_short_ramdisk_is_rejected(self):
        self.ramdisk = image.LZ4_LEGACY
        with self.assertRaisesRegex(ValueError, "truncated"):
            self.verify()

    def test_nonlegacy_compression_is_rejected(self):
        self.ramdisk = b"invalid".ljust(image.PAGE, b"\0")
        with self.assertRaisesRegex(ValueError, "legacy LZ4"):
            self.verify()


if __name__ == "__main__":
    unittest.main()
