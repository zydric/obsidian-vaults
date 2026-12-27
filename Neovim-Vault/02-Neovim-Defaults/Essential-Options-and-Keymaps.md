---
title: Essential Options and Keymaps
tags: [neovim, init-lua, options, keymaps]
---

# Essential Options and Keymaps

Back to [[Neovim-Defaults-MOC]] · [[00-Home]]

Before installing plugins, a ~50-line `~/.config/nvim/init.lua` fixes every rough edge of vanilla Neovim and makes it immediately comfortable.

```lua
-- Leader key (Space) — must be set before plugins load
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- UI & Navigation
vim.opt.number = true           -- Show line numbers
vim.opt.relativenumber = true   -- Relative numbers for easy 5j / 12k jumps
vim.opt.signcolumn = 'yes'      -- Prevent layout shift from git/LSP signs
vim.opt.cursorline = true       -- Highlight current line
vim.opt.scrolloff = 8           -- Keep 8 lines visible above/below cursor
vim.opt.wrap = false            -- Don't wrap code lines

-- Editing & Search
vim.opt.clipboard = 'unnamedplus' -- Sync with system clipboard
vim.opt.undofile = true           -- Persistent undo across restarts!
vim.opt.ignorecase = true         -- Case-insensitive search...
vim.opt.smartcase = true          -- ...unless query has uppercase
vim.opt.splitright = true         -- Vertical splits open right
vim.opt.splitbelow = true         -- Horizontal splits open below
vim.opt.updatetime = 250          -- Faster CursorHold / git signs / autoread

-- Agent-friendly auto-reload
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'CursorHold' }, {
  command = 'checktime',
})

-- High-leverage Keymaps
local map = vim.keymap.set
map('i', 'jk', '<Esc>', { desc = 'Exit insert mode' })
map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
map('n', '<C-d>', '<C-d>zz', { desc = 'Half-page down centered' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Half-page up centered' })

-- Move between splits with Ctrl + h/j/k/l
map('n', '<C-h>', '<C-w>h', { desc = 'Focus left split' })
map('n', '<C-j>', '<C-w>j', { desc = 'Focus lower split' })
map('n', '<C-k>', '<C-w>k', { desc = 'Focus upper split' })
map('n', '<C-l>', '<C-w>l', { desc = 'Focus right split' })

-- Terminal escape made sane
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
```

> [!tip] Why This Matters
> Even with **zero plugins**, this gives you persistent undo, system clipboard sync, smart search, centered scrolling, `jk` escape, seamless split navigation, and automatic reloading when AI agents edit files.
