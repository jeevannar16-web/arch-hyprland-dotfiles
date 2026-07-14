#!/bin/bash
if [[ -f /sys/class/thermal/thermal_zone0/temp ]]; then
  read -r raw < /sys/class/thermal/thermal_zone0/temp
  echo "$((raw / 1000))"
elif command -v sensors &>/dev/null; then
  temp=$(sensors -u 2>/dev/null | grep -m1 "temp1_input" | awk '{print $2}' | cut -d. -f1)
  echo "${temp:-0}"
else
  echo "0"
fi
