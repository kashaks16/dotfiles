hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 8,
        border_size = 1,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
        ["col.active_border"] = "0xccd4d4d8",
        ["col.inactive_border"] = "0xcc27272a",
    },
    decoration = {
        rounding = 10,
        active_opacity = 0.78,
        inactive_opacity = 0.65,
        fullscreen_opacity = 1.0,
        shadow = { enabled = false },
        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            ignore_opacity = true,
            new_optimizations = true,
        },
    },
    animations = { enabled = true },
    cursor = {
        no_hardware_cursors = false,
        inactive_timeout = 0,
        default_monitor = "DP-1",
    },
    input = {
        kb_layout = "us,ua",
        kb_options = "grp:alt_shift_toggle",
        accel_profile = "flat",
        sensitivity = 0.2,
        follow_mouse = 1,
        repeat_delay = 300,
        repeat_rate = 25,
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        background_color = "0xff0e0e10",
        mouse_move_enables_dpms = false,
        key_press_enables_dpms = false,
        vrr = 0,
    },
})

hl.window_rule({ match = { class = "fuzzel" }, opacity = "1.0 override" })
hl.layer_rule({ name = "slurp-noanim", match = { namespace = "selection" }, no_anim = true, blur = false })
hl.layer_rule({ name = "fuzzel-blur", match = { namespace = "launcher" }, blur = true, ignore_alpha = 0.2 })

-- Graphite glass physics
hl.curve("md3_spring", { type = "bezier", points = { { 0.12, 0.92 }, { 0.25, 1.03 } } })
hl.curve("md3_decel",  { type = "bezier", points = { { 0.05, 0.9 },  { 0.1, 1.0 } } })
hl.curve("md3_ws",     { type = "bezier", points = { { 0.2, 0.9 },   { 0.25, 1.0 } } })
hl.curve("md3_accent", { type = "bezier", points = { { 0.3, 0.0 },   { 0.15, 1.0 } } })

hl.animation({ leaf = "windows",       enabled = true, speed = 5.5, bezier = "md3_spring", style = "popin 85%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 4.5, bezier = "md3_decel",  style = "popin 88%" })
hl.animation({ leaf = "windowsMove",   enabled = true, speed = 5.0, bezier = "md3_decel" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 4.2, bezier = "md3_ws",     style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 4.2, bezier = "md3_ws",     style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4.2, bezier = "md3_ws",     style = "slide" })
hl.animation({ leaf = "border",        enabled = true, speed = 6.0, bezier = "md3_accent" })
hl.animation({ leaf = "fade",          enabled = true, speed = 4.5, bezier = "md3_decel" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.5, bezier = "md3_decel",  style = "fade" })

hl.layer_rule({
    name = "fuzzel-anim",
    match = { namespace = "launcher" },
    animation = "popin 85%"
})
hl.window_rule({ match = { title = "Clipboard Preview" }, float = true, center = true, size = "1280 720" })
hl.layer_rule({ name = "mako-blur", match = { namespace = "notifications" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ name = "mako-anim", match = { namespace = "notifications" }, animation = "popin 85%" })
hl.layer_rule({ name = "mako-blur", match = { namespace = "notifications" }, blur = true, ignore_alpha = 0.2 })
hl.layer_rule({ name = "mako-anim", match = { namespace = "notifications" }, animation = "popin 85%" })

-- Nemo graphite glass
hl.window_rule({ name = "nemo-opacity", match = { class = "^(nemo)$" }, opacity = "0.90 0.84" })
