DEVICE_PATH := device/coolpad/CP3NV1

# Platform: Unisoc UMS9620 (T760), hardware agn2262SG
TARGET_BOARD_PLATFORM := ums9620
TARGET_BOOTLOADER_BOARD_NAME := ums9620

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a76

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-2a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_NO_BOOTLOADER := true
BOARD_AVB_ENABLE := false
BOARD_USES_METADATA_PARTITION := true

# GKI 机型：kernel 在 vendor_boot 之外单独提供，本次只编 vendor_boot.img
TARGET_NO_KERNEL := true
BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_CMDLINE := console=ttyS1,115200n8 buildvariant=user
BOARD_MKBOOTIMG_ARGS := --header_version 4
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x05400000

# DTB：prebuilt/dtb.dtb 直接从原厂 vendor_boot_a.img 内提取的 FDT
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt

# A/B + GKI vendor_boot
# A/B 设备，但 recovery 不打包 OTA，故不启用 AB_OTA_UPDATER（否则要求 AB_OTA_PARTITIONS）
AB_OTA_UPDATER := false
BOARD_USES_RECOVERY_AS_BOOT := false
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 104857600
BOARD_DTBOIMG_PARTITION_SIZE := 8388608

# 把 recovery 资源合并进 vendor_boot 的 vendor ramdisk
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true

# Filesystem
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := "ABGR_8888"

# TWRP flags
# 注意：不要写 TW_INCLUDE_JPEG := false。TWRP 的 libminuitwrp_defaults.go 用
# getMakeVars("TW_INCLUDE_JPEG") != "" 判断，只要这个变量在任何地方被定义（哪怕是 false）
# 就会链上 libjpeg，而 TWRP 最小 manifest 里没有 external/jpeg，直接报
# module libminuitwrp missing dependencies: external/jpeg, libjpeg。必须整个不写。
TW_THEME := portrait_hdpi
TW_DEVICE_VERSION := CP3NV1-2024
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 150
TW_BRIGHTNESS_PATH := /sys/class/backlight/sprd-backlight/brightness
TW_MAX_BRIGHTNESS_SYSCALL := 255
TW_DEFAULT_LANGUAGE := zh_CN
TW_EXTRA_LANGUAGES := true
TW_EXCLUDE_TWRPAPP := true
TW_USE_TOOLBOX := true
TW_NO_SCREEN_BLANK := true
TW_SCREEN_BLANK_ON_BOOT := true
TW_EXCLUDE_APEX := true
TW_INCLUDE_CRYPTO := false
TW_INPUT_BLACKLIST := "hbtp_vm"
