-- Capture Neovim's actual character grid, style map and RGB attributes.
-- Pin the runtime so syntax definitions are consistent across machines.
vim.opt.rtp:prepend(assert(vim.env.OMEGA_MINI))
local child = require('mini.test').new_child_neovim()
child.start({'-u', 'NONE', '-i', 'NONE'})
local function capture(style)
  child.g.nebula_drift_omega_style = style
  child.cmd('colorscheme nebula-drift-omega')
  child.cmd('normal! 10Gzt17G0')
  local shot = child.get_screenshot()
  local rows = {}
  for line in tostring(shot):gmatch('[^\n]+') do
    table.insert(rows, (line:gsub('%s+$', '')))
  end
  -- MiniTest maps distinct attributes to symbols. Include their actual colours
  -- so a palette-only change is caught even if the symbol layout is unchanged.
  local attrs = child.lua([[
    local groups = {Normal=true, CursorLine=true, LineNr=true, CursorLineNr=true}
    for row = vim.fn.line('w0'), vim.fn.line('w$') do
      for col = 1, #vim.fn.getline(row) do
        local name = vim.fn.synIDattr(vim.fn.synID(row, col, 1), 'name')
        if name ~= '' then groups[name] = true end
      end
    end
    local out = {}
    for name in pairs(groups) do
      local attr = vim.api.nvim_get_hl(0, {name=name, link=false})
      table.insert(out, name .. ' ' .. vim.inspect(attr, {newline=' ', indent=''}))
    end
    table.sort(out)
    return out
  ]])
  vim.list_extend(rows, attrs)
  local path = 'tests/screenshots/' .. style .. '.txt'
  if vim.env.UPDATE_SCREENSHOTS == '1' then
    assert(vim.fn.writefile(rows, path) == 0)
  end
  local expected = vim.fn.readfile(path)
  assert(vim.deep_equal(rows, expected), path .. ' changed\n' ..
    vim.diff(table.concat(expected, '\n'), table.concat(rows, '\n')))
end
local ok, message = pcall(function()
  child.cmd('set rtp^=. termguicolors number cursorline nowrap laststatus=0 cmdheight=0')
  child.cmd('set lines=23 columns=78 noshowmode noruler noshowcmd')
  child.cmd('syntax on')
  child.cmd('edit samples/python.py')
  capture('dark')
  capture('light')
end)
child.stop()
assert(ok, message)
