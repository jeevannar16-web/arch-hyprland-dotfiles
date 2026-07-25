# 🧰 Your Tools — Everything on This System

> A complete reference of every program on your Arch Linux / Hyprland setup.
> Each entry tells you what it is, why you have it, and how to try alternatives.

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  This file is YOUR personal inventory. It lists every tool          │
│  actually installed on this machine — not everything that exists.   │
│                                                                     │
│  Use it to:                                                         │
│  • Understand what each program does                                │
│  • Know how to launch it or switch to an alternative                │
│  • Find where its config lives                                      │
│  • See what's running RIGHT NOW vs what's just available            │
│                                                                     │
│  The broad guide files (SHELLS.md, TERMINALS.md, etc.) compare      │
│  EVERYTHING in that category. This file tells you what YOU have.    │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 📖 Table of Contents

| # | Category | Your Tools | Running Now? |
|---|---|---|---|
| 1 | [🖥️ Desktop / Compositor](#1-🖥️-desktop--compositor) | Hyprland | ✅ Yes |
| 2 | [🐚 Shells](#2-🐚-shells) | fish, bash | ✅ fish |
| 3 | [💻 Terminals](#3-💻-terminals) | kitty | ✅ Yes |
| 4 | [🚀 Launchers](#4-🚀-launchers) | hyprlauncher, fuzzel, wofi | ❌ None |
| 5 | [📂 File Managers](#5-📂-file-managers) | dolphin, thunar | ❌ None |
| 6 | [📊 Bars & Widgets](#6-📊-bars--widgets) | quickshell (II, DMS), waybar | ❌ None |
| 7 | [🖼️ Wallpaper](#7-🖼️-wallpaper) | awww | ✅ awww-daemon |
| 8 | [📸 Screenshot & Recording](#8-📸-screenshot--recording) | grim, slurp, hyprshot, swappy, wf-recorder | ❌ None |
| 9 | [🔒 Lock Screen](#9-🔒-lock-screen) | hyprlock | ❌ Not locked |
| 10 | [🎨 Color Picker](#10-🎨-color-picker) | hyprpicker | ❌ On demand |
| 11 | [📋 Clipboard](#11-📋-clipboard) | cliphist, wl-clipboard | ❌ None |
| 12 | [🎵 Media & System](#12-🎵-media--system) | playerctl, brightnessctl, pavucontrol | ❌ On demand |
| 13 | [🌐 Browser & Tools](#13-🌐-browser--tools) | opera, git, nano, opencode | ✅ opencode |
| 14 | [🎨 Theme & Appearance](#14-🎨-theme--appearance) | hyprsunset, adw-gtk-theme, Bibata cursor | ✅ hyprsunset |
| 15 | [⚠️ Useful Gaps (Not Installed)](#15-⚠️-useful-gaps-not-installed) | notifications, wallpaper daemon, etc. | — |

---

## 1. 🖥️ Desktop / Compositor

### Hyprland ★ (Running)

📊 **Community Pick** — ⭐⭐⭐⭐⭐ (#1 Wayland compositor, 20K+ GitHub stars)

| | |
|---|---|
| **Status** | ✅ **Running** — v0.55.4 |
| **What** | Your window manager (compositor). It places, tiles, and draws every app window on screen. |
| **Why it's #1** | Smooth animations + Lua config + blur/rounded corners out of the box. Sway is more stable, but Hyprland is more beautiful — and that tradeoff wins for most people. |
| **Launch** | Starts automatically at login (via SDDM). You never run it manually. |
| **Config** | `~/.config/hypr/hyprland.conf` + `~/.config/hypr/hyprland.lua` + `custom/` |
| **Reload** | `hyprctl reload` (after editing config) |
| **Full guide** | [COMPOSITORS.md](./COMPOSITORS.md) — compares all 7 Wayland compositors |

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  💡 HYPRLAND DOES:                                                  │
│                                                                     │
│  • Tile windows in a grid (no overlap, like i3 / sway)             │
│  • Float some windows on top (like a normal desktop)                │
│  • Animate everything (smooth fades, slides, swipes)               │
│  • Handle keyboard shortcuts (Super+Q = terminal, etc.)             │
│  • Draw workspaces (1 virtual desktop = 1 workspace)               │
│  • Rendering (turns pixels on screen — no X11 needed)              │
│                                                                     │
│  WHAT HYPRLAND DOES NOT DO:                                         │
│  • Draw the bar at the top (that's Quickshell / Waybar)            │
│  • Set your wallpaper (that's awww)                                │
│  • Show notification popups (that's... nothing yet! see §15)       │
│  • Lock your screen (that's hyprlock)                              │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

**Try a different compositor:**
```bash
# See COMPOSITORS.md for details on each
pacman -S sway       # i3-inspired, very stable
pacman -S niri       # scrolling workspaces, unique
```

---

## 2. 🐚 Shells

A **shell** reads what you type in the terminal and talks to the system.

| Tool | Status | Default? | Config |
|---|---|---|---|
| **fish** ★ | ✅ **Running** v4.8.0 | ✅ Your default | `~/.config/fish/` |
| **bash** | ✅ Installed | ❌ Fallback | `~/.bashrc` |

### fish (Your Current Shell)

📊 **Community Pick** — ⭐⭐⭐⭐⭐ (#1 shell for Hyprland users)

| | |
|---|---|
| **Status** | ✅ **Running now** — this terminal is running fish |
| **What** | Friendly Interactive Shell — autosuggestions and highlighting work out of the box |
| **Why it's #1** | Zero config needed. Bash requires `.bashrc` tinkering. Zsh needs Oh-My-Zsh. Fish works the instant you install it. Autosuggestions alone save hours of typing. |
| **Config** | `~/.config/fish/config.fish` + `~/.config/fish/functions/` |

### bash

| | |
|---|---|
| **Status** | ✅ Installed but not your default |
| **What** | The universal shell — on every Linux system. Your scripts probably use it. |
| **Why have it?** | For scripting (scripts often use `#!/bin/bash`). For server work. For fallback. |
| **Config** | `~/.bashrc` |

**Try the other shell:**
```bash
# Switch to bash temporarily
bash
exit  # back to fish

# Or open a bash shell without leaving fish
bash -l
```

**Full guide:** [SHELLS.md](./SHELLS.md) — compares fish, bash, zsh, nushell, elvish

---

## 3. 💻 Terminals

A **terminal emulator** draws the window where your shell lives.

| Tool | Status | Default? | Config |
|---|---|---|---|
| **kitty** ★ | ✅ **Running** v0.47.4 | ✅ Super+Q | `~/.config/kitty/kitty.conf` |

### kitty

📊 **Community Pick** — ⭐⭐⭐⭐⭐ (#1 terminal on Hyprland)

| | |
|---|---|
| **Status** | ✅ **Running now** — this window is kitty |
| **What** | GPU-accelerated terminal emulator. Fast, image-capable, tiling panes. |
| **Why it's #1** | Tabs + splits + image display built in. No tmux needed. GPU rendering keeps CPU low. Most tested terminal for Hyprland. |
| **Launch** | `Super+Q` or type `kitty` in a terminal |
| **Config** | `~/.config/kitty/kitty.conf` |

```
  kitty features you might not know about:

  Ctrl+Shift+Enter  → New window (split)
  Ctrl+Shift+]      → Next window
  Ctrl+Shift+[      → Previous window
  Ctrl+Shift+F11    → Fullscreen
  kitty +kitten icat image.png  → Show image in terminal
  kitty +kitten ssh user@host   → SSH with image support
```

**Full guide:** [TERMINALS.md](./TERMINALS.md) — compares kitty, alacritty, wezterm, ghostty, foot

---

## 4. 🚀 Launchers

A **launcher** is a text box that pops up when you press a shortcut. Type an app name, press Enter, it opens.

| Tool | Status | Default? | Config |
|---|---|---|---|
| **hyprlauncher** ★ | ✅ Available | ✅ Super+R | Built-in (no config file) |
| **fuzzel** | ✅ Installed | ❌ Not binded | `~/.config/fuzzel/fuzzel.ini` |
| **wofi** | ✅ Installed | ❌ Not binded | `~/.config/wofi/config` + `style.css` |

```
  How to launch each one:

  Super+R             → hyprlauncher (current default)
  fuzzel              → fuzzel
  wofi --show drun   → wofi
```

### hyprlauncher (Current Default)

| | |
|---|---|
| **Status** | ✅ Available — `$menu = hyprlauncher` in hyprland.conf |
| **What** | Built-in Hyprland launcher. Pops up as a simple search box. |
| **Why default?** | No extra package needed. Part of Hyprland itself. Simple. |
| **Launch** | Press `Super+R` |
| **Config** | None — part of Hyprland (`hyprland-guiutils` package) |

**📊 Community prefers:** **fuzzel** (installed but not binded). It's faster, has icons, and is the most popular Wayland-native launcher. Try it — run `fuzzel` from a terminal.

### fuzzel

| | |
|---|---|
| **Status** | ✅ Installed but not binded to any key |
| **What** | Wayland-native dmenu-style launcher. Blazing fast. |
| **Why have it?** | Faster than hyprlauncher. Has icons. More configurable. |
| **Try it** | Run `fuzzel` from a terminal |

### wofi

| | |
|---|---|
| **Status** | ✅ Installed but not binded |
| **What** | GTK-based launcher for Wayland. Styled with standard CSS. |
| **Why have it?** | Matches GTK apps' look. Good if you like GNOME-style. |
| **Try it** | Run `wofi --show drun` |

**Switch to a different launcher:**
```bash
# Edit keybinds.lua and change the Super+R line:
# hl.bind("SUPER+R", hl.dsp.exec_cmd("fuzzel"), {description = "App Launcher"} )
# Then reload:
hyprctl reload
```

**Full guide:** [LAUNCHERS.md](./LAUNCHERS.md) — compares hyprlauncher, fuzzel, rofi, wofi, tofi, anyrun

---

## 5. 📂 File Managers

A **file manager** lets you browse and manage files with a GUI (or TUI).

| Tool | Status | Default? | Config |
|---|---|---|---|
| **dolphin** ★ | ✅ Installed | ✅ Super+E | `~/.config/dolphinrc` |
| **thunar** | ✅ Installed | ❌ Not binded | `~/.config/Thunar/` |

### dolphin (Current Default)

📊 **Community Pick** — ⭐⭐⭐⭐⭐ (#1 GUI file manager on Linux)

| | |
|---|---|
| **Status** | ✅ Installed — opens when you press Super+E |
| **What** | KDE's feature-rich file manager. Split panes, tabs, embedded terminal. |
| **Why it's #1** | Split pane (F3) + embedded terminal (F4) + preview panel (F11). Once you use these three, simpler file managers feel broken. |
| **Launch** | `Super+E` or run `dolphin` |
| **Config** | `~/.config/dolphinrc` |

### thunar

| | |
|---|---|
| **Status** | ✅ Installed but not binded |
| **What** | XFCE's lightweight file manager. Simple and fast. |
| **Why have it?** | Much faster to open than dolphin. Good for quick operations. |
| **Try it** | Run `thunar` |

**Switch file managers:**
```bash
# Edit hyprland.conf:
# $fileManager = thunar    # change this line
# Then reload:
hyprctl reload
```

**Full guide:** [FILE_MANAGERS.md](./FILE_MANAGERS.md) — compares dolphin, thunar, nautilus, yazi, lf

---

## 6. 📊 Bars & Widgets

A **bar** shows info at the edge of your screen (workspaces, clock, volume). A **widget engine** can draw bars, panels, lock screens, and more.

| Tool | Status | Config |
|---|---|---|
| **quickshell** ★ | ✅ Installed v0.3.0 | `~/.config/quickshell/` (configs) |
| └── **II** (Illogical Impulse) | ✅ Installed | `~/.config/illogical-impulse/config.json` |
| └── **DMS** (Dank Material Shell) | ✅ Installed | `/usr/share/quickshell/dms/` |
| **waybar** | ✅ Installed v0.15.0 | `~/.config/waybar/config.jsonc` |

**Status: None of these are currently running!**

```
  Your system has 3 bar options installed but NONE is active.
  The lock screen command in hypridle.conf tries to use Quickshell,
  which won't work until you start one of these.

  Try one now:
```

### quickshell + II (Recommended)

📊 **Community Pick** — ⭐⭐⭐⭐⭐ (#1 desktop shell for Hyprland)

| | |
|---|---|
| **What** | Full Material You desktop shell — bar, side panel, notifications, lock screen, music player, system monitor, AI assistant, Nepali calendar |
| **Why it's #1** | One program replaces 6 separate tools (bar + panel + lockscreen + notification + music + clock). Everything styled consistently. One JSON config to rule them all. |
| **Start it** | `qs -c ii` or `quickshell -c ii` |
| **Config** | `~/.config/illogical-impulse/config.json` — change bar style, colors, weather, clock |

### quickshell + DMS

| | |
|---|---|
| **What** | Minimal dark Material Design shell. Clean bar + lock screen. |
| **Why use it?** | Lighter than II. Dark, clean look. Fewer features, fewer distractions. |
| **Start it** | `quickshell --path /usr/share/quickshell/dms/shell.qml` |
| **Config** | Built-in (minimal customization) |

### waybar

| | |
|---|---|
| **What** | Simple, classic status bar. Just a bar — no panels, no lock screen. |
| **Why use it?** | Dead simple. JSON+CSS config. 5-minute setup. |
| **Start it** | `waybar` |
| **Config** | `~/.config/waybar/config.jsonc` + `~/.config/waybar/style.css` |

**Start a bar on login:**
```lua
-- Add to ~/.config/hypr/custom/execs.lua inside the "start" block:
hl.exec_cmd("qs -c ii")   -- for II
-- or
hl.exec_cmd("waybar")     -- for waybar
```

**Full guide:** [WIDGETS.md](./WIDGETS.md) — compares all widget engines and 7 Quickshell configs

---

## 7. 🖼️ Wallpaper

| Tool | Status | Config |
|---|---|---|
| **awww** ★ | ✅ **Running** (daemon) | Started via `exec-once = awww-daemon` |
| **random_wallpaper.sh** | ✅ **Runs at startup** | `~/.local/bin/random_wallpaper.sh` |

### awww

| | |
|---|---|
| **Status** | ✅ **awww-daemon is running** (started in hyprland.conf) |
| **What** | Wayland wallpaper daemon. Sets images/gifs as your background. |
| **Why this?** | Native Wayland. Supports animated GIFs. Per-monitor support. |
| **Launch** | Already running. Test with: `awww img ~/Pictures/Wallpapers/any.jpg` |
| **Config** | Command-line only (no config file) |

### How Wallpaper Works Right Now

```
  1. Hyprland starts → awww-daemon runs (blank background)
  2. Hyprland starts → random_wallpaper.sh runs
  3. random_wallpaper.sh picks a random image from ~/Pictures/Wallpapers/
  4. It writes the path into ~/.config/illogical-impulse/config.json
     (this is for II to use when it starts — but II isn't running!)
  5. No one tells awww to display the image...
     → Your wallpaper might be blank/black!

  💡 To fix: add awww command to random_wallpaper.sh, or start Quickshell (II).
```

---

## 8. 📸 Screenshot & Recording

| Tool | Status | What it does |
|---|---|---|
| **grim** + **slurp** ★ | ✅ Installed | Take a screenshot of a region |
| **hyprshot** | ✅ Installed | Screenshot with Hyprland integration (window, region, output) |
| **swappy** | ✅ Installed | Screenshot editor (annotate, blur, crop after capture) |
| **wf-recorder** | ✅ Installed | Record your screen to a video file |

### grim + slurp (The Basics)

```
  grim → captures the screen (just a rectangle of pixels)
  slurp → lets you SELECT a region (click + drag)

  Use them together:

  grim -g "$(slurp)" screenshot.png
  └───┬──┘ └─────┬────────┘ └─────────────┘
      │           │              └ filename
      │           └ slurp returns "x,y WxH" (e.g. "100,50 800x600")
      └ grim captures that region
```

**Try it:**
```bash
grim screenshot.png                    # full screen
grim -g "$(slurp)" region.png          # select a region
wl-copy < screenshot.png               # copy to clipboard (see §11)
```

### hyprshot

| | |
|---|---|
| **What** | Hyprland-aware screenshot tool. Can capture active window, region, or full output. |
| **Try it** | `hyprshot -m window` (current window), `hyprshot -m region`, `hyprshot -m output` (entire monitor) |

### swappy

| | |
|---|---|
| **What** | Screenshot annotation tool. Draw arrows, boxes, blur, text. |
| **Try it** | `grim -g "$(slurp)" - | swappy -f -` — capture a region and immediately open for editing |

### wf-recorder

| | |
|---|---|
| **What** | Wayland screen recorder. Records to MP4 or GIF. |
| **Try it** | `wf-recorder -f video.mp4` (Ctrl+C to stop), `wf-recorder -f out.gif -c gif` (GIF) |

**Full guide:** [MEDIA_GUIDE.md](./MEDIA_GUIDE.md) — all media tools with exact keybinds

---

## 9. 🔒 Lock Screen

| Tool | Status | Config |
|---|---|---|
| **hyprlock** ★ | ✅ Installed v0.9.5 | `~/.config/hypr/hyprlock.conf` |

### hyprlock

| | |
|---|---|
| **Status** | ✅ Installed but your screen hasn't locked yet |
| **What** | Hyprland's native lock screen. Blurs the wallpaper, shows the time. |
| **Why this?** | Built for Hyprland. GPU-accelerated. Customizable. |
| **Try it** | `hyprlock` (move mouse or press key to unlock) |
| **Config** | `~/.config/hypr/hyprlock.conf` — style, colors, clock format, media info, quotes |
| **Auto-lock** | Handled by hypridle — screen locks after 5 minutes of inactivity |

**Lock screen flow:**
```
  ┌─────────────────────────────────────────────────────────────────────┐
  │                                                                     │
  │  hypridle watches for inactivity                                    │
  │     │ 5 min of no input                                             │
  │     ▼                                                               │
  │  hypridle runs: hyprlock                                            │
  │     │                                                               │
  │     ▼                                                               │
  │  Screen blurs, clock appears, system is locked                      │
  │     │                                                               │
  │     │ You type password → unlocked                                  │
  │     │                                                               │
  │     ▼                                                               │
  │  Back to desktop                                                    │
  │                                                                     │
  └─────────────────────────────────────────────────────────────────────┘
```

---

## 10. 🎨 Color Picker

| Tool | Status |
|---|---|
| **hyprpicker** ★ | ✅ Installed v0.4.7 |

### hyprpicker

| | |
|---|---|
| **What** | Pick a color from anywhere on your screen. Returns hex value. |
| **Why have it?** | Design work, theme-making, or just matching colors. |
| **Try it** | `hyprpicker` — click anywhere, the hex code is printed + copied to clipboard |
| **More** | `hyprpicker -a` (autocopy), `hyprpicker -f rgb` (RGB format instead of hex) |

---

## 11. 📋 Clipboard

| Tool | Status | What it does |
|---|---|---|
| **cliphist** | ✅ Installed v0.7.0 | Clipboard manager with HISTORY — see and restore past copies |
| **wl-clipboard** (wl-copy / wl-paste) | ✅ Installed | Basic clipboard: copy/paste from command line |

### wl-clipboard (Basic)

```
  wl-copy "hello"       → Put "hello" in clipboard
  wl-copy < file.txt   → Put file contents in clipboard
  wl-paste              → Print clipboard contents
  cat file.png | wl-copy → Put image in clipboard
```

### cliphist (Clipboard History)

```
  cliphist store        → Run this as a daemon to record clipboard history
  cliphist list         → Show history as a numbered list
  cliphist delete <N>   → Delete entry N from history
  cliphist clear        → Clear all history
  cliphist get <N>      → Restore entry N to clipboard
```

**Status: No clipboard daemon is running.** `cliphist store` needs to run in the background. Without it, you only get one clipboard slot (the last thing you copied).

**Set up clipboard history (add to execs.lua):**
```lua
-- ~/.config/hypr/custom/execs.lua
hl.exec_cmd("cliphist store")  -- runs in background, saves every copy
```

**Then bind a launcher to browse history:**
```lua
-- ~/.config/hypr/custom/keybinds.lua
hl.bind("SUPER+V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist get"), {description = "Clipboard history"} )
```

---

## 12. 🎵 Media & System

| Tool | Status | What it does |
|---|---|---|
| **playerctl** ★ | ✅ Installed | Control music/video players (play, pause, next, prev) |
| **brightnessctl** | ✅ Installed | Adjust screen brightness |
| **pavucontrol** | ✅ Installed | GUI volume mixer (per-app volume sliders) |

### playerctl

```
  playerctl play-pause       → Toggle play/pause
  playerctl next             → Next track
  playerctl previous         → Previous track
  playerctl position 0       → Restart current track
  playerctl metadata title   → Show current track title

  Keybinds already set:
  Ctrl+Shift+P  → Play/Pause
  Ctrl+Shift+B  → Restart current track
```

### brightnessctl

```
  brightnessctl set 50%      → Set to 50%
  brightnessctl set +10%     → Increase by 10%
  brightnessctl set 10%-     → Decrease by 10%
```

### pavucontrol

| | |
|---|---|
| **What** | PulseAudio volume control GUI. Adjust volume per app (browser vs terminal vs music). |
| **Launch** | `pavucontrol` or bind a key |

---

## 13. 🌐 Browser & Tools

| Tool | Status | What it does |
|---|---|---|
| **opera** | ✅ **Running** v133 | Your web browser |
| **git** | ✅ Installed v2.55 | Version control |
| **nano** | ✅ Installed | Terminal text editor |
| **opencode** | ✅ **opencode is you!** | AI coding assistant in the terminal |

### opera

| | |
|---|---|
| **Status** | ✅ Running — Chromium-based browser with built-in VPN and ad blocker |
| **Launch** | `opera` or from launcher |

### git

| | |
|---|---|
| **Status** | ✅ Installed — used for the dotfiles repo |
| **Why this?** | Every dev needs git. You use it to version-control your dotfiles. |
| **Config** | `~/.gitconfig` |

### nano

| | |
|---|---|
| **Status** | ✅ Installed — basic terminal text editor |
| **Why this?** | It's there if you need to edit a file without leaving the terminal. |
| **Try it** | `nano filename` (Ctrl+X to exit, Y to save) |

### opencode

| | |
|---|---|
| **Status** | ✅ **Running right now** — v1.17.13 |
| **What** | AI coding assistant in your terminal. You're talking to it right now! |
| **Launch** | `oc` |
| **Config** | `~/.config/opencode/` |

---

## 14. 🎨 Theme & Appearance

| Tool | Status | What it does |
|---|---|---|
| **hyprsunset** | ✅ **Running** | Blue light filter — warms screen colors at night |
| **adw-gtk-theme** | ✅ Installed v6.5 | GNOME-style GTK theme |
| **Bibata-Modern-Classic** | ✅ Set as cursor | Modern cursor theme |
| **ttf-material-symbols** | ✅ Installed | Icon font for bars and launchers |

### hyprsunset

| | |
|---|---|
| **Status** | ✅ **Running** — warming your screen right now |
| **What** | Blue light filter like f.lux / Night Shift. Reduces eye strain in the evening. |
| **Toggle** | Runs at startup. You can't toggle it easily yet — check hyprland.conf |
| **Config** | Set temperature in hyprland.conf |

### GTK Theme

| | |
|---|---|
| **Current** | `adw-gtk3-dark` (GNOME-style dark theme) |
| **Icons** | `Adwaita` (default GNOME icons) |
| **Cursor** | `Bibata-Modern-Classic` — modern, rounded cursor |

```
  Your apps (like dolphin, thunar, opera file dialogs) use these themes.
  GTK apps will look like GNOME apps — dark, rounded, modern.
```

---

## 15. ⚠️ Useful Gaps (Not Installed)

These tools are **not on your system** but are commonly used with Hyprland.
You might want them.

| Missing Tool | What It Does | Install Command | Related To |
|---|---|---|---|
| **Notification daemon** | Show popup notifications (like phone notifications on desktop) | `sudo pacman -S mako` or `dunst` or `swaync` | Bars, system events |
| **Network manager applet** | WiFi menu in your system tray | `sudo pacman -S network-manager-applet` | Network |
| **Bluetooth manager** | Bluetooth device GUI | `sudo pacman -S blueman` | Bluetooth |

### The Notification Gap

Your system has **no notification daemon**. This means:
- Apps can still send notifications (your browser, etc.) — they just won't appear
- No volume/brightness popup OSD
- No "screenshot saved" popup
- II has a built-in notification system (if you run it), but standalone notifications need `mako`, `dunst`, or `swaync`

**To install a notification daemon:**
```bash
sudo pacman -S mako        # Simple, clean, Wayland-native
# Then create ~/.config/mako/config
```

---

## 🔄 System Dashboard — Status at a Glance

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                         SYSTEM STATUS DASHBOARD                               │
├──────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│  ✅ RUNNING                  │  ❌ INSTALLED (not running)                   │
│  ───────────                 │  ─────────────────────────                    │
│  🪟  Hyprland    (compositor)│  ⚡  quickshell/II  (desktop shell)           │
│  🐟  fish         (shell)    │  🧱  waybar        (simple bar)              │
│  🖥️  kitty        (terminal) │  🔍  fuzzel        (app launcher)            │
│  🖼️  awww-daemon  (wallpaper)│  📋  wofi          (GTK launcher)            │
│  🌇  hyprsunset   (blue filter)│ 📁  dolphin       (file manager)            │
│  ⏰  hypridle     (idle mgr) │  📁  thunar        (light file mgr)          │
│  🖱️  mouse-accel  (mouse fix)│  🔒  hyprlock      (screen lock)             │
│  🤖  opencode     (AI asst)  │  📋  cliphist      (clipboard history)       │
│  🌐  opera        (browser)  │                                              │
│                              │                                              │
│  ★ = Community #1 pick       │  ⚠️  NOT INSTALLED (useful):                 │
│                              │  ──────────────────────────                  │
│                              │  🔔  Notification daemon  → mako / dunst     │
│                              │  📶  Network applet        → nm-applet       │
│                              │  🦷  Bluetooth manager     → blueman         │
│                              │                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**📊 Popularity Rankings (Hyprland Community):**

```
  Hyprland  ████████████████████  20K ★ GitHub    🥇 #1 compositor
  fish      ████████████████████  Zero config      🥇 #1 shell
  kitty     ████████████████████  Tabs + images    🥇 #1 terminal
  II        ████████████████████  All-in-one       🥇 #1 desktop shell
  Dolphin   ████████████████████  Split+terminal   🥇 #1 file manager
  Fuzzel    ██████████████████░░  Fast+light       🥈 close 2nd
  grim/slurp████████████████████  The standard     🥇 #1 screenshot
  hyprlock  ████████████████████  Built for Hypr   🥇 #1 lock screen
  cliphist  ██████████████████░░  History needed   🥈 close 2nd
```

---

## 📚 Related Files

| File | What It Covers |
|---|---|
| [README.md](../README.md) | 🏁 Start here — full system overview |
| [ARCHITECTURE.md](./ARCHITECTURE.md) | 🏗️ How the whole system stack fits together |
| [COMPOSITORS.md](./COMPOSITORS.md) | 🖥️ All Wayland compositors compared |
| [SHELLS.md](./SHELLS.md) | 🐚 Shells: fish vs zsh vs bash vs nushell vs elvish |
| [TERMINALS.md](./TERMINALS.md) | 💻 Terminals: kitty vs alacritty vs wezterm vs ghostty vs foot |
| [LAUNCHERS.md](./LAUNCHERS.md) | 🚀 Launchers: fuzzel vs rofi vs wofi vs tofi vs anyrun |
| [FILE_MANAGERS.md](./FILE_MANAGERS.md) | 📂 File managers: dolphin vs thunar vs nautilus vs yazi vs lf |
| [WIDGETS.md](./WIDGETS.md) | 📊 Widget engines: quickshell (II/DMS/...) vs waybar vs ags vs eww |
| [MEDIA_GUIDE.md](./MEDIA_GUIDE.md) | 🎬 Screenshot, recording, wallpaper, lock screen, clipboard |
| [KEYBINDS.md](./KEYBINDS.md) | ⌨️ All keyboard shortcuts in one page |
| [KNOWLEDGE_BASE.md](./KNOWLEDGE_BASE.md) | 🧠 Deep-dive: Wayland vs X11, 3 bars compared, FAQ |

---

> **TL;DR:** You have a complete system. Most pieces are in place.
> The biggest gap right now: **no bar/widget is running**, and **no notification daemon** is installed.
> Try `qs -c ii` to bring your desktop to life.
