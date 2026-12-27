---
title: Hypridle Config
tags: [hyprland, configs, idle, power]
aliases: [hypridle.conf, Idle Timers]
source: ~/.config/hypr/hypridle.conf
---

# Hypridle (`hypridle.conf`)

Parent: [[Configs-MOC]] · Related: [[Hyprlock]], [[Hyprland-Core]]

Autostarted by [[Hyprland-Core]]. Manages automatic dimming, locking, and display sleep:

| Timeout | Action | On Resume |
| :--- | :--- | :--- |
| **2.5 min** (`150s`) | Dim backlight to `10` (`brightnessctl -s set 10`) | Restore backlight (`brightnessctl -r`) |
| **5.0 min** (`300s`) | Lock session (`loginctl lock-session` → [[Hyprlock]]) | — |
| **5.5 min** (`330s`) | Turn displays off (`hyprctl dispatch dpms off`) | Turn displays on (`dpms on`) |

- `before_sleep_cmd = loginctl lock-session`
- `after_sleep_cmd = hyprctl dispatch dpms on`
