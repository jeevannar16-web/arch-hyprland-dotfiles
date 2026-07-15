#!/bin/bash
STEMP="$HOME/.config/eww/scripts/.mouse_accel"
get(){ cat "$STEMP" 2>/dev/null || echo "1.0"; }
to_lin(){ echo "scale=2; ($1-1)/1" | bc -l; }
set(){
  v=$(printf "%.2f" "$1")
  echo "$v" > "$STEMP"
  eww update MOUSE_ACCEL="$v"
  D=$(xinput list --id-only "Virtual core pointer" 2>/dev/null)
  [ -z "$D" ] && D=$(xinput list | grep -i "mouse\|pointer" | head -1 | sed 's/.*id=\([0-9]*\).*/\1/')
  [ -n "$D" ] && xinput set-prop "$D" "libinput Accel Speed" "$(to_lin "$v")" 2>/dev/null
}
case "${1:-get}" in
  get) get ;;
  +*) c=$(get); r=$(echo "scale=2; $c ${1}" | bc -l); r=$(echo "if($r>2.0)2.0 else if($r<0.1)0.1 else $r" | bc -l); set "$r" ;;
  -*) c=$(get); r=$(echo "scale=2; $c ${1}" | bc -l); r=$(echo "if($r>2.0)2.0 else if($r<0.1)0.1 else $r" | bc -l); set "$r" ;;
  *)  set "$1" ;;
esac
