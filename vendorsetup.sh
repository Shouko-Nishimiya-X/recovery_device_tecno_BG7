#
# Copyright (C) 2020-2026 OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

FDEVICE="BG7"

if [ "${1:-}" = "$FDEVICE" ] || [ "${FOX_BUILD_DEVICE:-}" = "$FDEVICE" ] || echo "${BASH_SOURCE[0]}" | grep -q "/$FDEVICE/"; then
    export FOX_BUILD_DEVICE="$FDEVICE"
    export ALLOW_MISSING_DEPENDENCIES=true
    export TARGET_DEVICE_ALT="BG7,TECNO-BG7"
    export FOX_AB_DEVICE=1
    export FOX_VIRTUAL_AB_DEVICE=1
    export FOX_VENDOR_BOOT_RECOVERY=1
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_LZ4_BINARY=1
    export FOX_USE_ZSTD_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_DATE_BINARY=1
    export FOX_USE_FSCK_EROFS_BINARY=1
    export FOX_USE_BUSYBOX_BINARY=1
    export FOX_DELETE_AROMAFM=1
    export FOX_VANILLA_BUILD=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_SETTINGS_ROOT_DIRECTORY="/data/recovery"
    export FOX_MISCELLANEOUS_ROOT_DIRECTORY="/sdcard"
    export FOX_VARIANT="${FOX_VARIANT:-FBEv2}"
    export FOX_BUILD_TYPE="${FOX_BUILD_TYPE:-Unofficial}"
fi

export OF_MAINTAINER_AVATAR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/maintainer.png"
