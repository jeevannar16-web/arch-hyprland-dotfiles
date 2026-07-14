#!/bin/bash
LOCK="  Lock"
LOGOUT="  Logout"
SLEEP="  Sleep"
REBOOT="  Reboot"
SHUTDOWN="  Shutdown"

choice=$(printf "%s\n%s\n%s\n%s\n%s" "$LOCK" "$LOGOUT" "$SLEEP" "$REBOOT" "$SHUTDOWN" \
  | rofi -dmenu -p "Power" -theme-str 'window {width: 200px;} listview {lines: 5;}')

case "$choice" in
  "$LOCK")    loginctl lock-session ;;
  "$LOGOUT")  hyprctl dispatch exit ;;
  "$SLEEP")   systemctl suspend ;;
  "$REBOOT")  systemctl reboot ;;
  "$SHUTDOWN") systemctl poweroff ;;
esac
