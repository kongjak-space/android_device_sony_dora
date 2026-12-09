#
# Copyright (C) 2016 The CyanogenMod Project
# Copyright (C) 2017-2018 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# Inherit from common tone-common
-include device/sony/tone-common/BoardConfigCommon.mk

DEVICE_PATH := device/sony/dora

# Assert
TARGET_OTA_ASSERT_DEVICE := dora,dora_dsds,F8131,F8132

# Device Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Kernel
TARGET_KERNEL_CONFIG := tone_dora_defconfig
BOARD_KERNEL_CMDLINE += androidboot.boot_devices=soc/7464900.sdhci
TARGET_KERNEL_CLANG_VERSION := r450784d
TARGET_KERNEL_LLVM_BINUTILS := true
# Legacy native and compat prefixes are also needed by headers_install.
KERNEL_CROSS_COMPILE := CROSS_COMPILE=aarch64-linux-gnu-
KERNEL_CROSS_COMPILE += CROSS_COMPILE_ARM32=arm-linux-gnueabi-

# Preserve the recorded device-specific boot layout.
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_RAMDISK_OFFSET := 0x01000000

# S1 loads FOTAKernel with the legacy recovery addresses, not the boot layout.
BOARD_RECOVERY_MKBOOTIMG_ARGS := --base 0x00000000 \
    --ramdisk_offset 0x02000000 --tags_offset 0x01e00000

# Partitions
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 7843348480
BOARD_USERDATAIMAGE_PARTITION_SIZE := 22187851776

# Inherit from the proprietary version
-include vendor/sony/dora/BoardConfigVendor.mk
