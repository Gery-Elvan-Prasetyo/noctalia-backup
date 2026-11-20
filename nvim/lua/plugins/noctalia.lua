return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      -- Function theme: lualine calls it on every setup(), so each refresh
      -- re-evaluates the palette instead of reusing the startup snapshot.
      opts.options.theme = function()
        return require("themes.noctalia-lualine")()
      end
      return opts
    end,
    config = function(plugin, o)
      require("lualine").setup(o)

      -- Repaint editor + statusline when Noctalia regenerates the palette
      -- (wallpaper/theme change). Re-setting the colorscheme re-runs tokyonight's
      -- on_colors, which reads the fresh palette via matugen.
      local group = vim.api.nvim_create_augroup("noctalia_palette", { clear = true })

      local function refresh_if_stale()
        if not require("matugen").stale() then
          return
        end
        local scheme = vim.g.colors_name
        if scheme then
          vim.cmd.colorscheme(scheme)
        end
        require("lualine").setup(require("lualine").get_config())
      end

      vim.api.nvim_create_autocmd("FocusGained", {
        group = group,
        callback = refresh_if_stale,
      })

      -- Live poll so running nvim updates even while focused.
      local timer = vim.loop.new_timer()
      if timer then
        timer:start(2000, 2000, vim.schedule_wrap(refresh_if_stale))
        vim.api.nvim_create_autocmd("VimLeavePre", {
          group = group,
          callback = function()
            timer:stop()
            if not timer:is_closing() then
              timer:close()
            end
          end,
        })
      end
    end,
  },
}
