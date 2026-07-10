hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )
hl.bind("ALT+N", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setNepali"), {description = "Switch to Nepali calendar"} )
hl.bind("ALT+E", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setEnglish"), {description = "Switch to English calendar"} )

hl.bind("SUPER + SHIFT + Z", hl.dsp.exec_cmd("$HOME/.config/hypr/hyprland/scripts/swap_workspaces.sh 1 10"), { description = "Workspace: Swap 1 and 10" })

hl.bind("SUPER + W", hl.dsp.exec_cmd("$HOME/.local/bin/random_wallpaper.sh"), { description = "Change wallpaper" })

hl.bind("CTRL + SHIFT + P", hl.dsp.exec_cmd("playerctl play-pause"), { description = "Media: Play/Pause" })
hl.bind("CTRL + SHIFT + B", hl.dsp.exec_cmd("playerctl position 0"), { description = "Media: Restart current song" })
