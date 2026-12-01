DEVICE_PATH := device/coolpad/CP3NV1

# 继承 AOSP recovery 基础包清单（内含 PRODUCT_PACKAGES += recovery 及其依赖的
# adbd.recovery / shell_and_utilities_recovery / linker.recovery 等）。
# 没有这一句，vendorbootimage 不会编译 recovery 主程序：
# ramdisk 里只有 twres 和资源，没有 system/bin/recovery。
$(call inherit-product, $(SRC_TARGET_DIR)/product/base_vendor.mk)

# init.recovery.*.rc 落在 root/：AOSP 会从 root 拷进 recovery ramdisk，
# 且这一步会创建 out/target/product/CP3NV1/root（否则 rsync 失败）
# recovery.fstab 落在 recovery/root/system/etc/：同一规则会再把 TARGET_RECOVERY_FSTAB
# 拷到 system/etc/recovery.fstab，若该目录不存在则会 cp 失败
# vendor_ramdisk/ 里放一个文件：mkbootfs 打包时若第一个目录不存在会直接报
# "cannot open directory ... vendor_ramdisk" 并产出空 ramdisk
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/init.recovery.agn2262SG.rc:root/init.recovery.agn2262SG.rc \
    $(DEVICE_PATH)/recovery.fstab:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/recovery.fstab \
    $(DEVICE_PATH)/init.recovery.agn2262SG.rc:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/init.recovery.agn2262SG.rc

PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=480 \
    ro.adb.secure=0
