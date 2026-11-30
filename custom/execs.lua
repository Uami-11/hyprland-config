hl.on("hyprland.start", function()
    hl.exec_cmd("ssh-agent -s")
    hl.exec_cmd("awww-daemon")

    -- Cursor (delay so this wins over the base config's Bibata setcursor)
    hl.exec_cmd("sleep 1 && hyprctl setcursor Ralsei-Prxy 64")
end)
