-- Builder, not a table: lualine re-calls function themes on every setup(),
-- so a re-setup after a palette change picks up the fresh colors.
local function build()
  local ok, matugen = pcall(require, "matugen")
  local c
  if ok then
    c = matugen.colors()
  else
    c = {
      bg = "#141312",
      surface = "#191c1b",
      surface_alt = "#293230",
      fg = "#e0e3e1",
      fg_dim = "#bec9c6",
      muted = "#899390",
      primary = "#52dbcb",
      on_primary = "#003732",
      secondary = "#b1ccc7",
      on_secondary = "#1c3531",
      tertiary = "#adcae6",
      on_tertiary = "#153349",
      error = "#ffb4ab",
      on_error = "#690005",
      border = "#3f4947",
    }
  end

  local a = function(fg, bg, gui)
    return { fg = fg, bg = bg, gui = gui or "bold" }
  end
  local b = { fg = c.fg, bg = c.surface_alt }
  local mid = { fg = c.fg_dim, bg = c.surface }

  return {
    normal = { a = a(c.on_primary, c.primary), b = b, c = mid },
    insert = { a = a(c.on_secondary, c.secondary), b = b, c = mid },
    visual = { a = a(c.on_tertiary, c.tertiary), b = b, c = mid },
    replace = { a = a(c.on_error, c.error), b = b, c = mid },
    command = { a = a(c.bg, c.fg_dim), b = b, c = mid },
    terminal = { a = a(c.on_secondary, c.secondary), b = b, c = mid },
    inactive = {
      a = { fg = c.muted, bg = c.bg },
      b = { fg = c.muted, bg = c.bg },
      c = { fg = c.muted, bg = c.bg },
    },
  }
end

return build
