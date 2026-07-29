-- put former exec-once commands inside the func and former exec commands outside
hl.on("hyprland.start", function ()

    -- Bar, wallpaper
    hl.exec_cmd("$HOME/.config/hypr/hyprland/scripts/start_geoclue_agent.sh")
    hl.exec_cmd("qs -c $qsConfig")
    hl.exec_cmd("$HOME/.config/hypr/custom/scripts/__restore_video_wallpaper.sh")

    -- Core components (authentication, lock screen, notification daemon)
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("dbus-update-activation-environment --all")
    hl.exec_cmd("sleep 1 && dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP") -- Some fix idk

    -- Audio
    hl.exec_cmd("easyeffects --hide-window --service-mode")


    -- Clipboard: history
    --hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("wl-paste --type text --watch bash -c 'cliphist store && qs -c $qsConfig ipc call cliphistService update'")
    hl.exec_cmd("wl-paste --type image --watch bash -c 'cliphist store && qs -c $qsConfig ipc call cliphistService update'")

    -- Cursor (visible by default, toggle with Super+Y)
    hl.exec_cmd("rm -f /tmp/cursor-hidden")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme Adwaita 2>/dev/null")
    hl.exec_cmd("hyprctl setcursor Adwaita 24")

    -- Media: playerctl poller for real-time position/length/title
    hl.exec_cmd("$HOME/.local/bin/playerctl-poll")
    hl.exec_cmd("sleep 2 && matugen image $(hyprctl hyprpaper listloaded 2>/dev/null | head -1) 2>/dev/null &")

    -- Set Nepali calendar as default
    hl.exec_cmd("sleep 3 && qs -c $qsConfig ipc call dateTime setNepali")

end)
