---
title: Search, Marks, and Macros
tags: [vim, search, marks, macros, registers]
---

# Search, Marks, and Macros

Back to [[Vim-Prerequisites-MOC]] · [[00-Home]]

## Search & Navigation
| Key | Action |
| :--- | :--- |
| `/pattern` / `?pattern` | Search forward / backward |
| `n` / `N` | Next / previous search match |
| `*` / `#` | Search forward / backward for **word under cursor** |
| `:noh` (map to `Esc`) | Clear search highlight |
| `Ctrl-o` / `Ctrl-i` | Jump **o**lder / newer in jump list (works across files & LSP `gd`!) |
| `gi` | Jump back to last Insert position and enter Insert mode |

## Registers (Smart Copy/Paste)
Prefix any `y`, `d`, `c`, or `p` with `"{register}`:
- `"+y` / `"+p` — system clipboard (or set `vim.opt.clipboard = 'unnamedplus'`)
- `"0p` — paste last **yanked** text (even if you deleted something in between!)
- `"_d` — delete into the **black hole** register (doesn't overwrite your clipboard)

## Marks (Instant Bookmarks)
- `m{a-z}` — set local mark in current file (e.g., `ma`)
- `m{A-Z}` — set **global** mark across files (e.g., `mA`)
- `` `{a-z} `` — jump to exact line & column of mark (`'{a-z}` for line start)

## Macros (Record Once, Replay 100 Times)
1. Press `qq` to start recording into register `q`.
2. Perform your edit cleanly (start from a predictable anchor like `0` or `^`).
3. Press `q` to stop recording.
4. Replay with `@q`, repeat with `@@`, or run 10 times with `10@q`.
5. For visual selections: select lines with `V`, then `:normal @q`.
