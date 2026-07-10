# 🧠 Complete System Knowledge Base

> See README.md first if you're new.
> This file explains EVERYTHING about your system in detail.

---

## 📜 The Linux Philosophy: Everything Is A File

```
┌────────────────────────────────────────────────────────┐
│                                                        │
│  🪟 Windows  → Settings in registry (hidden)          │
│  🍎 macOS    → Settings in .plist (hard to edit)      │
│  🐧 Linux    → Settings in PLAIN TEXT FILES ← YOU     │
│                                                        │
└────────────────────────────────────────────────────────┘
```

**In Linux, EVERYTHING is a file:**

```
🎮  Your mouse      →  /dev/input/event4     (read it = see mouse movements)
⌨️  Your keyboard   →  /dev/input/event3     (read it = see key presses)
💾  Your hard drive →  /dev/sda              (read it = raw disk data)
🔤  Terminal font   →  ~/.config/kitty/kitty.conf  (edit = change font)
🎨  Bar colors      →  ~/.config/illogical-impulse/config.json
⌨️  Shortcuts       →  ~/.config/hypr/custom/keybinds.lua
```

**To change anything → edit the file. To reset → copy from GitHub.**

---

## 🏗️ Your System Stack

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│   🐧 YOUR SYSTEM                                             │
│                                                              │
│   ┌──────────────────────────────────────────────────────┐   │
│   │  🎨 Wayland                                          │   │
│   │  (drawing protocol — puts pixels on screen)          │   │
│   └──────────────────────────────────────────────────────┘   │
│                            │                                  │
│                            ▼                                  │
│   ┌──────────────────────────────────────────────────────┐   │
│   │  🪟 Hyprland                                         │   │
│   │  (window manager — arranges windows, animations)     │   │
│   └──────────────────────────────────────────────────────┘   │
│                            │                                  │
│                            ▼                                  │
│   ┌──────────────────────────────────────────────────────┐   │
│   │  ⚡ Quickshell                                       │   │
│   │  (widget engine — draws bar, lock screen, panels)    │   │
│   │                                                      │   │
│   │  ┌──────────────┐    ┌──────────────┐               │   │
│   │  │ 🎯 II         │    │ 🌸 DMS       │               │   │
│   │  │ (current)     │    │ (what you    │               │   │
│   │  │               │    │  had before) │               │   │
│   │  │ ├ ii top bar  │    │              │               │   │
│   │  │ ├ ii side bar │    │              │               │   │
│   │  │ └ waffle      │    │              │               │   │
│   │  └──────────────┘    └──────────────┘               │   │
│   └──────────────────────────────────────────────────────┘   │
│                            │                                  │
│                            ▼                                  │
│   ┌──────────────────────────────────────────────────────┐   │
│   │  🖥️  Kitty (terminal)                                 │   │
│   │  🐟 Fish (shell)                                     │   │
│   │  🤖 opencode (AI assistant)                          │   │
│   │  🌐 Browser (Opera/Chrome)                           │   │
│   │  📁 Dolphin (file manager)                           │   │
│   └──────────────────────────────────────────────────────┘   │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### 🧩 What Quickshell Is (Simple Analogy)

```
┌──────────────────────────────────────────────┐
│                                              │
│  🌐 Chrome browser    =  ⚡ Quickshell       │
│                                              │
│  📰 opencode.ai        =  🎯 II config       │
│  (a website in Chrome)    (a shell config)   │
│                                              │
│  🌤️ weather.com        =  🌸 DMS config     │
│  (a different website)    (different config) │
│                                              │
│  You can't visit both websites at once.      │
│  You can't run II and DMS at once.           │
│                                              │
└──────────────────────────────────────────────┘
```

---

## 🎯 The 3 Bars You Can Choose From

```
┌────────────────────────────────────────────────────────────────┐
│  BAR 1: 🎯 II (Current — Recommended)                         │
├────────────────────────────────────────────────────────────────┤
│  ┌────┬──────┬─────┬──────────┬──────────┬──────┬──────┬────┐ │
│  │  │ 1 2 3 │ ▓▓▓ │ Terminal │  📁 ~/  │ 🔊  │    │ 🕐 │ │
│  └────┴──────┴─────┴──────────┴──────────┴──────┴──────┴────┘ │
│  ✅ Full desktop: bar + panels + lock screen + app launcher   │
│  ✅ Alt+N works (Nepali calendar)                             │
│  ✅ 3 looks: top bar / side bar / waffle                      │
└────────────────────────────────────────────────────────────────┘

┌────────────────────────────────────────────────────────────────┐
│  BAR 2: 🌸 DMS (Dank Material Shell)                         │
├────────────────────────────────────────────────────────────────┤
│  ┌────┬──────┬──────┬──────────┬──────┬──────┬──────┬───┬───┐ │
│  │ ⓿  │ ❶ ❷  │ ⬛  │ Terminal │ 🔊   │    │    │ 📅 │ 🕐│ │
│  └────┴──────┴──────┴──────────┴──────┴──────┴──────┴───┴───┘ │
│  ✅ Full desktop (same as II, different look)                 │
│  ❌ Alt+N doesn't work                                        │
└────────────────────────────────────────────────────────────────┘

┌────────────────────────────────────────────────────────────────┐
│  BAR 3: 🧱 Waybar                                             │
├────────────────────────────────────────────────────────────────┤
│  ┌──────┬──────┬──────────┬──────┬──────┬──────┬──────┬─────┐ │
│  │ 1 2  │    │ Terminal │ 🔊   │    │    │    │ 🕐  │ │
│  └──────┴──────┴──────────┴──────┴──────┴──────┴──────┴─────┘ │
│  ✅ Just a bar (simple, fast)                                 │
│  ❌ No lock screen, no panels, no extras                      │
│  ❌ Alt+N doesn't work                                        │
└────────────────────────────────────────────────────────────────┘
```

