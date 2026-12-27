---
title: Window Management Keybinds
tags: [hyprland, keybinds, windows, vim, resize]
aliases: [Window Management, Resizing, Repositioning]
source: ~/.config/hypr/hyprland.lua
---

# Window Management (Keyboard-Centered)

Parent: [[Keybinds-MOC]] · Related: [[Window-Mode-Submap]], [[Groups-and-Tabs]], [[Hyprland-Core]]

## 1. Focus Navigation (Vim Motions)
| Keybind | Action |
| :--- | :--- |
| `SUPER + h / j / k / l` | Move focus left / down / up / right |
| `SUPER + Tab` | Cycle focus to next window |
| `SUPER + SHIFT + Tab` | Cycle focus to previous window |

## 2. Instant Resizing (Repeats While Held)
Smooth animations enabled via `misc.animate_manual_resizes = true` ([[Hyprland-Core]]).

| Keybind | Action | Step |
| :--- | :--- | :--- |
| `SUPER + CTRL + h / l` | Shrink / grow width | `±40px` |
| `SUPER + CTRL + k / j` | Shrink / grow height | `±40px` |
| `SUPER + -` / `SUPER + =` | Quick shrink / grow width (Omarchy-style) | `±60px` |
| `SUPER + SHIFT + -` / `=` | Quick shrink / grow height (Omarchy-style) | `±60px` |

> [!tip] Need multi-step resizing or floating fine-moves?
> Enter [[Window-Mode-Submap]] with `SUPER + W` so you can use bare `h/j/k/l` without holding modifiers.

## 3. Repositioning & Swapping Windows
| Keybind | Action | Behavior |
| :--- | :--- | :--- |
| `SUPER + ALT + h / j / k / l` | **Move** window in direction | Repositions tiled windows across splits & monitors (and into/out of groups) |
| `SUPER + SHIFT + ALT + h / j / k / l` | **Swap** window in place | Swaps two windows without altering split proportions |
| `SUPER + SHIFT + Left/Down/Up/Right` | **Swap** window in place | Omarchy-style arrow alternative |
| `SUPER + t` | Toggle split orientation | Switches dwindle split between horizontal and vertical |
| `SUPER + X` | Swap split halves | Flips the two halves of the current dwindle split |

## 4. Fullscreen, Maximize, Floating & Lifecycle
| Keybind | Action |
| :--- | :--- |
| `SUPER + F` | Toggle **Maximize** (keeps [[Noctalia-Integration]] bar visible) |
| `SUPER + SHIFT + F` | Toggle **True Fullscreen** (covers bar) |
| `SUPER + V` | Toggle floating mode |
| `SUPER + ALT + C` | Center active floating window |
| `SUPER + SHIFT + P` | Pin/unpin floating window across all workspaces (great for PiP) |
| `SUPER + P` | Toggle pseudotiling |
| `SUPER + C` | Close active window |

## 5. Mouse Fallback (Still Available)
| Binding | Action |
| :--- | :--- |
| `SUPER + Left Drag` | Drag / move window |
| `SUPER + Right Drag` | Resize window |
