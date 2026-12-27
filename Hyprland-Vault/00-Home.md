---
title: Hyprland Setup Home
tags: [hyprland, moc, home, dashboard]
aliases: [Home, Dashboard, Hyprland Hub]
---

# Hyprland Command Center

> [!tip] Quick Navigation
> Press `Ctrl + O` (**Quick Switcher**) to jump to any note, `Ctrl + G` to open **Graph View**, or `Ctrl + Shift + F` to search across your entire Hyprland setup.

## Maps of Content (Hubs)

| Section      | Hub Note         | What's Inside                                                                                       |
| :----------- | :--------------- | :-------------------------------------------------------------------------------------------------- |
| **Keybinds** | [[Keybinds-MOC]] | Vim focus, instant resizing, repositioning, swapping, `SUPER + W` Window Mode, tabs, monitors, apps |
| **Configs**  | [[Configs-MOC]]  | `hyprland.lua`, `hypridle.conf`, `hyprlock.conf`, `hyprpaper.conf`, window & layer rules            |
| **Scripts**  | [[Scripts-MOC]]  | Custom Bash automation (`screenshot.sh`, `fix-audio.sh`)                                            |
| **Themes**   | [[Themes-MOC]]   | Catppuccin Mocha palette, Noctalia theme integration, blur, opacity, shadows                        |

---

## Most Used Daily Shortcuts

> [!info] Core Keyboard-Centered Workflow
> - **Focus**: `SUPER + h/j/k/l` → [[Window-Management]]
> - **Resize**: `SUPER + CTRL + h/j/k/l` or `SUPER + -/=` → [[Window-Management]]
> - **Move / Reposition**: `SUPER + ALT + h/j/k/l` → [[Window-Management]]
> - **Swap in Place**: `SUPER + SHIFT + ALT + h/j/k/l` or `SUPER + SHIFT + Arrows` → [[Window-Management]]
> - **Window Mode (Submap)**: `SUPER + W` (then bare `h/j/k/l`, `Esc` to exit) → [[Window-Mode-Submap]]
> - **Maximize / Fullscreen**: `SUPER + F` / `SUPER + SHIFT + F` → [[Window-Management]]
> - **Tabs (Groups)**: `SUPER + G`, `SUPER + [ / ]` → [[Groups-and-Tabs]]
> - **Launcher / Terminal / Close**: `SUPER + R` / `SUPER + Q` / `SUPER + C` → [[Apps-Media-and-System]]

---

## System Snapshot
- **Compositor**: Hyprland `0.57.2` (Lua API — `~/.config/hypr/hyprland.lua`)
- **Layout**: `dwindle` (`preserve_split = true`, `animate_manual_resizes = true`) → [[Hyprland-Core]]
- **Monitors**:
  - `HDMI-A-1` (1920×1080 @ 100Hz, scale `1.0`) → Workspaces `1–5` (default `1`)
  - `eDP-1` (1920×1080 @ 60Hz, scale `1.25`) → Workspaces `6–10` (default `6`)
  - Toggle beside/below layout with `SUPER + SHIFT + D` → [[Workspaces-and-Monitors]]
- **Shell & Theme**: [[Noctalia-Integration]] + [[Catppuccin-Mocha]]
- **Core Apps**: `kitty` (terminal), `dolphin` (files), `noctalia` (bar/launcher/session/lock)
