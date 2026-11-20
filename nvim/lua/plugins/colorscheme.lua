local matugen = require("matugen")

-- Map Noctalia/Matugen palette roles onto tokyonight's color table.
-- Runs on every colorscheme load, so a wallpaper change re-paints the editor.
local function palette_colors()
  local c = matugen.colors()
  return {
    bg = c.bg,
    bg_dark = c.surface,
    bg_float = c.surface,
    bg_popup = c.surface,
    bg_search = c.surface_alt,
    bg_sidebar = c.surface,
    bg_statusline = c.surface,
    bg_visual = c.surface_alt,
    border = c.border,
    fg = c.fg,
    fg_dark = c.fg_dim,
    fg_gutter = c.muted,
    fg_sidebar = c.fg_dim,
    black = c.border,
    red = c.error,
    green = c.primary,
    yellow = c.secondary,
    blue = c.primary,
    magenta = c.tertiary,
    cyan = c.secondary,
    white = c.fg,
    orange = c.secondary,
    purple = c.tertiary,
  }
end

return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      style = "moon",
      on_colors = function(colors)
        for k, v in pairs(palette_colors()) do
          colors[k] = v
        end
      end,
    },
  },
}
