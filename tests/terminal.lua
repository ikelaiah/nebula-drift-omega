-- Export the same 16 slots that Neovim gives new terminal buffers.
vim.opt.rtp:prepend('.')
vim.g.terminal_color_1 = "#123456"
vim.g.terminal_color_3 = nil
local function check(path, lines)
  if vim.env.UPDATE_TERMINAL == '1' then
    assert(vim.fn.writefile(lines, path) == 0)
  end
  assert(vim.deep_equal(lines, vim.fn.readfile(path)), 'Outdated palette: ' .. path)
end

for _, style in ipairs({'dark', 'light'}) do
  vim.g.nebula_drift_omega_style = style
  vim.cmd.colorscheme('nebula-drift-omega')
  local function color(group, attr)
    return ('#%06x'):format(vim.api.nvim_get_hl(0, {name=group, link=false})[attr])
  end
  local fg, bg = color('Normal', 'fg'), color('Normal', 'bg')
  local sel, text = color('Visual', 'bg'), color('Visual', 'fg')
  local kitty = {
    'foreground ' .. fg, 'background ' .. bg, 'cursor ' .. fg,
    'cursor_text_color ' .. bg, 'selection_background ' .. sel,
    'selection_foreground ' .. text, '',
  }
  local toml = {
    '[colors.primary]', 'foreground = "' .. fg .. '"', 'background = "' .. bg .. '"',
    '', '[colors.cursor]', 'text = "' .. bg .. '"', 'cursor = "' .. fg .. '"',
    '', '[colors.selection]', 'text = "' .. text .. '"', 'background = "' .. sel .. '"',
  }
  local function rgb(hex)
    local r, g, b = hex:match('^#(%x%x)(%x%x)(%x%x)$')
    return ('%d,%d,%d'):format(tonumber(r,16), tonumber(g,16), tonumber(b,16))
  end
  local mintty = {
    'ForegroundColour=' .. rgb(fg), 'BackgroundColour=' .. rgb(bg),
    'CursorColour=' .. rgb(fg), 'HighlightBackgroundColour=' .. rgb(sel),
    'HighlightForegroundColour=' .. rgb(text),
  }
  local windows = {
    '{', '  "name": "Nebula Drift Omega ' .. (style == 'dark' and 'Dark' or 'Light') .. '",',
    '  "background": "' .. bg .. '",', '  "foreground": "' .. fg .. '",',
    '  "cursorColor": "' .. fg .. '",', '  "selectionBackground": "' .. sel .. '",',
  }
  local names = {'black', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'white'}
  for i = 0, 15 do
    local hex = vim.g['terminal_color_' .. i]
    assert(hex:match('^#%x%x%x%x%x%x$'))
    local name = names[i % 8 + 1]
    local title = name:gsub('^%l', string.upper)
    table.insert(mintty, (i < 8 and '' or 'Bold') .. title .. '=' .. rgb(hex))
    local key = i < 8 and name or 'bright' .. title
    table.insert(windows, ('  "%s": "%s"%s'):format(key, hex, i < 15 and ',' or ''))
    table.insert(kitty, 'color' .. i .. ' ' .. hex)
    if i % 8 == 0 then
      table.insert(toml, '')
      table.insert(toml, i == 0 and '[colors.normal]' or '[colors.bright]')
    end
    table.insert(toml, names[i % 8 + 1] .. ' = "' .. hex .. '"')
  end
  table.insert(windows, '}')
  assert(vim.json.decode(table.concat(windows, '\n')).brightWhite == vim.g.terminal_color_15)
  check('terminal/mintty/omega-' .. style .. '.minttyrc', mintty)
  check('terminal/windows-terminal/omega-' .. style .. '.json', windows)
  check('terminal/kitty/omega-' .. style .. '.conf', kitty)
  check('terminal/alacritty/omega-' .. style .. '.toml', toml)
end

-- A reload must not replace the original snapshot with Omega's own palette.
vim.g.terminal_color_5 = '#112233'
vim.cmd.colorscheme('default')
assert(vim.g.terminal_color_1 == '#123456')
assert(vim.g.terminal_color_3 == nil)
assert(vim.g.terminal_color_5 == '#112233')
vim.cmd.colorscheme('nebula-drift-omega')
vim.cmd.colorscheme('default')
assert(vim.g.terminal_color_1 == '#123456')
assert(vim.g.terminal_color_3 == nil)
