#!/system/bin/sh
pm uninstall me.ki5k.imsui >/dev/null 2>&1
pm uninstall me.ki5k.sprdhook >/dev/null 2>&1
rm -f /data/adb/sprd_ims_patch.ver /data/local/tmp/imsd.cmd /data/adb/sprd_updater_removed
rm -f /data/adb/sprd_vector_tried /data/adb/sprd_vector.log /data/adb/sprd_ota.log
rm -rf /data/user/0/com.google.android.gms/files/sprd_ota
# Sprd_batt
echo sprd_batt > /sys/power/wake_unlock 2>/dev/null
umount /sys/class/power_supply/battery/charge_full 2>/dev/null
kill "$(cat /dev/.sprd_batt/pid 2>/dev/null)" 2>/dev/null
rm -rf /dev/.sprd_batt /data/adb/sprd_batt
# mali_fb_fix
setprop debug.hwui.renderer "" 2>/dev/null
rm -rf /data/adb/mali_fb_fix
