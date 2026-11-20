local M = {}

-- Source of truth: Noctalia regenerates this on every wallpaper/theme
-- change. Caelestia's matugen output is the fallback (static).
local noctalia = vim.fn.expand("~/.config/noctalia/palettes/matugen.json")
local caelestia = vim.fn.expand("~/.local/state/caelestia/matugen/palettes.json")

local cache, cached_mtime

local function hex(v, fallback)
  if type(v) == "string" and #v >= 6 then
    if v:sub(1, 1) ~= "#" then
      v = "#" .. v
    end
    return v
  end
  return fallback or "#888888"
end

local function mtime(p)
  local s = vim.loop.fs_stat(p)
  return s and s.mtime.sec or 0
end

local function read_json(p)
  local ok, lines = pcall(vim.fn.readfile, p)
  if not ok or not lines or #lines == 0 then
    return nil
  end
  local okj, data = pcall(vim.json.decode, table.concat(lines, "\n"))
  if not okj then
    return nil
  end
  return data
end

-- Noctalia palette format: { dark = { mPrimary = ..., terminal = {...} }, light = {...} }
local function from_noctalia(mode)
  local m = read_json(noctalia)
  if not m then
    return nil
  end
  m = m[mode] or m.dark
  if not m then
    return nil
  end
  return {
    bg = hex(m.mSurface),
    surface = hex(m.mSurfaceVariant),
    surface_alt = hex(m.mSurfaceVariant),
    fg = hex(m.mOnSurface),
    fg_dim = hex(m.mOnSurfaceVariant),
    muted = hex(m.mOutline),
    primary = hex(m.mPrimary),
    on_primary = hex(m.mOnPrimary),
    secondary = hex(m.mSecondary),
    on_secondary = hex(m.mOnSecondary),
    tertiary = hex(m.mTertiary),
    on_tertiary = hex(m.mOnTertiary),
    error = hex(m.mError),
    on_error = hex(m.mOnError),
    border = hex(m.mOutline),
    accent = hex(m.mPrimary),
  }
end

-- Caelestia fallback: Material tonal palettes, map tones to roles.
local function from_caelestia(mode)
  local p = read_json(caelestia) or {}
  local function tone(pal, n)
    return hex(pal and pal[tostring(n)])
  end
  local dark = mode == "dark"
  local n, nv, pr, sc, te, er = p.neutral, p.neutral_variant, p.primary, p.secondary, p.tertiary, p.error
  local t = function(x, y)
    return dark and tone(x, y) or tone(x, 100 - y)
  end
  local c = {
    bg = tone(n, dark and 10 or 98),
    surface = tone(n, dark and 10 or 95),
    surface_alt = tone(nv, dark and 20 or 90),
    fg = tone(n, dark and 90 or 10),
    fg_dim = tone(nv, dark and 80 or 30),
    muted = tone(nv, dark and 60 or 50),
    primary = tone(pr, dark and 80 or 40),
    on_primary = tone(pr, dark and 20 or 100),
    secondary = tone(sc, dark and 80 or 40),
    on_secondary = tone(sc, dark and 20 or 100),
    tertiary = tone(te, dark and 80 or 40),
    on_tertiary = tone(te, dark and 20 or 100),
    error = tone(er, dark and 80 or 40),
    on_error = tone(er, dark and 20 or 100),
    border = tone(nv, dark and 30 or 80),
  }
  c.accent = c.primary
  return c
end

function M.load(force)
  local src, mt = noctalia, mtime(noctalia)
  if mt == 0 then
    src, mt = caelestia, mtime(caelestia)
  end
  if cache and not force and mt == cached_mtime then
    return cache
  end
  local mode = vim.o.background == "light" and "light" or "dark"
  cache = (src == noctalia and from_noctalia(mode)) or from_caelestia(mode)
  cached_mtime = mt
  return cache
end

function M.stale()
  return cache == nil or mtime(noctalia) ~= cached_mtime
end

function M.path()
  return mtime(noctalia) ~= 0 and noctalia or caelestia
end

M.colors = M.load

return M
