#!/system/bin/sh
# Sprd_batt: learns the real battery capacity from charging (coulomb counting) and shows it in Settings > Battery information
B=/sys/class/power_supply/battery
D=/data/adb/sprd_batt
T=/dev/.sprd_batt
OLD=/data/adb/ki5k_battery
DESIGN=5000000
mkdir -p "$D" "$T"
if [ -f "$T/pid" ] && kill -0 "$(cat $T/pid)" 2>/dev/null; then exit 0; fi
echo $$ > "$T/pid"
while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 5; done
sleep 15
# keep the value learned by the standalone ki5k_battery module
if [ ! -f "$D/state" ] && [ -f "$OLD/state" ]; then
  cp "$OLD/state" "$D/state"
  [ -f "$OLD/log" ] && cp "$OLD/log" "$D/log"
fi
EST=$DESIGN; N=0; SV=0
[ -f "$D/state" ] && . "$D/state"
if [ "$SV" != "4" ]; then EST=4705000; N=5; SV=4; fi
printf 'EST=%s\nN=%s\nSV=%s\n' "$EST" "$N" "$SV" > "$D/state"
F=$T/charge_full
echo "$EST" > "$F"
set -- $(ls -Z "$B/charge_full" 2>/dev/null)
case "$1" in u:*) chcon "$1" "$F" ;; esac
chmod 644 "$F"
magiskpolicy --live "allow hal_health_default device file { getattr open read }" 2>/dev/null
mount | grep -q " $B/charge_full " || mount -o bind "$F" "$B/charge_full"
LOCKOK=0
if echo sprd_batt > /sys/power/wake_lock 2>/dev/null && grep -q sprd_batt /sys/power/wake_lock 2>/dev/null; then LOCKOK=1; fi
echo sprd_batt > /sys/power/wake_unlock 2>/dev/null
trap 'echo sprd_batt > /sys/power/wake_unlock 2>/dev/null; exit 0' TERM INT
LAST=""; LOCKED=0
pt=$(date +%s); pcur=0; cap0=0; acc=0; armed=0; pcap=$(cat $B/capacity)
while true; do
  cap=$(cat $B/capacity); cur=$(cat $B/current_now); st=$(cat $B/status)
  MIN=$(cat "$D/minpts" 2>/dev/null); [ -z "$MIN" ] && MIN=20
  t=$(date +%s); dt=$((t-pt)); pt=$t
  [ "$cur" -lt 0 ] && cur=$((0-cur))
  cur=$((cur/1000))
  if [ "$st" = "Charging" ]; then dir=1; else dir=0; fi
  if [ $LOCKOK -eq 1 ]; then
    if [ $dir -eq 1 ] && [ $LOCKED -eq 0 ]; then echo sprd_batt > /sys/power/wake_lock; LOCKED=1
    elif [ $dir -eq 0 ] && [ $LOCKED -eq 1 ]; then echo sprd_batt > /sys/power/wake_unlock; LOCKED=0; fi
    GAPMAX=120
  else
    GAPMAX=1800
  fi
  if [ $dir -eq 0 ] || [ $dt -gt $GAPMAX ] || [ $dt -lt 0 ]; then
    armed=0; acc=0
  else
    d=0
    if [ $armed -eq 1 ]; then
      acc=$((acc + (cur+pcur)/2*dt))
      d=$((cap-cap0))
      if [ $d -lt 0 ]; then armed=0; acc=0; d=0; fi
    fi
    if [ $cap -ne $pcap ]; then
      if [ $armed -eq 1 ] && [ $d -ge $MIN ] && [ $cap -le 92 ]; then
        m=$((acc/(36*d)))
        if [ $m -ge 1500 ] && [ $m -le 6000 ]; then
          new=$((m*1000)); ok=1
          if [ $N -ge 3 ]; then
            diff=$((new-EST)); [ $diff -lt 0 ] && diff=$((0-diff))
            [ $((diff*100)) -gt $((EST*15)) ] && ok=0
          fi
          if [ $ok -eq 1 ]; then
            W=$((N+1)); [ $W -gt 8 ] && W=8
            EST=$((EST+(new-EST)/W))
            [ $EST -gt $DESIGN ] && EST=$DESIGN
            N=$((N+1))
            printf 'EST=%s\nN=%s\nSV=%s\n' "$EST" "$N" "$SV" > "$D/state"
            echo "$(date '+%F %T') chg d=$d m=${m}mAh est=$EST n=$N" >> "$D/log"
          else
            echo "$(date '+%F %T') skip outlier m=${m}mAh est=$EST" >> "$D/log"
          fi
        fi
        cap0=$cap; acc=0
      elif [ $armed -eq 1 ] && [ $cap -gt 92 ]; then
        armed=0; acc=0
      elif [ $armed -eq 0 ] && [ $cap -ge 5 ] && [ $cap -le 88 ]; then
        cap0=$cap; acc=0; armed=1
      fi
    fi
  fi
  pcur=$cur; pcap=$cap
  if [ -f "$D/force" ]; then V=$(cat "$D/force"); else V=$EST; fi
  if [ "$V" != "$LAST" ]; then echo "$V" > "$F"; LAST=$V; fi
  sleep 10
done
