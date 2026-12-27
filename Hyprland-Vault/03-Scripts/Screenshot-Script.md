---
title: Screenshot Script
tags: [hyprland, scripts, screenshot, wayland]
aliases: [screenshot.sh, Screenshots]
source: ~/.local/bin/screenshot.sh
---

# Screenshot Pipeline (`screenshot.sh`)

Parent: [[Scripts-MOC]] · Keybinds: [[Apps-Media-and-System]]

## Modes
- **`full`** (`SUPER + ALT + S` / `CTRL + Print`): Instantly captures the focused monitor (`hyprctl monitors -j` + `grim -o`), copies to clipboard (`wl-copy`), saves to `~/Pictures/Screenshots/screenshot-YYYY-MM-DD_HH-MM-SS.png`, and sends a brief `notify-send` thumbnail notification.
- **`edit`** (`SUPER + CTRL + S` / `Print`): Freezes display, selects region, edits in `satty`.
- **`copy`** (`SUPER + CTRL + SHIFT + S` / `SHIFT + Print`): Freezes display, selects region, copies to clipboard.

## Region Mode Pipeline
1. Freezes the display with `wayfreeze --hide-cursor` so moving UI/popups stay still.
2. Captures region geometry via `slurp` and grabs the PNG with `grim`.
3. Immediately unfreezes (`kill $FREEZE_PID`) before launching the editor so the overlay doesn't cover `satty`.
4. Mode `edit` (default): opens `satty --filename "$TMP"`. Mode `copy`: pipes directly to `wl-copy`.

## Script Source
```bash
#!/bin/bash
# usage: screenshot.sh edit|copy

MODE="${1:-edit}"
TMP="$(mktemp --suffix=.png)"

wayfreeze --hide-cursor &
FREEZE_PID=$!
trap 'kill $FREEZE_PID 2>/dev/null; rm -f "$TMP"' EXIT

sleep 0.2

GEOM="$(slurp)"
[ -z "$GEOM" ] && exit 0

grim -g "$GEOM" "$TMP"

# unfreeze BEFORE opening satty, otherwise the frozen overlay covers its window
kill $FREEZE_PID 2>/dev/null

if [ "$MODE" = "copy" ]; then
    wl-copy < "$TMP"
else
    satty --filename "$TMP"
fi
```
