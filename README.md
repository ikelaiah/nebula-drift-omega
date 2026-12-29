# 🦢 Nebula Drift: Omega — A Vim Colour Scheme

> [!IMPORTANT]
> **Development has moved to [Nebula Drift](https://github.com/ikelaiah/nebula-drift).**
> Omega and Rosette now ship together. Use the unified repository for [new releases](https://github.com/ikelaiah/nebula-drift/releases/latest), [issues](https://github.com/ikelaiah/nebula-drift/issues) and pull requests.
>
> Replace the individual plugin with `ikelaiah/nebula-drift`. Keep `colorscheme nebula-drift-omega` and your existing options. Omega terminal presets move from `terminal/` to `terminals/`.
> See the [migration guide](https://github.com/ikelaiah/nebula-drift/blob/main/MIGRATION.md).
>
> The instructions below cover the legacy plugin. To stay on v1, pin [v1.5.1](https://github.com/ikelaiah/nebula-drift-omega/releases/tag/v1.5.1).

[![Theme checks](https://github.com/ikelaiah/nebula-drift-omega/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/ikelaiah/nebula-drift-omega/actions/workflows/test.yml)
[![Latest release](https://img.shields.io/github/v/release/ikelaiah/nebula-drift-omega)](https://github.com/ikelaiah/nebula-drift-omega/releases/latest)
[![MIT license](https://img.shields.io/badge/license-MIT-397b68)](LICENSE)

> *"The Omega Nebula (M17), a swan-shaped stellar nursery in Sagittarius, about 5,500 light-years away."*

A Vim colour scheme drawn from the cosmic palette of the **Omega Nebula** (M17 / Swan Nebula).
Deep teal-black void, warm amber gas pillars, jade nebula wisps, cream starlight edges, and
blue-white stellar highlights — all at your fingertips.

---

## Screenshots

Both palettes show the same [Python sample](samples/python.py#L10-L32) in Neovim 0.11.5 with true colour enabled.

### The Omega Void (dark, default)

![Neovim showing StarSample with amber keywords and teal functions on a deep teal background](assets/omega-void.png)

### The Stellar Dawn (light)

![Neovim showing StarSample with brown keywords and deep teal functions on a warm cream background](assets/stellar-dawn.png)

[Switch between palettes](#configuration) · [High contrast](#high-contrast) · [Vim help](doc/nebula-drift-omega.txt)

### Plugin gallery

| nvim-tree and Lualine · Dark | Telescope and Lualine · Light |
|---|---|
| [![Python code beside the sample directory and a Lualine status line](assets/plugins-dark.png)](assets/plugins-dark.png) | [![Telescope file results with a C preview](assets/plugins-light.png)](assets/plugins-light.png) |

<details>
<summary>See C, Go, SQL and TypeScript in Neovim</summary>

| The Omega Void | The Stellar Dawn |
|---|---|
| ![C declarations and strings](assets/c.c.png) | ![Go struct and method](assets/go.go.png) |
| ![SQL schema and queries](assets/sample.sql.png) | ![TypeScript types and functions](assets/typescript.ts.png) |

</details>

---

## Dark palette

| Name             | Hex       | Used For                          |
|------------------|-----------|-----------------------------------|
| Omega Void       | `#0C1A1E` | Background                        |
| Warm Starlight   | `#EEDCB8` | Primary text                      |
| Blue-White Star  | `#A8C8E0` | Variables, identifiers            |
| Comment Smoke    | `#958875` | Comments                          |
| Corona Amber     | `#E8A838` | Keywords, statements              |
| Pillar Amber     | `#D48820` | Labels, secondary keywords        |
| Jade Gas         | `#5AAA88` | Strings                           |
| Deep Jade        | `#48977D` | Types, classes                    |
| Bright Teal Star | `#6AB8C8` | Functions, methods                |
| Nebula Ice       | `#4898A8` | Includes, links, directories      |
| Burnt Sienna     | `#CA7040` | Operators                         |
| Copper Flame     | `#D07848` | Special chars, macros, decorators |
| Olive Haze       | `#82934B` | Constants, numbers                |
| Bright Olive     | `#909858` | Booleans                          |
| Rose Ember       | `#D37161` | Errors                            |
| Warning Gold     | `#C89840` | Warnings                          |

---

## Requirements

Use Vim, GVim or Neovim with a GUI or a true-colour terminal. Terminal users
must enable `termguicolors`. The theme has no 256-colour fallback.
Tested with Vim 9.1, GVim 9.1 and Neovim 0.11.5.

## Installation

### [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'ikelaiah/nebula-drift-omega'
```

Then in your `.vimrc`:

```vim
set termguicolors
colorscheme nebula-drift-omega
```

### [Packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  'ikelaiah/nebula-drift-omega',
  config = function()
    vim.opt.termguicolors = true
    vim.cmd.colorscheme('nebula-drift-omega')
  end,
}
```

### [Lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  'ikelaiah/nebula-drift-omega',
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.termguicolors = true
    vim.cmd.colorscheme('nebula-drift-omega')
  end,
}
```

### Manual

For Neovim, use `~/.config/nvim/colors/` on Linux or macOS, or
`%LOCALAPPDATA%\nvim\colors\` on Windows. For Lualine, also copy
`lua/lualine/themes/nebula-drift-omega.lua` to the same relative path under
your Neovim configuration directory.


Copy `colors/nebula-drift-omega.vim` into your `~/.vim/colors/` directory (or
`~\vimfiles\colors\` on Windows) and add to your `.vimrc`:

```vim
set termguicolors
colorscheme nebula-drift-omega
```

---

## Configuration

**The Omega Void** is the default dark palette. To use **The Stellar Dawn**,
set the style before loading the scheme. Use `'dark'` to switch back.

```vim
let g:nebula_drift_omega_style = 'light'
colorscheme nebula-drift-omega
```

In Lua, set `vim.g.nebula_drift_omega_style = 'light'` before the colourscheme call.

### High contrast

Enable this option before loading either style. In Lua use
`vim.g.nebula_drift_omega_high_contrast = true`.

```vim
let g:nebula_drift_omega_high_contrast = 1
colorscheme nebula-drift-omega
```

The default is off. Tests check key syntax and diagnostic colours at 7:1
and line numbers at 4.5:1 against the opaque editor background. Transparency
and custom colours change the effective contrast.

### Custom colours

Register overrides before loading the theme. This example changes the shared
function colour whenever Omega loads, including after a palette switch.

```vim
augroup my_omega_colors
  autocmd!
  autocmd ColorScheme nebula-drift-omega execute 'highlight NebulaFunction guifg=' . (&background ==# 'dark' ? '#96dfef' : '#004e5e')
augroup END
colorscheme nebula-drift-omega
```

Run `:help nebula-drift-omega` for all options. For manual installations,
copy the help file into your configuration's `doc/` directory and run
`:helptags` with that directory as its argument.

### Transparent background

Set `let g:nebula_drift_omega_transparent = 1` or
`vim.g.nebula_drift_omega_transparent = true` before loading the scheme.
The editor and gutters inherit the terminal background. Popups, selections
and the cursor line retain their colours. Use a terminal background close to
your chosen palette for readable text. The default is opaque.

### Optional syntax matches

Version 1.0 leaves native syntax rules alone by default. For extra highlighting
of calls, simple assignments and punctuation in C, C++, Java, JavaScript and
TypeScript, enable these approximate matches before loading the scheme.

```vim
let g:nebula_drift_omega_heuristic_syntax = 1
colorscheme nebula-drift-omega
```

These patterns can override native matches. Set the option to `0` and reload
the scheme to remove them. Switching themes also removes the matches.

## Terminal palettes

The presets include the theme foreground, background, selection background, cursor and 16 ANSI slots. Install the preset that matches your editor background.

| Terminal | The Omega Void | The Stellar Dawn |
|---|---|---|
| Kitty | [Dark](terminal/kitty/omega-dark.conf) | [Light](terminal/kitty/omega-light.conf) |
| Alacritty | [Dark](terminal/alacritty/omega-dark.toml) | [Light](terminal/alacritty/omega-light.toml) |
| Git Bash (Mintty) | [Dark](terminal/mintty/omega-dark.minttyrc) | [Light](terminal/mintty/omega-light.minttyrc) |
| Windows Terminal | [Dark](terminal/windows-terminal/omega-dark.json) | [Light](terminal/windows-terminal/omega-light.json) |

For Kitty, save the file beside `kitty.conf` and add `include omega-dark.conf`.
For Alacritty 0.14+, save the file in `~/.config/alacritty/` and add it to the
`import` list in the existing `[general]` section of `alacritty.toml`.

```toml
[general]
import = ["~/.config/alacritty/omega-dark.toml"]
```

Use the corresponding `omega-light` filename for The Stellar Dawn. Reload your
terminal configuration after changing presets.

### Git Bash and Windows Terminal

**Mintty** — Download the chosen preset. In Git Bash, run
`mintty -c ~/Downloads/omega-dark.minttyrc` to try it in a new window.
To keep the palette, merge the colour entries into `~/.minttyrc`, preserving
your other settings. Use the light filename for The Stellar Dawn.

**Windows Terminal** — Open Settings → Open JSON file. Add the downloaded
JSON object to the top-level `schemes` array, keeping any existing schemes.
Select **Nebula Drift Omega Dark** or **Nebula Drift Omega Light** in your
profile's Appearance settings. If you run Git Bash inside Windows Terminal,
use this preset.

## Integrations

Both palettes cover the following integrations. Install only the plugins you use.

| Area | Support |
|---|---|
| Editors | Vim, GVim, Neovim |
| Plugin managers | vim-plug, lazy.nvim, Packer.nvim |
| Search and navigation | Telescope.nvim, which-key.nvim |
| File explorers | Neo-tree.nvim, nvim-tree.lua |
| Completion | nvim-cmp, blink.cmp, native completion menus |
| Status lines | Lualine.nvim, mini.statusline |
| Version control | Gitsigns.nvim, Vim-GitGutter, Vim-Signify, mini.diff, Fugitive |
| Language tooling | Tree-sitter, LSP semantic tokens, diagnostics, virtual text, CoC |
| Editor UI | Floating windows, diff highlighting, spelling, search, visual selections, tab lines and window separators |

The theme also includes highlights for fzf, vim-indent-guides and vim-illuminate.
Neovim uses the active palette for new terminal buffers.

### Lualine.nvim

Load Omega first. Add this theme to your existing Lualine options or use the
following configuration. Lualine reloads the colours when you switch palettes.

```lua
require('lualine').setup({
  options = { theme = 'nebula-drift-omega' },
})
```

### Language Support

Dedicated, language-specific highlight groups for:

| Language | Language | Language |
|---|---|---|
| SQL (DB2, MySQL, PostgreSQL) | Python | JavaScript |
| TypeScript | PHP | HTML / HTML5 |
| CSS | SCSS / SASS | C |
| C++ | Java | Rust |
| Go | Bash / Shell | PowerShell |
| Pascal / Delphi | LISP | Scheme |
| Racket | JSON | YAML |
| Lua | INI / config | Markdown |
| Vim script |  |  |

HTML5 uses HTML syntax groups. SQL dialect coverage depends on the syntax file you load. Other languages use the standard highlight groups.

Neovim uses Tree-sitter captures and LSP semantic token types when available.
Your parser or language server determines which identifiers it classifies.
The theme does not install either. Shared groups include `NebulaFunction`,
`NebulaParameter`, `NebulaVariable`, `NebulaType`, `NebulaMember`,
`NebulaOperator`, `NebulaConstant`, `NebulaString` and `NebulaDecorator`.

---

## Testing

Follow the [shared engineering standard](ENGINEERING.md). Run
`python3 tests/check.py` with Python 3.11+, Vim 9.1 and Neovim 0.11.5 for
the local baseline. Use `--nvim-only` to skip Vim on Windows or macOS.

Run these commands from the repository root with Python 3 and both editors installed.

```sh
python3 tests/contrast.py
vim -Nu NONE -n -i NONE -es -V1 -S tests/smoke.vim
nvim --headless -u NONE -n -i NONE -S tests/smoke.vim
```

The checks cover both palettes, the sample files, diagnostic underlines,
assignment matching and switching themes across buffers.

With Neovim 0.11.5 and its bundled parsers, run
`nvim --headless -u NONE -n -i NONE -l tests/tokens.lua` for native syntax,
C Tree-sitter captures and semantic tokens from a local test server.

### Plugin and screen checks

Use Neovim 0.11.5 with the following test dependencies. The theme itself has no
plugin dependencies. Run from the project root in a POSIX shell.

```sh
export OMEGA_MINI=/path/to/mini.nvim       # v0.16.0
export OMEGA_GITSIGNS=/path/to/gitsigns.nvim  # v1.0.2
nvim --headless -u NONE -i NONE -l tests/plugins.lua
nvim --headless -u NONE -i NONE -l tests/terminal.lua
nvim --headless -u NONE -i NONE -l tests/screenshots.lua
```

The plugin tests exercise Gitsigns, mini.diff and mini.statusline. The screen
checks compare Neovim's text grid, style map and resolved highlight colours
against [both reference screens](tests/screenshots). This avoids font and
antialiasing differences. For an intentional change, prefix the relevant
command with `UPDATE_SCREENSHOTS=1` or `UPDATE_TERMINAL=1` and review the diff.

To test the other integrations, run
`OMEGA_PLUGINS="$(mktemp -d)" sh tests/ecosystem.sh`. This downloads the
[locked plugin revisions](tests/ecosystem.lock) into a temporary directory,
loads them in Neovim and verifies highlight groups while switching palettes.
Terminal checks validate preset contents against the editor colours. They
do not launch the terminal emulators.

### Platform and language server tests

CI runs the Neovim smoke, help, terminal and completion tests on Windows,
macOS and Linux. The Linux job also exercises Vim, GVim, plugins, reference
screens and real language servers. The terminal configuration checks compare
the four preset formats, including all 16 ANSI slots. They do not assess how
a particular terminal or monitor renders those colours.

To reproduce the extra Linux tests, use Python 3.11+, Neovim 0.11.5, Node.js
with npm, a C compiler, clangd and rust-analyzer with a Rust toolchain.
The servers inspect small temporary files. No project build is required.

```sh
python3 tests/integration/terminals.py
npm ci --prefix tests/integration --ignore-scripts
sh tests/integration/parsers.sh
export PATH="$PWD/tests/integration/node_modules/.bin:$PATH"
nvim --headless -u NONE -i NONE -l tests/integration/servers.lua
```

The parser tests compile the locked Python and JavaScript grammars and use
Neovim's bundled Lua parser alongside the existing C tests. The live server
checks use clangd and rust-analyzer for function tokens and Pyright for an
intentional type error. The smaller LSP fixture covers additional token kinds.

## Publishing a release

Push a stable version tag after CI passes. The [release workflow](.github/workflows/test.yml)
packages the editor, help and Lualine theme in the plugin ZIP and all eight
terminal presets in a separate ZIP. It also publishes the standalone Vim file
and `SHA256SUMS`. Download all four assets and run `sha256sum --check SHA256SUMS`.

The workflow downloads the published files, compares them with the tag and
retests the extracted plugin. To repeat verification for a release using this
format, run **Verify Omega in Vim and Neovim** from Actions with that tag.

## Inspiration

The palette was extracted from imagery of the **Omega Nebula (M17 / Swan Nebula)**, a stellar
region approximately **5,500 light-years** from Earth in the constellation **Sagittarius**.
Its teal shadow folds, amber gas pillars, jade wisps, and bright starlight edges make for a
striking yet readable dark theme.

---

## License

MIT — free as starlight, open as the cosmos.
