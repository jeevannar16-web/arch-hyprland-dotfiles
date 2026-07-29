hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )
hl.bind("ALT+N", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setNepali"), {description = "Switch to Nepali calendar"} )
hl.bind("ALT+E", hl.dsp.exec_cmd("qs -c ii ipc call dateTime setEnglish"), {description = "Switch to English calendar"} )

-- Workspaces 1-5 only

hl.bind("SUPER + W", hl.dsp.exec_cmd("$HOME/.local/bin/wallpaper.sh next"), { description = "Wallpaper: Next" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("$HOME/.local/bin/wallpaper.sh prev"), { description = "Wallpaper: Previous" })
hl.bind("SUPER + ALT + W", hl.dsp.exec_cmd("$HOME/.local/bin/wallpaper.sh stick"), { description = "Wallpaper: Toggle stick" })
hl.bind("SUPER + ALT + O", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-mirror"), { description = "Display: Toggle HDMI mirror" })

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

hl.bind("SUPER + X", hl.dsp.exec_cmd("$HOME/.local/bin/qutebrowser-lock"), { description = "Browser: qutebrowser (locked)" })
hl.bind("SUPER + O", hl.dsp.exec_cmd("$HOME/.local/bin/opera-lock"), { description = "Browser: Opera (locked)" })
hl.bind("SUPER + ALT + P", hl.dsp.exec_cmd("qs -c ii ipc call aiSidebar toggle"), { description = "II: Toggle AI sidebar" })
hl.bind("SUPER + SHIFT + O", hl.dsp.exec_cmd("$HOME/.local/bin/obsidian-lock"), { description = "Notes: Obsidian (locked)" })
hl.bind("SUPER + F2", hl.dsp.exec_cmd("voice-unlock"), { description = "Voice: Unlock with voice" })
hl.bind("SUPER + F3", hl.dsp.exec_cmd("voice-lock"), { description = "Voice: Lock with voice" })
hl.bind("SUPER + 9", hl.dsp.exec_cmd("qs -c ii ipc call extraWorkspaces toggle"), { description = "Workspaces: Toggle 6-10" })
hl.bind("ALT + M", hl.dsp.exec_cmd("kitty -1 --class sysinfo -e sysinfo"), { description = "System: Full system report" })
hl.bind("CTRL + RETURN", hl.dsp.exec_cmd("alacritty"), { description = "Terminal: Open Alacritty" })
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("$HOME/.local/bin/wifi-auto"), { description = "WiFi: Auto-connect" })
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("$HOME/.local/bin/bt-connect"), { description = "Bluetooth: Connect S10 Pro" })
hl.bind("SUPER + SHIFT + V", hl.dsp.exec_cmd("$HOME/.local/bin/toggle-audio"), { description = "Audio: Toggle Speaker/Bluetooth" })
hl.bind("ALT + P", hl.dsp.global("quickshell:sessionToggle"), { description = "Session: Power menu" })
hl.bind("ALT + T", hl.dsp.exec_cmd("$HOME/.local/bin/thunar-lock"), { description = "File Manager: Thunar (locked)" })
hl.bind("ALT + B", hl.dsp.exec_cmd("$HOME/.local/bin/browseros-lock"), { description = "Browser: BrowserOS (locked)" })
hl.bind("ALT + D", hl.dsp.exec_cmd("kitty --class activity -e bash -c 'activity today; echo; echo Press Enter to close...; read'"), { description = "Dashboard: Activity monitor" })

-- Workspaces 1-5 only, use Super+1-5 to switch

-- Window positioning: SUPER+ALT + arrows/V/H to snap
-- Monitor: 1920x1200
local snap = function(pos)
  hl.dispatch(hl.dsp.window.fullscreen({mode='fullscreen',action='toggle'}))
  hl.dispatch(hl.dsp.window.fullscreen({mode='fullscreen',action='toggle'}))
  hl.dispatch(hl.dsp.window.fullscreen({mode='maximized',action='toggle'}))
  hl.dispatch(hl.dsp.window.fullscreen({mode='maximized',action='toggle'}))
  hl.dispatch(hl.dsp.exec_raw('togglefloating'))
  if pos == 'top' then
    hl.dispatch(hl.dsp.window.resize({x=1920,y=600,'exact'}))
    hl.dispatch(hl.dsp.window.move({x=0,y=0}))
  elseif pos == 'bottom' then
    hl.dispatch(hl.dsp.window.resize({x=1920,y=600,'exact'}))
    hl.dispatch(hl.dsp.window.move({x=0,y=600}))
  elseif pos == 'left' then
    hl.dispatch(hl.dsp.window.resize({x=960,y=1200,'exact'}))
    hl.dispatch(hl.dsp.window.move({x=0,y=0}))
  elseif pos == 'right' then
    hl.dispatch(hl.dsp.window.resize({x=960,y=1200,'exact'}))
    hl.dispatch(hl.dsp.window.move({x=960,y=0}))
  elseif pos == 'cv' then
    hl.dispatch(hl.dsp.window.resize({x=960,y=1200,'exact'}))
    hl.dispatch(hl.dsp.window.move({x=480,y=0}))
  elseif pos == 'ch' then
    hl.dispatch(hl.dsp.window.resize({x=1920,y=600,'exact'}))
    hl.dispatch(hl.dsp.window.move({x=0,y=300}))
  end
end
hl.bind("SUPER + ALT + Up",    function() snap('top') end,    { description = "Window: Top half" })
hl.bind("SUPER + ALT + Down",  function() snap('bottom') end, { description = "Window: Bottom half" })
hl.bind("SUPER + ALT + Left",  function() snap('left') end,   { description = "Window: Left half" })
hl.bind("SUPER + ALT + Right", function() snap('right') end,  { description = "Window: Right half" })
hl.bind("SUPER + ALT + V",     function() snap('cv') end,     { description = "Window: Center vertical" })
hl.bind("SUPER + ALT + H",     function() snap('ch') end,     { description = "Window: Center horizontal" })

