# System Knowledge Base — Everything Explained

## The Linux Superpower: Everything Is A File

In Windows, settings are hidden in a registry. In macOS, settings are in plist files you can't easily edit.

**In Linux, everything is a plain text file.**

```
Your mouse      →  /dev/input/event4          ← a file you can read
Your keyboard   →  /dev/input/event3          ← a file you can read
Your disk       →  /dev/sda                   ← a file you can read
Terminal font   →  ~/.config/kitty/kitty.conf ← a file you can edit
Bar settings    →  ~/.config/illogical-impulse/config.json ← a file you can edit
Keyboard shortcuts → ~/.config/hypr/custom/keybinds.lua ← a file you can edit
```

**To change anything → edit the file. That's it.**

---

## Your System Stack

```
┌─────────────────────────────────────────────────────────────┐
│                    YOUR SYSTEM STACK                        │
├─────────────────────────────────────────────────────────────┤
│  Wayland (display protocol) — draws everything on screen    │
│                                                             │
│  Hyprland (window manager) — arranges windows, animations   │
│                                                             │
│  ┌──────────────────────────────────────────────────────┐   │
│  │  Quickshell (widget engine)                         │   │
│  │  ┌──────────────────┐  ┌──────────────────┐         │   │
│  │  │  II config        │  │  DMS config      │         │   │
│  │  │  (Illogical-      │  │  (Dank Material  │         │   │
│  │  │   Impulse)        │  │   Shell)         │         │   │
│  │  │  ← CURRENT        │  │  ← what you had  │         │   │
│  │  │  ├ ii top bar     │  │     before       │         │   │
│  │  │  ├ ii side bar    │  │                  │         │   │
│  │  │  └ waffle look    │  │                  │         │   │
│  │  └──────────────────┘  └──────────────────┘         │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                             │
│  Waybar (simple bar, separate program, not Quickshell)      │
│                                                             │
│  Kitty (terminal emulator)                                  │
│  Fish (shell)                                               │
│  opencode (AI coding assistant)                             │
└─────────────────────────────────────────────────────────────┘
```

### What Is Quickshell?

**Quickshell** is the engine that powers both II and DMS. Think of it like:

| Quickshell | = Chrome browser |
|---|---|
| **II config** | = A website (chrome.com) |
| **DMS config** | = A different website (google.com) |

Quickshell is the program that actually draws everything on screen — the bar, panels, lock screen, wallpapers, app launchers, etc. Without it, you'd have Hyprland with nothing else — just windows on a blank background.

Both II and DMS are just **configurations** for Quickshell. They tell Quickshell what to draw and where.

**Important:** You can only run ONE at a time. Either II or DMS. They can't both be on screen simultaneously.

## The 3 Bars You Have

| Bar | Engine | What it is |
|-----|--------|------------|
| **II** (current) | Quickshell | Full desktop shell — bar + panels + app launcher + lock screen + everything |
| **DMS** | Quickshell | Full desktop shell — same as II but different look |
| **Waybar** | Standalone | Just a bar — no panels, no launcher, no lock screen |

**You can only run one at a time.**

## The 3 Looks Inside II

| Setting | Look |
|--------|------|
| `"panelFamily": "ii"` + `"vertical": false` | Top bar (default) |
| `"panelFamily": "ii"` + `"vertical": true` | Side bar |
| `"panelFamily": "waffle"` | Window-style bar |

## How to Switch Between Bars

### Switch to Waybar
```bash
killall quickshell
waybar
```

### Switch to II (from anything)
```bash
killall waybar 2>/dev/null
sed -i 's/"panelFamily": "waffle"/"panelFamily": "ii"/' ~/.config/illogical-impulse/config.json
sed -i 's/"vertical": true/"vertical": false/' ~/.config/illogical-impulse/config.json
quickshell --config ii
```

### Switch to DMS
```bash
killall waybar quickshell 2>/dev/null
quickshell --path /usr/share/quickshell/dms/shell.qml
```

### Switch II looks
```bash
# Top → Side
sed -i 's/"vertical": false/"vertical": true/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii

# Side → Top
sed -i 's/"vertical": true/"vertical": false/' ~/.config/illogical-impulse/config.json  
killall quickshell && quickshell --config ii

# ii → waffle
sed -i 's/"panelFamily": "ii"/"panelFamily": "waffle"/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii

# waffle → ii
sed -i 's/"panelFamily": "waffle"/"panelFamily": "ii"/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii
```

## Keybindings

All keyboard shortcuts are in one file and work the same regardless of which bar you use:

**File:** `~/.config/hypr/custom/keybinds.lua`

