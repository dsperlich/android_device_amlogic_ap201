#
# Copyright (C) 2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Not set in time to check, so set before everything else
PRODUCT_IS_ATV := true

# Inherit some common AOSP stuff
$(call inherit-product, device/google/atv/products/atv_base.mk)

# Inherit some common Lineage stuff
$(call inherit-product, vendor/lineage/config/common_full_tv.mk)

# Inherit device configuration
$(call inherit-product, $(LOCAL_PATH)/device.mk)

## Device identifier. This must come after all inclusions
PRODUCT_BRAND := Amlogic
PRODUCT_DEVICE := ap201
PRODUCT_GMS_CLIENTID_BASE := android-ap201-tv
PRODUCT_MANUFACTURER := H96Max
PRODUCT_MODEL := ap201
PRODUCT_NAME := lineage_ap201

PRODUCT_ATV_CLIENTID_BASE := ATV

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="ap201-user 12 SC 20251019 release-keys" \
    BuildFingerprint=Amlogic/ap201/ap201:12/SC/20251019:user/release-keys \
    DeviceName=ap201 \
    DeviceProduct=ap201 \
    SystemDevice=ap201 \
    SystemName=ap201
