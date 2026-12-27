---
title: Hyprland Core Config
tags: [hyprland, configs, lua, animations, input, layouts]
aliases: [hyprland.lua, Core Config]
source: ~/.config/hypr/hyprland.lua
---

# Hyprland Core (`hyprland.lua`)

Parent: [[Configs-MOC]] · Related: [[Window-and-Layer-Rules]], [[Workspaces-and-Monitors]], [[Catppuccin-Mocha]], [[Noctalia-Integration]]

## Autostart (`hl.on("hyprland.start")`)
1. [[Fix-Audio-Script]] (`/home/zdrco/.local/bin/fix-audio.sh`)
2. `noctalia` ([[Noctalia-Integration]])
3. `hypridle` ([[Hypridle]])
4. D-Bus & systemd environment import (`WAYLAND_DISPLAY`, `XDG_CURRENT_DESKTOP=Hyprland`)
5. `systemctl --user start hyprland-session.target`

## Environment & Misc
- Cursor: `XCURSOR_SIZE=24`, `HYPRCURSOR_SIZE=24`
- `misc.force_default_wallpaper = 0`, `disable_hyprland_logo = true`, `disable_splash_rendering = true`
- `misc.animate_manual_resizes = true` (smooth keyboard resizing in [[Window-Management]])
- `ecosystem.no_update_news = true`, `no_donation_nag = true`

## Layouts & Geometry
- **Active Layout**: `dwindle` (`preserve_split = true`)
- **Gaps & Borders**: `gaps_in = 4`, `gaps_out = 8`, `border_size = 2`, `rounding = 2`
- **Master config**: `new_status = "master"`
- **Scrolling config**: `fullscreen_on_one_column = true`

## Input & Gestures
- Keyboard: `us` layout
- `follow_mouse = 1`, `sensitivity = 0`
- Touchpad: `natural_scroll = true`, `drag_lock = true`, `disable_while_typing = true`
- Gesture: 3-finger horizontal swipe switches workspaces

## Animations
- Custom curves: `easeOutQuint`, `easeInOutCubic`, `linear`, `almostLinear`, `quick`, and spring `easy`
- Windows: `popin 90%` (`easeOutQuint` in, `quick` out)
- Workspaces: `slide` (`easeOutQuint`, speed `2.5`)
- Layers: `fade` (`easeOutQuint` in, `linear` out)
