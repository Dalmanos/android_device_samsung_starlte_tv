#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Set before product inheritance so TV-specific defaults apply.
PRODUCT_IS_ATV := true

# Enable integration of microG 
WITH_GMS=true

# Use only an external display when available.
WITH_EXTERNAL_DISPLAY_ONLY := true

# Inherit from generic products, most specific first
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# OMX needs to be on for audio to work
#TARGET_SUPPORTS_OMX_SERVICE := false

# Inherit Android TV and LineageOS TV defaults.
$(call inherit-product, device/google/atv/products/atv_base.mk)
$(call inherit-product, vendor/lineage/config/common_full_tv.mk)

# Product API level
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_o.mk)

# Inherit device configuration
$(call inherit-product, $(LOCAL_PATH)/device-tv.mk)

# Enable integration of microG 
$(call inherit-product-if-exists, vendor/partner_gms/products/gms.mk)

# Device identifier, this must come after all inclusions
PRODUCT_NAME := lineage_starlte_tv
PRODUCT_DEVICE := starlte_tv
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G960F
PRODUCT_MANUFACTURER := samsung

PRODUCT_GMS_CLIENTID_BASE := android-droid-tv
