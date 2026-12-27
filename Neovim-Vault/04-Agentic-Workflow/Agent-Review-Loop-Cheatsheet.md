---
title: Agent Review Loop Cheatsheet
tags: [neovim, agentic, cheatsheet, workflow]
---

# Agent Review Loop Cheatsheet (Matches Your Live `init.lua`)

Back to [[Agentic-Workflow-MOC]] · [[00-Home]]

## The 5-Step Daily Loop

1. **Locate & Scope in Neovim**
   - `<Space>sf` (find file) or `<Space>sg` (live grep)
   - Visually select the relevant block → **`<Space>ay`** to copy `path/to/file:12-45`
2. **Delegate to Agent (Right Pane)**
   - Paste the exact `file:range` reference and describe the desired change.
3. **Auto-Reload & Inspect Modified Files (Left Pane)**
   - Focus Neovim (buffer auto-reloads automatically via `autoread` + `checktime`, or force with `<Space>ar`).
   - Press **`<Space>ag`** to open Telescope `git_status` (every file the agent touched) — or **`<Space>hQ`** to load all repo hunks into Quickfix.
4. **Audit Hunk-by-Hunk**
   - `]c` / `[c` — hop between changes
   - `<Space>hp` — preview hunk diff in popup (`<Space>hi` for inline)
   - `<Space>hs` — keep (**s**tage) good hunks
   - `<Space>hr` — **r**evert bad hunks
   - Or make quick surgical fixes yourself (`ciw`, `ci"`, `gcc`, `saiw"`)
5. **Verify with LSP**
   - `]d` / `[d` — check for any type/lint errors introduced by the agent (float opens automatically!)
   - `<Space>f` — format buffer
   - Commit clean, reviewed hunks.
