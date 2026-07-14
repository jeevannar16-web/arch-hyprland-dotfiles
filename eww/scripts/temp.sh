#!/bin/bash
temp=$(cat /sys/class/thermal/thermal_zone*/temp 2>/dev/null | head -1)
if [ -n "$temp" ]; then
  printf "%.0f" $((temp/1000))
else
  echo 0
fi
