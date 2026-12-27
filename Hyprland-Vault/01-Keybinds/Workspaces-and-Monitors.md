---
title: Workspaces and Monitors
tags: [hyprland, keybinds, workspaces, monitors]
aliases: [Workspaces, Monitors, Scratchpad]
source: ~/.config/hypr/hyprland.lua
---

# Workspaces & Dual-Monitor Setup

Parent: [[Keybinds-MOC]] · Related: [[Hyprland-Core]], [[Hyprpaper]]

## Monitor Assignments
| Monitor | Resolution & Refresh | Scale | Position | Assigned Workspaces | Wallpaper |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `HDMI-A-1` | `1920×1080 @ 100Hz` | `1.00` | `0x0` | `1–5` (default `1`) | `storm.jpg` ([[Hyprpaper]]) |
| `eDP-1` | `1920×1080 @ 60Hz` | `1.25` | `-1536x216` (left) or `192x1080` (below) | `6–10` (default `6`) when `HDMI-A-1` is connected; `default 1` when laptop-only | `wanderer.jpg` ([[Hyprpaper]]) |

## Workspace Keybinds
| Keybind | Action |
| :--- | :--- |
| `SUPER + 1..9, 0` | Switch to workspace `1–10` (`0` = workspace `10`) |
| `SUPER + SHIFT + 1..9, 0` | Move active window to workspace `1–10` |
| `SUPER + ALT + [` / `]` | Previous / next existing workspace on current monitor (`e-1` / `e+1`) |
| `SUPER + Scroll Up / Down` | Mouse scroll through existing workspaces |
| 3-finger horizontal swipe | Touchpad workspace gesture |

## Scratchpad (`special:magic`)
| Keybind | Action |
| :--- | :--- |
| `SUPER + S` | Toggle `special:magic` scratchpad overlay |
| `SUPER + SHIFT + S` | Send active window to `special:magic` |

## Multi-Monitor Keybinds
| Keybind | Action |
| :--- | :--- |
| `SUPER + ,` / `SUPER + .` | Focus previous / next monitor |
| `SUPER + SHIFT + ,` / `.` | Move active window to previous / next monitor |
| `SUPER + SHIFT + D` | Toggle `eDP-1` position between **beside (left)** and **below** `HDMI-A-1` |
| `SUPER + ALT + D` | Toggle laptop display (`eDP-1`) **off / on** (only disables when `HDMI-A-1` is connected) |
