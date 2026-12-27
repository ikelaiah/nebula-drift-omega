# 🦢 Nebula Drift: Omega — A Vim Colour Scheme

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

[Switch between palettes](#configuration)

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

Use modern Vim or Neovim with a GUI or a true-colour terminal. Terminal users
must enable `termguicolors`. The theme has no 256-colour fallback.
Tested locally with Vim 9.1 and Neovim 0.11.5.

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
use 'ikelaiah/nebula-drift-omega'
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

The presets match the foreground, background, selection, cursor and 16 ANSI slots
used by the theme. Install the preset that matches your editor background.

| Terminal | The Omega Void | The Stellar Dawn |
|---|---|---|
| Kitty | [Dark](terminal/kitty/omega-dark.conf) | [Light](terminal/kitty/omega-light.conf) |
| Alacritty | [Dark](terminal/alacritty/omega-dark.toml) | [Light](terminal/alacritty/omega-light.toml) |

For Kitty, save the file beside `kitty.conf` and add `include omega-dark.conf`.
For Alacritty 0.14+, save the file in `~/.config/alacritty/` and add it to the
`import` list in the existing `[general]` section of `alacritty.toml`.

```toml
[general]
import = ["~/.config/alacritty/omega-dark.toml"]
```

Use the corresponding `omega-light` filename for The Stellar Dawn. Reload your
terminal configuration after changing presets.

## Features

- Full syntax highlighting coverage for all standard Vim groups
- Highlights for GitGutter, Gitsigns, mini.diff and mini.statusline
- Diff colours
- Spell-check highlighting
- Diagnostic highlights (including undercurls)
- Plugin highlights for Fugitive, CoC, fzf, vim-indent-guides, and vim-illuminate
- Neovim terminal colour palette (`g:terminal_color_*`)

### Language Support

Dedicated, language-specific highlight groups for:

| Language | Language | Language |
|---|---|---|
| SQL | Python | JavaScript |
| TypeScript | PHP | HTML |
| CSS | SCSS / SASS | C |
| C++ | Java | Rust |
| Go | Bash / Shell | PowerShell |
| Pascal / Delphi | LISP | Scheme |
| Racket | JSON | YAML |
| Lua | INI / config | Markdown |
| Vim script |  |  |

All other languages fall back gracefully to the universal highlight groups.

Neovim uses Tree-sitter captures and LSP semantic token types when available.
Your parser or language server determines which identifiers it classifies.
The theme does not install either. Shared groups include `NebulaFunction`,
`NebulaParameter`, `NebulaVariable`, `NebulaType`, `NebulaMember`,
`NebulaOperator`, `NebulaConstant`, `NebulaString` and `NebulaDecorator`.

---

## Testing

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

## Inspiration

The palette was extracted from imagery of the **Omega Nebula (M17 / Swan Nebula)**, a stellar
region approximately **5,500 light-years** from Earth in the constellation **Sagittarius**.
Its teal shadow folds, amber gas pillars, jade wisps, and bright starlight edges make for a
striking yet readable dark theme.

---

## License

MIT — free as starlight, open as the cosmos.
