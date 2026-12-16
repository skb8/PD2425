# SPDX-License-Identifier: Apache-2.0
# Draft: stock image format inspected; build and device boot not validated.

DEVICE_PATH := device/vivo/PD2425

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic

# Snapdragon 8 Gen 3 / SM8650 platform identifier. Verify against stock properties.
TARGET_BOARD_PLATFORM := pineapple

# Dedicated Android boot-header v4 recovery with no embedded kernel.
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS := --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_RECOVERY_MKBOOTIMG_ARGS := --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_USES_RECOVERY_AS_BOOT :=
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT :=
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
TARGET_NO_KERNEL := true
BOARD_RAMDISK_USE_LZ4 := true

# Provisional: matches the padded stock image span, not a measured GPT size.
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 201326592

# TWRP mount table is staged separately under recovery/root/system/etc/twrp.fstab.
# Do not install it as Android first-stage recovery.fstab.

# No device-specific AVB or signing configuration is inferred.
