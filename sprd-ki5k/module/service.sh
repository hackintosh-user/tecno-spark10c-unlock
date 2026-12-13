#!/system/bin/sh
MODDIR=${0%/*}
VER=22
MARK=/data/adb/sprd_ims_patch.ver
while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
sleep 20
# (re)install the app when it is missing or the module was updated
if ! pm path me.ki5k.imsui >/dev/null 2>&1 || [ "$(cat $MARK 2>/dev/null)" != "$VER" ]; then
  SIZE=$(stat -c%s "$MODDIR/app.apk")
  cat "$MODDIR/app.apk" | pm install -r -S "$SIZE" >/data/local/tmp/imsd.install 2>&1
  if grep -qiE "INCOMPATIBLE|SIGNATURE" /data/local/tmp/imsd.install; then
    # the update is signed with a different key than the installed app: reinstall clean
    pm uninstall me.ki5k.imsui >> /data/local/tmp/imsd.install 2>&1
    cat "$MODDIR/app.apk" | pm install -S "$SIZE" >> /data/local/tmp/imsd.install 2>&1
  fi
  pm path me.ki5k.imsui >/dev/null 2>&1 && echo $VER > $MARK
fi
pm grant me.ki5k.imsui android.permission.POST_NOTIFICATIONS 2>/dev/null
appops set me.ki5k.imsui USE_FULL_SCREEN_INTENT allow 2>/dev/null
pm grant me.ki5k.imsui android.permission.READ_CONTACTS 2>/dev/null
appops set me.ki5k.imsui SYSTEM_ALERT_WINDOW allow 2>/dev/null
cmd appops set me.ki5k.imsui SYSTEM_ALERT_WINDOW allow 2>/dev/null
# keep the app unrestricted so Android never delays or kills it in the background
cmd deviceidle whitelist +me.ki5k.imsui >/dev/null 2>&1
cmd appops set me.ki5k.imsui RUN_ANY_IN_BACKGROUND allow 2>/dev/null
cmd appops set me.ki5k.imsui RUN_IN_BACKGROUND allow 2>/dev/null
am set-standby-bucket me.ki5k.imsui active 2>/dev/null
# turn on the badge accessibility service (the only app window type Android keeps on the lockscreen)
ACC=me.ki5k.imsui/me.ki5k.imsui.BadgeAccService
CUR=$(settings get secure enabled_accessibility_services 2>/dev/null)
case "$CUR" in
  *me.ki5k.imsui*) ;;
  ""|null) settings put secure enabled_accessibility_services "$ACC" ;;
  *) settings put secure enabled_accessibility_services "$CUR:$ACC" ;;
esac
settings put secure accessibility_enabled 1
am start-foreground-service --user 0 -n me.ki5k.imsui/.VolteService >/dev/null 2>&1
# let the normal Phone app take incoming VoLTE calls: enable our call-provider account (registered by the app)
(
  sleep 8
  for T in "telecom" "cmd telecom"; do
    $T set-phone-account-enabled me.ki5k.imsui/me.ki5k.imsui.ImsConnectionService sprd_ims 0 >> /data/local/tmp/imsd.install 2>&1 && break
  done
) &
# keep Android's VoLTE flag on, the daemon needs the IMS stack alive
setprop persist.dbg.volte_avail_ovr 1
(
  while true; do
    CLASSPATH=$MODDIR/imsd.jar app_process /system/bin ImsDaemon >> /data/local/tmp/imsd.out 2>&1
    sleep 5
  done
) &

# sprd utilities: undo anything an older build changed (Google's update activity was disabled in v1.2)
if [ -f /data/adb/sprd_disabled_components ]; then
  (
    sleep 30
    while read -r C; do pm enable "$C" >/dev/null 2>&1; done < /data/adb/sprd_disabled_components
    rm -f /data/adb/sprd_disabled_components /data/adb/sprd_resolver.log
  ) &
fi

# sprd utilities: remove the dropped update page hook and its leftovers (once)
if [ ! -f /data/adb/sprd_updater_removed ]; then
  (
    sleep 40
    pm uninstall me.ki5k.sprdhook >/dev/null 2>&1
    rm -rf /data/user/0/com.google.android.gms/files/sprd_ota
    rm -f /data/adb/sprd_ota.log /data/adb/sprd_vector.log /data/adb/sprd_vector_tried
    touch /data/adb/sprd_updater_removed
  ) &
fi

# Sprd_batt: real battery capacity for Settings > Battery information
sh "$MODDIR/bin/sprd_batt.sh" >/dev/null 2>&1 &

# mali_fb_fix: Vulkan renderer for the Facebook app only (switched on for a few seconds when Facebook starts)
sh "$MODDIR/bin/mali_fb_fix.sh" >/dev/null 2>&1 &
