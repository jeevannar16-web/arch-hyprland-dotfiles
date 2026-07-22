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


hl.bind("SUPER + SHIFT + I", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup qs -c ii >/dev/null 2>&1 &"), { description = "II: Launch shell" })
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("killall quickshell qs 2>/dev/null; sleep 0.4; nohup dms run >/dev/null 2>&1 &"), { description = "DMS: Launch shell" })

hl.bind("SUPER + code:35", hl.dsp.exec_cmd("$HOME/.local/bin/cycle-shell next"), { description = "Shell: Cycle next" })
hl.bind("SUPER + code:34", hl.dsp.exec_cmd("$HOME/.local/bin/cycle-shell prev"), { description = "Shell: Cycle previous" })
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("qs -c ii ipc call dock toggle"), { description = "II: Toggle dock" })

hl.bind("SUPER + U", hl.dsp.exec_cmd("$HOME/.local/bin/dolphin-dark"), { description = "File Manager: Dolphin" })
hl.bind("SUPER + 8", hl.dsp.exec_cmd("$HOME/.local/bin/opencode-lock"), { description = "OpenCode: Launch with password" })
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("$HOME/.local/bin/clear-all"), { description = "Clear: Notifications and clipboard" })
hl.bind("SUPER + Y", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-cursor"), { description = "Cursor: Toggle visibility" })
hl.bind("SUPER + F1", hl.dsp.exec_cmd("cheese"), { description = "Camera: Open webcam" })
hl.bind("SUPER + R", hl.dsp.exec_cmd("$HOME/.local/bin/record"), { description = "Record: Screen/Region/Audio" })
-- Browser keybinds
hl.bind("SUPER + X", hl.dsp.exec_cmd("setsid -f /home/Jeevan/.local/bin/qutebrowser >/dev/null 2>&1"), { description = "Browser: qutebrowser" })
hl.bind("SUPER + F2", hl.dsp.exec_cmd("voice-unlock"), { description = "Voice: Unlock with voice" })
hl.bind("SUPER + F3", hl.dsp.exec_cmd("voice-lock"), { description = "Voice: Lock with voice" })
hl.bind("SUPER + 9", hl.dsp.exec_cmd("kitty -e sysinfo"), { description = "System: Full system report" })
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("$HOME/.local/bin/wifi-auto"), { description = "WiFi: Auto-connect" })
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("$HOME/.local/bin/bt-connect"), { description = "Bluetooth: Connect S10 Pro" })
hl.bind("SUPER + SHIFT + V", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-audio"), { description = "Audio: Toggle Speaker/Bluetooth" })
hl.bind("SUPER + C", hl.dsp.exec_cmd("pkill cava || kitty --title cava --class cava -e cava -p $HOME/.config/cava/config &"), { description = "Visualizer: Toggle cava" })
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock: Space theme lock screen" })
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("$HOME/.local/bin/rice-start"), { description = "Rice: Start immersive theme" })


-- Niri-style scroll: scroll on desktop to switch workspaces
hl.bind("mouse_up", hl.dsp.focus({ workspace = "e+1" }), { description = "Workspace: Next (scroll)" })
hl.bind("mouse_down", hl.dsp.focus({ workspace = "e-1" }), { description = "Workspace: Previous (scroll)" })


