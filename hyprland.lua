-- Middle Earth — Omarchy 4.6 Hyprland Theme
-- Gold & Elven Silver to Deep River Teal stone filigree active borders,
-- dark stone inactive borders, and atmospheric ancient stone/glass depth.
-- User overrides in ~/.config/hypr/looknfeel.lua (gaps, rounding) load after this file and remain untouched.

local activeBorderColor = {
  colors = { "rgba(c8a261ee)", "rgba(c2cfcaee)", "rgba(3b564eee)" },
  angle = 45,
}
local inactiveBorderColor = "rgba(242d29cc)"
local lockedActiveBorder = "rgba(d45122ee)"
local shadowColor = "rgba(0b0f0ee0)"

hl.config({
  general = {
    col = {
      active_border = activeBorderColor,
      inactive_border = inactiveBorderColor,
    },
  },

  group = {
    col = {
      border_active = activeBorderColor,
      border_inactive = inactiveBorderColor,
      border_locked_active = lockedActiveBorder,
      border_locked_inactive = inactiveBorderColor,
    },
  },

  decoration = {
    blur = {
      enabled = true,
      size = 4,
      passes = 2,
      noise = 0.015,
      contrast = 0.96,
      brightness = 0.86,
      vibrancy = 0.12,
      vibrancy_darkness = 0.78,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = shadowColor,
      range = 14,
      render_power = 3,
    },
  },
})
