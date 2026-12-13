#!/system/bin/sh
# Runs while the module is being installed from Magisk
ui_print "*****************************"
ui_print "        sprd utilities       "
ui_print "*****************************"
ui_print " "
ui_print "- IMS / VoLTE call patch"
ui_print "- Codec2 seccomp fix"
ui_print "- Sprd_batt (real battery capacity)"
ui_print "- mali_fb_fix (Vulkan renderer for the Facebook app only)"
rm -f /data/adb/mali_fb_fix/off
ui_print " "
# the old modules are replaced by this one: disable them so nothing runs twice
for OLD in ki5k_ims_calls sprd_codec_fix ki5k_battery; do
  if [ -d /data/adb/modules/$OLD ]; then
    touch /data/adb/modules/$OLD/disable
    ui_print "- Old module $OLD disabled (delete it after the reboot)"
  fi
done
ui_print "- Installing the call app"
APK="$MODPATH/app.apk"
SIZE=$(stat -c%s "$APK")
OUT=$(cat "$APK" | pm install -r -S "$SIZE" 2>&1)
echo "$OUT" | while read l; do ui_print "  $l"; done
case "$OUT" in
  *INCOMPATIBLE*|*SIGNATURE*|*signature*)
    ui_print "  Different signing key, reinstalling clean"
    pm uninstall me.ki5k.imsui >/dev/null 2>&1
    OUT=$(cat "$APK" | pm install -S "$SIZE" 2>&1)
    echo "$OUT" | while read l; do ui_print "  $l"; done
    ;;
esac
pm grant me.ki5k.imsui android.permission.POST_NOTIFICATIONS 2>/dev/null
appops set me.ki5k.imsui USE_FULL_SCREEN_INTENT allow 2>/dev/null
pm grant me.ki5k.imsui android.permission.READ_CONTACTS 2>/dev/null
appops set me.ki5k.imsui SYSTEM_ALERT_WINDOW allow 2>/dev/null
cmd appops set me.ki5k.imsui SYSTEM_ALERT_WINDOW allow 2>/dev/null
cmd deviceidle whitelist +me.ki5k.imsui >/dev/null 2>&1
cmd appops set me.ki5k.imsui RUN_ANY_IN_BACKGROUND allow 2>/dev/null
cmd appops set me.ki5k.imsui RUN_IN_BACKGROUND allow 2>/dev/null
am set-standby-bucket me.ki5k.imsui active 2>/dev/null
ui_print "- App ready, permissions granted"
set_perm_recursive $MODPATH/bin 0 0 0755 0755
if [ -f /data/adb/shamiko/whitelist ]; then
  ui_print "- Shamiko whitelist mode: add com.android.phone to the DenyList so the label shows"
fi
ui_print "- Reboot to start everything"
