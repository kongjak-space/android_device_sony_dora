#
# Copyright (C) 2016 The CyanogenMod Project
# Copyright (C) 2017-2019 The LineageOS Project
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

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from dora device
$(call inherit-product, device/sony/dora/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_SOURCE_ROOT_DIRS += \
    -device/huawei/angler \
    -vendor/huawei/angler

# Tone supplies its real legacy power HAL without the shared modern provider.
PRODUCT_SOURCE_ROOT_DIRS += -vendor/qcom/opensource/power

# Keep Qualcomm HAL support, but select the Broadcom WLAN config producer.
PRODUCT_SOURCE_ROOT_DIRS += -hardware/qcom-caf/wlan/qcwcn/config

# Use Tone's history-preserving legacy vibrator provider and contract fixes.
PRODUCT_SOURCE_ROOT_DIRS += -hardware/lineage/interfaces/vibrator/aidl-legacy

# Kernel
PRODUCT_ENABLE_UFFD_GC := false

# Select original Lineage BPF paths for the genuine backported kernel APIs.
PRODUCT_PRODUCT_PROPERTIES += ro.bpf.kver_override=5.10.0

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_dora
PRODUCT_DEVICE := dora
PRODUCT_BRAND := Sony
PRODUCT_MODEL := Xperia X Performance
PRODUCT_MANUFACTURER := Sony

PRODUCT_GMS_CLIENTID_BASE := android-sony

TARGET_VENDOR := Sony
