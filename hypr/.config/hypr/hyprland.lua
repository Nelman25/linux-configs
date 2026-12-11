------------------
---- MONITORS ----
------------------

-- WHEN I AM USING MY EXTERNAL MONITOR
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "0x0",
    scale    = "auto",
})

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@144",
    position = "1920x0",
    scale    = 1,
})

-- hl.monitor({ output = "", mode = "preferred", position = "1920x1080", scale = "auto" })
-- hl.monitor({ output = "eDP-1", mode = "1920x1080@144", position = "0x0", scale = 1 })

-- hl.monitor({ output = "eDP-1", mode = "1920x1080@60", position = "0x0", scale = 1 })
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "ghostty"
local fileManager = "ghostty -e yazi"
local menu        = "rofi -show drun"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
    hl.exec_cmd("systemctl --user start hyprland-session.target")
    hl.exec_cmd("systemctl --user restart xdg-desktop-portal-hyprland xdg-desktop-portal")
    hl.exec_cmd("hyprpanel")
    hl.exec_cmd("hyprpaper")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "16")
hl.env("HYPRCURSOR_SIZE", "16")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 6,
        gaps_out = 10,

        border_size = 1,

        col = {
            active_border   = "rgba(7f8a5acc)",
            inactive_border = "rgba(24261dcc)",
        },

        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 4,

        active_opacity   = 1.0,
        inactive_opacity = 0.92,

        dim_inactive = true,
        dim_strength = 0.08,
        dim_special  = 0.25,

        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 3,
            offset         = { 0, 4 },
            color          = "rgba(00000055)",
            color_inactive = "rgba(00000033)",
        },

        blur = {
            enabled            = true,
            size               = 6,
            passes             = 3,
            new_optimizations  = true,
            ignore_opacity     = true,
            noise              = 0.015,
            contrast           = 0.95,
            brightness         = 0.95,
            vibrancy           = 0.20,
            vibrancy_darkness  = 0.10,
            popups             = true,
            popups_ignorealpha = 0.2,
            special            = true,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
        smart_split    = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper      = 0,
        disable_hyprland_logo        = true,
        disable_splash_rendering     = true,
        animate_manual_resizes       = true,
        animate_mouse_windowdragging = true,
        focus_on_activate            = true,
        font_family                  = "JetBrainsMono Nerd Font",
    },

    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

-- 144Hz critically-damped spring physics & exponential curves
hl.curve("springFast", { type = "spring", mass = 1, stiffness = 420, damping = 41 })
hl.curve("springOpen", { type = "spring", mass = 1, stiffness = 360, damping = 36 })
hl.curve("expoOut",    { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })
hl.curve("smoothOut",  { type = "bezier", points = { {0.25, 1}, {0.5, 1} } })

hl.animation({ leaf = "global",           enabled = true, speed = 5,   bezier = "expoOut" })
hl.animation({ leaf = "border",           enabled = true, speed = 4.5, bezier = "expoOut" })
hl.animation({ leaf = "windows",          enabled = true, speed = 4.5, spring = "springFast" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 4.2, spring = "springOpen", style = "popin 88%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 3.0, bezier = "expoOut",    style = "popin 88%" })
hl.animation({ leaf = "windowsMove",      enabled = true, speed = 4.5, spring = "springFast" })
hl.animation({ leaf = "fadeIn",           enabled = true, speed = 3.0, bezier = "smoothOut" })
hl.animation({ leaf = "fadeOut",          enabled = true, speed = 2.8, bezier = "smoothOut" })
hl.animation({ leaf = "fadeSwitch",       enabled = true, speed = 3.5, bezier = "smoothOut" })
hl.animation({ leaf = "fadeShadow",       enabled = true, speed = 3.5, bezier = "smoothOut" })
hl.animation({ leaf = "fadeDim",          enabled = true, speed = 3.5, bezier = "smoothOut" })
hl.animation({ leaf = "layers",           enabled = true, speed = 3.5, bezier = "expoOut" })
hl.animation({ leaf = "layersIn",         enabled = true, speed = 3.5, bezier = "expoOut",    style = "fade" })
hl.animation({ leaf = "layersOut",        enabled = true, speed = 2.5, bezier = "smoothOut",  style = "fade" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 4.2, bezier = "expoOut",    style = "slide" })
hl.animation({ leaf = "workspacesIn",     enabled = true, speed = 4.2, bezier = "expoOut",    style = "slide" })
hl.animation({ leaf = "workspacesOut",    enabled = true, speed = 4.2, bezier = "expoOut",    style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4.2, bezier = "expoOut",    style = "slidevert" })
hl.animation({ leaf = "zoomFactor",       enabled = true, speed = 4.0, bezier = "expoOut" })


----------------------------
---- GESTURES & DEVICES ----
----------------------------

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Media playback keys (requires playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- SCREENSHOT KEYBINDINGS
-- capture custom drag region -> Clipboard
hl.bind("Print", hl.dsp.exec_cmd('pkill slurp || grim -g "$(sleep 0.15 && slurp -d)" - | wl-copy && notify-send "Screenshot" "Region copied to clipboard"'), { release = true })

-- capture custom drag region -> Save file
hl.bind("SHIFT + Print", hl.dsp.exec_cmd('pkill slurp || grim -g "$(sleep 0.15 && slurp -d)" ~/Pictures/Screenshots/Screenshot_$(date +%Y%m%d_%H%M%S).png && notify-send "Screenshot" "Saved to Pictures"'), { release = true })

-- capture active monitor instantly
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd('grim ~/Pictures/Fullscreen_$(date +%Y%m%d_%H%M%S).png && notify-send "Screenshot" "Full screen saved"'), { release = true })

-- SCREEN RECORDING KEYBINDINGS
-- toggle fullscreen recording on focused monitor
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("~/.local/bin/screen-record toggle-screen"))

-- toggle custom drag region recording
hl.bind(mainMod .. " + CTRL + R", hl.dsp.exec_cmd("~/.local/bin/screen-record toggle-region"))


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Floating TUI / GUI panel applets (nmtui, bluetui, btop, updates, blueman)
hl.window_rule({
    name  = "float-panel-tui",
    match = { class = "^(com\\.panel\\.tui|blueman-manager)$" },

    float  = true,
    center = true,
    size   = "860 560",
})

-- Clean floating file-picker / open-save dialogs
hl.window_rule({
    name  = "float-file-dialogs",
    match = { class = "^(xdg-desktop-portal-gtk)$" },

    float  = true,
    center = true,
    size   = "900 620",
})

-- Picture-in-Picture overlay
hl.window_rule({
    name  = "picture-in-picture",
    match = { title = "^(Picture-in-Picture)$" },

    float             = true,
    pin               = true,
    keep_aspect_ratio = true,
    size              = "480 270",
    move              = "monitor_w-496 monitor_h-286",
})

-- Frosted-glass layer rules (Rofi, notifications, and HyprPanel popovers)
hl.layer_rule({
    name         = "rofi-frosted",
    match        = { namespace = "^rofi$" },

    blur         = true,
    ignore_alpha = 0.2,
    dim_around   = true,
    animation    = "popin 90%",
})

hl.layer_rule({
    name         = "notifications-frosted",
    match        = { namespace = "^(notifications-window|.*menu)$" },

    blur         = true,
    ignore_alpha = 0.2,
})
