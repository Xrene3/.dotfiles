-- Converted and manually repaired from the supplied hyprland.conf.
-- Target: Hyprland 0.55+ Lua configuration.
--
-- The original config sources:
--   ~/.config/hypr/config/colors.conf
--
-- The color loader below keeps the old $color variables working without
-- requiring you to manually rewrite colors.conf first.

local function load_legacy_colors(path)
    local colors = {}
    local file = io.open(path, "r")
    if not file then
        return colors
    end

    for line in file:lines() do
        local name, value = line:match("^%s*%$([%w_-]+)%s*=%s*(.-)%s*$")
        if name and value then
            colors[name] = value
        end
    end
    file:close()

    -- Resolve simple $variable references used by colors.conf.
    for _ = 1, 10 do
        local changed = false
        for name, value in pairs(colors) do
            local resolved = value:gsub("%$([%w_-]+)", function(ref)
                return colors[ref] or ("$" .. ref)
            end)
            if resolved ~= value then
                colors[name] = resolved
                changed = true
            end
        end
        if not changed then
            break
        end
    end

    return colors
end

local colors = load_legacy_colors(
    (os.getenv("HOME") or "") .. "/.config/hypr/config/colors.conf"
)

local function rgba(name)
    local value = colors[name]
    if not value then
        error("Missing Hyprland color variable $" .. name ..
              " in ~/.config/hypr/config/colors.conf")
    end

    if value:match("^rgba%(") then
        return value
    end

    return "rgba(" .. value .. ")"
end

----------------
--- MONITORS ---
----------------

hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@120",
    position = "0x0",
    scale = 1.33,
    vrr = true,
})

-------------------
--- MY PROGRAMS ---
-------------------

local terminal = "ghostty"
local fileManager = "nautilus"
local menu = "fuzzel"
local screenlock = "hyprlock"

-- Screenshotting
local shotRegion = "grimblast copy area"
local shotWindow = "grimblast copy active"
local shotScreen = "grimblast copy output"

-----------------
--- AUTOSTART ---
-----------------

hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-appletwalt")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("hyprctl setcursor Breeze_Dark 26")
    hl.exec_cmd("matuwall --daemon")
    -- hl.exec_cmd("colorshell")
    hl.exec_cmd("wayle shell")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("cpupower frequency-set -u 2.10GHz")
end)

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

----------------
--- LOOK/FEEL ---
----------------

hl.config({
    general = {
        gaps_in = 10,
        gaps_out = 15,
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    rgba("active_border_a"),
                    rgba("active_border_b"),
                },
                angle = 45,
            },
            inactive_border = rgba("inactive_border"),
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 0.9,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = rgba("shadow"),
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 2,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

----------------
--- ANIMATIONS
----------------

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {
        { 0.23, 1 },
        { 0.32, 1 },
    },
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {
        { 0.65, 0.05 },
        { 0.36, 1 },
    },
})

hl.curve("linear", {
    type = "bezier",
    points = {
        { 0, 0 },
        { 1, 1 },
    },
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {
        { 0.5, 0.5 },
        { 0.75, 1 },
    },
})

hl.curve("quick", {
    type = "bezier",
    points = {
        { 0.15, 0 },
        { 0.1, 1 },
    },
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "default",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5.39,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4.79,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4.1,
    bezier = "easeOutQuint",
    style = "popin 87%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.49,
    bezier = "linear",
    style = "popin 87%",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.73,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.46,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3.03,
    bezier = "quick",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3.81,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "fade",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.79,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.39,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 1.21,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7,
    bezier = "quick",
})

----------------
--- LAYOUTS ---
----------------

hl.config({
    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = false,
    },
})

----------------
--- INPUT ---
----------------

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 2,
        float_switch_override_focus = 0,
        sensitivity = 0,
        accel_profile = flat, --adaptive
        force_no_accel = false,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

---------------------
--- KEYBINDINGS ---
---------------------

local mainMod = "SUPER"
local secondMod = "ALT"

-- Programs
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float())
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("wlogout"))
-- hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(screenlock))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- Move focus
hl.bind(secondMod .. " + LEFT", hl.dsp.focus({ direction = "left" }))
hl.bind(secondMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind(secondMod .. " + UP", hl.dsp.focus({ direction = "up" }))
hl.bind(secondMod .. " + DOWN", hl.dsp.focus({ direction = "down" }))
-- Switch workspaces
for i = 1, 10 do
    local key = i % 10
    hl.bind(secondMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end

-- Move active window to a workspace
for i = 1, 10 do
    local key = i % 10
    hl.bind(
        secondMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i })
    )
end

-- Special workspace
hl.bind(
    secondMod .. " + S",
    hl.dsp.workspace.toggle_special("magic")
)

hl.bind(
    secondMod .. " + SHIFT + S",
    hl.dsp.window.move({ workspace = "special:magic" })
)

-- Existing workspace scrolling
hl.bind(
    mainMod .. " + mouse_down",
    hl.dsp.focus({ workspace = "e+1" })
)

hl.bind(
    mainMod .. " + mouse_up",
    hl.dsp.focus({ workspace = "e-1" })
)

-- Mouse window movement/resizing
hl.bind(
    mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true }
)

