---
title: Apps, Media and System Keybinds
tags: [hyprland, keybinds, apps, media, system]
aliases: [App Shortcuts, System Shortcuts, Media Keys]
source: ~/.config/hypr/hyprland.lua
---

# Apps, Screenshots, Media & System

Parent: [[Keybinds-MOC]] · Related: [[Screenshot-Script]], [[Fix-Audio-Script]], [[Noctalia-Integration]], [[Hyprlock]]

## Applications & Panels
| Keybind | Action | Command |
| :--- | :--- | :--- |
| `SUPER + Q` | Open terminal | `kitty` |
| `SUPER + E` | Open file manager | `dolphin` |
| `SUPER + R` | Toggle app launcher | `noctalia msg panel-toggle launcher` |
| `SUPER + SHIFT + Q` | Toggle session menu | `noctalia msg panel-toggle session` |
| `SUPER + SHIFT + L` | Lock screen | `noctalia msg session lock` |
| `SUPER + M` | Exit Hyprland | `hyprshutdown` (fallback `hl.dsp.exit()`) |

## Screenshots, Color Picker & Audio
| Keybind | Action | Script / Tool |
| :--- | :--- | :--- |
| `SUPER + CTRL + S` or `Print` | Freeze, select region, edit in `satty` | [[Screenshot-Script]] (`edit`) |
| `SUPER + CTRL + SHIFT + S` or `SHIFT + Print` | Freeze, select region, copy to clipboard | [[Screenshot-Script]] (`copy`) |
| `SUPER + ALT + S` or `CTRL + Print` | Instant fullscreen (focused monitor): copy + save + notify | [[Screenshot-Script]] (`full`) |
| `SUPER + CTRL + C` | Color picker (auto-copy hex) | `hyprpicker -a` |
| `SUPER + SHIFT + A` | Reset SOF audio routing | [[Fix-Audio-Script]] |

## Hardware & Media Keys (Work on Lock Screen)
| Key | Action |
| :--- | :--- |
| `XF86AudioRaiseVolume` / `LowerVolume` | `wpctl` volume `±5%` (capped at `100%`, repeating) |
| `XF86AudioMute` / `AudioMicMute` | Toggle sink / source mute |
| `XF86MonBrightnessUp` / `Down` | `brightnessctl` `±5%` (repeating) |
| `XF86AudioPlay` / `Pause` / `Next` / `Prev` | `playerctl` playback controls |
| `XF86WLAN` | Toggle WiFi via `nmcli radio wifi toggle` |
