---
title: Fix Audio Script
tags: [hyprland, scripts, audio, pipewire]
aliases: [fix-audio.sh, Audio Reset]
source: ~/.local/bin/fix-audio.sh
---

# SOF Audio Routing Fix (`fix-audio.sh`)

Parent: [[Scripts-MOC]] · Autostart: [[Hyprland-Core]] · Keybind: `SUPER + SHIFT + A` ([[Apps-Media-and-System]])

## What It Solves
Targets `alsa_card.pci-0000_00_1f.3-platform-sof-essx8336`:
1. Polls `pactl list cards short` (up to 20s) until the SOF card initializes.
2. Checks `amixer -c0` for `Headphone Jack` state; if unplugged, sends a critical `notify-send` alert.
3. Mutes sink, plays `/usr/share/sounds/alsa/Front_Center.wav` silently to prime the DSP pipeline.
4. Cycles card profile `Speaker` → `Headphones` to force the hardware mux to re-route, then unmutes.
5. Logs every run to `/tmp/fix-audio.log`.
