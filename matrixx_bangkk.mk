#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
TARGET_SUPPORTS_OMX_SERVICE := false
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from bangkk device
$(call inherit-product, device/motorola/bangkk/device.mk)

# Inherit some common Matrixx stuff.
$(call inherit-product, vendor/matrixx/config/common_full_phone.mk)

PRODUCT_NAME := matrixx_bangkk
PRODUCT_DEVICE := bangkk
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g84 5G

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="bangkk_g-user 15 V1TCS35H.88-16-6 9ef38-182918 release-keys MV-301" \
    BuildFingerprint=motorola/bangkk_g/bangkk:15/V1TCS35H.88-16-6/9ef38-182918:user/release-keys \
    DeviceProduct=bangkk_g

# Device flags
TARGET_ENABLE_BLUR := true
TARGET_DOZE_TAP_PULSE_SUPPORTED := true
TARGET_DOZE_DOUBLE_TAP_PULSE_SUPPORTED := true
TARGET_DOZE_PICKUP_PULSE_SUPPORTED := true
TARGET_DOZE_SIDE_FPS_PULSE_SUPPORTED := true
TARGET_SUPPORTED_REFRESH_RATES := 60,90,120

TARGET_CUSTOM_UDFPS := true

MATRIXX_MAINTAINER := Kitty-Hivens
MATRIXX_PROCESSOR := Snapdragon_695_5G

# Matches the Gapps variant currently running on the device
WITH_GMS := true

# Package set the official 12.4 build shipped; the flags live in the builder
# environment upstream, so they have to be pinned here.
WITH_GMS_COMMS_SUITE := true
WITH_BCR := true

# OTA client, absent from the Matrixx manifest
PRODUCT_PACKAGES += \
    Updater

# Literals: inherit-product defers the vendor/matrixx makefiles, so MATRIXX_*
# is still empty when this line is expanded. Bump alongside MATRIXX_BASE_VERSION.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.lineage.device=bangkk \
    ro.lineage.build.version=12.5 \
    ro.lineage.releasetype=UNOFFICIAL \
    lineage.updater.uri=https://matrixx-bangkk-unofficial.sourceforge.io/{device}.json

# prebuilts/misc is pinned to an unmerged AOSP change that duplicates the
# vendorcompat protobuf prebuilts already provided by hardware/lineage/compat
PRODUCT_SOURCE_ROOT_DIRS += -prebuilts/misc/protobuf_vendorcompat

# qcom-caf branches for other SoCs whose display HALs need libvmmem, a module
# no repository in this manifest provides
PRODUCT_SOURCE_ROOT_DIRS += \
    -hardware/qcom-caf/sm8450 \
    -hardware/qcom-caf/sm8450-6.6 \
    -hardware/qcom-caf/sm8550 \
    -hardware/qcom-caf/sm8650 \
    -hardware/qcom-caf/sm8750
