#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/samsung/starlte_tv

PRODUCT_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay-tv

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/unavailable_features.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/unavailable_features.xml

PRODUCT_PACKAGES += \
    TelephonyProvider \
    netutils-wrapper-1.0 \
    TeleService \
    TelecomShim \
    CarrierConfig \
    apns-conf.xml

PRODUCT_SYSTEM_SERVER_APPS += \
    TelecomShim

PRODUCT_VENDOR_PROPERTIES += \
    ro.com.android.dataroaming=true

$(call inherit-product, device/samsung/starlte_tv/device.mk)
