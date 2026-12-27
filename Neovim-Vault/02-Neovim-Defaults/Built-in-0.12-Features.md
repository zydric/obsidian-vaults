---
title: Built-in Neovim 0.12 Features
tags: [neovim, defaults, lsp, builtins]
---

# Built-in Neovim 0.12 Features

Back to [[Neovim-Defaults-MOC]] · [[00-Home]]

You are running **Neovim v0.12.6**. Many plugins people used to install (Comment.nvim, vim-unimpaired, custom LSP keymap boilerplate) are now **built into default Neovim**.

## 1. Built-in Keymaps You Already Have (Zero Config)

### Commenting
- `gcc` — toggle comment on current line
- `gc{motion}` / `gc` (in Visual) — comment motion or selection (e.g., `gcip`, `gc3j`)

### Bracket Navigation (`]` = next, `[` = previous)
- `]d` / `[d` — next / previous diagnostic error
- `]q` / `[q` — next / previous quickfix entry
- `]b` / `[b` — next / previous buffer
- `]a` / `[a` — next / previous argument

### Default LSP Keymaps (Active Whenever an LSP Attaches)
| Key | Action |
| :--- | :--- |
| `K` | Hover documentation |
| `grn` | **R**ename symbol across project |
| `gra` | Code **a**ction (quick fixes, imports) |
| `grr` | Find all **r**eferences |
| `gri` | Go to **i**mplementation |
| `grt` | Go to **t**ype definition |
| `gO` | Document symbols outline |
| `Ctrl-s` (Insert) | Signature help |
| `<C-w>d` | Show diagnostic message in floating window |

*(Tip: `gd` for go-to-definition is still worth mapping to `vim.lsp.buf.definition`.)*

---

## 2. Built-in LSP Config (`vim.lsp.config` & `vim.lsp.enable`)
Neovim 0.11+ introduced native LSP configuration — you don't even need heavy setup wrappers:
```lua
vim.lsp.enable({ 'lua_ls', 'ts_ls', 'pyright' })
```
When paired with `nvim-lspconfig` (for default server configs) and `mason.nvim` (to install server binaries), LSP setup is only a few lines.

## 3. Built-in Tools Worth Knowing
- **File Explorer (`netrw`)**: `:Ex` (or `nvim .`) opens the built-in directory browser (`%` new file, `d` new dir, `R` rename, `D` delete, `-` up dir).
- **Terminal**: `:terminal` (or `:split | terminal`). Exit terminal insert mode with `Ctrl-\ Ctrl-n`.
- **Tree-sitter**: Built-in parser engine for accurate syntax highlighting and structural code awareness.
- **Health Check**: `:checkhealth` verifies clipboard, Node/Python/ripgrep/fd, and plugin health.
- **Clean Test Mode**: `nvim --clean` starts Neovim ignoring your entire config (great for debugging).

## 4. Directory Layout on Linux
| Path | Purpose |
| :--- | :--- |
| `~/.config/nvim/init.lua` | Your config entry point |
| `~/.local/share/nvim` | Installed plugins & Mason LSP binaries |
| `~/.local/state/nvim` | Logs, undo history, shada, swap files |
| `~/.cache/nvim` | Cached bytecode & metadata |
