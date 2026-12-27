---
title: Window Mode Submap
tags: [hyprland, keybinds, submap, resize, floating]
aliases: [Window Mode, Resize Mode, Submap]
source: ~/.config/hypr/hyprland.lua
---

# Dedicated Window Mode (`SUPER + W`)

Parent: [[Keybinds-MOC]] · Related: [[Window-Management]], [[Catppuccin-Mocha]]

Press **`SUPER + W`** to enter the `window` submap. A Catppuccin Mauve Hyprland notification appears while active and automatically dismisses when you exit.

## Controls Inside Window Mode

| Keys | Action | Details |
| :--- | :--- | :--- |
| `h / j / k / l` (or Arrows) | **Resize** active window | `±30px`, repeating |
| `SHIFT + h / j / k / l` (or Arrows) | **Fine-move floating** window | `±40px` relative coordinates, repeating |
| `CTRL + h / j / k / l` | **Move tiled** window | Repositions across splits / monitors |
| `ALT + h / j / k / l` | **Swap** window in place | Preserves split geometry |
| `c` | Center floating window | Centers on active monitor |
| `v` | Toggle floating | Switch tiled ↔ floating |
| `t` | Toggle split orientation | Horizontal ↔ vertical (dwindle) |
| `x` | Swap split halves | Flips current split pair |
| `f` | Toggle maximize | Keeps status bar visible |
| `p` | Pin floating window | Visible on all workspaces |
| `Esc` / `Enter` / `q` / `SUPER + W` | **Exit Window Mode** | Returns to normal keymap & dismisses banner |