hl.bind(
    mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true }
)

-- Multimedia
local multimedia = {
    { "XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+" },
    { "XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-" },
    { "XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle" },
    { "XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle" },
    { "XF86MonBrightnessUp", "brightnessctl -e4 -n2 set 5%+" },
    { "XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-" },
}

for _, bind in ipairs(multimedia) do
    hl.bind(
        bind[1],
        hl.dsp.exec_cmd(bind[2]),
        { locked = true, repeating = true }
    )
end

-- Player controls
hl.bind(
    "XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true }
)

hl.bind(
    "XF86AudioPause",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true }
)

hl.bind(
    "XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true }
)

-- Original bindd descriptions preserved.
hl.bind(
    "Print",
    hl.dsp.exec_cmd(shotRegion),
    { description = "Designate an area to screenshot" }
)

hl.bind(
    "ALT + Print",
    hl.dsp.exec_cmd(shotWindow),
    { description = "Screenshot the active window" }
)

hl.bind(
    "CTRL + Print",
    hl.dsp.exec_cmd(shotScreen),
    { description = "Screenshot the active display" }
)

--------------------------------
--- WINDOWS AND WORKSPACES ---
--------------------------------

hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

hl.window_rule({
    name = "move-hyprland-run",
    match = {
        class = "hyprland-run",
    },
    move = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "rename-dialog",
    match = {
        initial_title = "^(Rename)(.*)$",
    },
    float = true,
})

hl.window_rule({
    name = "extract-dialog",
    match = {
        initial_title = "Extract",
    },
    float = true,
})

hl.window_rule({
    name = "pavucontrol-and-qt-sudo",
    match = {
        initial_class = "^(org.pulseaudio.pavucontrol|qt-sudo)$",
    },
    float = true,
})

hl.layer_rule({
    name = "wayle-blur",
    match = {
        namespace = "^wayle-bar-eDP-1$",
    },
    blur = true,
    ignore_alpha = 0.1,
})

-------------------
--- USER CONFIG ---
-------------------

-- Rofi
hl.bind(
    mainMod .. " + R",
    hl.dsp.exec_cmd("rofi -show drun")
)

-- Reload Colorshell
-- hl.bind(
--     mainMod .. " + B",
--     hl.dsp.exec_cmd("pkill colorshell; sleep 1; colorshell")
-- )

-- Reload Hyprland config
hl.bind(
    mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("hyprctl reload")
)

hl.bind(
    "ALT + SHIFT + S",
    hl.dsp.exec_cmd("slurp1")
)

-- Opacity
hl.window_rule({
    name = "opacity",
    match = {
        class = "^(code)$|^(com.mitchellh.ghostty)$|^(kitty)|^(org.gnome.Nautilus)",
    },
    opacity = 0.92,
})

-- Picture-in-picture
hl.window_rule({
    name = "pip-float",
    match = {
        initial_title = "^(Picture in picture)$ | ^(zoom_linux_float_video_window) |^(Picture-in-Picture) |^(Discord Popout)$",
        -- title = "^(Picture-in-Picture)",  --commented out cause it tries to match title of Picture-in-Picture which doesnt include discord
    },
    float = true,
    pin = true,
    opacity = 1.0,
})

-- Matuwall
hl.bind(
    mainMod .. " + SHIFT + D",
    hl.dsp.exec_cmd("matuwall --toggle")
)

-- Screenshot with slurp/grim.
--
-- These are kept as shell commands rather than trying to split their
-- pipelines into Lua expressions. This preserves the original behavior.
hl.bind(
    "Print",
    hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy && wl-paste > ~/Pictures/Screenshots/Screenshot-$(date +%F_%T).png | dunstify "Screenshot of the region taken" -t 1000]])
)

hl.bind(
    "SHIFT + Print",
    hl.dsp.exec_cmd([[grim - | wl-copy && wl-paste > ~/Pictures/Screenshots/Screenshot-$(date +%F_%T).png | dunstify "Screenshot of whole screen taken" -t 1000]])
)

-- Resize active window with mainMod + Shift + arrows.
--
-- The Lua API uses the typed window.resize dispatcher. `relative = true`
-- preserves the old resizeactive 10/-10 pixel behavior.
hl.bind(
    mainMod .. " + SHIFT + right",
    hl.dsp.window.resize({ x = 10, y = 0, relative = true }),
    { repeating = true }
)

hl.bind(
    mainMod .. " + SHIFT + left",
    hl.dsp.window.resize({ x = -10, y = 0, relative = true }),
    { repeating = true }
)

hl.bind(
    mainMod .. " + SHIFT + up",
    hl.dsp.window.resize({ x = 0, y = -10, relative = true }),
    { repeating = true }
)

hl.bind(
    mainMod .. " + SHIFT + down",
    hl.dsp.window.resize({ x = 0, y = 10, relative = true }),
    { repeating = true }
)

hl.bind(
    mainMod .. " + SHIFT + escape ",
    hl.dsp.exec_cmd("wayle panel settings")
)

-- hl.bind(XF86MonBrightnessUp, hl.dsp.exec_cmd("brightnessctl s 10%+"))
-- q



hl.device({
    name = "at-translated-set-2-keyboard",
    enabled = true,
})
