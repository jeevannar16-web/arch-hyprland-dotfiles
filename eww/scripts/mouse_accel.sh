#!/bin/bash
CFG="$HOME/.config/eww"
ACCEL_FILE="$CFG/scripts/.mouse_accel"

get() {
  cat "$ACCEL_FILE" 2>/dev/null || echo "1.0"
}

set() {
  val=$(printf "%.2f" "$1")
  echo "$val" > "$ACCEL_FILE"
  eww update MOUSE_ACCEL="$val"
  mouseid=$(xinput list --id-only "pointer" 2>/dev/null || xinput list | grep -i "mouse\|touchpad" | head -1 | sed 's/.*id=\([0-9]*\).*/\1/')
  [ -n "$mouseid" ] && xinput set-prop "$mouseid" "libinput Accel Speed" "$(echo "scale=2; ($val-1)/1" | bc -l)" 2>/dev/null
}

case "${1:-get}" in
  get) get ;;
  +*) current=$(get); val=$(echo "$current ${1}" | bc -l); val=$(echo "if ($val > 2.0) 2.0 else if ($val < 0.1) 0.1 else $val" | bc -l); set "$val" ;;
  -*) current=$(get); val=$(echo "$current ${1}" | bc -l); val=$(echo "if ($val > 2.0) 2.0 else if ($val < 0.1) 0.1 else $val" | bc -l); set "$val" ;;
  *)  set "$1" ;;
esac
