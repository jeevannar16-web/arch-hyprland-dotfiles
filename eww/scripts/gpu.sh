#!/bin/bash
GPU=0
if command -v nvidia-smi &>/dev/null; then
  GPU=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader | awk '{print $1}' | cut -d'%' -f1)
fi
GPU="${GPU:-0}"
HISTFILE="/tmp/eww_gpu_hist"
if [ -f "$HISTFILE" ]; then
  mapfile -t lines < "$HISTFILE"
  if [ ${#lines[@]} -gt 15 ]; then
    lines=("${lines[@]: -15}")
  fi
else
  lines=()
fi
lines+=("$GPU")
printf "%s\n" "${lines[@]}" > "$HISTFILE"
echo "$GPU"
