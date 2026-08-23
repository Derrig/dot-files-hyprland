-- Keybindings moved from hyprland.lua
-- This file is required by hyprland.lua via require("keybindings")

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local terminal = "kitty"
local fileManager = "dolphin"
local ipc = "noctalia msg "
local resizeUnit = 20

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(terminal .. " -e muse"))
-- Kill the process owning the window with a SIGKILL
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.kill())
-- Send a graceful request to close the window
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd(ipc .. "settings-open"))
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + CTRL + J", hl.dsp.layout("togglesplit"))    -- dwindle only (moved from MOD+J to avoid conflict with MOD+SHIFT+j move)

-- hy3 keybindings moved to hy3.lua

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- i3-style: mainMod + hjkl to switch focus
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))

-- i3-style: SHIFT + mainMod + hjkl to move window
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.move({ direction = "right" }))

-- Resize windows
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = resizeUnit, y = 0, relative=true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -resizeUnit, y = 0, relative=true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -resizeUnit, relative=true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = resizeUnit, relative=true }), { repeating = true })

-- Resize submap: MOD+R to enter, hjkl/arrows to resize, Escape/Return/q to exit
hl.define_submap("resize", function()
    hl.bind("h", hl.dsp.window.resize({ x = -resizeUnit, y = 0, relative=true }), { repeating = true })
    hl.bind("j", hl.dsp.window.resize({ x = 0, y = resizeUnit, relative=true }), { repeating = true })
    hl.bind("k", hl.dsp.window.resize({ x = 0, y = -resizeUnit, relative=true }), { repeating = true })
    hl.bind("l", hl.dsp.window.resize({ x = resizeUnit, y = 0, relative=true }), { repeating = true })
    hl.bind("left",  hl.dsp.window.resize({ x = -resizeUnit, y = 0, relative=true }), { repeating = true })
    hl.bind("right", hl.dsp.window.resize({ x = resizeUnit, y = 0, relative=true }), { repeating = true })
    hl.bind("up",    hl.dsp.window.resize({ x = 0, y = -resizeUnit, relative=true }), { repeating = true })
    hl.bind("down",  hl.dsp.window.resize({ x = 0, y = resizeUnit, relative=true }), { repeating = true })
    hl.bind("Escape", hl.dsp.submap("reset"))
    hl.bind("Return", hl.dsp.submap("reset"))
    hl.bind("q", hl.dsp.submap("reset"))
end)

-- Border indicator for resize submap
local savedBorder = nil
hl.on("keybinds.submap", function(submap)
    if submap == "resize" then
        savedBorder = hl.get_config("general:col.active_border")
        hl.config({ general = { col = { active_border = { colors = {"rgba(ffcc00ff)", "rgba(ff9900ff)"}, angle = 45 } } } })
    else
        if savedBorder then
            hl.config({ general = { col = { active_border = savedBorder } } })
            savedBorder = nil
        end
    end
end)

for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    -- Switch workspaces with mainMod + [0-9]
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))

    -- Move window to a different workspace and switch to that workspace with mainMod + SHIFT + [0-9]
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    -- Move window to a different workspace but keep current workspace with mainMod + CTRL + [0-9]
    hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Fullscreen - Window takes up the entire working space, keeping the margins.
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
-- Fullscreen - Window takes up the entire screen.
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Screenshot a monitor
hl.bind("PRINT", hl.dsp.exec_cmd(ipc .. "screenshot-fullscreen pick"))
-- Screenshot a region
hl.bind(mainMod .. " +  PRINT", hl.dsp.exec_cmd(ipc .. "screenshot-region"))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- F9/F10/F11 media aliases (also with Fn not pressed your keys send XF86* 452-454)
hl.bind("F9",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind("F10", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("F11", hl.dsp.exec_cmd("playerctl next"),       { locked = true })
-- Your actual keys without Fn: wev shows 452=XF86NotificationCenter, 453=XF86PickupPhone, 454=XF86HangupPhone
hl.bind("XF86NotificationCenter", hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind("XF86PickupPhone",        hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86HangupPhone",        hl.dsp.exec_cmd("playerctl next"),       { locked = true })

-- Lock: XF86Favorites (keycode 164) - user requested xf86resumefavorites
hl.bind("XF86Favorites", hl.dsp.exec_cmd("noctalia msg session lock"), { locked = true })
