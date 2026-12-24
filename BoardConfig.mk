#
# Copyright (C) 2017 The LineageOS Project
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

# Must set these before including common config
TARGET_BOARD_PLATFORM := sdm660
TARGET_BOOTLOADER_BOARD_NAME := SDM660

# Inherit from motorola sdm660-common
include device/motorola/sdm660-common/BoardConfigCommon.mk

DEVICE_PATH := device/motorola/evert

# A/B updater
AB_OTA_PARTITIONS += \
    boot \
    system \
    vendor

AB_OTA_UPDATER := true

# Assertions
TARGET_BOARD_INFO_FILE := $(DEVICE_PATH)/board-info.txt
TARGET_OTA_ASSERT_DEVICE := evert

# Display
TARGET_SCREEN_DENSITY := 420

# Graphics
TARGET_USES_VULKAN := true

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/evert_manifest.xml

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Kernel
BOARD_KERNEL_CMDLINE += androidboot.boot_devices=soc/c0c4000.sdhci
# Only print critical messages on consoles: a boot log storm on a slow
# console stalls printk with interrupts off. The log buffer keeps everything.
BOARD_KERNEL_CMDLINE += loglevel=3

# The Wi-Fi (icnss) and IPA bypass the SMMU with a 32-bit DMA mask, so every
# buffer above 4 GiB bounces through swiotlb; more than half of evert's RAM is
# up there and the 4 MiB pool of sdm660-common runs out. Use the 64 MiB default
# (the last swiotlb= on the command line wins).
BOARD_KERNEL_CMDLINE += swiotlb=32768
# The evert kernel branch (17.0-evert: the sdm660 kernel plus the evert
# device tree and drivers) lives in its own path, so payton and evert build
# side by side
TARGET_KERNEL_SOURCE := kernel/motorola/sdm660-evert
TARGET_KERNEL_CONFIG := \
    vendor/sdm660-perf_defconfig \
    vendor/ext_config/moto-sdm660.config \
    vendor/ext_config/evert.config

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 2885681152
BOARD_VENDORIMAGE_PARTITION_SIZE := 956301312

# Power
TARGET_HAS_NO_WLAN_STATS := true

# Properties
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# RIL
ENABLE_VENDOR_RIL_SERVICE := true

# inherit from the proprietary version
include vendor/motorola/evert/BoardConfigVendor.mk
