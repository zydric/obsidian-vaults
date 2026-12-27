---
title: Neovim as Agent Companion
tags: [neovim, agentic, ai, autoread, gitsigns, tmux]
---

# Neovim as an Agentic Coding Companion

Back to [[Agentic-Workflow-MOC]] · [[00-Home]]

You don't need bloated AI sidebar plugins inside Neovim to get a top-tier agentic workflow. Keep your CLI agent in a **tmux pane / Hyprland split** beside Neovim, and add these **4 lightweight capabilities** to `init.lua`.

---

## 1. Instant Auto-Reload When an Agent Edits Files
By default, Neovim doesn't immediately refresh buffers changed on disk by external agents. Fix it in 6 lines:
```lua
vim.opt.autoread = true
vim.opt.updatetime = 250

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'CursorHold', 'CursorHoldI' }, {
  command = "if mode() != 'c' | checktime | endif",
})
```
Now the moment an agent edits a file and you glance back at Neovim, the buffer updates cleanly (and `gitsigns` highlights every changed line).

---

## 2. Yank `path:line` or `path:start-end` for Agent Prompts
Instead of manually typing file paths and line numbers into your agent prompt, add `<Space>ay` to copy the exact relative path + line(s) to your system clipboard:
```lua
-- Normal mode: copy relative/path/to/file.ts:42
vim.keymap.set('n', '<leader>ay', function()
  local ref = vim.fn.expand('%:.') .. ':' .. vim.fn.line('.')
  vim.fn.setreg('+', ref)
  vim.notify('Copied: ' .. ref)
end, { desc = '[A]gent [Y]ank file:line' })

-- Visual mode: copy relative/path/to/file.ts:42-58
vim.keymap.set('v', '<leader>ay', function()
  local start_line = vim.fn.line('v')
  local end_line = vim.fn.line('.')
  if start_line > end_line then start_line, end_line = end_line, start_line end
  local ref = string.format('%s:%d-%d', vim.fn.expand('%:.'), start_line, end_line)
  vim.fn.setreg('+', ref)
  vim.notify('Copied: ' .. ref)
end, { desc = '[A]gent [Y]ank file:range' })
```
Usage: Visually select a buggy function → `<Space>ay` → paste `src/auth.ts:42-58` straight into your agent prompt.

---

## 3. Hunk-by-Hunk Diff Review (`gitsigns.nvim`)
Agents often make 3 good edits and 1 questionable one. Review them right inside your buffer:
- `<Space>ag` — list all git-modified files in Telescope
- `]c` / `[c` — jump to next / previous agent change
- `<Space>hp` — preview the exact diff in a popup (`<Space>hi` for inline)
- `<Space>hs` — stage a good hunk
- `<Space>hr` — revert a bad hunk immediately
- `<Space>hQ` — load all modified hunks across the whole repo into Quickfix

*(Optional upgrade: add `diffview.nvim` if you want a full multi-file PR-style diff viewer inside Neovim via `:DiffviewOpen`.)*

---

## 4. LSP Diagnostics as a Verification Gate
Even before running tests, your Neovim LSP immediately catches broken types, missing imports, or unused variables introduced by an agent:
- `]d` / `[d` — jump through errors (automatically opens the floating message!)
- `<C-w>d` — read the full error in a float
- `<Space>sd` — list all workspace diagnostics in Telescope

---

## Recommended Window Layout (Hyprland / tmux)
- **Left pane (65%)**: Neovim — reading, reviewing diffs, surgical edits, LSP checks.
- **Right pane (35%)**: AI Agent CLI (Claude Code / Codex / Antigravity) + quick shell commands.
- **Clipboard**: Shared via Wayland (`wl-clipboard` + `vim.opt.clipboard = 'unnamedplus'`).
