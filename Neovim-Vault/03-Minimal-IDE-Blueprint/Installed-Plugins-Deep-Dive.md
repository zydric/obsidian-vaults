---
title: Installed Plugins Deep Dive
tags: [neovim, kickstart, plugins, reference]
---

# Installed Plugins Deep Dive (Know Every Piece of Your `init.lua`)

Back to [[Minimal-IDE-MOC]] · [[00-Home]]

This is a complete, section-by-section breakdown of **every single plugin** installed in your `~/.config/nvim/init.lua` — what it does, the exact keys/commands to use it, and how to tweak it.

---

## Plugin Manager: Built-in `vim.pack` (Section 3)
Kickstart uses Neovim 0.12's native **`vim.pack`** (no `lazy.nvim` required).
- **Update all plugins**: `:lua vim.pack.update()`
- **Check installed plugins offline**: `:lua vim.pack.update(nil, { offline = true })`
- **Build hooks**: `PackChanged` automatically runs `make` for `telescope-fzf-native.nvim` and `LuaSnip`, and `:TSUpdate` for `nvim-treesitter`.

---

## Section 4: Core UX & Editing Plugins

### 1. `guess-indent.nvim`
- **What it does**: Automatically detects whether a file uses tabs or spaces (and 2 vs 4 width) when you open it.
- **Usage**: Completely automatic. Zero keymaps to remember.

### 2. `gitsigns.nvim`
- **What it does**: Shows `+`, `~`, `_` in the left gutter for git changes and lets you review, stage, or revert individual hunks without leaving Neovim.
- **Keymaps**:
  - `]c` / `[c` — jump to next / previous git hunk
  - `<Space>hp` / `<Space>hi` — preview hunk in popup / inline
  - `<Space>hs` / `<Space>hr` — stage / reset (revert) hunk (works in Normal & Visual!)
  - `<Space>hS` / `<Space>hR` — stage / reset entire file
  - `<Space>hb` / `<Space>tb` — full line blame popup / toggle inline blame
  - `<Space>hd` / `<Space>hD` — diff against index / last commit
  - `<Space>hq` / `<Space>hQ` — send hunks in current file / **entire repo** to Quickfix
  - `<Space>tw` — toggle intra-line word diff
  - `ih` — text object for **i**nside **h**unk (e.g., `vih`, `yih`, `dih`)

### 3. `which-key.nvim`
- **What it does**: Pops up a live cheat sheet immediately (`delay = 0`) whenever you press `<Space>` or `gr` and pause.
- **Groups configured**: `<Space>s` Search, `<Space>h` Git Hunk, `<Space>a` Agent, `<Space>t` Toggle, `gr` LSP Actions.

### 4. `tokyonight.nvim`
- **What it does**: Your active colorscheme (`tokyonight-night`).
- **Tweak**: Try `:Telescope colorscheme` to preview styles (`tokyonight-storm`, `tokyonight-moon`, `tokyonight-day`), or edit `vim.cmd.colorscheme` in `init.lua`.

### 5. `todo-comments.nvim`
- **What it does**: Highlights special comment keywords (`TODO:`, `FIX:`, `HACK:`, `WARN:`, `NOTE:`, `PERF:`) so they stand out visually.

### 6. `mini.nvim` (4 Modules Enabled)
- **`mini.icons`**: Filetype & UI icons (with `have_nerd_font = true`).
- **`mini.ai`**: Supercharges Vim text objects (`a`/`i`). Works even if your cursor isn't inside the object yet (`ci"` jumps to the next string!), plus `aa`/`ii` for next text object.
- **`mini.surround`**: Fast bracket/quote manipulation:
  - `saiw"` — wrap inner word in `"` (`saiw)` for parens)
  - `sd"` — delete surrounding `"`
  - `sr"'` — replace surrounding `"` with `'`
- **`mini.statusline`**: Clean, minimal bottom status bar showing mode, git/LSP info, filename, and `LINE:COL`.

### 7. `oil.nvim` *(Added for You)*
- **What it does**: Lets you browse and edit directories **like a normal Vim buffer** instead of a cluttered sidebar tree.
- **How to use**:
  - Press **`-`** from any file to open its parent directory (press `-` again to go up).
  - `<CR>` — open file or folder.
  - **Rename**: edit a filename with normal Vim motions (`ciw`, `cw`), then `:w` to apply!
  - **Create**: add a new line (`o`) and type `newfile.ts` or `newdir/` (trailing slash = folder), then `:w`.
  - **Delete**: `dd` the line, then `:w` (Oil asks for confirmation before touching disk).
  - `g.` — toggle hidden dotfiles · `g?` — show all Oil keymaps.