| Shortcut | Action |
|----------|--------|
| `Super+Q` | Close focused window |
| `Super+W` | Change wallpaper |
| `Alt+N` | Switch to Nepali calendar |
| `Alt+E` | Switch to English calendar |
| `Super+Shift+Q` | Exit Hyprland |
| `Super+Return` | Open terminal (Kitty) |

Keybindings DO NOT change when you switch bars. Click actions (like clicking the clock) might differ between bars.

## Linux Directory Structure (For Customization)

```
/              ← root (DON'T TOUCH)
├── home/Jeevan/    ← YOUR STUFF (only directory you customize)
│   ├── .config/         ← all app settings (fish, hypr, kitty, etc.)
│   ├── .local/bin/      ← your scripts (wallpaper, mouse boost)
│   ├── .bashrc          ← bash settings
│   └── Pictures/        ← wallpapers
├── etc/           ← system settings (rarely touch, need sudo)
├── usr/           ← programs and libraries (pacman manages)
├── boot/          ← Linux kernel (DON'T TOUCH)
├── dev/           ← hardware as files (DON'T TOUCH)
├── proc/          ← running processes (DON'T TOUCH)
├── sys/           ← kernel info (DON'T TOUCH)
├── tmp/           ← temp files (auto-deleted)
├── var/           ← logs and caches (auto-managed)
└── opt/           ← optional apps (Chrome, etc.)
```

**Rule:** Only touch files in `/home/Jeevan/`. The rest is pre-installed plumbing.

## What Files Control What

| Want to... | Edit this file |
|-----------|---------------|
| Change wallpaper | `~/.local/bin/random_wallpaper.sh` |
| Change mouse speed | `~/.config/hypr/custom/general.lua` |
| Add command alias | `~/.config/fish/config.fish` |
| Change terminal font/opacity | `~/.config/kitty/kitty.conf` |
| Change lock screen look | `~/.config/hypr/hyprlock.conf` |
| Change keyboard shortcuts | `~/.config/hypr/custom/keybinds.lua` |
| Change sleep/lock timeouts | `~/.config/hypr/hypridle.conf` |
| Change II bar settings | `~/.config/illogical-impulse/config.json` |
| Change opencode colors | `~/.config/opencode/opencode.jsonc` |
| Change GTK app theme | `~/.config/gtk-3.0/settings.ini` |
| Add startup program | `~/.config/hypr/custom/execs.lua` |
| See installed packages | `official-packages.txt` / `aur-packages.txt` |
| See git identity | `~/.gitconfig` |
| See available desktop sessions | `ls /usr/share/wayland-sessions/` |

## Wayland vs X11

| | Wayland (you have) | X11 (old) |
|---|---|---|
| Security | Apps isolated | Apps can spy on each other |
| Screen tearing | None | Common |
| Smoothness | Better | Worse |
| Hyprland support | ✅ Required | ❌ Not supported |
| Ubuntu default | Since 22.04+ | Before 22.04 |

**Conclusion:** Wayland is better. You can't run Hyprland on X11 anyway.

## Wayland Compositors — Complete Guide

A Wayland compositor is the program that draws windows on screen and manages them. On X11, the display server + window manager are separate. On Wayland, the compositor does both.

### Tiling Compositors (like Hyprland)

Tiling compositors automatically arrange windows in a grid so they don't overlap. They're keyboard-driven.

| Compositor | Language | Config | Who uses it | When to use |
|-----------|----------|--------|-------------|-------------|
| **Hyprland** ✅ YOURS | C++ | Lua | People who want the best looking tiling WM — animations, blur, rounded corners, gradients | When you want eye candy + productivity |
| **Sway** | C | Text file | People who want i3 (a popular X11 tiling WM) but on Wayland. Very stable, minimal | When you want maximum stability, don't care about looks |
| **River** | Zig | Script | Minimalists who want a clean, no-nonsense tiler | When you want something between Hyprland and Sway |
| **dwl** | C | C code | People who want dwm (suckless) on Wayland | When you want to edit C to configure (hardcore) |
| **niri** | Rust | Text file | People who want scrolling/vertical tiling (unique — windows stack infinitely downward) | When you want a unique window layout |
| **soal** | C | None | Minimalists | When you want as few features as possible |
| **Hy3 (KDE script)** | JS | KDE's settings | KDE users who want tiling without leaving Plasma | When you're on KDE but want tilings |

### Floating Compositors (Traditional Desktop)

Floating compositors let you drag windows anywhere, like Windows/Mac.

