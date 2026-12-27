---
title: Memorable Keymap System
tags: [neovim, keymaps, leader, mnemonics, kickstart]
---

# Memorable Keymap System (Your Live `init.lua`)

Back to [[Minimal-IDE-MOC]] · [[00-Home]]

> [!tip] Never Guess — Press `<Space>`
> `which-key.nvim` is configured with `delay = 0`, so pressing `<Space>` immediately pops up your groups (`[S]earch`, `Git [H]unk`, `[A]gent`, `[T]oggle`).

## 1. `<Space>s` — **S**earch (Telescope)
| Key | Action | Mnemonic |
| :--- | :--- | :--- |
| `<Space>sf` | Search **f**iles in repo | **s**earch **f**iles |
| `<Space>sg` | Search by live **g**rep across repo | **s**earch **g**rep |
| `<Space>sw` | Search current **w**ord under cursor | **s**earch **w**ord |
| `<Space>sd` | Search **d**iagnostics | **s**earch **d**iagnostics |
| `<Space>sr` | **R**esume last Telescope search | **s**earch **r**esume |
| `<Space>s.` | Search recent files | `.` = repeat/recent |
| `<Space>sh` | Search Neovim **h**elp docs | **s**earch **h**elp |
| `<Space>sk` | Search all **k**eymaps | **s**earch **k**eymaps |
| `<Space>sn` | Search your **N**eovim config files | **s**earch **n**vim |
| `<Space><Space>` | Switch open **buffers** | Double-tap Space |
| `<Space>/` | Fuzzy search inside **current buffer** | `/` = search |

## 2. `<Space>h` — Git **H**unks (`gitsigns.nvim`)
| Key | Action | Mnemonic |
| :--- | :--- | :--- |
| `]c` / `[c` | Jump to next / prev git **c**hange | Standard bracket nav |
| `<Space>hp` | **P**review hunk diff in popup | **h**unk **p**review |
| `<Space>hi` | Preview hunk **i**nline | **h**unk **i**nline |
| `<Space>hs` | **S**tage hunk (Normal or Visual) | **h**unk **s**tage |
| `<Space>hr` | **R**eset / revert hunk (Normal or Visual) | **h**unk **r**eset |
| `<Space>hS` / `<Space>hR` | Stage / Reset entire buffer | Shift = whole file |
| `<Space>hb` | Full git **b**lame for current line | **h**unk **b**lame |
| `<Space>hd` | **D**iff buffer against git index | **h**unk **d**iff |
| `<Space>hQ` | Send **all** repo hunks to Quickfix list | Big Q = whole repo |
| `ih` | Text object: **i**nside **h**unk (e.g. `vih`, `yih`) | Works like `iw`/`ip` |

## 3. `<Space>a` — **A**gentic Workflow
| Key | Action | Mnemonic |
| :--- | :--- | :--- |
| `<Space>ay` | **Y**ank `relative/path:line` (Visual: `:start-end`) | **a**gent **y**ank |
| `<Space>ag` | Open **g**it-modified files in Telescope | **a**gent **g**it |
| `<Space>ar` | Force **r**eload changed buffers (`:checktime`) | **a**gent **r**eload |

## 4. `gr*` & `gd` — LSP Actions & Code
| Key | Action |
| :--- | :--- |
| `gd` (or `grd`) | **G**o to **d**efinition (`Ctrl-o` to jump back!) |
| `K` | Hover documentation |
| `grn` | **R**ename symbol across project |
| `gra` | Code **a**ction (quick fixes, auto-imports) |
| `grr` | Find all **r**eferences (in Telescope) |
| `gri` | Go to **i**mplementation |
| `grt` | Go to **t**ype definition |
| `gO` / `gW` | Fuzzy-search document / workspace symbols |
| `<Space>f` | **F**ormat buffer (`conform.nvim`) |
| `]d` / `[d` | Next / prev diagnostic (auto-opens float!) |
| `<Space>q` | Open diagnostic **q**uickfix/location list |

## 5. Everyday Navigation & Editing
| Key | Action |
| :--- | :--- |
| `-` | Open parent directory (`oil.nvim` — edit files like text, `:w` to apply!) |
| `jk` | Exit Insert mode |
| `<Esc>` | Clear search highlights (`<Esc><Esc>` exits `:terminal` mode) |
| `<C-h/j/k/l>` | Move between window splits |
| `<C-d>` / `<C-u>` | Half-page scroll (auto-centered) |
| `gcc` / `gc` | Toggle comment (built-in) |
| `saiw"` / `sd"` / `sr"'` | Add / delete / replace surrounds (`mini.surround`) |
| `<Space>tb` / `<Space>th` | **T**oggle git **b**lame / LSP inlay **h**ints |
