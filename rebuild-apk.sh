#!/bin/sh
# Rebuild the patched MiuiCamera.apk from a stock one: rebuild-apk.sh <stock MiuiCamera.apk>
set -e
cd "$(dirname "$0")"
TMP=$(mktemp -d)
apktool d -q -f -r -o "$TMP/src" "$1"
for p in patches/*.patch; do git -C "$TMP/src" apply -p1 "$PWD/$p"; done
apktool b -q -o proprietary/system/priv-app/MiuiCamera/MiuiCamera.apk "$TMP/src"
rm -rf "$TMP"
