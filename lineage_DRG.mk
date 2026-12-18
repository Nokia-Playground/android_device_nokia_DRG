# Inherit some common Lineage stuff
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Device
$(call inherit-product, device/nokia/DRG/device.mk)

PRODUCT_BRAND := Nokia
PRODUCT_DEVICE := DRG
PRODUCT_MANUFACTURER := HMD Global
PRODUCT_MODEL := Nokia 6.1 Plus
PRODUCT_NAME := lineage_DRG

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="Dragon_00WW-user 10 QKQ1.190828.002 00WW_4_15T release-keys" \
    BuildFingerprint=Nokia/Dragon_00WW/DRG_sprout:10/QKQ1.190828.002/00WW_4_15T:user/release-keys \
    DeviceProduct=DRG_sprout

# Debloat non-essential packages
PRODUCT_PACKAGES_REMOVE += \
    LiveWallpapersPicker \
    BookmarkProvider \
    DeviceAsWebcam \
    PhotoTable \
    BasicDreams
