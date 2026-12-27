---
title: Commands, Buffers, and Windows
tags: [vim, commands, buffers, windows, quickfix]
---

# Commands, Buffers, and Windows

Back to [[Vim-Prerequisites-MOC]] · [[00-Home]]

## Essential Ex Commands (`:`)

| Command | Meaning |
| :--- | :--- |
| `:w` / `:q` / `:wq` / `:q!` | Write / quit / save & quit / force quit |
| `:wa` / `:qa` / `:wqa` | Write / quit all open buffers |
| `:e path/to/file` | Edit (open) a file (`:e` alone reloads current file from disk) |
| `:checktime` | Reload any open buffer that changed externally (crucial for AI agents!) |
| `:s/old/new/g` | Replace all `old` → `new` on current line |
| `:%s/old/new/gc` | Replace across entire file with confirmation (`y`/`n`/`a`/`q`) |
| `:help {topic}` | Open built-in docs (e.g., `:h lsp`, `:h text-objects`, `:h 'autoread'`) |
| `:checkhealth` | Diagnose Neovim, LSP, treesitter, clipboard, and external tools |

---

## Buffers vs. Windows vs. Tabs

> [!note] Mental Model (Different from VS Code!)
> - **Buffer** = an open file loaded in memory.
> - **Window** = a viewport (split) displaying a buffer.
> - **Tab** = a workspace layout containing one or more windows (not a file!).

### Window (Split) Controls (`Ctrl-w`)
| Key | Action |
| :--- | :--- |
| `<C-w>v` / `<C-w>s` | Vertical split / horizontal split |
| `<C-w>h/j/k/l` | Move focus left / down / up / right (map to `<C-h/j/k/l>` in `init.lua`) |
| `<C-w>q` | Close current window |
| `<C-w>o` | Close all **o**ther windows (keep only current) |
| `<C-w>=` | Equalize split sizes |

### Buffers & Quickfix
| Command / Key | Action |
| :--- | :--- |
| `:ls` | List open buffers |
| `]b` / `[b` | Next / previous buffer (built-in Neovim 0.11+) |
| `Ctrl-^` (`Ctrl-6`) | Toggle between current and previous buffer |
| `:bd` | Close (delete) current buffer |
| `]q` / `[q` | Next / previous Quickfix item (built-in Neovim 0.11+) |
| `:copen` / `:cclose` | Open / close the Quickfix list |
