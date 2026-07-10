hl.on("hyprland.start", function ()
    hl.exec_cmd("systemctl --user start hyprland-session.target")
    hl.exec_cmd("bash /home/Jeevan/.local/bin/mouse-accel-start")
end)
