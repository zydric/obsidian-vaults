---
title: Neovim Knowledge Base
tags: [neovim, vim, ide, agentic, moc, home]
aliases: [Home, Neovim Hub, Nvim KB]
---

# Neovim Knowledge Base

> [!tip] Live Setup: Customized `kickstart.nvim` on Neovim 0.12.6
> Your config lives at `~/.config/nvim/init.lua` using Neovim's built-in **`vim.pack`** plugin manager. Press **`Space`** and look at `which-key` anytime you forget a mapping!

## Maps of Content

| Section | Hub Note | Focus |
| :--- | :--- | :--- |
| **01. Vim Prerequisites** | [[Vim-Prerequisites-MOC]] | [[Level-Up-Efficiency-Habits]], modes, motions, text objects, commands, macros |
| **02. Neovim Defaults** | [[Neovim-Defaults-MOC]] | Built-in Neovim 0.12 features (`vim.pack`, LSP, `gcc`, `]d`, `:checkhealth`) |
| **03. Minimal IDE Blueprint** | [[Minimal-IDE-MOC]] | [[Installed-Plugins-Deep-Dive]], your live `kickstart.nvim` stack, `oil.nvim`, and exact `<Space>` keymaps |
| **04. Agentic Workflow** | [[Agentic-Workflow-MOC]] | Auto-reloading agent edits, hunk-by-hunk diff review, `path:line` yanking |

---

## Everyday Quick Reference (Matches Your Live `init.lua`)

- **Exit Insert Mode**: `jk` (or `Esc`) · **Centered Scroll**: `Ctrl-d` / `Ctrl-u` → [[Modes-and-Motions]]
- **Level-Up Editing**: `f{c}` + `;`, `ciw`/`ci"`, `*` → `cgn` → `.`, `saiw"`/`sd"`/`sr"'`, `Ctrl-o`/`Ctrl-i` → [[Level-Up-Efficiency-Habits]]
- **Open Parent Dir (`oil.nvim`)**: `-` → [[Memorable-Keymap-System]]
- **Search (`Telescope`)**: `<Space>sf` (files), `<Space>sg` (grep), `<Space><Space>` (buffers), `<Space>/` (in current file) → [[Memorable-Keymap-System]]
- **LSP & Format**: `gd` (definition), `K` (hover), `grn` (rename), `gra` (code action), `grr` (refs), `gO` (symbols), `<Space>f` (format) → [[Memorable-Keymap-System]]
- **Diagnostics**: `]d` / `[d` (next/prev error + auto float), `<Space>q` (quickfix list) → [[Built-in-0.12-Features]]
- **Agent & Git Review Loop**: `<Space>ay` (copy `file:line`), `<Space>ag` (git modified files), `]c`/`[c` (next/prev hunk), `<Space>hp` (preview), `<Space>hs` (stage), `<Space>hr` (revert) → [[Agent-Review-Loop-Cheatsheet]]
