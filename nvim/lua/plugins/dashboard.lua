return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      opts.dashboard = {
        width = 60,
        pane_gap = 4,
        row = 10,

        preset = {
          header = [[
██╗      █████╗ ███████╗██╗   ██╗██╗███╗   ███╗
██║     ██╔══██╗╚══███╔╝╚██╗ ██╔╝██║████╗ ████║
██║     ███████║  ███╔╝  ╚████╔╝ ██║██╔████╔██║
██║     ██╔══██║ ███╔╝    ╚██╔╝  ██║██║╚██╔╝██║
███████╗██║  ██║███████╗   ██║   ██║██║ ╚═╝ ██║
╚══════╝╚═╝  ╚═╝╚══════╝   ╚═╝   ╚═╝╚═╝     ╚═╝
          ]],

          keys = {
            {
              icon = " ",
              key = "f",
              desc = "Find File",
              action = ":lua Snacks.dashboard.pick('files')",
            },
            {
              icon = " ",
              key = "n",
              desc = "New File",
              action = ":ene | startinsert",
            },
            {
              icon = " ",
              key = "p",
              desc = "Projects",
              action = ":lua Snacks.dashboard.pick('files')",
            },
            {
              icon = " ",
              key = "g",
              desc = "Find Text",
              action = ":lua Snacks.dashboard.pick('live_grep')",
            },
            {
              icon = " ",
              key = "r",
              desc = "Recent Files",
              action = ":lua Snacks.dashboard.pick('oldfiles')",
            },
            {
              icon = " ",
              key = "c",
              desc = "Config",
              action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
            },
            {
              icon = "󰒲 ",
              key = "l",
              desc = "Lazy",
              action = ":Lazy",
            },
            {
              icon = " ",
              key = "q",
              desc = "Quit",
              action = ":qa",
            },
          },
        },

        sections = {
          -- KIRI
          {
            section = "header",
            padding = 2,
            pane = 1,
          },

          {
            section = "keys",
            gap = 1,
            padding = 1,
            pane = 1,
          },

          -- KANAN

          {
            section = "terminal",
            cmd = "tty-clock -c",
            pane = 2,
            height = 11,
            width = 70,
            indent = 4,
          },

          {
            section = "terminal",
            cmd = "cava",
            pane = 2,
            height = 14,
            width = 70,
            bands = 31,
            indent = 4,
          },

          {
            section = "startup",
            pane = 1,
          },
        },
      }
    end,
  },
}
