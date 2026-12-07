#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

MIUICAMERA_PATH := vendor/miuicamera-gauguin

# All blobs are extracted from gauguin V12.5.6.0.RJSCNXM, like the device blobs
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/proprietary/system/lib64/libcamera_algoup_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libcamera_algoup_jni.xiaomi.so \
    $(MIUICAMERA_PATH)/proprietary/system/lib64/libcamera_jpegutil_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libcamera_jpegutil_jni.xiaomi.so \
    $(MIUICAMERA_PATH)/proprietary/system/lib64/libcamera_mianode_jni.xiaomi.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libcamera_mianode_jni.xiaomi.so \
    $(MIUICAMERA_PATH)/proprietary/system/lib64/libmiuiblur.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libmiuiblur.so \
    $(MIUICAMERA_PATH)/proprietary/system/lib64/libmiuiblursdk.so:$(TARGET_COPY_OUT_SYSTEM)/lib64/libmiuiblursdk.so

# libmialgoengine dependencies missing from the device blob list
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/proprietary/vendor/lib64/libanc_dc_base.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libanc_dc_base.so \
    $(MIUICAMERA_PATH)/proprietary/vendor/lib64/libbeauty_face_interface.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libbeauty_face_interface.so \
    $(MIUICAMERA_PATH)/proprietary/vendor/lib64/libmiai_portraitsupernight.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libmiai_portraitsupernight.so \
    $(MIUICAMERA_PATH)/proprietary/vendor/lib64/libsdk_sr.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libsdk_sr.so \
    $(MIUICAMERA_PATH)/proprietary/vendor/lib64/libwa_dof.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libwa_dof.so

# Permissions
PRODUCT_COPY_FILES += \
    $(MIUICAMERA_PATH)/configs/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml \
    $(MIUICAMERA_PATH)/configs/miuicamera-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-allowlist.xml

PRODUCT_PACKAGES += \
    MiuiCamera \
    MiuiProviderStub

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(MIUICAMERA_PATH)
