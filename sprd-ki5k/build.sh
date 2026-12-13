#!/bin/sh
# Rebuilds the flashable Magisk module from the folders here.
# Output: sprd_utilities.zip (no META-INF needed for installs through Magisk)
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
mkdir -p "$T/bin" "$T/system/product/overlay" "$T/system/vendor/etc/seccomp_policy"
cp module/module.prop module/customize.sh module/service.sh module/uninstall.sh "$T/"
cp ims/app.apk ims/imsd.jar "$T/"
cp ims/SprdImsLabel.apk "$T/system/product/overlay/"
cp sprd-batt/sprd_batt.sh sprd-mali-fb/fix/mali_fb_fix.sh "$T/bin/"
cp sprd-batt/sepolicy.rule sprd-c2-seccomp/post-fs-data.sh "$T/"
cp sprd-c2-seccomp/android.hardware.media.c2* "$T/system/vendor/etc/seccomp_policy/"
OUT="$PWD/sprd_utilities.zip"
rm -f "$OUT"
(cd "$T" && zip -qr "$OUT" .)
rm -rf "$T"
echo "Built $OUT"
