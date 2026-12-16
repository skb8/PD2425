# SPDX-License-Identifier: Apache-2.0

# Install only the recovery-specific table, not a system/vendor fstab.
PRODUCT_COPY_FILES += \
    device/vivo/PD2425/recovery/root/system/etc/twrp.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.fstab
