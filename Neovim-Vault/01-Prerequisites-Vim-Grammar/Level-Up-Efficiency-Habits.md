---
title: Level-Up Vim Efficiency Habits
tags: [vim, motions, efficiency, habits, cheat-sheet]
---

# Level-Up Efficiency Habits (Beyond `hjkl`, `w`, `b`, `d`)

Back to [[Vim-Prerequisites-MOC]] · [[00-Home]]

> [!tip] How to Use This Page
> Don't try to learn all 10 at once. Pick **1 or 2 habits per week** and force yourself to use them whenever you catch yourself mashing `hjkl` or `w`/`b`.

## Stop Doing X → Do This Instead

| Slow Habit | Fast Replacement | Example / Why It Wins |
| :--- | :--- | :--- |
| Mashing `l` / `w` across a line | **`f{c}` / `t{c}`** + **`;`** / **`,`** | `f"` jumps straight to the next quote; `;` repeats forward |
| Mashing `j` / `k` down a file | **`{count}j` / `{count}k`** (relative numbers!) | See `12` in the gutter → type `12j` once |
| Backspace or `dw` + `i` | **`ciw` / `ci"` / `ci(` / `ct)`** | Works from *anywhere* inside the word/string/parens |
| Manually typing/deleting quotes or parens | **`mini.surround`** (`saiw"`, `sd"`, `sr"'`) | Installed in your Kickstart! Wrap, delete, or swap brackets/quotes in 3 keys |
| Find & replace one word manually | **`*` → `cgn` → `.`** | `*` searches word under cursor, `cgn` changes next match, `.` repeats (or `n` to skip) |
| Scrolling back after `gd` or `/` | **`Ctrl-o` / `Ctrl-i`** | Jump backward / forward across files like browser Back/Forward |
| Losing your yank after `dd` | **`"0p`** | Pastes your **last yanked text**, ignoring anything you deleted |
| Editing 5–10 aligned lines one by one | **`Ctrl-v` → `jjj` → `I` → type → `Esc`** | Visual-block insert prepends text to every selected line at once |
| Re-selecting text you just selected | **`gv`** | Instantly restores your last Visual selection |
| Scrolling to find a function in a big file | **`gO`** or **`<Space>/`** | Fuzzy-jump to any symbol (`gO`) or line (`<Space>/`) in the buffer |

---

## Top 5 Combos Worth Making Muscle Memory

### 1. The Surgical Rename (`*` + `cgn` + `.`)
1. Put cursor on a word and press `*` (highlights all occurrences).
2. Type `cgn` + new text + `jk` (replaces the next match).
3. Press `.` to replace the next match, or `n` to skip it.
*(For real symbol renames across files, use LSP **`grn`** instead!)*

### 2. Surround Anything (`mini.surround` — Installed in Kickstart)
- **`saiw"`** — **S**urround **A**dd **I**nner **W**ord with `"`
- **`saiw)`** — wrap word in `(...)` (no spaces)
- **`sd"`** — **S**urround **D**elete surrounding `"`
- **`sr"'`** — **S**urround **R**eplace `"` with `'`

### 3. Next-Object Editing (`mini.ai` — Installed in Kickstart)
You don't even have to move the cursor inside quotes or parens first:
- **`ci"`** — jumps to the next `"..."` on the line/nearby and edits inside it!
- **`da)`** — deletes around the enclosing/next `(...)`
- **`va{`** — visually selects the whole `{ ... }` block

### 4. Return to Exact Spot
- **`Ctrl-o`** — jump back to previous cursor location (even across files)
- **`gi`** — jump to where you last left Insert mode and resume typing
- **`%`** — bounce between matching `(` `)` / `{` `}` / `[` `]`

### 5. Clean Line Edits
- **`o` / `O`** — open line below / above and enter Insert mode
- **`A` / `I`** — jump to end / first char of line and enter Insert mode
- **`J`** — join the line below onto the current line
- **`>` / `<`** (in Visual) — indent/unindent selected lines (then `.` to indent more!)
