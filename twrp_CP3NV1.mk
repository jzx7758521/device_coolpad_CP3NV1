$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

DEVICE_PATH := device/coolpad/CP3NV1

$(call inherit-product, $(DEVICE_PATH)/device.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := CP3NV1
PRODUCT_NAME := twrp_CP3NV1
PRODUCT_BRAND := Coolpad
PRODUCT_MODEL := CP3NV1
PRODUCT_MANUFACTURER := Coolpad

PRODUCT_GMS_CLIENTID_BASE := android-coolpad
