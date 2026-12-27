vim.opt.rtp:prepend('.')
vim.opt.rtp:prepend(assert(vim.env.OMEGA_MINI))
vim.opt.rtp:prepend(assert(vim.env.OMEGA_GITSIGNS))
vim.cmd.colorscheme('nebula-drift-omega')
require('gitsigns').setup({auto_attach=false})
require('mini.diff').setup({source = require('mini.diff').gen_source.none()})
require('mini.statusline').setup({use_icons=false})

local function hl(name)
  return vim.api.nvim_get_hl(0, {name=name, link=false})
end
local function verify()
  for suffix, base in pairs({Add='Added', Change='Changed', Delete='Removed'}) do
    for _, prefix in ipairs({'GitSigns', 'MiniDiffSign'}) do
      assert(hl(base).fg and hl(prefix .. suffix).fg == hl(base).fg, prefix .. suffix)
    end
  end
  assert(hl('MiniStatuslineModeNormal').bg == hl('NebulaFunction').fg)
  assert(MiniStatusline.active():find('MiniStatuslineModeNormal'))
end
verify()
vim.g.nebula_drift_omega_style = 'light'
vim.cmd.colorscheme('nebula-drift-omega')
verify()
vim.api.nvim_buf_set_lines(0, 0, -1, false, {'updated', 'extra'})
MiniDiff.set_ref_text(0, {'original'})
assert(vim.wait(2000, function()
  local data = MiniDiff.get_buf_data(0)
  return data and #data.hunks > 0
end), 'mini.diff did not produce a hunk')

-- Use an isolated index so the checkout and the user's Git settings are untouched.
local dir = vim.fn.tempname()
vim.fn.mkdir(dir, 'p')
local function git(...)
  local cmd = {'git', '-C', dir}
  local result = vim.system(vim.list_extend(cmd, {...})):wait()
  assert(result.code == 0, result.stderr)
end
git('init', '-q')
vim.fn.writefile({'original'}, dir .. '/example.txt')
git('add', 'example.txt')
vim.cmd('edit! ' .. vim.fn.fnameescape(dir .. '/example.txt'))
require('gitsigns').attach(vim.api.nvim_get_current_buf())
assert(vim.wait(4000, function() return vim.b.gitsigns_status_dict ~= nil end), 'Gitsigns attach failed')
vim.api.nvim_buf_set_lines(0, 0, -1, false, {'changed'})
assert(vim.wait(4000, function()
  local hunks = require('gitsigns').get_hunks()
  return hunks and #hunks > 0
end), 'Gitsigns did not detect the edit')
require('gitsigns').detach()
vim.fn.delete(dir, 'rf')
