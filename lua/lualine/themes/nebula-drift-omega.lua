-- Lualine reloads this file on ColorScheme. Read the active palette so user
-- overrides and the dark/light setting stay in sync without a second palette.
local function color(group, channel)
  local value = vim.fn.synIDattr(vim.fn.synIDtrans(vim.fn.hlID(group)), channel .. '#', 'gui')
  assert(value ~= '', 'Load colorscheme nebula-drift-omega before configuring Lualine')
  return value
end

local function section(group)
  return {fg = color(group, 'fg'), bg = color(group, 'bg')}
end

local theme = {}
for _, mode in ipairs({'normal', 'insert', 'visual', 'replace', 'command'}) do
  local a = section('MiniStatuslineMode' .. mode:gsub('^%l', string.upper))
  a.gui = 'bold'
  theme[mode] = {a = a, b = section('StatusLine'), c = section('StatusLineNC')}
end
theme.terminal = vim.deepcopy(theme.insert)
theme.inactive = {a = section('StatusLineNC'), b = section('StatusLineNC'), c = section('StatusLineNC')}
return theme
