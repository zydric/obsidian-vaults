---
title: The Essential Plugin Stack
tags: [neovim, plugins, ide, minimal]
---

# The Essential Plugin Stack

Back to [[Minimal-IDE-MOC]] · [[00-Home]]

> [!important] The Rule of One
> One plugin per core IDE job. If Neovim 0.12 already does it (commenting, diagnostics, LSP keymaps, terminal), **don't install a plugin for it**.

## The Core 8 Plugins

| # | Job | Recommended Plugin | Why You Actually Need It |
| :--- | :--- | :--- | :--- |
| 1 | **Plugin Manager** | `lazy.nvim` (or built-in `vim.pack`) | Declarative plugin loading + lockfile (`lazy-lock.json`) |
| 2 | **Fuzzy Finder** | `telescope.nvim` (or `fzf-lua`) | Instant file search, ripgrep across repo, buffers, help, git status |
| 3 | **Syntax & Code Tree** | `nvim-treesitter` | Accurate highlighting, indentation, and AST-based text objects |
| 4 | **LSP + Installer** | `nvim-lspconfig` + `mason.nvim` | Go-to-def, rename, diagnostics, hover for TS/JS, Python, Go, Rust, Lua |
| 5 | **Autocompletion** | `blink.cmp` | Fast, zero-bloat completion menu for LSP, paths, snippets, and buffers |
| 6 | **Auto-Formatting** | `conform.nvim` | Format-on-save using Prettier, Ruff, Stylua, gofmt, etc. |
| 7 | **Git in Editor** | `gitsigns.nvim` | Gutter diff markers, jump between hunks (`]c`/`[c`), preview/stage/revert hunks |
| 8 | **File Explorer** | `oil.nvim` | Edit directories like a normal Vim buffer (`-` to open parent dir, rename/delete with Vim motions!) |

### 2 Optional Quality-of-Life Additions
- **`which-key.nvim`**: Press `<Space>` and pause to see your keymap popup — eliminates memorization friction while learning.
- **One Colorscheme** (e.g., `tokyonight.nvim` or `catppuccin/nvim`): Clear contrast for diffs and diagnostics.

## What to Skip (Until You Miss It)
- **File tree sidebars** (`neo-tree`, `nvim-tree`): Fuzzy finder (`<Space>ff`) + `oil.nvim` (`-`) is faster and keeps the screen clean.
- **Tabline / bufferline plugins**: Buffers aren't tabs — `<Space>fb` or `Ctrl-^` is faster than hunting tiny tab titles.
- **Heavy dashboards / animations / statusline bloat**: Keep startup instant and visual noise low.
- **Comment.nvim**: Already built into Neovim (`gcc`, `gc`).

## System CLI Prerequisites (Arch Linux)
Make sure these fast CLI tools are installed for Telescope, Treesitter, and Mason:
```bash
sudo pacman -S ripgrep fd git gcc unzip
```
