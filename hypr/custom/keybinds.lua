hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )
hl.bind("ALT+N", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setNepali"), {description = "Switch to Nepali calendar"} )
hl.bind("ALT+E", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setEnglish"), {description = "Switch to English calendar"} )

hl.bind("SUPER + SHIFT + Z", hl.dsp.exec_cmd("$HOME/.config/hypr/hyprland/scripts/swap_workspaces.sh 1 10"), { description = "Workspace: Swap 1 and 10" })

hl.bind("SUPER + W", hl.dsp.exec_cmd("$HOME/.local/bin/wallpaper.sh next"), { description = "Wallpaper: Next" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("$HOME/.local/bin/wallpaper.sh prev"), { description = "Wallpaper: Previous" })
hl.bind("SUPER + ALT + W", hl.dsp.exec_cmd("$HOME/.local/bin/wallpaper.sh stick"), { description = "Wallpaper: Toggle stick" })
hl.bind("SUPER + SHIFT + O", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-mirror"), { description = "Display: Toggle HDMI mirror" })

hl.bind("CTRL + SHIFT + P", hl.dsp.exec_cmd("playerctl play-pause"), { description = "Media: Play/Pause" })
hl.bind("CTRL + SHIFT + B", hl.dsp.exec_cmd("playerctl position 0"), { description = "Media: Restart current song" })

hl.bind("ALT + J", hl.dsp.exec_cmd("$HOME/.local/bin/jeevan-ai-ui"), { description = "Jeevan AI" })


-- Ambxst keybinds (only effective when Ambxst is running)
hl.bind("SUPER + A", hl.dsp.exec_cmd("$HOME/.local/bin/ambxst run dashboard"), { description = "Ambxst: Dashboard" })
hl.bind("SUPER + D", hl.dsp.exec_cmd("$HOME/.local/bin/ambxst run launcher"), { description = "Ambxst: Launcher" })
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup ambxst >/dev/null 2>&1 &"), { description = "Ambxst: Launch shell" })
hl.bind("SUPER + SHIFT + I", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -c ii >/dev/null 2>&1 &"), { description = "II: Launch shell" })
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -p $HOME/.config/quickshell/sshell/shell.qml >/dev/null 2>&1 &"), { description = "sshell: Launch shell" })
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -c tripathiji >/dev/null 2>&1 &"), { description = "Tripathiji: Launch shell" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup $HOME/.local/bin/rumda >/dev/null 2>&1 &"), { description = "Rumda: Launch shell" })
hl.bind("SUPER + SHIFT + U", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup quickshell -p $HOME/.config/quickshell/hyprui/shell.qml >/dev/null 2>&1 &"), { description = "HyprUI: Launch shell" })

hl.bind("SUPER + code:35", hl.dsp.exec_cmd("$HOME/.local/bin/cycle-shell next"), { description = "Shell: Cycle next" })
hl.bind("SUPER + code:34", hl.dsp.exec_cmd("$HOME/.local/bin/cycle-shell prev"), { description = "Shell: Cycle previous" })
hl.bind("SUPER + ALT + code:35", hl.dsp.exec_cmd("$HOME/.local/bin/cycle-ambxst next"), { description = "Ambxst: Cycle preset next" })
hl.bind("SUPER + ALT + code:34", hl.dsp.exec_cmd("$HOME/.local/bin/cycle-ambxst prev"), { description = "Ambxst: Cycle preset previous" })
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("qs -c ii ipc call dock toggle"), { description = "II: Toggle dock" })

hl.bind("SUPER + U", hl.dsp.exec_cmd("$HOME/.local/bin/dolphin-dark"), { description = "File Manager: Dolphin" })
hl.bind("SUPER + 8", hl.dsp.exec_cmd("$HOME/.local/bin/opencode-lock"), { description = "OpenCode: Launch with password" })
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("$HOME/.local/bin/clear-all"), { description = "Clear: Notifications and clipboard" })
hl.bind("SUPER + Y", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-cursor"), { description = "Cursor: Toggle visibility" })
hl.bind("SUPER + F1", hl.dsp.exec_cmd("cheese"), { description = "Camera: Open webcam" })
hl.bind("SUPER + F2", hl.dsp.exec_cmd("voice-unlock"), { description = "Voice: Unlock with voice" })
hl.bind("SUPER + F3", hl.dsp.exec_cmd("voice-lock"), { description = "Voice: Lock with voice" })


-- Niri-style scroll: scroll on desktop to switch workspaces
hl.bind("mouse_up", hl.dsp.focus({ workspace = "e+1" }), { description = "Workspace: Next (scroll)" })
hl.bind("mouse_down", hl.dsp.focus({ workspace = "e-1" }), { description = "Workspace: Previous (scroll)" })

-- EWW widget keybinds
hl.bind("SUPER + E", hl.dsp.exec_cmd("$HOME/.config/eww/launch_dashboard"), { description = "EWW: Dashboard" })
hl.bind("SUPER + ALT + B", hl.dsp.exec_cmd("$HOME/.config/eww/arin/launch_bar"), { description = "EWW: Toggle bar" })
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("killall eww 2>/dev/null; rm -f $HOME/.cache/eww*"), { description = "EWW: Emergency kill" })