| Compositor | Language | Config | Who uses it | When to use |
|-----------|----------|--------|-------------|-------------|
| **KWin (KDE Plasma)** | C++ | GUI settings | People who want a full desktop (file manager, settings app, widgets, everything included) | When you don't want to customize everything manually |
| **Mutter (GNOME)** | C | GUI + extensions | Ubuntu/Fedora default | When you want a simple, polished experience out of the box |
| **Wayfire** | C++ | Text file | People who want wobbly windows, 3D cube workspaces, compositing effects | When you want the flashiest, most playful desktop |
| **Enlightenment** | C | GUI | People who've used Enlightenment since the 90s | Niche. When you already know and love it |

### How They Compare on Your System

| | Hyprland ✅ | Sway | KDE Plasma | GNOME |
|---|---|---|---|---|
| Works with II/DMS? | ✅ Yes | ❌ No | ❌ No | ❌ No |
| Works with Waybar? | ✅ Yes | ✅ Yes | ⚠️ Differently | ❌ No |
| Customization level | 🔥 Extreme | 🟦 Moderate | 🟩 Low (GUI-only) | 🟩 Low (extensions) |
| Animations/blur | ✅ Yes | ❌ No | ✅ Some | ❌ Minimal |
| Learning curve | Steep | Medium | Easy | Easy |

### Quick Decision Guide

```
Want beautiful, customizable, tiling?
    └── Use Hyprland ✅ (you already do)

Want stable, simple, tiling?
    └── Use Sway

Want everything built-in (file manager, settings, etc.)?
    └── Use KDE Plasma

Want something that works out of the box with no config?
    └── Use GNOME (Ubuntu default)

Want windows to look like they're made of jelly?
    └── Use Wayfire
```

### Can I Run Tiling + Floating at the Same Time?

No. You run **one compositor** for your whole session. But Hyprland lets you switch individual windows between tiling and floating (`Super+Space`), so you get the best of both.

### Can I Switch Compositors Without Reinstalling?

Yes. Install another one (e.g. `sudo pacman -S sway`), log out, select it at the SDDM login screen, log back in. Your `~/.config/fish/`, `~/.config/kitty/`, `~/.config/opencode/` will still work. Only `~/.config/hypr/` and II need to be reconfigured.

## What Different Distros Come With

| Distro | Desktop | Window type | Your repo compatibility |
|--------|---------|-------------|------------------------|
| **Arch** | You choose (Hyprland) | Tiling/Wayland | ✅ 100% works |
| **Ubuntu** | GNOME | Floating/Wayland | ⚠️ 60% (kitty, fish, scripts, opencode only) |
| **Fedora** | GNOME | Floating/Wayland | ⚠️ 60% (same) |
| **Debian** | GNOME | Floating/X11 | ⚠️ ~50% (no Hyprland, no II, X11-based) |
| **Linux Mint** | Cinnamon | Floating/X11 | ⚠️ ~50% (same) |

## If You Switch Distros

If you ever move to another distro and want the same setup:
1. Install Arch (or EndeavourOS, Manjaro)
2. Install Hyprland
3. Install Illogical-Impulse from AUR
4. Clone your repo
5. Copy config files to `~/.config/`
6. Run `quickshell --config ii`

Your repo is purpose-built for **Arch + Hyprland + II**. It's not meant for Ubuntu/Debian/Fedora.

## Quick Reference: Where Things Are

| Path | What's there |
|------|-------------|
| `~/.config/illogical-impulse/config.json` | ALL II settings (bar, theme, clock, weather, fonts, panel family) |
| `~/.config/quickshell/ii/` | II engine code (100+ QML files from package, don't touch) |
| `~/.config/quickshell/ii/panelFamilies/` | Available bar styles (ii, waffle) |
| `~/.config/DankMaterialShell/` | DMS settings |
| `~/.config/waybar/` | Waybar config (empty unless you create it) |
| `/etc/xdg/waybar/config.jsonc` | Default Waybar config |
| `/usr/share/quickshell/dms/` | DMS engine code (system-installed) |
| `~/.config/hypr/custom/keybinds.lua` | All keyboard shortcuts |
| `~/.config/hypr/custom/execs.lua` | Startup programs |
| `~/.config/hypr/hypridle.conf` | Lock/sleep timeouts |
| `~/.config/hypr/hyprlock.conf` | Lock screen appearance |

## Your Keyboard Shortcuts (Keybinds)

All keybinds are in `~/.config/hypr/custom/keybinds.lua`. They work the same across all bars (II, DMS, Waybar). The bar only changes visual appearance and click actions — not keyboard shortcuts.

If a keybind isn't working (like Alt+N for Nepali calendar), check if the program it runs (like Quickshell) is still running. Switching to Waybar breaks Alt+N because it needs Quickshell.
