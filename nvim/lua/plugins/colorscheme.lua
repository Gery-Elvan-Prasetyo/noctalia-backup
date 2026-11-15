return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,

      on_colors = function(colors)
        colors.fg = "#D6D9E0"
        colors.fg_dark = "#AEB4C0"
        colors.fg_gutter = "#7C818C"

        colors.comment = "#7C818C"

        colors.blue = "#B8BDC7"
        colors.cyan = "#C4C8D0"
        colors.green = "#BFC3C8"
        colors.yellow = "#C8CBD2"
        colors.orange = "#C2C5CC"
        colors.magenta = "#C0C4CC"
        colors.red = "#C4C7CE"
      end,
    },
  },
}
