# OrangeFox 14.1 source draft for vivo PD2425

Target: iQOO Neo10 China, V2425A / PD2425. Reference recovery identifies OriginOS build `PD2425_A_15.0.19.3.W10.V000L1`. The similarly named international device is not this target.

**Status: source draft, not a built or boot-tested recovery. Do not flash.**

The stock ramdisk reports Android 15/API 35 for system and vendor. OrangeFox 14.1 is the requested source baseline, not a claim of compatibility with those newer OEM interfaces.

The supplied stock recovery uses a dedicated Android boot-format v4 image with a legacy LZ4 ramdisk and no embedded kernel. The archived image is 192 MiB including padding and AVB metadata; this is a build-time size reference, not independently verified live partition geometry. Stock boot supplies the kernel; its AVB fingerprint differs from the recovery and init_boot fingerprints, so this tree does not distribute it or assume it matches the recovery's firmware build. No stock images or modules are included.

The mount inventory is intentionally read-only and limited. It does not configure userdata decryption, raw partition operations, or a full backup/restore profile. Dedicated recovery is established; whether recovery itself has slots is not. A modified image cannot reuse the OEM AVB signature; the project does not modify or bypass device verification. Bootloader acceptance, kernel/userspace and module compatibility, display, touch, USB/ADB and mounts require verification on matching hardware with an authorized installation method.

## Build on Linux x86-64

Use a persistent Linux system with about 300 GB of free storage and at least 32 GB RAM. Run upstream sync as a non-root user. Follow the [OrangeFox build environment](https://wiki.orangefox.tech/dev/environment) and the [official 14.1 sync instructions](https://gitlab.com/OrangeFox/sync). Pin the sync checkout and save project revisions, including independently cloned recovery and vendor repositories. Place this tree under `device/vivo/PD2425` in the synced source root. From that root:

```bash
bash device/vivo/PD2425/build-recovery.sh
```

This invokes the official 14.1 lunch convention and the dedicated `recoveryimage` goal. The wrapper checks that the staged recovery fstab matches the source. Archive the build log and independently verify that the unpacked ramdisk's `system/etc/twrp.fstab` matches the source file. Compare the resulting `recovery.img` against stock framing. The checker enforces the header, no embedded kernel, LZ4 magic, and a stock-size upper bound. It does not authenticate the resulting image or establish that the device will boot it.

The framing checker can be tested without synced sources: `python3 -B -m unittest -v test_check_image`. The fixtures are synthetic and not bootable.
