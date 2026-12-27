# Changelog

## 1.1.0

- Share highlight groups across languages, Tree-sitter captures and Neovim LSP semantic tokens.
- Set `let g:nebula_drift_omega_transparent = 1` before loading the theme to inherit the terminal background. Opaque backgrounds remain the default.
- Add C, Go, SQL and TypeScript screenshots and test representative language tokens with Neovim 0.11.5, its C parser and a local LSP fixture.

## 1.0.1

- Preserve optional syntax matches in splits and hidden buffers when switching palettes.
- Make selections easier to distinguish in both palettes and improve folded text, tab and inactive status line contrast.
- Exercise multi-window reloads and check secondary interface colours in CI.

## 1.0.0

The first stable release includes two palettes for Vim and Neovim. The Omega Void
remains the default. Set `g:nebula_drift_omega_style` to `'light'` before loading
the theme to try The Stellar Dawn.

### Upgrading

- Extra syntax matches are now opt-in. Set `let g:nebula_drift_omega_heuristic_syntax = 1`
  before loading the theme to retain them in supported languages.
- Use a GUI or a true-colour terminal with `set termguicolors`. There is no 256-colour fallback.

### Fixes and improvements

- Switching themes or disabling the extra matches and reloading clears their syntax rules.
- Assignment highlighting skips equality checks and arrow functions.
- Comments, types, operators, numbers, errors and line numbers have improved contrast in dark mode.
- Spelling and diagnostic underlines preserve the underlying syntax colour.
- Parameter highlights share one definition across languages.
- Automated checks exercise both editors, sample files, palette contrast and theme switching.
