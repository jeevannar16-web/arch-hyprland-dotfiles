# System Information

## Overview
- **OS**: Arch Linux (EndeavourOS base)
- **Shell**: Fish (primary) + Bash (secondary)
- **Window Manager**: Hyprland (v0.55.4)
- **Terminal**: Kitty
- **Display Manager**: SDDM
- **Theme Suite**: Illogical-Impulse (full theme with KDE/Qt integration)
- **UI Toolkit**: Quickshell (widgets + shell)

## Hardware
- **CPU**: Intel
- **GPU**: Intel integrated
- **Audio**: PipeWire + WirePlumber

## Directory Structure

| Directory | Purpose |
|-----------|---------|
| `shell/` | Fish + Bash configs |
| `hypr/` | Hyprland WM, idle, lockscreen configs |
| `kitty/` | Kitty terminal theme and config |
| `opencode/` | opencode AI coding config |
| `scripts/` | Custom scripts (wallpaper, mouse, date) |
| `misc/` | Git config, other settings |
| `packages/` | Package lists for reinstalling |

## Shell
- **Primary**: Fish with custom functions for opencode
  - `opencode` wrapper (session-by-name resolution via SQLite)
  - `ocode` categorized help with colored table layout
  - `sessions` session listing command
- **Secondary**: Bash with opencode completion

## Window Manager (Hyprland)
- Lua-based configuration
- Custom overrides in `hypr/custom/`:
  - `general.lua` — mouse sensitivity, acceleration
  - `execs.lua` — startup commands
  - `keybinds.lua` — custom keybinds
  - `env.lua`, `rules.lua`, `variables.lua`
- Idle daemon: locks after 5min, display off after 10min
- Lock screen via hyprlock
- Wallpaper: random selection on each start

## Mouse Acceleration
The YICHIP wireless mouse has low hardware DPI. A Python evdev script (`scripts/mouse-accel.py`) intercepts mouse events and multiplies motion by 3x for smoother, faster cursor movement. Runs automatically on Hyprland start.

## Installed Software

### Official Packages (90)
Full list in `packages/official-packages.txt`

### AUR Packages (27)
Full list in `packages/aur-packages.txt`

### Notable
- **opencode** — AI coding agent
- **Cursor IDE** — Code editor with AI features
- **Firefox, Google Chrome, Opera** — Browsers
- **yay** — AUR helper
- **quickshell** — Widget/shell system
- **waybar** — Status bar
- **wofi** — Application launcher

## Cursor IDE Extensions (31)
Python, Java, Flutter/Dart, Docker, CMake, Ruff, clangd, Thunder Client, Live Server, WakaTime, ChatGpt, Tabnine, Error Lens, and more.

## Fonts
Noto, Readex Pro, Rubik, Space Grotesk, Material Symbols, Twemoji
