#
# Copyright (C) 2023-2026 The Android Open Source Project
# Copyright (C) 2023-2026 The TeamWin Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#
# Device Tree for Samsung Galaxy M13 (SM-M135M / m13ub)
# Based on Android 14 / One UI 6.1 Stock ROM (Binary C, Nov 2025 - Linux 4.19.198-28701120)
# SoC: Samsung Exynos 850 (s5e3830 / universal3830)
#

DEVICE_PATH := device/samsung/m13

# For building with TWRP minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# Architecture
# Stock SM-M135M runs a 64-bit ARM64 kernel (4.19.198) with a 32-bit userspace
# and 64-bit binder. Building 32-bit recovery keeps recovery.img well within the
# 53 MiB (55574528 bytes) recovery partition alongside the 32.2 MB stock kernel.
# Note: Exynos 850 Cortex-A55 cores lack dotprod, so cortex-a53 is used at compile time.
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_USES_64_BIT_BINDER := true
TARGET_SUPPORTS_64_BIT_APPS := false
TARGET_CPU_SMP := true
ENABLE_CPUSETS := true
ENABLE_SCHEDBOOST := true
AB_OTA_UPDATER := false

# Assert
TARGET_OTA_ASSERT_DEVICE := m13,m13ub,m13nsxx,m13nseea,m13ins,SM-M135M,SM-M135F

# Platform / Bootloader
BOARD_VENDOR := samsung
TARGET_SOC := exynos850
TARGET_BOARD_PLATFORM := universal3830
TARGET_BOOTLOADER_BOARD_NAME := exynos850
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
TARGET_USES_UEFI := false

# Display (6.6" 1080x2408 PLS LCD, 60Hz, Infinity-V notch)
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2408
TARGET_SCREEN_DENSITY := 450
TARGET_RECOVERY_PIXEL_FORMAT := ABGR_8888
BOARD_USES_EXYNOS := true
BOARD_USES_EXYNOS_DISPLAY := true
TARGET_USES_HWC2 := true
TW_Y_OFFSET := 60
TW_H_OFFSET := -60

# Kernel (Android 14 / One UI 6.1 Binary C - Linux 4.19.198-28701120 ARM64)
BOARD_BOOTIMG_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_DTB_OFFSET := 0x00000000
BOARD_KERNEL_CMDLINE := androidboot.hardware=exynos850 androidboot.selinux=permissive loop.max_part=7
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64

BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)

# Kernel - Prebuilt (from Stock ROM SM-M135M)
TARGET_FORCE_PREBUILT_KERNEL := true
ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)
BOARD_INCLUDE_DTB_IN_BOOTIMG :=
BOARD_KERNEL_SEPARATED_DTBO :=
BOARD_INCLUDE_RECOVERY_DTBO := true
else
TARGET_KERNEL_CONFIG := exynos850-m13nsxx_defconfig
TARGET_KERNEL_SOURCE := kernel/samsung/m13
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_SEPARATED_DTBO := true
BOARD_INCLUDE_RECOVERY_DTBO := true
endif

# Ramdisk compression (gzip keeps OrangeFox 12.1 inside the 53MB recovery partition)
# BOARD_RAMDISK_USE_LZ4 := true

# Partitions
BOARD_FLASH_BLOCK_SIZE := 131072 # (BOARD_KERNEL_PAGESIZE * 64)
BOARD_BOOTIMAGE_PARTITION_SIZE := 46137344
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 55574528
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_USES_METADATA_PARTITION := true
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_COPY_OUT_VENDOR := vendor
BOARD_ROOT_EXTRA_FOLDERS := cache carrier data_mirror efs keyrefuge linkerconfig metadata omr optics prism spu
BOARD_SUPPRESS_SECURE_ERASE := true
BOARD_USE_SPARSE_IMAGES := true

# Dynamic Partitions (super)
# Note: Verify exact super partition size on your specific SM-M135M binary via:
#   adb shell blockdev --getsize64 /dev/block/by-name/super
BOARD_SUPER_PARTITION_SIZE := 6308233216
BOARD_SUPER_PARTITION_GROUPS := samsung_dynamic_partitions
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6304038912
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_PARTITION_LIST := \
    system \
    system_ext \
    vendor \
    product \
    odm \
    vendor_dlkm

# Recovery & Filesystems
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab
RECOVERY_SDCARD_ON_DATA := true
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_USES_MKE2FS := true
TW_INCLUDE_NTFS_3G := true
TW_NO_BIND_SYSTEM := true

# Verified Boot (AVB)
# Samsung sboot checks the AVB footer on recovery; flash disabled vbmeta (flags 3) via Odin.
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa4096.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA4096
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := 1
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# Properties & Anti-Rollback Bypass
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
PLATFORM_VERSION := 16.1.0
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := 2099-12-31

# Crypto (Disabled by default for Samsung Exynos TEEGRIS FBE compatibility;
# format /data + flash multidisabler on first TWRP install for unencrypted /data)
TW_INCLUDE_CRYPTO := false
TW_INCLUDE_CRYPTO_FBE := false
TW_INCLUDE_FBE_METADATA_DECRYPT := false

# TWRP UI & Display
TW_THEME := portrait_hdpi
TW_FRAMERATE := 60
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel/brightness"
TW_MAX_BRIGHTNESS := 306
TW_DEFAULT_BRIGHTNESS := 128
TW_NO_SCREEN_TIMEOUT := true
TW_STATUS_ICONS_ALIGN := center
TW_CUSTOM_CPU_POS := "50"
TW_CUSTOM_CLOCK_POS := "300"
TW_CUSTOM_BATTERY_POS := "750"

# Samsung Hardware & Modes
TW_HAS_DOWNLOAD_MODE := true
TW_NO_REBOOT_BOOTLOADER := true
TW_INCLUDE_FASTBOOTD := true
TW_USE_MODEL_HARDWARE_ID_FOR_DEVICE_ID := true
TW_USE_LEGACY_BATTERY_SERVICES := true
TW_INPUT_BLACKLIST := "hbtp_vm"

# USB / ADB / MTP / Logging
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_USE_NEW_MINADBD := true
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true
TWRP_EVENT_LOGGING := true

# Utilities & Props
TW_USE_TOOLBOX := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LIBRESETPROP := true
TW_NO_LEGACY_PROPS := true

# Size Optimizations (Required to stay within 53 MiB recovery partition)
TW_EXTRA_LANGUAGES := false
TW_EXCLUDE_APEX := true
TW_EXCLUDE_TWRPAPP := true
TW_EXCLUDE_SUPERSU := true
TW_EXCLUDE_NANO := true
TW_EXCLUDE_PYTHON := true
TW_EXCLUDE_TZDATA := true
TW_NO_HAPTICS := true
TW_INCLUDE_FB2PNG := false
TW_INCLUDE_DUMLOCK := false
TW_INCLUDE_INJECTTWRP := false
BOARD_HAS_NO_REAL_SDCARD := true

# Binary E (M135MUBSEEZE2) exact bootimg header params
BOARD_MKBOOTIMG_ARGS += --board SRPVB22A014 --os_version 14.0.0 --os_patch_level 2026-05
