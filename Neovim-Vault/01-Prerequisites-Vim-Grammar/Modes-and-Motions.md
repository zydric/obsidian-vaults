---
title: Modes and Motions
tags: [vim, modes, motions]
---

# Modes and Motions

Back to [[Vim-Prerequisites-MOC]] · [[00-Home]]

## The 4 Core Modes

| Mode | Enter With | Purpose |
| :--- | :--- | :--- |
| **Normal** | `Esc` (or `jk`) | Default home base. Navigate, delete, copy, run commands. Spend 80% of time here. |
| **Insert** | `i`, `a`, `I`, `A`, `o`, `O` | Type text. Return to Normal as soon as you finish a thought. |
| **Visual** | `v` (char), `V` (line), `Ctrl-v` (block) | Select text visually before applying an operator. |
| **Command** | `:`, `/`, `?` | Run Ex commands (`:w`, `:q`, `:help`) or search. |

### Entering Insert Mode (6 Ways You Actually Use)
- `i` / `a` — insert **before** / append **after** cursor
- `I` / `A` — insert at **start** / append at **end** of line
- `o` / `O` — open new line **below** / **above**

---

## High-Value Motions (Skip `hjkl` for Distance)

### Word & Line Movement
| Key | Motion | Mnemonic |
| :--- | :--- | :--- |
| `w` / `b` / `e` | Next word start / prev word start / word end | **w**ord, **b**ack, **e**nd |
| `W` / `B` / `E` | Same, but whitespace-separated (WORDs) | Big words (ignores punctuation) |
| `0` / `^` / `$` | Col 0 / first non-blank / end of line | `^` and `$` match regex |
| `f{c}` / `F{c}` | Jump **onto** next / prev char `{c}` on line | **f**ind |
| `t{c}` / `T{c}` | Jump **till** (before) next / prev char `{c}` | **t**ill |
| `;` / `,` | Repeat last `f`/`t` forward / backward | — |

### Vertical & File Movement
| Key | Motion |
| :--- | :--- |
| `gg` / `G` | Top of file / bottom of file (`42G` → line 42) |
| `{` / `}` | Previous / next blank line (paragraph jump) |
| `%` | Jump to matching bracket `() [] {}` |
| `Ctrl-d` / `Ctrl-u` | Half-page **d**own / **u**p (pair with `zz` to center) |
| `zz` / `zt` / `zb` | Center / top / bottom screen on cursor |
| `H` / `M` / `L` | Move cursor to **H**igh / **M**iddle / **L**ow of screen |
