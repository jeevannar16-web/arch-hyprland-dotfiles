#!/bin/bash
FILE="$HOME/.config/eww/scripts/.mouse_accel"
get(){ cat "$FILE" 2>/dev/null || echo "1.0"; }
set(){
  v=$(printf "%.2f" "$1")
  echo "$v" > "$FILE"
  eww update MOUSE_ACCEL="$v" 2>/dev/null || true
  s=$(echo "scale=2; ($v-1)/2" | bc -l)
  hyprctl keyword input:sensitivity "$s" 2>/dev/null || true
}
case "${1:-get}" in
  get) get ;;
  +*) c=$(get); r=$(echo "$c ${1}" | bc -l); r=$(echo "if($r>2.0)2.0 else if($r<0.1)0.1 else $r" | bc -l); set "$r" ;;
  -*) c=$(get); r=$(echo "$c ${1}" | bc -l); r=$(echo "if($r>2.0)2.0 else if($r<0.1)0.1 else $r" | bc -l); set "$r" ;;
  *)  set "$1" ;;
esac
