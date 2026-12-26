#!/bin/sh
for d in /sys/class/hwmon/hwmon*; do
  case "$(cat $d/name)" in
    coretemp|k10temp|zenpower)
      echo "$(( $(cat $d/temp1_input) / 1000 ))°C"; exit ;;
  esac
done
t=$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null)
[ -n "$t" ] && echo "$(( t / 1000 ))°C" || echo "N/A"
