#!/bin/bash
STEMP="$HOME/.config/eww/scripts/.mouse_accel"
get(){ cat "$STEMP" 2>/dev/null || echo "1.0"; }
to_lin(){ echo "scale=2; ($1-1)/1" | bc -l; }
set(){
  v=$(printf "%.2f" "$1")
  echo "$v" > "$STEMP"
  eww update MOUSE_ACCEL="$v"
  D=$(xinput list --id-only "Virtual core pointer" 2>/dev/null)
  [ -z "$D" ] && D=$(xinput list | grep -i "mouse" | head -1 | sed 's/.*id=\([0-9]*\).*/\1/')
  [ -n "$D" ] && xinput set-prop "$D" "libinput Accel Speed" "$(to_lin "$v")" 2>/dev/null
}
case "${1:-get}" in
  get) get ;;
  +*) c=$(get); set "$(echo "scale=2; $c ${1}" | bc -l)" ;;
  -*) c=$(get); set "$(echo "scale=2; $c ${1}" | bc -l)" ;;
  *)  set "$1" ;;
esac
