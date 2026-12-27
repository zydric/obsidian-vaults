---
title: Keybinds MOC
tags: [hyprland, keybinds, moc]
aliases: [Keybinds, Shortcuts, Cheat Sheet]
source: ~/.config/hypr/hyprland.lua
---

# Keybinds Map of Content

Back to [[00-Home]] · Config source: [[Hyprland-Core]]

All keybindings use `mainMod = SUPER` (Windows key) and are verified conflict-free in `~/.config/hypr/hyprland.lua`.

## Sub-Pages
- [[Window-Management]] — Focus, instant resizing, repositioning, swapping, splits, maximize/fullscreen, float/center/pin
- [[Window-Mode-Submap]] — Dedicated `SUPER + W` modal editing for heavy layout adjustments
- [[Workspaces-and-Monitors]] — Workspaces `1–10`, `special:magic` scratchpad, dual-monitor navigation & layout toggle
- [[Groups-and-Tabs]] — Tabbed window containers (`SUPER + G`, `SUPER + [ / ]`)
- [[Apps-Media-and-System]] — Apps, Noctalia panels, [[Screenshot-Script]], [[Fix-Audio-Script]], color picker, media & brightness

> [!warning] Modifier Design Note
> `SUPER + SHIFT + L` is reserved for **Lock Screen** (`noctalia msg session lock`). That's why directional window movement uses `SUPER + ALT + h/j/k/l` and swapping uses `SUPER + SHIFT + ALT + h/j/k/l` (or `SUPER + SHIFT + Arrows`).
