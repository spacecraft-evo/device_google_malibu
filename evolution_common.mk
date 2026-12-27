#
# Copyright (C) 2024 The Evolution X Project
#
# SPDX-License-Identifier: Apache-2.0
#

# PixelParts
include packages/apps/PixelParts/device.mk

# UDFPS
TARGET_HAS_UDFPS := true

# Artifact path requirements
PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/etc/permissions/privapp-permissions-appbackup.xml \
    system/priv-app/AppDataBackup/%

# Vendor API level
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.api_level=202604

# Boot logs
ifneq ($(TARGET_BUILD_VARIANT),user)
PRODUCT_PACKAGES += \
    bootlog.rc
endif
