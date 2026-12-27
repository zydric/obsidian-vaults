---
title: Window and Layer Rules
tags: [hyprland, configs, rules, blur, xwayland]
aliases: [Window Rules, Layer Rules]
source: ~/.config/hypr/hyprland.lua
---

# Window & Layer Rules

Parent: [[Configs-MOC]] · Related: [[Hyprland-Core]], [[Noctalia-Integration]]

## Window Rules
1. **`suppress-maximize-events`**: Ignores client maximize requests (`class = ".*"`).
2. **`fix-xwayland-drags`**: Sets `no_focus = true` on empty floating XWayland drag popups.
3. **`move-hyprland-run`**: Floats `hyprland-run` at `20 monitor_h-120`.
4. **`disable-blur`**: Forces `no_blur = true` and `opaque = true` (no transparency) for media/dev/browser windows:
   - `firefox`, `brave-origin`, `google-chrome`
   - `code`, `antigravity-ide`
   - `mpv`, `com.github.rafostar.Clapper`, `org.gnome.Snapshot`

## Layer Rules
- **`noctalia`**: Matches `^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$` with `no_anim = true`, `ignore_alpha = 0.5`, `blur = true`, `blur_popups = true`.
