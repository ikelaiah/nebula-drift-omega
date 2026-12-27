-- Use the syntax files and C parser bundled with the pinned Neovim release.
vim.opt.rtp:prepend('.')
vim.cmd('syntax on')
local function buffer(ft, lines)
  vim.cmd('enew!')
  vim.bo.filetype = ft
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
end

local function linked(group, expected)
  local id = vim.fn.synIDtrans(vim.fn.hlID(group))
  assert(id ~= 0 and id == vim.fn.hlID(expected), group .. ' expected ' .. expected)
end

local function token(line, word, expected)
  local col = assert(vim.fn.getline(line):find(word, 1, true))
  local group = vim.fn.synIDattr(vim.fn.synID(line, col, 1), 'name')
  linked(group, expected)
end

local function semantic(ft, lines, checks)
  buffer(ft, lines)
  local client = assert(vim.lsp.start({
    name = 'omega-' .. ft, cmd = {'python3', 'tests/token_server.py', ft},
    root_dir = vim.fn.getcwd(),
  }))
  for _, check in ipairs(checks) do
    local row, word, kind, expected = unpack(check)
    local col = assert(lines[row]:find(word, 1, true)) - 1
    assert(vim.wait(4000, function()
      for _, t in ipairs(vim.lsp.semantic_tokens.get_at_pos(0, row - 1, col) or {}) do
        if t.type == kind and t.start_col == col then return true end
      end
    end, 20), ft .. ' missing token for ' .. word)
    linked('@lsp.type.' .. kind, expected)
  end
  vim.lsp.stop_client(client)
end

for _, style in ipairs({'dark', 'light'}) do
  vim.g.nebula_drift_omega_style = style
  vim.cmd.colorscheme('nebula-drift-omega')
  buffer('python', {'@dataclass', 'def star(name: str):'})
  token(1, 'dataclass', 'NebulaDecorator')
  token(2, 'star', 'NebulaFunction')
  buffer('rust', {"fn test<'a>(x: &'a str) { println!(\"{}\", x); }"})
  token(1, "'a", 'rustLifetime')
  token(1, 'println', 'rustMacro')
  buffer('typescript', {'interface Star<T> { value: T }'})
  token(1, 'Star', 'typescriptInterfaceName')
  token(1, 'T', 'typescriptTypeParameter')
  buffer('cpp', {'int n = star.size();'})
  token(1, 'int', 'NebulaType')
  buffer('go', {'type Star struct { Name string }'})
  token(1, 'string', 'NebulaType')

  buffer('c', {'int square(int x) { return x * 2; }'})
  vim.treesitter.start(0, 'c')
  vim.treesitter.get_parser():parse()
  for _, check in ipairs({
    {0, 'type.builtin', 'NebulaType'}, {4, 'function', 'NebulaFunction'},
    {15, 'variable.parameter', 'NebulaParameter'}, {29, 'operator', 'NebulaOperator'},
    {31, 'number', 'NebulaConstant'},
  }) do
    local captures = vim.treesitter.get_captures_at_pos(0, 0, check[1])
    assert(vim.tbl_contains(vim.tbl_map(function(c) return c.capture end, captures), check[2]))
    local group = '@' .. check[2]
    linked(vim.fn.hlexists(group .. '.c') == 1 and group .. '.c' or group, check[3])
  end
  semantic('python', {'def star(name): pass'}, {{1, 'name', 'parameter', 'NebulaParameter'}})
  semantic('cpp', {'star.size();'}, {{1, 'size', 'method', 'NebulaFunction'}})
  semantic('go', {'type Star struct { Name string }', 'func (s Star) Label() string { return s.Name }'},
    {{1, 'Name', 'property', 'NebulaMember'}, {2, 'Label', 'method', 'NebulaFunction'}})
end
