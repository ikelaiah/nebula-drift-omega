# Changelog

## Unreleased

- Added the shared engineering baseline, preview archives and verified tag releases.

## 1.5.0

- Run Neovim checks on Windows, macOS and Linux and compare all four terminal preset formats.
- Test real C++ and Rust semantic tokens from clangd and rust-analyzer and Python diagnostics from Pyright on Linux.
- Extend Tree-sitter coverage to Python, JavaScript and Lua alongside C.
- Document how to run the new checks. The extra dependencies are for testing only.

## 1.4.0

- Enable high contrast in either palette with `let g:nebula_drift_omega_high_contrast = 1`. Standard colours remain the default.
- Check key syntax and diagnostic colours at 7:1 against the opaque high-contrast editor background.
- Add `:help nebula-drift-omega`, colour override examples, repository badges and new nvim-tree, Lualine and Telescope screenshots.

## 1.3.1

- Restore previous Neovim terminal colours when leaving Omega, including unset slots. Preserve changes made by users while the theme is active.
- Improve native, nvim-cmp and blink.cmp menu text in both styles.
- Test repeated theme switches and verify auxiliary completion text meets 4.5:1 contrast on normal and selected rows.

## 1.3.0

- Add dark and light [Git Bash (Mintty) and Windows Terminal presets](https://github.com/ikelaiah/nebula-drift-omega/tree/v1.3.0/terminal) alongside Kitty and Alacritty.
- Add a Lualine theme that follows palette changes, plus highlights for Neo-tree, nvim-tree, which-key, nvim-cmp, blink.cmp and Signify.
- Extend floating window, native completion and PostgreSQL highlighting.
- Test GVim on a virtual display and check plugin colours against pinned versions. Windows presets are checked against the palette without running the Windows applications.

For Lualine, install the full plugin and set `options.theme` to `'nebula-drift-omega'` after loading the colourscheme.

## 1.2.0

- Add matching dark and light [Kitty and Alacritty presets](https://github.com/ikelaiah/nebula-drift-omega/tree/v1.2.0/terminal) with 16 ANSI slots, selection and cursor colours.
- Integrate Gitsigns, mini.diff and mini.statusline. Exercise real changes in an isolated Git index and check both palettes with pinned plugins.
- Compare Neovim screen grids, style maps and resolved colours in CI. Check terminal presets against the editor palette on every run.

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
