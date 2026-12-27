---
title: Text Objects and Search
tags: [vim, motions, text-objects, search]
aliases: [Text Objects, Vim Search]
---

# Text Objects & In-Note Search

Parent: [[Vim-Motions-MOC]] · Previous: [[Editing-and-Operators]]

## Text Objects (`i` = inside, `a` = around)
Combine any operator (`d`, `c`, `y`, `v`) with `i`/`a` + object:

| Combo | What It Targets |
| :--- | :--- |
| `ciw` / `daw` | Change inside word / delete around word (works from anywhere inside the word!) |
| `ci"` / `da"` | Change inside quotes / delete quotes and contents |
| `ci(` / `yi[` | Change inside `(...)` / yank inside `[...]` (awesome for Markdown `[[wikilinks]]`!) |
| `vip` / `dap` | Select / delete entire paragraph |

## In-Note Search
| Key | Action |
| :--- | :--- |
| `/pattern` | Search forward (`Enter` to jump) |
| `?pattern` | Search backward |
| `n` / `N` | Next / previous match |
| `*` | Search for word under cursor |
