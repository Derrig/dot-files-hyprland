-- hy3 layout - i3-like manual tiling
-- See https://github.com/outfoxxed/hy3
hl.config({
    plugin = {
        hy3 = {
            autotile = {
                enable = false, -- true = auto split like dwindle, false = manual
            },
            tabs = {
                height = 22,
                padding = 6,
                render_text = true,
                col = {
                    active = "rgba(33ccffaa)",
                    inactive = "rgba(595959aa)",
                    urgent = "rgba(ff5555aa)",
                },
            },
        },
    },
})
-- hy3 keybindings (only active when general:layout = "hy3")
local mainMod = "SUPER"
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("hyprctl dispatch hy3:makegroup tab"), { description = "hy3: make tab group" })
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.exec_cmd("hyprctl dispatch hy3:changegroup toggletab"), { description = "hy3: toggle tab" })
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("hyprctl dispatch hy3:expand"), { description = "hy3: expand" })
-- hy3 window movement inside groups
hl.bind(mainMod .. " + CTRL + H", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow l"))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow r"))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow u"))
-- CTRL+J kept for dwindle togglesplit in keybindings.lua

