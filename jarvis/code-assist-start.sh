#!/bin/bash
# Get the working directory of the focused window's process
PID=$(hyprctl activewindow -j 2>/dev/null | python3 -c "import sys,json; print(json.load(sys.stdin).get('pid',0))" 2>/dev/null)
if [ "$PID" -gt 0 ]; then
    CWD=$(readlink -f "/proc/$PID/cwd" 2>/dev/null || echo "$HOME")
else
    CWD="$HOME"
fi
exec "$HOME/.config/jarvis/code-assist.sh" "$CWD"
