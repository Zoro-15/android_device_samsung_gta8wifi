#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-FileCopyrightText: 2026 The Clover Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from gta8wifi device
$(call inherit-product, device/samsung/gta8wifi/device.mk)

# Inherit some common Clover stuff
$(call inherit-product, vendor/clover/config/common_full_tablet_wifionly.mk)

PRODUCT_DEVICE := gta8wifi
PRODUCT_NAME := clover_gta8wifi
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-X200
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

# Set Clover build device identifier if not already defined
CLOVER_BUILD ?= gta8wifi
CLOVER_BUILDTYPE ?= UNOFFICIAL
CLOVER_MAINTAINER ?= Zoro-15

TARGET_ENABLE_BLUR := false

BUILD_FINGERPRINT := samsung/gta8wifixx/gta8wifi:14/UP1A.231005.007/X200XXS6DYG6:user/release-keys

# Debloat non-essential packages
PRODUCT_PACKAGES_REMOVE += \
    LiveWallpapersPicker \
    BookmarkProvider \
    DeviceAsWebcam \
    PhotoTable \
    BasicDreams
