# SPDX-License-Identifier: Apache-2.0

$(call inherit-product,$(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product,$(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product,vendor/twrp/config/common.mk)
$(call inherit-product,device/vivo/PD2425/device.mk)

PRODUCT_NAME := twrp_PD2425
PRODUCT_DEVICE := PD2425
PRODUCT_BRAND := vivo
PRODUCT_MANUFACTURER := vivo
PRODUCT_MODEL := V2425A
