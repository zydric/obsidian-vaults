---
title: Editing and Operators
tags: [vim, motions, editing, operators]
aliases: [Operators, Vim Grammar]
---

# Editing & Vim Grammar (`Operator + Motion`)

Parent: [[Vim-Motions-MOC]] · Previous: [[Modes-and-Movement]] · Next: [[Text-Objects-and-Search]]

Vim commands follow a composable grammar: **`[count] + operator + motion`**.

| Operator | Meaning | Common Combos |
| :--- | :--- | :--- |
| `d` | **Delete** (cut) | `dd` (line), `dw` (word), `d$` or `D` (to end of line) |
| `c` | **Change** (delete + Insert) | `cc` (line), `cw` (word), `c$` or `C` (to end of line) |
| `y` | **Yank** (copy to system clipboard) | `yy` (line), `yw` (word), `y$` (to end of line) |
| `p` / `P` | **Paste** | Paste after / before cursor |
| `x` / `r{char}` | Single char | Delete char / replace single char without Insert mode |
| `u` / `Ctrl + r` | Undo / Redo | Step backward / forward in edit history |
| `.` | **Dot repeat** | Repeat the last change (one of Vim's biggest superpowers!) |
