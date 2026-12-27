---
title: Obsidian Installation (Wayland)
tags: [obsidian, setup, wayland, linux]
aliases: [Installation, Wayland Launcher]
---

# Obsidian Wayland Installation

Parent: [[Setup-MOC]] · Related: [[Plugins-and-Vimrc]]

| Component | Path | Purpose |
| :--- | :--- | :--- |
| Extracted AppImage | `~/.local/opt/obsidian/` | Extracted from `Obsidian-1.15.1.AppImage` (no `fuse2` needed, fast startup) |
| Launcher Wrapper | `~/.local/bin/obsidian` | Runs with `--ozone-platform-hint=auto --enable-wayland-ime` |
| Desktop Entry | `~/.local/share/applications/obsidian.desktop` | Registers app menu launcher & `obsidian://` URI handler |
| Icon | `~/.local/share/pixmaps/obsidian.png` | Official Obsidian icon |
| Global Vault Registry | `~/.config/obsidian/obsidian.json` | Registers both `Hyprland-Vault` and `Obsidian-Vim-Vault` |
