-- Dwindle layout - extracted from hyprland.lua
-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
        default_split_ratio = 1.33,
        split_bias = 2, -- opening window gets larger half (0=positional, 1=current, 2=opening)
        force_split = 2, -- 0=follow mouse, 1=left/top, 2=right/bottom
    },
})
