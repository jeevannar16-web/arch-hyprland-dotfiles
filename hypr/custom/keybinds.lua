hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )
hl.bind("ALT+N", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setNepali"), {description = "Switch to Nepali calendar"} )
hl.bind("ALT+E", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setEnglish"), {description = "Switch to English calendar"} )

hl.bind("SUPER + SHIFT + Z", hl.dsp.exec_cmd("$HOME/.config/hypr/hyprland/scripts/swap_workspaces.sh 1 10"), { description = "Workspace: Swap 1 and 10" })

hl.bind("SUPER + W", hl.dsp.exec_cmd("$HOME/.local/bin/random_wallpaper.sh"), { description = "Change wallpaper" })

hl.bind("CTRL + SHIFT + P", hl.dsp.exec_cmd("playerctl play-pause"), { description = "Media: Play/Pause" })
hl.bind("CTRL + SHIFT + B", hl.dsp.exec_cmd("playerctl position 0"), { description = "Media: Restart current song" })

hl.bind("SUPER + H", hl.dsp.exec_cmd("kitty --hold -e $HOME/.local/bin/jarvis-cmd listen"), { description = "Jarvis: Voice command" })
hl.bind("SUPER + SHIFT + H", hl.dsp.exec_cmd("kitty --hold -e $HOME/.local/bin/jarvis-cmd test"), { description = "Jarvis: Voice test mode" })
hl.bind("SUPER + J", hl.dsp.exec_cmd("kitty -e $HOME/.local/bin/jarvis-cmd once"), { description = "Jarvis: AI command" })
hl.bind("SUPER + K", hl.dsp.exec_cmd("$HOME/.local/bin/ollama-chat"), { description = "Ollama: Local AI chat" })
hl.bind("SUPER + SHIFT + K", hl.dsp.exec_cmd("$HOME/.local/bin/code-assist"), { description = "Ollama: Code assistant (current folder)" })

-- Ambxst keybinds (only effective when Ambxst is running)
hl.bind("SUPER + A", hl.dsp.exec_cmd("$HOME/.local/bin/ambxst run dashboard"), { description = "Ambxst: Dashboard" })
hl.bind("SUPER + D", hl.dsp.exec_cmd("$HOME/.local/bin/ambxst run launcher"), { description = "Ambxst: Launcher" })
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup ambxst >/dev/null 2>&1 &"), { description = "Ambxst: Launch shell" })
hl.bind("SUPER + SHIFT + I", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -c ii >/dev/null 2>&1 &"), { description = "II: Launch shell" })
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -p $HOME/.config/quickshell/sshell/shell.qml >/dev/null 2>&1 &"), { description = "sshell: Launch shell" })
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -c tripathiji >/dev/null 2>&1 &"), { description = "Tripathiji: Launch shell" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup $HOME/.local/bin/rumda >/dev/null 2>&1 &"), { description = "Rumda: Launch shell" })
hl.bind("SUPER + SHIFT + U", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup quickshell -p $HOME/.config/quickshell/hyprui/shell.qml >/dev/null 2>&1 &"), { description = "HyprUI: Launch shell" })

-- EWW widget keybinds
hl.bind("SUPER + E", hl.dsp.exec_cmd("$HOME/.config/eww/dashboard/launch_dashboard 1"), { description = "EWW: Dashboard layout 1 (3-column)" })
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd("$HOME/.config/eww/dashboard/launch_dashboard 2"), { description = "EWW: Dashboard layout 2 (asymmetric)" })
hl.bind("SUPER + ALT + E", hl.dsp.exec_cmd("$HOME/.config/eww/dashboard/launch_dashboard 3"), { description = "EWW: Dashboard layout 3 (2x2 grid)" })
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("$HOME/.config/eww/arin/launch_bar"), { description = "EWW: Toggle arin bar" })
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("killall eww 2>/dev/null; rm -f $HOME/.cache/eww*"), { description = "EWW: Emergency kill all widgets" })
