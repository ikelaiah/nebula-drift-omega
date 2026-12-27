-- Run against the exact plugin revisions in ecosystem.lock.
local root = assert(vim.env.OMEGA_PLUGINS)
vim.opt.rtp:prepend('.')
for _, line in ipairs(vim.fn.readfile('tests/ecosystem.lock')) do
  local name = assert(line:match('/([^ ]+) '))
  vim.opt.rtp:append(root .. '/' .. name)
end
vim.o.termguicolors = true
vim.cmd.colorscheme('nebula-drift-omega')
vim.cmd('runtime plugin/signify.vim')
vim.cmd('runtime plugin/gitgutter.vim')
assert(vim.g.loaded_signify == 1 and vim.g.loaded_gitgutter == 1)
require('lualine').setup({options = {theme = 'nebula-drift-omega', icons_enabled = false}})
require('telescope').setup({})
require('nvim-tree').setup({})
require('neo-tree').setup({})
require('which-key').setup({})
require('cmp').setup({})
require('blink.cmp').setup({fuzzy = {implementation = 'lua'}})

local function hl(name)
  return vim.api.nvim_get_hl(0, {name = name, link = false})
end

for _, style in ipairs({'dark', 'light', 'dark'}) do
  vim.g.nebula_drift_omega_style = style
  vim.cmd.colorscheme('nebula-drift-omega')
  assert(vim.wait(1000, function()
    return hl('lualine_a_normal').bg == hl('NebulaFunction').fg
  end), 'Lualine failed to follow the active palette')
  for group, target in pairs({
    NvimTreeFolderName = 'Directory', NeoTreeDirectoryName = 'Directory',
    NvimTreeGitDeletedIcon = 'Removed', NeoTreeGitAdded = 'Added',
    SignifySignAdd = 'Added', GitGutterAdd = 'Added', WhichKey = 'Keyword',
    CmpItemAbbrMatch = 'Keyword', BlinkCmpLabelMatch = 'Keyword',
    TelescopePromptBorder = 'Keyword', BlinkCmpMenuSelection = 'PmenuSel',
    CmpItemKindFunction = 'NebulaFunction', BlinkCmpKindMethod = 'NebulaFunction',
  }) do
    assert(hl(group).fg and hl(group).fg == hl(target).fg, style .. ': ' .. group)
  end
end
