#!/usr/bin/env bash
# Run from a synced OrangeFox 14.1 source root.
set -eo pipefail
device_tree=device/vivo/PD2425
if [[ ! -f build/envsetup.sh || ! -f "$device_tree/AndroidProducts.mk" ]]; then
    echo "Expected a synced OrangeFox 14.1 root containing $device_tree." >&2
    exit 2
fi
export FOX_BUILD_DEVICE=PD2425
export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL=C
source build/envsetup.sh
lunch twrp_PD2425-ap2a-eng
log="${PD2425_BUILD_LOG:-$PWD/pd2425-build.log}"
mka adbd recoveryimage 2>&1 | tee "$log"
product_out="$(get_build_var PRODUCT_OUT)"
[[ -n "$product_out" && -s "$product_out/recovery.img" ]]
fstab=recovery/root/system/etc/twrp.fstab
if ! cmp -s "$device_tree/$fstab" "$product_out/$fstab"; then
    echo "Missing or unexpected PD2425 fstab in the staged recovery ramdisk." >&2
    exit 1
fi
python3 "$device_tree/check-image.py" "$product_out/recovery.img"