---

## Section 5: Search & Navigation

### 8. `telescope.nvim` (+ `plenary.nvim`, `telescope-fzf-native.nvim`, `telescope-ui-select.nvim`)
- **What they do**:
  - `telescope.nvim`: Fuzzy finder for files, live grep, buffers, LSP, help, diagnostics, git status.
  - `plenary.nvim`: Shared Lua utility library required by Telescope.
  - `telescope-fzf-native.nvim`: C-compiled FZF sorter for instant fuzzy matching.
  - `telescope-ui-select.nvim`: Turns Neovim's built-in selection menus (like LSP code actions `gra`) into sleek Telescope dropdowns.
- **Keys *inside* any Telescope popup**:
  - `<C-n>` / `<C-p>` (or arrows) — next / previous result
  - `<CR>` — open in current window
  - `<C-v>` / `<C-x>` — open in vertical / horizontal split
  - **`<C-q>`** — send all matching results to the **Quickfix list** (then hop with `]q`/`[q`!)
  - `<C-/>` (Insert) or `?` (Normal) — show all Telescope controls

---

## Section 6: Language Intelligence (LSP)

### 9. `fidget.nvim`
- **What it does**: Displays quiet, non-intrusive LSP loading/indexing progress in the bottom-right corner.

### 10. The LSP Quartet: `nvim-lspconfig` + `mason.nvim` + `mason-lspconfig.nvim` + `mason-tool-installer.nvim`
How all 4 work together:
1. **`mason.nvim`**: Package manager that downloads LSP servers, formatters, and linters into `~/.local/share/nvim/mason/`. Open UI anytime with **`:Mason`** (`i` install, `X` uninstall, `U` update, `g?` help).
2. **`nvim-lspconfig`**: Provides battle-tested default configs for 200+ language servers (used by Neovim's native `vim.lsp.config` / `vim.lsp.enable`).
3. **`mason-lspconfig.nvim`**: Maps Mason package names (`lua-language-server`) to LSP config names (`lua_ls`).
4. **`mason-tool-installer.nvim`**: Automatically installs everything listed in your `servers` table in `init.lua` on startup.

- **Currently enabled by default**: `lua_ls` (Lua LSP) and `stylua` (Lua formatter).
- **How to add a language**: Open `<Space>sn` → `init.lua` → Section 6 `local servers = { ... }` → uncomment/add `ts_ls = {}`, `pyright = {}`, `gopls = {}`, `rust_analyzer = {}`, etc., and restart `nvim`.

---

## Section 7: Formatting

### 11. `conform.nvim`
- **What it does**: Runs external formatters (Prettier, Stylua, Ruff, rustfmt) or falls back to LSP formatting.
- **Usage**:
  - **`<Space>f`** — format current buffer (or visual selection).
  - **`:ConformInfo`** — check which formatter is active for the current filetype.
  - **Enable format-on-save**: Uncomment filetypes in `enabled_filetypes` and set formatters in `formatters_by_ft` in Section 7 of `init.lua`.

---

## Section 8: Autocompletion & Snippets

### 12. `blink.cmp` + `LuaSnip`
- **What they do**: Fast autocompletion from LSP, file paths, and snippets (`LuaSnip`).
- **Exact Insert-Mode Keys (`default` preset)**:
  - **`<C-y>`** — accept (**y**es) completion (auto-imports & expands snippets)
  - **`<C-n>` / `<C-p>`** — select next / previous item
  - **`<C-space>`** — open completion menu, or toggle docs popup
  - **`<C-e>`** — close/cancel menu
  - **`<C-k>`** — toggle function signature help
  - **`<Tab>` / `<S-Tab>`** — jump forward / backward through snippet placeholders

*(Tip: If you prefer pressing `Enter` or `Tab` to accept completions, change `preset = 'default'` to `'enter'` or `'super-tab'` in Section 8 of `init.lua`.)*

---

## Section 9: Syntax & Code Tree

### 13. `nvim-treesitter`
- **What it does**: Parses code into a real Abstract Syntax Tree (AST) for accurate syntax highlighting and smart indentation.
- **Auto-install**: Opening any new filetype automatically downloads its Tree-sitter parser and attaches it.
- **Useful commands**: `:TSUpdate` (update parsers), `:InspectTree` (view live AST).
