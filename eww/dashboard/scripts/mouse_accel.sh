#!/bin/bash
CACHE="/tmp/.eww_mouse_accel"
[[ ! -f "$CACHE" ]] && echo "1.0" > "$CACHE"

case "${1}" in
  get)
    if command -v libinput &>/dev/null; then
      DEV=$(libinput list-devices 2>/dev/null | grep -i -A5 "pointer" | grep "Kernel" | head -1 | awk '{print $NF}')
      [[ -n "$DEV" ]] && libinput device-config-accel-speed "$DEV" 2>/dev/null && exit 0
    fi
    cat "$CACHE"
    ;;
  set)
    VAL="${2:-1.0}"
    echo "$VAL" > "$CACHE"
    if command -v libinput &>/dev/null; then
      DEV=$(libinput list-devices 2>/dev/null | grep -i -A5 "pointer" | grep "Kernel" | head -1 | awk '{print $NF}')
      [[ -n "$DEV" ]] && libinput device-config-accel-speed "$DEV" "$VAL" 2>/dev/null
    fi
    echo "$VAL"
    ;;
  +0.1)
    CUR=$(cat "$CACHE")
    NEW=$(echo "$CUR + 0.1" | bc 2>/dev/null || echo "1.1")
    (( $(echo "$NEW > 2.0" | bc -l) )) && NEW="2.0"
    echo "$NEW" > "$CACHE"
    echo "$NEW"
    ;;
  -0.1)
    CUR=$(cat "$CACHE")
    NEW=$(echo "$CUR - 0.1" | bc 2>/dev/null || echo "0.9")
    (( $(echo "$NEW < 0.1" | bc -l) )) && NEW="0.1"
    echo "$NEW" > "$CACHE"
    echo "$NEW"
    ;;
esac
