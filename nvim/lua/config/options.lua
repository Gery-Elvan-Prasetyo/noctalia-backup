-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- built-in sql ftplugin maps (DrillIntoTable etc) cause E117 with LazyVim completion
vim.g.omni_sql_no_default_maps = 1
