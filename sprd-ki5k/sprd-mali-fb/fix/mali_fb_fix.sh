#!/system/bin/sh
# mali_fb_fix (Facebook only): the full Facebook app aborts in HWUI when it imports a Reel frame as a GL texture on the Mali GPU.
# The Vulkan renderer avoids that, but it crashes every app that shows web content (WebView).
# HWUI picks its renderer once per process, when the process starts its UI. So the Vulkan renderer is switched on only for
# a few seconds when a Facebook activity or process starts, then back to the default. Every other app never sees it.
D=/data/adb/mali_fb_fix
PKG=com.facebook.katana
HOLD=12
mkdir -p "$D"
while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
sleep 20
# touch /data/adb/mali_fb_fix/off to disable the fix
[ -f "$D/off" ] && exit 0
setprop debug.hwui.renderer skiagl
echo 0 > "$D/last"
echo "$(date '+%F %T') started, default renderer skiagl" >> "$D/log"
while true; do
  logcat -b events -v brief -T 1 -s wm_create_activity wm_restart_activity am_proc_start 2>/dev/null | while read -r line; do
    case "$line" in
      *"$PKG"*)
        NOW=$(date +%s)
        PREV=$(cat "$D/last" 2>/dev/null)
        [ -z "$PREV" ] && PREV=0
        setprop debug.hwui.renderer skiavk
        echo "$NOW" > "$D/last"
        [ $((NOW-PREV)) -ge $HOLD ] && echo "$(date '+%F %T') facebook start, renderer skiavk for ${HOLD}s" >> "$D/log"
        (
          sleep $HOLD
          L=$(cat "$D/last" 2>/dev/null); N=$(date +%s)
          [ $((N-L)) -ge $HOLD ] && setprop debug.hwui.renderer skiagl
        ) &
        ;;
    esac
  done
  [ -f "$D/off" ] && break
  sleep 5
done