---

## 🔄 How To Switch Bars

### 🎯 Switch to II Top Bar (Default)
```bash
killall waybar 2>/dev/null
sed -i 's/"panelFamily": "waffle"/"panelFamily": "ii"/' ~/.config/illogical-impulse/config.json
sed -i 's/"vertical": true/"vertical": false/' ~/.config/illogical-impulse/config.json
quickshell --config ii
```

### ↔️ Switch II to Side Bar
```bash
sed -i 's/"vertical": false/"vertical": true/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii
```

### 🧱 Switch to Waybar
```bash
killall quickshell
waybar
```

### 🌸 Switch to DMS
```bash
killall waybar quickshell 2>/dev/null
quickshell --path /usr/share/quickshell/dms/shell.qml
```

---

## 🌐 Wayland Compositors (Window Managers)

```
┌────────────────────────────────────────────────────────────────┐
│  WHAT IS A COMPOSITOR?                                         │
│                                                                │
│  A compositor = display server + window manager combined.      │
│  On X11 (old), they're separate. On Wayland, they're one.      │
│                                                                │
│  Think of it like:                                             │
│  - Wayland = the engine                                        │
│  - Compositor = the steering wheel + dashboard + pedals        │
│  - Your bar = the radio + GPS + phone mount                    │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

### 🏆 Tiling Compositors (Auto-arrange windows)

| Compositor | 🛠️ Made in | Who it's for |
|-----------|------------|-------------|
| 🪟 **Hyprland** ✅ YOURS | C++ | People who want beautiful + productive. Animations, blur, rounded corners |
| 📐 **Sway** | C | People who want maximum stability. Looks plain but never breaks |
| 🏞️ **River** | Zig | Minimalists who want clean and simple |
| 📜 **dwl** | C | Hardcore users who edit C code to configure |
| 📥 **niri** | Rust | People who want scrolling windows (unique layout) |

### 🖱️ Floating Compositors (Drag windows anywhere)

| Compositor | 🛠️ Made in | Who it's for |
|-----------|------------|-------------|
| 🏠 **KWin (KDE Plasma)** | C++ | People who want everything built-in (file manager, settings, widgets) |
| 🏔️ **Mutter (GNOME)** | C | Ubuntu/Fedora users who want simple out-of-box |
| 🌊 **Wayfire** | C++ | People who want wobbly windows and 3D cube effects |

### 🤔 Which Should You Choose?

```
                                        ┌─────────────────┐
                      Want beautiful?   │  🪟 Hyprland     │
                      ────────────────▶ │  (what you have) │
                                        └─────────────────┘
                         YES │
┌──────────────┐            ├──────────────────────────────
│  YOU         │            │
│  (a beginner)│            │ NO
└──────────────┘            │
                             │
                             ▼
                    ┌─────────────────┐
                    │  🧱 Just use    │
                    │  whatever your  │
                    │  distro gives   │
                    │  you (GNOME,    │
                    │  KDE, etc.)     │
                    └─────────────────┘
```

**Stick with Hyprland. It's the best for customization.**

---

## 🪟 Wayland vs X11

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│  FEATURE              WAYLAND (you)     X11 (old)            │
│  ─────────────────────────────────────────────────────────── │
│  🔒 Security          ✅ Apps isolated   ❌ Apps spy on you │
│  🎬 Screen tearing    ✅ None             ❌ Common          │
│  ✨ Smoothness        ✅ Better           ❌ Worse           │
│  🪟 Hyprland          ✅ Works            ❌ Nope            │
│  🐧 Ubuntu default    ✅ 22.04+           ❌ Before 22.04    │
│                                                              │
│  🏆 WINNER: Wayland. You can't run Hyprland on X11 anyway.   │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 🎨 What Each Config File Controls

```
┌───────────────────────────────────────────────────────────────┐
│                                                               │
│  🖼️ Change wallpaper        → scripts/random_wallpaper.sh    │
│  🐭 Fix mouse speed        → hypr/custom/general.lua        │
│  ⌨️ Add an alias           → shell/fish/config.fish         │
│  🔤 Bigger terminal font   → kitty/kitty.conf               │
│  🔒 Change lock screen     → hypr/hyprlock.conf             │
│  🎯 Change shortcuts       → hypr/custom/keybinds.lua       │
│  😴 Change sleep timing    → hypr/hypridle.conf             │
│  🎨 Change bar style       → illogical-impulse/config.json  │
│  🤖 Change AI colors       → opencode/opencode.jsonc        │
│  🚀 Add startup program    → hypr/custom/execs.lua          │
│                                                               │
└───────────────────────────────────────────────────────────────┘
```

---

## ❓ FAQ

**Q: Do I need KDE Plasma? I see it at login.**
A: No. But its libraries stay because II needs them for WiFi, Bluetooth, and file dialogs. You can hide the login option with `sudo rm /usr/share/wayland-sessions/plasma.desktop`.

**Q: Can I use this on Ubuntu?**
A: Yes, if you install Hyprland and Illogical-Impulse first. The config files work on any distro.

**Q: What if I break something?**
A: Copy the file back from GitHub. Every file is backed up.

**Q: Why are there 3 bars? Which should I use?**
A: II is the best (full features, Nepali calendar works). The others are backups.

---

## 📚 Related Files

| File | 🏷️ What it covers |
|------|------------------|
| `README.md` | 🏁 **START HERE** — beginner guide with quick wins |
| `DIRECTORY_GUIDE.md` | 🗺️ Linux filesystem for beginners |
| `FILE_GUIDE.md` | 📋 What every file in the repo does |
| `SETUP_GUIDE.md` | 🚀 Install on a new machine step-by-step |
