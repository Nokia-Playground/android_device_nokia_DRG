#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-FileCopyrightText: 2026 The Clover Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from DRG device
$(call inherit-product, device/nokia/DRG/device.mk)

# Inherit some common Clover stuff
$(call inherit-product, vendor/clover/config/common_full_phone.mk)

PRODUCT_BRAND := Nokia
PRODUCT_DEVICE := DRG
PRODUCT_MANUFACTURER := HMD Global
PRODUCT_MODEL := Nokia 6.1 Plus
PRODUCT_NAME := clover_DRG

PRODUCT_GMS_CLIENTID_BASE := android-hmd

# Set Clover build device identifier if not already defined
CLOVER_BUILD ?= DRG
CLOVER_BUILDTYPE := UNOFFICIAL
CLOVER_MAINTAINER ?= Abhi

TARGET_ENABLE_BLUR := false

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="Dragon_00WW-user 10 QKQ1.190828.002 00WW_4_15T release-keys" \
    DeviceProduct=DRG_sprout

$(call inherit-product, device/nokia/DRG/gms_core.mk)
