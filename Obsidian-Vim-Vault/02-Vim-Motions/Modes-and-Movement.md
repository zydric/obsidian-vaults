---
title: Modes and Movement
tags: [vim, motions, movement, modes]
aliases: [Modes, Movement]
---

# Modes & Movement

Parent: [[Vim-Motions-MOC]] · Next: [[Editing-and-Operators]]

## Core Modes
| Key | Enters | Purpose |
| :--- | :--- | :--- |
| `Esc` or `jk` | **Normal** | Navigate and manipulate text (your home base) |
| `i` / `a` | **Insert** | Insert before cursor / append after cursor |
| `I` / `A` | **Insert** | Insert at start of line / append at end of line |
| `o` / `O` | **Insert** | Open new line below / above |
| `v` / `V` / `Ctrl + v` | **Visual** | Character / Line / Block selection |

## Essential Movement
| Motion | Moves To |
| :--- | :--- |
| `h / j / k / l` | Left / down / up / right (`j/k` follow wrapped lines in [[Plugins-and-Vimrc]]) |
| `w` / `b` / `e` | Next word start / previous word start / word end |
| `0` / `^` / `$` | Start of line / first non-blank / end of line |
| `gg` / `G` | Top of note / bottom of note |
| `Ctrl + d` / `Ctrl + u` | Half-page down / up (auto-centered) |
| `f{char}` / `t{char}` | Jump **onto** / **before** `{char}` on current line (`;` next, `,` prev) |
| `{` / `}` | Previous / next paragraph |
