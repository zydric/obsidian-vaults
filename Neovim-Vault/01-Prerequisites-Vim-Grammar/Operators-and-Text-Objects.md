---
title: Operators and Text Objects
tags: [vim, operators, text-objects, grammar]
---

# Operators and Text Objects

Back to [[Vim-Prerequisites-MOC]] · [[00-Home]]

> [!important] The Vim Language Formula
> **`[count] + Operator (verb) + Motion or Text Object (noun)`**
> Once you know 5 verbs and 6 nouns, you automatically know 30+ commands without memorizing them.

## Core Operators (Verbs)

| Operator | Action | Double-tap (whole line) | To end of line |
| :--- | :--- | :--- | :--- |
| `d` | **d**elete (cuts to register) | `dd` | `D` |
| `c` | **c**hange (delete + Insert mode) | `cc` | `C` |
| `y` | **y**ank (copy) | `yy` | `Y` (default in Neovim!) |
| `>` / `<` | indent / unindent | `>>` / `<<` | — |
| `=` | auto-indent | `==` | — |
| `gc` | toggle comment (built-in Neovim 0.10+) | `gcc` | — |

## Text Objects (Nouns) — The Real Superpower

Prefix with **`i`** (**i**nside, excludes delimiters) or **`a`** (**a**round, includes delimiters/space):

| Text Object | Targets | Practical Examples |
| :--- | :--- | :--- |
| `iw` / `aw` | word | `ciw` (change word anywhere inside it), `daw` (delete word + space) |
| `i"` / `a"` | double quotes (also `'`, `` ` ``) | `ci"` (replace string contents), `da'` (delete string + quotes) |
| `i(` / `a(` | parens (also `b`, `i[`, `i{`, `B`, `i<`) | `di(` (clear arguments), `va{` (select entire block) |
| `it` / `at` | HTML/JSX tag | `cit` (change inner text of `<div>...</div>`) |
| `ip` / `ap` | paragraph (contiguous lines) | `yip` (copy block), `dap` (delete paragraph), `gcip` (comment block) |

## Everyday Editing Essentials
- `x` — delete char under cursor
- `r{c}` — replace single char with `{c}`
- `J` — join line below onto current line
- `p` / `P` — paste after / before cursor
- `u` / `Ctrl-r` — undo / redo
- `.` — **repeat the last change** (the single highest-leverage key in Vim)
