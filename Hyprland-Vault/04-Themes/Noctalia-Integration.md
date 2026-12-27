---
title: Noctalia Integration
tags: [hyprland, themes, noctalia, shell]
aliases: [noctalia.lua, Noctalia]
source: ~/.config/hypr/noctalia.lua
---

# Noctalia Shell & Theme Integration

Parent: [[Themes-MOC]] · Related: [[Hyprland-Core]], [[Window-and-Layer-Rules]], [[Apps-Media-and-System]], [[Groups-and-Tabs]]

## Shell Features Used
- **Autostart**: Launched on `hyprland.start` ([[Hyprland-Core]])
- **Launcher**: `SUPER + R` → `noctalia msg panel-toggle launcher`
- **Session Menu**: `SUPER + SHIFT + Q` → `noctalia msg panel-toggle session`
- **Screen Lock**: `SUPER + SHIFT + L` → `noctalia msg session lock`
- **Blur Layer Rule**: `^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$` ([[Window-and-Layer-Rules]])

## Theme Overrides (`require("noctalia").apply_theme()`)
- `general.col.active_border` → `rgb(cba6f7)` (Mauve)
- `general.col.inactive_border` → `rgb(1e1e2e)` (Base)
- `group.col.border_active` & `groupbar.col.active` → `rgb(fab387)` (Peach)
- `group.col.border_locked_active` & `groupbar.col.locked_active` → `rgb(f38ba8)` (Red)
