#
# Copyright (C) 2021-2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/amlogic/ap201

## Bootloader
TARGET_BOOTLOADER_BOARD_NAME := ap201

## DTB
TARGET_DTB_NAME := ap201_s905w2

## Kernel modules
TARGET_KERNEL_EXT_MODULES := \
    rtl8822cs/rtl88x2CS:kbuild

## Partitions
BOARD_SUPER_PARTITION_SIZE := 2516582400

## Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

## SELinux
SELINUX_IGNORE_NEVERALLOWS := true
BOARD_VENDOR_SEPOLICY_DIRS += device/amlogic/ap201/sepolicy/vendor

## Wi-Fi
BOARD_WLAN_DEVICE := realtek
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_rtl
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_rtl
WIFI_DRIVER_SOCKET_IFACE := wlan0

## Include the common tree BoardConfig makefile
include device/amlogic/g12-common/BoardConfigCommon.mk

## Include the proprietary BoardConfig makefile
#include vendor/amlogic/ap201/BoardConfigVendor.mk
