-- Hyprland config for the login screen only (runs ReGreet, then exits)

-- Login only on the main monitor
hl.monitor({ output = "DP-1", mode = "preferred", position = "0x0", scale = 1 })
hl.monitor({ output = "DP-2", disabled = true })

-- Without portals GTK waits ~20s for xdg-desktop-portal on startup
hl.env("GTK_USE_PORTAL", "0")
hl.env("GDK_DEBUG", "no-portals")
hl.env("XCURSOR_SIZE", "20")

hl.on("hyprland.start", function()
    hl.exec_cmd("regreet; hyprctl dispatch 'hl.dsp.exit()'")
end)

hl.config({
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        disable_hyprland_guiutils_check = true,
        background_color = "rgb(1E1F22)",
    },
})
