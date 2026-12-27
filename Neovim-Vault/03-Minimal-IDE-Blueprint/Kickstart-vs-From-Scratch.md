---
title: Kickstart vs From Scratch
tags: [neovim, kickstart, vim-pack, setup]
---

# Your Live `kickstart.nvim` Setup

Back to [[Minimal-IDE-MOC]] · [[00-Home]]

## What You Have Installed
Your config lives in **`~/.config/nvim/init.lua`** — a single, readable file built on **Neovim 0.12's native `vim.pack`** plugin manager (no `lazy.nvim` needed!).

### Included Plugins
- **Core UX**: `guess-indent.nvim`, `gitsigns.nvim`, `which-key.nvim`, `tokyonight.nvim`, `todo-comments.nvim`, `mini.nvim` (`mini.ai`, `mini.surround`, `mini.statusline`, `mini.icons`), **`oil.nvim`** (`-`)
- **Search**: `telescope.nvim` + `telescope-fzf-native.nvim` + `telescope-ui-select.nvim`
- **LSP & Completion**: `nvim-lspconfig` + `mason.nvim` + `mason-lspconfig.nvim` + `mason-tool-installer.nvim` + `fidget.nvim` + `blink.cmp` + `LuaSnip`
- **Formatting & Syntax**: `conform.nvim` + `nvim-treesitter` (auto-installs parsers on first open)

### Customizations Added for You
1. `vim.g.have_nerd_font = true` & `vim.o.relativenumber = true`
2. `jk` to exit Insert mode + centered `<C-d>`/`<C-u>` (matches your Obsidian Vim setup)
3. `oil.nvim` bound to `-` (with hidden files shown)
4. `gd` mapped to LSP definitions (alongside Kickstart's `grd`)
5. **Agentic Workflow**: `autoread = true` + `checktime` autocmd + `<Space>ay`, `<Space>ag`, `<Space>ar`

---

## Everyday Maintenance Commands

### Update Plugins (`vim.pack`)
```vim
:lua vim.pack.update()
```
Inspect installed plugins offline:
```vim
:lua vim.pack.update(nil, { offline = true })
```

### Add a Language Server (LSP)
1. Open **`~/.config/nvim/init.lua`** (`<Space>sn` → `init.lua`).
2. Find `local servers = { ... }` in **Section 6** and uncomment or add servers (e.g., `ts_ls = {}`, `pyright = {}`, `gopls = {}`, `rust_analyzer = {}`).
3. Restart `nvim` — Mason automatically installs and enables them!
*(Or run `:Mason` to browse and install LSPs/formatters interactively.)*

### Test Configs Safely with `NVIM_APPNAME`
```bash
NVIM_APPNAME=nvim-test nvim
```
