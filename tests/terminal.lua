-- Export the same 16 slots that Neovim gives new terminal buffers.
vim.opt.rtp:prepend('.')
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
  local names = {'black', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'white'}
  for i = 0, 15 do
    local hex = vim.g['terminal_color_' .. i]
    assert(hex:match('^#%x%x%x%x%x%x$'))
    table.insert(kitty, 'color' .. i .. ' ' .. hex)
    if i % 8 == 0 then
      table.insert(toml, '')
      table.insert(toml, i == 0 and '[colors.normal]' or '[colors.bright]')
    end
    table.insert(toml, names[i % 8 + 1] .. ' = "' .. hex .. '"')
  end
  check('terminal/kitty/omega-' .. style .. '.conf', kitty)
  check('terminal/alacritty/omega-' .. style .. '.toml', toml)
end
