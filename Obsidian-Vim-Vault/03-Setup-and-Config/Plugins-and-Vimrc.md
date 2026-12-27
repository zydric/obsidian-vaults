---
title: Plugins and Vimrc Configuration
tags: [obsidian, setup, plugins, vimrc]
aliases: [.obsidian.vimrc, Plugins]
---

# Lean Plugins & `.obsidian.vimrc`

Parent: [[Setup-MOC]] · Related: [[Vimium-Plus-Controls]], [[Obsidian-Leader-Shortcuts]]

## Enabled Community Plugins (Zero Bloat — Only 2)
1. **`obsidian-vimrc-support`** — Loads `.obsidian.vimrc` from the vault root and maps Vim keys to Obsidian commands via `exmap`.
2. **`vimium-plus`** (`v0.3.0`) — Adds Vimium-style `f` click hints, Reading View scrolling (`j/k/d/u`), tab switching (`J/K`), and `i` to enter the editor.

## Key `app.json` Settings
- `"vimMode": true` — Enables built-in Vim keybindings in the editor
- `"livePreview": true` + `"defaultViewMode": "source"` — Opens notes in rendered Live Preview so Vim motions work immediately without pressing `Ctrl + E`

## Full `.obsidian.vimrc`
```vim
set clipboard=unnamed
imap jk <Esc>

nmap j gj
nmap k gk
vmap j gj
vmap k gk

nmap <C-d> <C-d>zz
nmap <C-u> <C-u>zz

exmap prevTab obcommand workspace:previous-tab
exmap nextTab obcommand workspace:next-tab
exmap closeTab obcommand workspace:close
exmap quickSwitcher obcommand switcher:open
exmap graphView obcommand graph:open
exmap toggleLeftSidebar obcommand app:toggle-left-sidebar
exmap toggleRightSidebar obcommand app:toggle-right-sidebar
exmap toggleMode obcommand markdown:toggle-preview
exmap globalSearch obcommand global-search:open
exmap navBack obcommand app:go-back
exmap navForward obcommand app:go-forward
exmap foldToggle obcommand editor:toggle-fold

nmap H :prevTab<CR>
nmap L :nextTab<CR>
nmap <C-o> :navBack<CR>
nmap <C-i> :navForward<CR>
nmap za :foldToggle<CR>

nunmap <Space>
nmap <Space>f :quickSwitcher<CR>
nmap <Space>g :graphView<CR>
nmap <Space>e :toggleLeftSidebar<CR>
nmap <Space>r :toggleRightSidebar<CR>
nmap <Space>v :toggleMode<CR>
nmap <Space>s :globalSearch<CR>
nmap <Space>w :closeTab<CR>
```
