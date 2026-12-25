# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2022 The LineageOS Project

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/lineage_starlte.mk \
    $(LOCAL_DIR)/lineage_starlte_tv.mk

COMMON_LUNCH_CHOICES := \
    lineage_starlte-eng \
    lineage_starlte-user \
    lineage_starlte-userdebug \
    lineage_starlte_tv-eng \
    lineage_starlte_tv-user \
    lineage_starlte_tv-userdebug
