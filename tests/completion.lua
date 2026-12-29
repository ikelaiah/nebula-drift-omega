vim.opt.rtp:prepend('.')
local function luminance(group, channel)
  local hex = vim.api.nvim_get_hl(0, {name = group, link = false})[channel]
  assert(hex, group .. ' missing ' .. channel)
  local sum = 0.05
  for i, weight in ipairs({0.2126, 0.7152, 0.0722}) do
    local c = math.floor(hex / 256^(3-i)) % 256 / 255
    sum = sum + weight * (c <= 0.04045 and c/12.92 or ((c+0.055)/1.055)^2.4)
  end
  return sum
end

for _, style in ipairs({'dark', 'light'}) do
  vim.g.nebula_drift_omega_style = style
  vim.cmd.colorscheme('nebula-drift-omega')
  for _, name in ipairs({'PmenuKind', 'PmenuExtra', 'CmpItemMenu', 'CmpItemKind',
      'CmpItemAbbrDeprecated', 'BlinkCmpLabelDetail', 'BlinkCmpLabelDescription',
      'BlinkCmpKind', 'BlinkCmpSource', 'BlinkCmpKindClass', 'CmpItemKindMethod'}) do
    for _, bg in ipairs({'Pmenu', 'PmenuSel'}) do
      local a, b = luminance(name, 'fg'), luminance(bg, 'bg')
      assert(math.max(a,b)/math.min(a,b) >= 4.5, style .. ' ' .. name .. ' on ' .. bg)
    end
  end
end

-- Measure resolved highlights, including links, and ensure opt-out resets them.
for _, style in ipairs({'dark', 'light'}) do
  vim.g.nebula_drift_omega_style = style
  vim.cmd.colorscheme('nebula-drift-omega')
  local original = luminance('Normal', 'bg')
  vim.g.nebula_drift_omega_high_contrast = 1
  vim.cmd.colorscheme('nebula-drift-omega')
  local bg = luminance('Normal', 'bg')
  assert(bg ~= original)
  for _, group in ipairs({'Normal', 'Comment', 'Identifier', 'Function', 'Type',
      'String', 'Keyword', 'Operator', 'Number', 'Boolean', 'Special', 'Directory',
      'DiagnosticError', 'DiagnosticWarn', 'DiagnosticInfo', 'DiagnosticHint', 'LineNr'}) do
    local fg = luminance(group, 'fg')
    local ratio = math.max(fg,bg)/math.min(fg,bg)
    assert(ratio >= (group == 'LineNr' and 4.5 or 7), style .. ' ' .. group .. ' ' .. ratio)
  end
  vim.g.nebula_drift_omega_high_contrast = 0
  vim.cmd.colorscheme('nebula-drift-omega')
  assert(luminance('Normal', 'bg') == original)
end
