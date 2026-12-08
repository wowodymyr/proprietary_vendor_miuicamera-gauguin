#!/usr/bin/env -S PYTHONPATH=../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import re
from os import path

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'vendor/miuicamera-gauguin',
]


lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
}

blob_fixups: blob_fixups_user_type = {
    # getANativeWindow(): pass a null producer listener to Surface::connect(),
    # the A12 IProducerListener subclass doesn't match the current libgui vtable
    ('system/lib64/libcamera_algoup_jni.xiaomi.so', 'system/lib64/libcamera_mianode_jni.xiaomi.so'): blob_fixup()
        .sig_replace('f6 03 00 f9 56 01 00 b4 c8 02 1d ca', 'ff 03 00 f9'),
    'system/lib64/libcamera_jpegutil_jni.xiaomi.so': blob_fixup()
        .remove_needed('libhidltransport.so'),
    'system/priv-app/MiuiCamera/MiuiCamera.apk': blob_fixup()
        .apktool_patch('patches'),
}  # fmt: skip

module = ExtractUtilsModule(
    'xiaomi',
    'miuicamera-gauguin',
    device_rel_path='vendor/miuicamera-gauguin',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

# MiuiCamera declares these as optional <uses-library> tags, dexpreopt
# needs them listed in the module
miuicamera_optional_uses_libs = [
    'libSNPE.so',
    'libOpenCL.so',
    'libcdsprpc.so',
    'libmialgo_ai_vision.so',
    'libxmi_slow_motion_mein.so',
    'libmialgo_utils.so',
    'libmiocr.so',
    'libcamera_ispinterface_jni.xiaomi.so',
    'libcamera_algoup_jni.xiaomi.so',
    'libcamera_imagecodec_jni.xiaomi.so',
    'libcamera_jpegutil_jni.xiaomi.so',
    'libneuron_adapter_mgvi.so',
    'libneuron_adapter.so',
    'libneuronusdk_adapter.mtk.so',
]


def enable_miuicamera_dexpreopt():
    # extract-utils disables dexpreopt for every imported app, but MiuiCamera
    # cold starts twice as fast when it is preopted
    bp_path = path.join(path.dirname(path.realpath(__file__)), 'xiaomi', 'Android.bp')
    with open(bp_path) as f:
        bp = f.read()

    libs = ''.join(f'        "{lib}",\n' for lib in miuicamera_optional_uses_libs)
    bp = re.sub(
        r'(android_app_import \{\n    name: "MiuiCamera",.*?)'
        r'    dex_preopt: \{\n        enabled: false,\n    \},\n',
        r'\1    dex_preopt: {\n        enabled: true,\n    },\n'
        + '    optional_uses_libs: [\n' + libs + '    ],\n',
        bp,
        count=1,
        flags=re.S,
    )

    with open(bp_path, 'w') as f:
        f.write(bp)


if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
    enable_miuicamera_dexpreopt()
