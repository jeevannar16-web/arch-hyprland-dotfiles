# 🏗️ Full System Stack Guide

> Every component in a Hyprland + Arch Linux desktop — explained from the ground up.
> If you're new, start here. This file is your **complete reference** for what's running on your machine and why.

---

## 📖 Table of Contents

| # | Section | What You'll Learn |
|---|---------|-------------------|
| 1 | [🏗️ Full System Architecture](#1-full-system-architecture-stack) | The complete vertical stack — kernel to apps |
| 2 | [🪟 Compositors](#2-compositors-window-managers) | Every Wayland window manager compared |
| 3 | [⚡ Widget Engines](#3-widget-engines-bars-panels-lock-screen) | Bar/panel frameworks — what draws your desktop |
| 4 | [🎯 Quickshell Configs](#4-quickshell-configs-shells-bars) | Full desktop shells that run on Quickshell |
| 5 | [🖥️ Terminals](#5-terminals) | Terminal emulators — your command-line window |
| 6 | [🐚 Shells](#6-shells) | The program that runs your commands |
| 7 | [🔍 Launchers](#7-launchers) | App launchers — your keyboard-driven Start menu |
| 8 | [📁 File Managers](#8-file-managers) | GUI and TUI file browsers |

---

## 1. Full System Architecture Stack

This is the **complete vertical stack** of your system — from hardware to the apps you click on.

### 🔽 The Stack

```
╔══════════════════════════════════════════════════════════════════════════════╗
║                          🧑 YOU (Keyboard + Mouse)                         ║
╚══════════════════════════════════════════════════════════════════════════════╝
                                    │
                                    ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  📱 YOUR APPS                                                                │
│                                                                              │
│  🖥️ Terminal   🌐 Browser   📁 Files   🎵 Music   🤖 AI   📝 Editor        │
│  (Kitty)       (Opera)      (Dolphin)  (Cava)    (oc)   (NVim)            │
└──────────────────────────────────────┬───────────────────────────────────────┘
                                       │
                                       ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  🐚 SHELL (your command interpreter)                                        │
│                                                                              │
│  ★ Fish        Zsh         Bash        Nushell       Elvish                 │
│  (yours)       (popular)   (default)   (structured)  (scripting)            │
└──────────────────────────────────────┬───────────────────────────────────────┘
                                       │
                                       ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  ⚡ WIDGET ENGINE (draws your bar, panels, lock screen)                     │
│                                                                              │
│  ★ Quickshell   AGS         Eww         Fabric       Waybar                 │
│  (yours)        (TS/GTK)    (older)     (Python)     (simple)              │
│                                                                              │
│  ┌────────────────────┐    ┌────────────────────┐                           │
│  │  🎯 II Shell      │    │  🌸 Caelestia      │    ← Configs that run    │
│  │  (Material You)    │    │  (Soft pastels)    │      on Quickshell       │
│  └────────────────────┘    └────────────────────┘                           │
└──────────────────────────────────────┬───────────────────────────────────────┘
                                       │
                                       ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  🪟 COMPOSITOR (window manager — arranges, animates, blurs)                 │
│                                                                              │
│  ★ Hyprland      Sway         Niri        River       KWin       Mutter     │
│  (yours)         (stable)     (scrolling) (minimal)   (KDE)      (GNOME)   │
│                                                                              │
│  Handles: tiling · animations · blur · rounded corners · input · shadows   │
└──────────────────────────────────────┬───────────────────────────────────────┘
                                       │
                                       ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  🎨 WAYLAND (display protocol — the rules for drawing pixels)               │
│                                                                              │
│  Modern (2010s) · Secure · No screen tearing · Smooth animations            │
│                                                                              │
│  ┌──────────────────────────────────────────────────┐                       │
│  │  XWayland (backwards compat for old X11 apps)    │                       │
│  └──────────────────────────────────────────────────┘                       │
│                                                                              │
│  Alternative: X11 (old, insecure, being replaced)                           │
└──────────────────────────────────────┬───────────────────────────────────────┘
                                       │
                                       ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  🐧 LINUX KERNEL                                                             │
│                                                                              │
│  CPU · RAM · GPU · Disks · USB · Network · Drivers · Security               │
│                                                                              │
│  Arch Linux = this kernel + pacman + YOU building everything                 │
└──────────────────────────────────────────────────────────────────────────────┘
                                       │
                                       ▼
┌──────────────────────────────────────────────────────────────────────────────┐
│  💻 HARDWARE                                                                 │
│                                                                              │
│  CPU (Intel/AMD) · GPU (NVIDIA/AMD/Intel) · RAM · SSD · Monitor · Peripherals│
└──────────────────────────────────────────────────────────────────────────────┘
```

### 🧩 How the Layers Interact

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│  You press Super+Enter                                          │
│       │                                                          │
│       ▼                                                          │
│  Hyprland receives the key event (from Wayland)                 │
│       │                                                          │
│       ▼                                                          │
│  Hyprland looks up keybind config → finds "open terminal"       │
│       │                                                          │
│       ▼                                                          │
│  Hyprland spawns Kitty (terminal) in a new tiled window         │
│       │                                                          │
│       ▼                                                          │
│  Kitty starts Fish (shell) inside it                            │
│       │                                                          │
│       ▼                                                          │
│  You type a command → Fish processes it → runs the program      │
│       │                                                          │
│       ▼                                                          │
│  Wayland sends the pixels to your GPU → monitor displays them   │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

### 🔄 Alternative Stacks

| Your Stack | Alternative A | Alternative B | Alternative C |
|---|---|---|---|
| 🐧 Arch Linux | 🟣 Fedora | 🟠 Ubuntu | 🟡 NixOS |
| 🎨 Wayland | 🖥️ X11 (old) | — | — |
| 🪟 Hyprland | 📐 Sway | 🏠 KDE Plasma | 🏔️ GNOME |
| ⚡ Quickshell | 🎯 AGS | 🧱 Waybar | 🐛 Eww |
| 🖥️ Kitty | ⚡ Alacritty | 📟 WezTerm | 👻 Ghostty |
| 🐟 Fish | 🐚 Zsh | 💣 Bash | 🥜 Nushell |
| 🔍 Fuzzel | 🌟 Rofi | 📋 Wofi | 🎯 Anyrun |

> **💡 Key insight:** Each layer is **independent**. You can swap your shell without changing your terminal. You can swap your compositor without changing your shell. Mix and match freely.

---

## 2. Compositors (Window Managers)

A **compositor** (on Wayland) = display server + window manager combined. It draws your windows, runs animations, handles mouse/keyboard input, and manages blur/shadows/transparency.

```
┌──────────────────────────────────────────────────────────────┐
│  WHAT IS A COMPOSITOR?                                       │
│                                                              │
│  On X11 (old):  Display Server ≠ Window Manager (separate)   │
│  On Wayland:    Compositor = Both in one program              │
│                                                              │
│  Think of it like:                                           │
│  - Wayland = the road                                        │
│  - Compositor = the car (steers, accelerates, brakes)        │
│  - Your bar = the dashboard / GPS                            │
│  - Your apps = the passengers                                │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

### 🪟 Hyprland ★ — Your Current Compositor

| | |
|---|---|
| **What** | A dynamic tiling Wayland compositor with smooth animations, blur, rounded corners, and a beautiful default look. |
| **Why** | Best-looking tiling WM available. Highly configurable. Massive community. Great animations out of the box. |
| **When** | When you want a beautiful, keyboard-driven, tiling desktop that "just looks good." |
| **Made in** | C++ |
| **Config** | `~/.config/hypr/hyprland.conf` (and `custom/` subdirectory) |
| **Ref** | https://hyprland.org |

```
  What Hyprland looks like on your screen:

  ┌──────────────────────────────────────────────────────────┐
  │ 1  2  3  4  5          Terminal          Files           │
  ├──────────────────────────────────────────────────────────┤
  │ ┌─────────────────────┐ ┌────────────────────────────┐  │
  │ │                     │ │                            │  │
  │ │   Terminal (Kitty)  │ │    Browser (Opera)         │  │
  │ │                     │ │                            │  │
  │ │   fish ➜ ls         │ │    🌐 google.com           │  │
  │ │                     │ │                            │  │
  │ └─────────────────────┘ └────────────────────────────┘  │
  │ ┌──────────────────────────────────────────────────────┐ │
  │ │                    Second Terminal                    │ │
  │ └──────────────────────────────────────────────────────┘ │
  └──────────────────────────────────────────────────────────┘

  Features: smooth animations ✨ · blur 🔮 · rounded corners ● · gaps ⬜
  Windows auto-arrange. Nothing overlaps. Keyboard controls everything.
```

**Key features:**
- 🎬 Smooth window animations (spring physics)
- 🔮 Blur behind transparent windows
- 🟣 Rounded corners on everything
- 📐 Dynamic tiling (auto-arranges windows)
- ⌨️ Fully keyboard-driven
- 🖱️ Mouse gestures (swipe workspaces)
- 🌈 Per-window opacity, shadows, borders

---

### 📐 Sway

| | |
|---|---|
| **What** | A tiling Wayland compositor, i3-compatible. Stable, plain, no frills. |
| **Why** | Maximum stability. If you know i3, you know Sway. Rock-solid. |
| **When** | When you want reliability over beauty. Production servers, old hardware. |
| **Made in** | C |
| **Config** | `~/.config/sway/config` (i3 syntax) |
| **Ref** | https://swaywm.org |

```
  What Sway looks like:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │ ┌─────────────────────┐ ┌────────────────────────────┐  │
  │ │                     │ │                            │  │
  │ │   Terminal          │ │    Browser                 │  │
  │ │                     │ │                            │  │
  │ │   (plain, no blur)  │ │    (plain borders)         │  │
  │ │                     │ │                            │  │
  │ └─────────────────────┘ └────────────────────────────┘  │
  │                                                          │
  └──────────────────────────────────────────────────────────┘

  Clean. Simple. No animations. No blur. Just works.
  Same config syntax as i3 (X11 tiling WM).
```

> **Compared to Hyprland:** Sway is like a reliable old truck — gets the job done, never breaks. Hyprland is a sports car — beautiful, fast, more fun. 🏎️

---

### 📥 Niri

| | |
|---|---|
| **What** | A scrolling Wayland compositor — windows scroll horizontally instead of tiling in a grid. |
| **Why** | Unique, refreshing layout. Great for ultrawide monitors. Rust-powered. |
| **When** | When you're bored of traditional tiling and want something different. |
| **Made in** | Rust |
| **Config** | `~/.config/niri/config.kdl` |
| **Ref** | https://github.com/YaLTeR/niri |

```
  What Niri looks like (scrolling layout):

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │  ◄─────────── scroll horizontally ───────────────►       │
  │                                                          │
  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌────────┐     │
  │  │          │ │          │ │          │ │        │     │
  │  │  App 1   │ │  App 2   │ │  App 3   │ │ App 4  │     │
  │  │          │ │          │ │          │ │        │     │
  │  └──────────┘ └──────────┘ └──────────┘ └────────┘     │
  │                                                          │
  │  Only the focused column is fully visible.               │
  │  Others peek from the edges. ← → scroll with keyboard   │
  │                                                          │
  └──────────────────────────────────────────────────────────┘

  No vertical stacking. Everything scrolls left/right.
  Great for ultrawide monitors (21:9 or wider).
```

---

### 🏞️ River

| | |
|---|---|
| **What** | A minimal Wayland compositor — you write layouts in Zig or a config file. |
| **Why** | Extreme minimalism. You control everything programmatically. |
| **When** | When you want total control and don't mind coding your layout. |
| **Made in** | Zig |
| **Config** | `~/.config/river/init` (shell script) |
| **Ref** | https://github.com/riverwm/river |

```
  What River looks like:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │ ┌──────────────────────────────┐ ┌──────────────────┐   │
  │ │                              │ │                  │   │
  │ │         Main Window          │ │   Side Window    │   │
  │ │                              │ │                  │   │
  │ │                              │ │                  │   │
  │ └──────────────────────────────┘ └──────────────────┘   │
  │                                                          │
  └──────────────────────────────────────────────────────────┘

  Clean. Minimal. You define the layout rules yourself.
  Think of it as a blank canvas — you paint the tiling.
```

---

### 🌊 Wayfire

| | |
|---|---|
| **What** | A Wayland compositor with 3D effects — wobbly windows, cube desktop, expo zoom. |
| **Why** | Fun visual effects. Floating-window focused. Good for casual use. |
| **When** | When you want eye candy and don't care about tiling. |
| **Made in** | C++ |
| **Config** | `~/.config/wayfire.ini` |
| **Ref** | https://github.com/WayfireWM/wayfire |

```
  What Wayfire looks like (with effects enabled):

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │     ╭─────────────────────╮    ← wobbly window edges    │
  │     │                     │                             │
  │     │    Floating Window  │    ← windows float freely   │
  │     │                     │    ← no tiling               │
  │     ╰─────────────────────╯    ← jell-o physics         │
  │                                                          │
  │  🌀 3D cube when switching virtual desktops              │
  │  🔍 Expo zoom-out shows all windows at once              │
  │                                                          │
  └──────────────────────────────────────────────────────────┘

  Fun! But not great for productivity (floating = wasted space).
```

---

### 🏠 KWin (KDE Plasma)

| | |
|---|---|
| **What** | KDE Plasma's built-in compositor. Full desktop environment — file manager, settings, widgets, everything included. |
| **Why** | Everything works out of the box. Huge ecosystem. Best file manager (Dolphin). |
| **When** | When you want a complete desktop without building it yourself. |
| **Made in** | C++ |
| **Config** | GUI settings app + `~/.config/kwinrc` |
| **Ref** | https://kde.org/plasma-desktop |

```
  What KDE Plasma looks like:

  ┌──────────────────────────────────────────────────────────┐
  │  ┌─ Panel ───────────────────────────────────────────┐  │
  │  │ 🐧 Kickoff │ 📁 Dolphin │ 🌐 Firefox │ 🔊 │ 🕐 │  │
  │  └───────────────────────────────────────────────────┘  │
  │                                                          │
  │  ┌────────────────────────┐  ┌───────────────────────┐  │
  │  │                        │  │                       │  │
  │  │    Dolphin             │  │    System Settings    │  │
  │  │    (file manager)      │  │    (GUI configurator) │  │
  │  │                        │  │                       │  │
  │  └────────────────────────┘  └───────────────────────┘  │
  │                                                          │
  │  ┌─ Panel (bottom) ─────────────────────────────────┐   │
  │  │  📋 Task Manager  │  🗑️ System Tray  │  🕐 Clock │   │
  │  └───────────────────────────────────────────────────┘  │
  └──────────────────────────────────────────────────────────┘

  Full desktop. Taskbar, system tray, widgets, desktop icons.
  "Windows but better." Heavy but complete.
```

---

### 🏔️ Mutter (GNOME)

| | |
|---|---|
| **What** | GNOME's compositor. Simple, opinionated, touch-friendly. Default on Ubuntu/Fedora. |
| **Why** | Zero configuration needed. Clean design. Great for laptops/tablets. |
| **When** | When you just want to use your computer without tweaking. |
| **Made in** | C |
| **Config** | `dconf` / `gsettings` (no plain text config) |
| **Ref** | https://gitlab.gnome.org/GNOME/mutter |

```
  What GNOME looks like:

  ┌──────────────────────────────────────────────────────────┐
  │  Activities                                              │
  │                                                          │
  │                                                          │
  │          ┌────────────────────────┐                      │
  │          │                        │                      │
  │          │    Single App Window   │                      │
  │          │    (maximized by       │                      │
  │          │     default)           │                      │
  │          │                        │                      │
  │          └────────────────────────┘                      │
  │                                                          │
  │  ┌─ Top Bar ────────────────────────────────────────┐   │
  │  │  Activities │ App Name │ 🔊 │ 🔋 │ 🕐 │ ⚙️      │   │
  │  └──────────────────────────────────────────────────┘   │
  └──────────────────────────────────────────────────────────┘

  Minimal. One app at a time (by default). Activities overview.
  Touch-friendly. No title bars. Very opinionated design.
```

---

### 📊 Compositor Comparison Table

| Compositor | 🛠️ Language | Type | Animations | Blur | Tiling | Config | Difficulty |
|---|---|---|---|---|---|---|---|
| 🪟 **Hyprland** ★ | C++ | Tiling | ✅ Beautiful | ✅ Yes | ✅ Dynamic | Text file | Medium |
| 📐 Sway | C | Tiling | ❌ None | ❌ No | ✅ Manual | Text file | Easy |
| 📥 Niri | Rust | Scrolling | ✅ Yes | ✅ Yes | ✅ Scrolling | Text file | Medium |
| 🏞️ River | Zig | Tiling | ❌ Minimal | ❌ No | ✅ Manual | Shell script | Hard |
| 🌊 Wayfire | C++ | Floating | ✅ 3D effects | ✅ Yes | ❌ No | Text file | Easy |
| 🏠 KWin | C++ | Floating | ✅ Yes | ✅ Yes | ❌ No | GUI + text | Easy |
| 🏔️ Mutter | C | Floating | ✅ Yes | ✅ Yes | ❌ No | GUI only | Easy |

### 🤔 Which Should I Choose?

```
  Do you want a full desktop?
       │
       ├── YES → 🏠 KDE Plasma (most features) or 🏔️ GNOME (simplest)
       │
       └── NO → Do you want tiling (auto-arrange)?
                    │
                    ├── YES → Do you want beautiful animations?
                    │            │
                    │            ├── YES → 🪟 Hyprland ★ (what you have!)
                    │            │
                    │            └── NO → 📐 Sway (stable and plain)
                    │
                    └── NO → Do you want 3D effects?
                                 │
                                 ├── YES → 🌊 Wayfire
                                 │
                                 └── NO → Try 📥 Niri (scrolling is fun!)
```

---

## 3. Widget Engines (Bars, Panels, Lock Screen)

A **widget engine** draws everything that ISN'T a regular app window — your bar, panels, lock screen, notifications, and OSD popups (volume, brightness).

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│  WHAT IS A WIDGET ENGINE?                                       │
│                                                                  │
│  Your compositor (Hyprland) handles WINDOWS.                     │
│  Your widget engine handles the BAR, PANELS, LOCK SCREEN.       │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │ ⚡ Quickshell draws this:                                 │   │
│  │                                                          │   │
│  │ ┌── Top Bar ──────────────────────────────────────────┐ │   │
│  │ │  🐧 │ 1 2 3 │ ▓▓▓ │ Terminal │ 🔊 │  🕐          │ │   │
│  │ └────────────────────────────────────────────────────┘ │   │
│  │                                                          │   │
│  │  (Hyprland handles the windows underneath)               │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                                                  │
│  Quickshell = the "browser" that runs your bar "website"        │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

### ⚡ Quickshell ★ — Your Current Widget Engine

| | |
|---|---|
| **What** | A Qt/QML-based widget engine for Wayland. Renders bars, panels, and lock screens using QML (Qt's declarative UI language). |
| **Why** | Smooth animations, GPU-accelerated rendering, modern QML syntax, active development. Best looking bars run on Quickshell. |
| **When** | When you want beautiful, animated, modern-looking desktop widgets. |
| **Config** | Each shell (II, DMS, etc.) has its own config directory |
| **Ref** | https://quickshell.outfoxxed.me |

```
  Quickshell architecture:

  ┌──────────────────────────────────────────────────────────┐
  │  ⚡ QUICKSHELL (engine / runtime)                        │
  │                                                          │
  │  ┌────────────────────┐    ┌────────────────────┐       │
  │  │  QML FILES         │    │  PLUGINS           │       │
  │  │  (UI description)  │    │  (system info,     │       │
  │  │                    │    │   audio, network)  │       │
  │  └────────┬───────────┘    └────────┬───────────┘       │
  │           │                         │                    │
  │           └────────────┬────────────┘                    │
  │                        │                                 │
  │                        ▼                                 │
  │  ┌──────────────────────────────────────────────┐       │
  │  │  RENDERED OUTPUT (your bar, panels, etc.)    │       │
  │  └──────────────────────────────────────────────┘       │
  │                                                          │
  │  You don't run Quickshell directly — you run a CONFIG    │
  │  (like II or DMS) that tells Quickshell what to draw.    │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

> **💡 Analogy:** Quickshell is a web browser. II, DMS, etc. are websites you load in it. You can't browse two "websites" (configs) at once.

---

### 🎯 AGS (Aylur's GTK Shell)

| | |
|---|---|
| **What** | A TypeScript + GTK widget engine. Written by Aylur (also made the Cosmo theme). |
| **Why** | TypeScript is familiar to web developers. GTK integration is tight. Great for keyboard-centric setups. |
| **When** | When you prefer TypeScript over QML, or want tight GTK integration. |
| **Config** | TypeScript files in `~/.config/ags/` |
| **Ref** | https://github.com/Aylur/ags |

```
  AGS desktop:

  ┌──────────────────────────────────────────────────────────┐
  │  ┌── Top Bar (AGS) ──────────────────────────────────┐  │
  │  │  Workspace 1-10 │ Focused Window │ Systray │ Clock │  │
  │  └────────────────────────────────────────────────────┘  │
  │                                                          │
  │  ┌──────────────────────────────────────────────────┐   │
  │  │                Windows below                      │   │
  │  └──────────────────────────────────────────────────┘   │
  └──────────────────────────────────────────────────────────┘

  Looks similar to Quickshell bars, but uses GTK widgets + TypeScript.
  More "developer-focused" — you code your bar.
```

---

### 🐛 Eww (Elkowar's Wacky Widgets)

| | |
|---|---|
| **What** | An older widget engine using YAML config. One of the first Wayland bar frameworks. |
| **Why** | Simple YAML syntax. Good for basic bars. Pioneered the Wayland widget space. |
| **When** | For very simple bars or if you want a lightweight, no-frills setup. Being superseded by newer options. |
| **Config** | `~/.config/eww/eww.yuck` + `eww.scss` |
| **Ref** | https://github.com/elkowar/eww |

```
  Eww bar:

  ┌──────────────────────────────────────────────────────────┐
  │  ┌── Eww Bar ────────────────────────────────────────┐  │
  │  │  1 2 3 4 │ Music: Song Name │ 🔊 70% │ 🕐 3:45  │  │
  │  └────────────────────────────────────────────────────┘  │
  │                                                          │
  │  Simple but limited. No lock screen, no panels.          │
  │  Uses .yuck + .scss config (unique syntax).              │
  └──────────────────────────────────────────────────────────┘
```

> **Note:** Eww was the OG but is showing its age. Quickshell and AGS have largely replaced it.

---

### 🧵 Fabric

| | |
|---|---|
| **What** | A newer Python-based widget engine for Wayland. |
| **Why** | Python is easy to learn. Good for people who want to write their bar in Python. |
| **When** | When you prefer Python and want something newer/lighter than Eww. |
| **Config** | Python files in `~/.config/fabric/` |
| **Ref** | https://github.com/Fabric-Development/fabricpy |

```
  Fabric bar:

  ┌──────────────────────────────────────────────────────────┐
  │  ┌── Fabric Bar ──────────────────────────────────────┐ │
  │  │  [1] [2] [3]  │  My App  │  🔊  │  🔋  │  3:45   │ │
  │  └────────────────────────────────────────────────────┘ │
  │                                                          │
  │  Python-powered bar. Still young, actively developed.    │
└──────────────────────────────────────────────────────────┘
```

---

### 🧱 Waybar

| | |
|---|---|
| **What** | The simplest bar — just a bar, no panels, no lock screen, no extras. |
| **Why** | Dead simple. Fast. CSS-like styling. One config file. No framework dependency. |
| **When** | When you just want a bar and nothing else. Quick setup. |
| **Config** | `~/.config/waybar/config.jsonc` + `style.css` |
| **Ref** | https://github.com/Alexays/Waybar |

```
  Waybar:

  ┌──────────────────────────────────────────────────────────┐
  │  ┌── Waybar ──────────────────────────────────────────┐ │
  │  │  1 2 3  │  Terminal  │  🔊  │  📶  │  🔋  │ 3:45  │ │
  │  └────────────────────────────────────────────────────┘ │
  │                                                          │
  │  That's it. That's the whole thing. No panels,          │
  │  no lock screen, no notifications. Just a bar.          │
  │                                                          │
  │  Styled with CSS (like a website):                       │
  │  window#waybar { background: rgba(0,0,0,0.8); }         │
  └──────────────────────────────────────────────────────────┘
```

> **Waybar vs Quickshell:** Waybar is a bar. Quickshell is a *widget engine* that can make bars, panels, lock screens, notifications, and anything else you can imagine.

---

### 📊 Widget Engine Comparison

| Engine | Language | Bars | Lock Screen | Panels | Animations | Difficulty |
|---|---|---|---|---|---|---|
| ⚡ **Quickshell** ★ | QML | ✅ | ✅ | ✅ | ✅ Smooth | Medium |
| 🎯 AGS | TypeScript | ✅ | ✅ | ✅ | ✅ Yes | Medium |
| 🧱 Waybar | C++ (config: JSON/CSS) | ✅ | ❌ | ❌ | ❌ Minimal | Easy |
| 🐛 Eww | C++ (config: YAML) | ✅ | ❌ | ❌ | ❌ No | Easy |
| 🧵 Fabric | Python | ✅ | ❌ | ✅ | ✅ Yes | Medium |

---

## 4. Quickshell Configs (Shells/Bars)

These are **desktop shells** — complete configurations that run on the Quickshell engine. Each one gives your desktop a completely different look and feature set.

```
┌──────────────────────────────────────────────────────────────┐
│  QUICKSHELL (engine) is like a web browser.                  │
│                                                              │
│  The configs below are like different WEBSITES.              │
│  You load ONE at a time — you can't run II and DMS together.│
│                                                              │
│  ⚡ Quickshell + 🎯 II config   = Material You desktop      │
│  ⚡ Quickshell + 🌸 Caelestia   = Soft pastel desktop       │
│  ⚡ Quickshell + 🌑 DMS         = Minimalist dark desktop   │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

### 🎯 II (Illogical Impulse) ★ — Your Current Shell

| | |
|---|---|
| **What** | A full Material You desktop shell — bar, side panel, notifications, lock screen, music player, system monitor, all in one. |
| **Why** | The most feature-complete Quickshell config available. 3 visual modes. Material You design language. Nepali calendar (Alt+N). |
| **When** | When you want a full, beautiful, futuristic desktop with everything built in. |
| **Aesthetic** | Material You (like Android 12+). Rounded shapes. Vibrant colors from wallpaper. Frosted glass. |
| **Ref** | https://ii.clsty.link/en/ii-qs/01setup/ |

```
  II Top Bar Mode:

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── II Top Bar ──────────────────────────────────────────┐ │
  │  │  🐧 │ ❶ ❷ ❸ ❹ │ ▓▓▓▓▓ │ Terminal  │ 📁 ~ │ 🔊 │ 🕐 │ │
  │  └────────────────────────────────────────────────────────┘ │
  │  ┌──────────────────────────────────────────────────────┐   │
  │  │                                                      │   │
  │  │              Your Windows Here                       │   │
  │  │              (tiled by Hyprland)                     │   │
  │  │                                                      │   │
  │  └──────────────────────────────────────────────────────┘   │
  └──────────────────────────────────────────────────────────────┘

  II Side Bar Mode:

  ┌──────────────────────────────────────────────────────────────┐
  │ ┌──────┐  ┌──────────────────────────────────────────────┐  │
  │ │ 🐧   │  │                                              │  │
  │ │ ❶    │  │              Your Windows Here               │  │
  │ │ ❷    │  │                                              │  │
  │ │ ❸    │  │                                              │  │
  │ │──────│  │                                              │  │
  │ │ 📁   │  │                                              │  │
  │ │ 🔊   │  │                                              │  │
  │ │ 🕐   │  │                                              │  │
  │ └──────┘  └──────────────────────────────────────────────┘  │
  └──────────────────────────────────────────────────────────────┘

  II Waffle Mode:

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── Waffle Bar ─────────────────────────────────────────┐  │
  │  │  ⓿ │ ❶ ❷ ❸ │  4  │  🔊  │  📶  │  🔋  │  🕐  │ 📋  │  │
  │  └────────────────────────────────────────────────────────┘  │
  └──────────────────────────────────────────────────────────────┘

  Features: blur 🔮 · transparency 🫥 · music widget 🎵 ·
            notifications 🔔 · system monitor 📊 · Nepali calendar 📅
```

**Config file:** `~/.config/illogical-impulse/config.json`
**Switch modes:** Change `"panelFamily"` between `"ii"` and `"waffle"`, and `"vertical"` between `true`/`false`.

---

### 🌸 Caelestia

| | |
|---|---|
| **What** | A soft, pastel-colored Material You shell. Like II but gentler colors — think Android's Material You with soft lavender, mint, and peach tones. |
| **Why** | Beautiful soft aesthetic. Less "techy" than II. Great for people who find II too dark/intense. |
| **When** | When you want Material You design but with calming, pastel colors. |
| **Aesthetic** | Soft pastels. Frosted glass with light tints. Gentle rounded corners. Like a watercolor painting of Android. |
| **Ref** | https://github.com/niceDev0908/caelestia |

```
  Caelestia bar:

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── Caelestia Bar ──────────────────────────────────────┐  │
  │  │  🐧 │ 1 2 3 │ ▒▒▒ │ Terminal │ 🔊 │ 🕐              │  │
  │  └────────────────────────────────────────────────────────┘  │
  │                                                              │
  │  Colors: lavender (#E8DEF8) · mint (#A8E6CF) · peach (#FFD3B6)│
  │  Soft shadows. Frosted glass. Pastel everything.            │
  │  Material You but make it cozy ☁️                            │
  └──────────────────────────────────────────────────────────────┘
```

---

### 🌑 DMS (Dank Material Shell)

| | |
|---|---|
| **What** | A minimalist, dark Material Design shell. Clean and stripped down — just what you need. |
| **Why** | Less bloat than II. Dark, clean, Material aesthetic. Good if you want less on screen. |
| **When** | When you want a clean, dark desktop without II's extra features. |
| **Aesthetic** | Dark Material Design. Clean lines. Minimal widgets. Muted colors. "Dank" = dark + clean. |
| **Ref** | https://github.com/niceDev0908/dms |

```
  DMS bar:

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── DMS Bar ────────────────────────────────────────────┐  │
  │  │  ⓿ │ ❶ ❷ │  ⬛  │  Terminal  │  🔊  │  📶  │  🕐  │  │  │
  │  └────────────────────────────────────────────────────────┘  │
  │                                                              │
  │  Dark background. Clean workspace dots. Minimal info.        │
  │  No clutter. Just essentials. 🌑                             │
  └──────────────────────────────────────────────────────────────┘

  Launch: quickshell --path /usr/share/quickshell/dms/shell.qml
```

---

### 🤖 SNRY Shell

| | |
|---|---|
| **What** | A Go + QML shell with an AI daemon backend. The bar communicates with a Go service that provides system info, AI features, and smart suggestions. |
| **Why** | AI-powered features. Go backend means fast system queries. Modern architecture. |
| **When** | When you want AI integration in your desktop shell. |
| **Aesthetic** | Clean, modern, with subtle AI-powered widgets that adapt to your usage. |
| **Architecture** | QML frontend + Go daemon backend (two processes talking to each other) |

```
  SNRY Shell architecture:

  ┌──────────────────────────────────────────────────────────────┐
  │  🤖 SNRY SHELL                                              │
  │                                                              │
  │  ┌── QML Frontend ──────┐    ┌── Go Daemon ──────────────┐ │
  │  │                       │    │                           │ │
  │  │  Bar · Panels · UI    │◄──►│  System info · AI · Smart │ │
  │  │  (what you see)       │    │  suggestions · Monitors   │ │
  │  │                       │    │  (background service)     │ │
  │  └───────────────────────┘    └───────────────────────────┘ │
  │                                                              │
  │  Go handles the heavy lifting. QML handles the pretty UI.   │
  └──────────────────────────────────────────────────────────────┘
```

---

### 🎨 Lyne Dots

| | |
|---|---|
| **What** | A custom QML bar with 11 built-in themes and a wallpaper picker. Focus on visual variety. |
| **Why** | 11 themes out of the box — switch looks instantly. Built-in wallpaper management. |
| **When** | When you want variety and easy theme switching without editing config files. |
| **Aesthetic** | Varies by theme — can be minimal, colorful, frosted, dark, light. 11 options to pick from. |
| **Ref** | https://github.com/niceDev0908/lyne-dots |

```
  Lyne Dots (Theme 1 - Dark):

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── Lyne Bar ──────────────────────────────────────────┐   │
  │  │  🎨 │ 1 2 3 4 5 │ ▓▓▓ │ Terminal │ 📁 │ 🔊 │ 🕐   │   │
  │  └────────────────────────────────────────────────────────┘  │
  └──────────────────────────────────────────────────────────────┘

  Lyne Dots (Theme 7 - Pastel):

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── Lyne Bar ──────────────────────────────────────────┐   │
  │  │  🎨 │ ● ● ● ○ ○ │ ▒▒▒ │ Terminal │ 📁 │ 🔊 │ 🕐   │   │
  │  └────────────────────────────────────────────────────────┘  │
  └──────────────────────────────────────────────────────────────┘

  11 themes built-in. Switch with a click.
  Also has a wallpaper picker — browse and set wallpapers from the bar.
```

---

### 🏎️ Vroomies

| | |
|---|---|
| **What** | A clean, minimal shell with an anime aesthetic. No bloat — just the essentials with style. |
| **Why** | Clean and fast. Anime-styled widgets. "No bloat" philosophy. |
| **When** | When you want minimal with personality. Less is more. |
| **Aesthetic** | Clean lines. Anime-inspired. Minimalist. Fast. |

```
  Vroomies bar:

  ┌──────────────────────────────────────────────────────────────┐
  │  ┌── Vroomies ──────────────────────────────────────────┐   │
  │  │  1 2 3 │ Terminal │ 🔊 │ 🕐                          │   │
  │  └────────────────────────────────────────────────────────┘  │
  │                                                              │
  │  Very clean. Almost nothing on screen. Speed over features.  │
  └──────────────────────────────────────────────────────────────┘
```

---

### 🌌 Apertura

| | |
|---|---|
| **What** | A shell with xray/see-through blur effects and a clean, futuristic look. |
| **Why** | Unique xray blur aesthetic. Clean, futuristic design. Great for glassmorphism fans. |
| **When** | When you want your desktop to look like it's made of frosted glass. |
| **Aesthetic** | Xray blur (see-through frosted glass). Clean lines. Futuristic. Glassmorphism. |

```
  Apertura bar:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   │
  │  ░  1  2  3 │ Terminal │ 🔊 │ 🕐  ░  ← xray blur effect   │
  │  ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   │
  │                                                              │
  │  You can see a HINT of the wallpaper through the bar.       │
  │  Frosted glass effect. Futuristic vibe. 🌌                   │
  └──────────────────────────────────────────────────────────────┘
```

---

### 📊 Shell Comparison Table

| Shell | Aesthetic | Features | Nepali Cal | Difficulty |
|---|---|---|---|---|
| 🎯 **II** ★ | Material You, futuristic | Full suite (bar + panels + lock + notif) | ✅ Alt+N | Easy (config.json) |
| 🌸 Caelestia | Soft pastels | Full suite (like II) | ❌ | Easy |
| 🌑 DMS | Dark minimalist | Full suite (lighter) | ❌ | Easy |
| 🤖 SNRY Shell | Modern, AI | Full suite + AI daemon | ❌ | Hard (Go + QML) |
| 🎨 Lyne Dots | 11 themes | Bar + wallpaper picker | ❌ | Easy |
| 🏎️ Vroomies | Clean, anime | Minimal bar | ❌ | Easy |
| 🌌 Apertura | Xray glass | Clean bar | ❌ | Easy |

---

## 5. Terminals

A **terminal emulator** is the window that lets you talk to your shell (Fish, Zsh, Bash) via text. It renders text on screen and handles keyboard input.

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│  WHAT IS A TERMINAL?                                        │
│                                                              │
│  ┌────────────────────────────────────┐                     │
│  │  Terminal Emulator (Kitty)         │ ← The WINDOW        │
│  │  ┌────────────────────────────┐   │                     │
│  │  │  Shell (Fish)              │   │ ← The INTERPRETER   │
│  │  │  fish ➜ ls                 │   │                     │
│  │  │  Documents  Downloads  ... │   │                     │
│  │  │  fish ➜ █                  │   │                     │
│  │  └────────────────────────────┘   │                     │
│  └────────────────────────────────────┘                     │
│                                                              │
│  Terminal = the window that shows text                       │
│  Shell    = the program that interprets your commands        │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

### 🖥️ Kitty ★ — Your Current Terminal

| | |
|---|---|
| **What** | A fast, GPU-accelerated terminal emulator with tabs, splits, image rendering, and "kittens" (plugins). |
| **Why** | GPU rendering = smooth scrolling and fast redraws. Tabs and splits built-in. Image display in terminal. Huge plugin ecosystem. |
| **When** | When you want a feature-rich, fast terminal that "just works" with great defaults. |
| **Config** | `~/.config/kitty/kitty.conf` |
| **Ref** | https://sw.kovidgoyal.net/kitty |

```
  Kitty terminal:

  ┌──────────────────────────────────────────────────────────────┐
  │  Kitty ─ fish                                         ─ □ ✕ │
  ├──────────────────────────────────────────────────────────────┤
  │                                                              │
  │  fish ➜ neofetch                                           │
  │                                                              │
  │       🐧        user@arch                                   │
  │      /    \      ──────────                                 │
  │     /      \     OS: Arch Linux x86_64                      │
  │    /  🐧    \    WM: Hyprland                               │
  │   /          \   Shell: fish 5.9                            │
  │  /            \  Terminal: Kitty                            │
  │                                                              │
  │  fish ➜ █                                                   │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  Features: tabs (Ctrl+Shift+T) · splits (Ctrl+Shift+Enter) ·
            image preview · kittens (plugins) · ligatures · themes
```

**Kitty features:**
- 🖼️ Display images directly in terminal (yes, actual images!)
- 📑 Tabs built-in (no tmux needed)
- 🪟 Split panes (horizontal/vertical)
- 🔌 "Kittens" — plugin system (diff viewer, file picker, etc.)
- ✨ GPU-accelerated rendering
- 🎨 Huge theme library

---

### ⚡ Alacritty

| | |
|---|---|
| **What** | A minimal, blazing-fast GPU-accelerated terminal. No tabs, no splits, just pure speed. |
| **Why** | The fastest terminal available. Simple YAML config. Does one thing perfectly. |
| **When** | When you want maximum speed and minimal overhead. Pair with tmux for tabs/splits. |
| **Config** | `~/.config/alacritty/alacritty.toml` |
| **Ref** | https://alacritty.org |

```
  Alacritty terminal:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  $ neofetch                                                 │
  │       🐧        user@arch                                   │
  │      /    \      OS: Arch Linux                             │
  │     /      \     Shell: fish                                │
  │    /          \  Terminal: Alacritty                         │
  │                                                              │
  │  $ █                                                        │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  No tabs. No title bar (Hyprland draws it). Just text, fast.
  Config is a simple TOML file.
```

> **Alacritty vs Kitty:** Alacritty is a sports car (fast, stripped down). Kitty is a luxury sedan (fast + features).

---

### 📟 WezTerm

| | |
|---|---|
| **What** | A GPU-accelerated terminal with a built-in multiplexer (tabs + splits), Lua config, and insane customizability. |
| **Why** | Built-in multiplexer means no tmux needed. Lua config = program your terminal. Great font rendering. |
| **When** | When you want maximum power — multiplexer + terminal in one, with Lua scripting. |
| **Config** | `~/.config/wezterm/wezterm.lua` |
| **Ref** | https://wezfurlong.org/wezterm |

```
  WezTerm with built-in multiplexer:

  ┌──────────────────────────────────────────────────────────────┐
  │  WezTerm                                                    │
  ├────────────────────────────────┬─────────────────────────────┤
  │                                │                             │
  │  fish ➜ nvim main.py           │  fish ➜ cargo build         │
  │                                │                             │
  │  (editor pane)                 │  (build pane)               │
  │                                │                             │
  ├────────────────────────────────┴─────────────────────────────┤
  │  fish ➜ █                                                   │
  └──────────────────────────────────────────────────────────────┘

  Tabs + splits built-in. Configured with Lua (a real programming language).
  You can write logic in your terminal config! 🤯
```

---

### 👻 Ghostty

| | |
|---|---|
| **What** | A new, modern GPU-accelerated terminal from Mitchell Hashimoto (creator of Terraform/Vagrant). Native UI. |
| **Why** | Beautiful native rendering. Fast startup. Clean design. Made by someone who knows developer tools. |
| **When** | When you want a modern, well-designed terminal that feels native to your OS. |
| **Config** | `~/.config/ghostty/config` |
| **Ref** | https://ghostty.org |

```
  Ghostty terminal:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  $ fish                                                     │
  │  fish ➜ neofetch                                            │
  │       🐧        user@arch                                   │
  │      /    \      OS: Arch Linux                             │
  │     /      \     Terminal: Ghostty                          │
  │                                                              │
  │  fish ➜ █                                                   │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  Clean, native, fast. The "new kid on the block" that's gaining fast.
```

---

### 🦶 Foot

| | |
|---|---|
| **What** | A minimal, Wayland-native terminal. The lightest option — tiny binary, fast startup, Wayland-first. |
| **Why** | The fastest startup time. Smallest memory footprint. Pure Wayland (no X11 baggage). |
| **When** | When you want the absolute lightest terminal. Great for old hardware or minimal setups. |
| **Config** | `~/.config/foot/foot.ini` |
| **Ref** | https://codeberg.org/dnkl/foot |

```
  Foot terminal:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  $ echo "I am the lightest terminal on Wayland"             │
  │  I am the lightest terminal on Wayland                      │
  │  $ █                                                        │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  Tiny. Fast. No tabs, no splits, no images, no extras.
  Just renders text, as fast as possible.
```

---

### 📊 Terminal Comparison

| Terminal | 🚀 Speed | Tabs | Splits | Images | Config | Difficulty |
|---|---|---|---|---|---|---|
| 🖥️ **Kitty** ★ | ⚡ Fast | ✅ Built-in | ✅ Built-in | ✅ Yes | Plain text | Easy |
| ⚡ Alacritty | ⚡⚡ Fastest | ❌ (use tmux) | ❌ (use tmux) | ❌ No | TOML | Easy |
| 📟 WezTerm | ⚡ Fast | ✅ Built-in | ✅ Built-in | ✅ Yes | Lua (powerful) | Medium |
| 👻 Ghostty | ⚡ Fast | ✅ Built-in | ✅ Built-in | ✅ Yes | Plain text | Easy |
| 🦶 Foot | ⚡⚡ Fastest | ❌ | ❌ | ❌ No | INI | Easy |

### 🤔 Which Should I Choose?

```
  Do you need tabs and splits in the terminal itself?
       │
       ├── YES → Do you want image display in terminal?
       │            │
       │            ├── YES → 🖥️ Kitty ★ or 📟 WezTerm
       │            │
       │            └── NO → 🖥️ Kitty ★
       │
       └── NO → Pair a minimal terminal with tmux:
                │
                ├── Want the fastest? → 🦶 Foot or ⚡ Alacritty
                │
                └── Want native feel? → 👻 Ghostty
```

---

## 6. Shells

A **shell** is the program that runs inside your terminal. It interprets your commands, provides autocomplete, manages your environment variables, and runs scripts.

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│  WHAT IS A SHELL?                                           │
│                                                              │
│  ┌── Terminal (Kitty) ─────────────────────────────────┐   │
│  │                                                      │   │
│  │  ┌── Shell (Fish) ──────────────────────────────┐   │   │
│  │  │                                              │   │   │
│  │  │  fish ➜ ls          ← you type a command     │   │   │
│  │  │  Documents  ...      ← shell runs it          │   │   │
│  │  │  fish ➜ git sta█     ← autosuggestion (grey)  │   │   │
│  │  │  fish ➜ git status   ← press Right to accept  │   │   │
│  │  │                                              │   │   │
│  │  └──────────────────────────────────────────────┘   │   │
│  │                                                      │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                              │
│  Terminal = the window you see                               │
│  Shell    = the brain inside the window                      │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

### 🐟 Fish ★ — Your Current Shell

| | |
|---|---|
| **What** | A user-friendly shell with autosuggestions, syntax highlighting, and web-based config editor. No configuration needed — works great out of the box. |
| **Why** | Autosuggestions save time (press Right arrow to accept). Syntax highlighting shows errors before you run. Web UI for config. |
| **When** | When you want a shell that "just works" with zero setup. Best for daily use. |
| **Config** | `~/.config/fish/config.fish` |
| **Ref** | https://fishshell.com |

```
  Fish in action:

  ┌──────────────────────────────────────────────────────────────┐
  │  fish ➜ git sta█                                            │
  │                  ▲▲▲                                         │
  │                  grey text = autosuggestion                  │
  │                  (press Right arrow to accept)               │
  │                                                              │
  │  fish ➜ git status                                          │
  │  On branch main                                             │
  │  nothing to commit, working tree clean                      │
  │                                                              │
  │  fish ➜ cta█                                                │
  │       ▲▲▲▲                                                  │
  │       RED = you made a typo! (syntax highlighting)          │
  │                                                              │
  │  fish ➜ cat █                                               │
  │               ▲                                              │
  │               GREEN = file exists (tab completion)           │
  └──────────────────────────────────────────────────────────────┘

  No config needed. Just works. Beautiful by default.
  Web config editor: fish_config (type it in terminal)
```

**Fish features:**
- 🔮 Autosuggestions (type part of a command, see the rest in grey)
- 🎨 Syntax highlighting (commands turn green when valid, red when invalid)
- 🌐 Web-based config editor (`fish_config` command)
- 📝 Tab completion that actually helps
- 🔀 Syntax: `set -gx PATH $PATH /new/path` (different from Bash)

---

### 🐚 Zsh

| | |
|---|---|
| **What** | The most popular alternative shell. Highly customizable with plugins, themes, and frameworks like Oh-My-Zsh. |
| **Why** | Huge plugin ecosystem. Oh-My-Zsh makes setup easy. Bash-compatible (runs all Bash scripts). |
| **When** | When you want customization and don't mind configuring. If you're coming from Bash. |
| **Config** | `~/.zshrc` |
| **Ref** | https://www.zsh.org |

```
  Zsh with Oh-My-Zsh:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  ┌─ Oh-My-Zsh Theme ─────────────────────────────────────┐ │
  │  │  ➜ ~ git:(main) ✗ neofetch                            │ │
  │  └────────────────────────────────────────────────────────┘ │
  │                                                              │
  │  Features:                                                   │
  │  - Git branch shown in prompt                                │
  │  - Plugins: syntax-highlighting, autosuggestions, etc.      │
  │  - 200+ themes to choose from                                │
  │  - Bash-compatible (mostly)                                  │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘
```

> **Fish vs Zsh:** Fish works out of the box (zero config). Zsh needs Oh-My-Zsh to feel similar. Fish has slightly different syntax. Both are great.

---

### 💣 Bash

| | |
|---|---|
| **What** | The default shell on virtually every Linux system. Basic, everywhere, boring but reliable. |
| **Why** | It's installed everywhere. Every script assumes Bash. You can't avoid it entirely. |
| **When** | When you're writing scripts (for compatibility). Not great for daily interactive use compared to Fish/Zsh. |
| **Config** | `~/.bashrc` |
| **Ref** | https://www.gnu.org/software/bash |

```
  Bash:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  [user@arch ~]$ ls                                          │
  │  Documents  Downloads  Music  Pictures  Videos               │
  │  [user@arch ~]$ █                                           │
  │                                                              │
  │  Basic. No autosuggestions. No syntax highlighting.         │
  │  Just you and the command line. Raw and unfiltered.         │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  The default. Good for scripts. Boring for daily use.
  Upgrading to Fish or Zsh is the first thing most people do.
```

---

### 🥜 Nushell

| | |
|---|---|
| **What** | A modern shell that treats everything as structured data (tables, not text). Written in Rust. |
| **Why** | Output is a TABLE, not raw text. `ls` shows a table with columns (name, size, date). Revolutionary concept. |
| **When** | When you want structured data processing in your shell. Great for data analysis. |
| **Config** | `~/.config/nushell/config.nu` |
| **Ref** | https://www.nushell.sh |

```
  Nushell:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  ───────────────────────────────────────────────            │
  │  │ name        │ type    │ size      │ modified     │       │
  │  ╞═════════════╪═════════╪═══════════╪══════════════╡       │
  │  │ Documents   │ dir     │ 4.0 KB    │ 2 hours ago  │       │
  │  │ Downloads   │ dir     │ 4.0 KB    │ 1 day ago    │       │
  │  │ image.png   │ file    │ 2.3 MB    │ 3 days ago   │       │
  │  │ script.sh   │ file    │ 1.2 KB    │ today        │       │
  │  ───────────────────────────────────────────────            │
  │                                                              │
  │  ls returns a TABLE. You can filter/sort like SQL:           │
  │  ls | where type == "file" | sort-by size                    │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  Revolutionary. Data tables instead of text streams.
  Different syntax from Bash (takes getting used to).
```

---

### 🧬 Elvish

| | |
|---|---|
| **What** | A scripting-friendly shell focused on being a good programming language, not just a command interpreter. |
| **Why** | Shell scripting that doesn't suck. Structured data (like Nushell). Great for writing complex scripts. |
| **When** | When you write a lot of shell scripts and want a real language to do it in. |
| **Config** | `~/.config/elvish/rc.elv` |
| **Ref** | https://elv.sh |

```
  Elvish:

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  ~> ls                                                       │
  │  ▶ dir   Documents  4.0 KB                                  │
  │  ▶ dir   Downloads  4.0 KB                                  │
  │  ▶ file  script.sh  1.2 KB                                  │
  │                                                              │
  │  Structured output (like Nushell).                           │
  │  Shell scripting that's actually pleasant.                   │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘
```

---

### 📊 Shell Comparison

| Shell | 🎨 Syntax Highlight | 🔮 Autosuggestions | 📊 Structured Data | 📝 Bash Compatible | Difficulty |
|---|---|---|---|---|---|
| 🐟 **Fish** ★ | ✅ Built-in | ✅ Built-in | ❌ No | ❌ Different syntax | Easy |
| 🐚 Zsh | ✅ (plugin) | ✅ (plugin) | ❌ No | ✅ Mostly | Easy |
| 💣 Bash | ❌ No | ❌ No | ❌ No | ✅ (it IS Bash) | Easy |
| 🥜 Nushell | ✅ Built-in | ✅ Built-in | ✅ Tables! | ❌ No | Medium |
| 🧬 Elvish | ✅ Built-in | ✅ Built-in | ✅ Yes | ❌ No | Medium |

---

## 7. Launchers

A **launcher** is your keyboard-driven Start menu. Press a shortcut → type the app name → press Enter → it opens. Way faster than clicking through menus.

```
┌──────────────────────────────────────────────────────────────┐
│                                                              │
│  HOW A LAUNCHER WORKS:                                      │
│                                                              │
│  1. You press Super+D (or whatever shortcut)                │
│  2. A text input appears on screen                           │
│  3. You type "fire" (partial name)                          │
│  4. It shows matching apps:                                  │
│                                                              │
│     ┌──────────────────────────┐                            │
│     │  🔍 fire█                │  ← your input              │
│     ├──────────────────────────┤                            │
│     │  🌐 Firefox              │  ← match 1 (selected)      │
│     │  📧 Thunderbird          │  ← match 2                 │
│     │  🔥 Firejail             │  ← match 3                 │
│     └──────────────────────────┘                            │
│                                                              │
│  5. Press Enter → opens Firefox                              │
│                                                              │
│  Total time: ~1 second. Much faster than mouse navigation.  │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

### 🔍 Fuzzel ★ — Your Current Launcher

| | |
|---|---|
| **What** | A fast, Wayland-native application launcher. Simple dmenu-like interface. |
| **Why** | Wayland-native (no X11 dependency). Blazing fast. Simple config. Looks clean. |
| **When** | When you want a fast, simple launcher that works perfectly on Wayland. |
| **Config** | `~/.config/fuzzel/fuzzel.ini` |
| **Ref** | https://codeberg.org/dnkl/fuzzel |

```
  Fuzzel in action:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  🔍 term█                │                    │
  │         ├──────────────────────────┤                    │
  │         │  🖥️ kitty                │                    │
  │         │  📟 foot                 │                    │
  │         │  ⚡ alacritty            │                    │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  Simple. Clean. Fast. No extra features needed.          │
  └──────────────────────────────────────────────────────────┘

  Wayland-native. No X11. Minimal. Does its job perfectly.
```

---

### 🌟 Rofi

| | |
|---|---|
| **What** | The most feature-rich launcher. Can be a app launcher, window switcher, file browser, password manager, and more. |
| **Why** | Insanely customizable. Can do almost anything. Huge community, tons of themes. |
| **When** | When you want maximum flexibility and don't mind a slightly heavier launcher. |
| **Config** | `~/.config/rofi/config.rasi` |
| **Ref** | https://github.com/Davatorium/rofi |

```
  Rofi modes:

  App Launcher:                    Window Switcher:
  ┌──────────────────────────┐    ┌──────────────────────────┐
  │  🔍 fire█                │    │  🔍 █                     │
  ├──────────────────────────┤    ├──────────────────────────┤
  │  🌐 Firefox              │    │  🪟 Terminal — fish       │
  │  📧 Thunderbird          │    │  🪟 Browser — Google      │
  └──────────────────────────┘    │  🪟 Files — Dolphin       │
                                  └──────────────────────────┘

  SSH Launcher:                   File Browser:
  ┌──────────────────────────┐    ┌──────────────────────────┐
  │  🔍 server█              │    │  🔍 ~/Doc█                │
  ├──────────────────────────┤    ├──────────────────────────┤
  │  🖥️ server1.example.com  │    │  📁 Documents             │
  │  🖥️ server2.example.com  │    │  📄 document.pdf         │
  └──────────────────────────┘    └──────────────────────────┘

  Modes: drun (apps), window, ssh, filebrowser, and more.
  Themes: hundreds available.
```

---

### 📋 Wofi

| | |
|---|---|
| **What** | A Wayland-native GTK launcher. Similar to Rofi but built for Wayland. |
| **Why** | GTK-based (looks native on GTK desktops). Wayland-native. Simple config. |
| **When** | When you want a Wayland-native launcher with GTK styling. |
| **Config** | `~/.config/wofi/config` + `style.css` |
| **Ref** | https://hg.sr.ht/~scoopta/wofi |

```
  Wofi:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  🔍 fire█                │                    │
  │         ├──────────────────────────┤                    │
  │         │  🌐 Firefox              │                    │
  │         │  📧 Thunderbird          │                    │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  GTK-styled. Wayland-native. Similar to Rofi but        │
  │  built specifically for Wayland.                         │
  └──────────────────────────────────────────────────────────┘
```

---

### 🎯 Tofi

| | |
|---|---|
| **What** | An extremely minimal, fast launcher. Bare bones — just text input and matching. |
| **Why** | The fastest launcher. Tiny binary. Almost no config. Pure speed. |
| **When** | When you want the absolute minimal launcher. No frills, just function. |
| **Config** | `~/.config/tofi/config` |
| **Ref** | https://github.com/philj56/tofi |

```
  Tofi:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  fire█                   │  ← no icon,        │
  │         ├──────────────────────────┤    just text        │
  │         │  firefox                 │                     │
  │         │  thunderbird             │                     │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  No icons. No theme. Just text matching.                 │
  │  The absolute fastest option.                            │
  └──────────────────────────────────────────────────────────┘
```

---

### 🎮 Anyrun

| | |
|---|---|
| **What** | A KRunner-like launcher — combines app launching, calculation, web search, and more in one box. |
| **Why** | Like KDE's KRunner but for Wayland. Multiple "runners" in one launcher. |
| **When** | When you want a Swiss Army knife launcher that does everything. |
| **Config** | `~/.config/anyrun/config.ron` |
| **Ref** | https://github.com/Kirotwal/anyrun |

```
  Anyrun:

  ┌──────────────────────────────────────────────────────────┐
  │                                                          │
  │         ┌──────────────────────────┐                    │
  │         │  🔍 █                     │                    │
  │         ├──────────────────────────┤                    │
  │         │  📱 Apps                  │  ← app launcher   │
  │         │  🔢 calc: 2+2 = 4        │  ← calculator     │
  │         │  🌐 Search: "weather"    │  ← web search      │
  │         │  📁 Files: readme.md     │  ← file finder     │
  │         │  💻 Shell: ls -la        │  ← shell command   │
  │         └──────────────────────────┘                    │
  │                                                          │
  │  Everything in one launcher. Like KDE KRunner.           │
  └──────────────────────────────────────────────────────────┘
```

---

### 📊 Launcher Comparison

| Launcher | ⚡ Speed | 🎨 Theming | 🔧 Features | Wayland Native | Difficulty |
|---|---|---|---|---|---|
| 🔍 **Fuzzel** ★ | ⚡⚡ Fast | Basic (config) | Apps only | ✅ Yes | Easy |
| 🌟 Rofi | ⚡ Fast | ✅ Huge (CSS) | Everything | ✅ (XWayland) | Easy |
| 📋 Wofi | ⚡ Fast | ✅ GTK CSS | Apps | ✅ Yes | Easy |
| 🎯 Tofi | ⚡⚡⚡ Fastest | Minimal | Apps only | ✅ Yes | Easy |
| 🎮 Anyrun | ⚡ Fast | ✅ Theming | Everything | ✅ Yes | Medium |

---

## 8. File Managers

A **file manager** lets you browse, copy, move, and delete files with a visual interface (GUI) or text interface (TUI).

---

### 📁 Dolphin ★ — Your Current File Manager

| | |
|---|---|
| **What** | KDE's file manager. Feature-rich — split pane, tabs, embedded terminal, previews, breadcrumbs, and network browsing. |
| **Why** | The most feature-complete file manager on Linux. Split pane, embedded terminal, KDE integration. |
| **When** | When you want a powerful, feature-rich file manager that does everything. |
| **Config** | Settings via GUI (right-click → Configure Dolphin) |
| **Ref** | https://apps.kde.org/dolphin/ |

```
  Dolphin:

  ┌──────────────────────────────────────────────────────────────┐
  │  📁 Dolphin - ~/Documents                               □ ✕ │
  ├──────────────────────────────────────────────────────────────┤
  │  ← → ↑ │ 📁 ~/Documents                          │ 🔍      │
  ├──────────────────────────────────┬───────────────────────────┤
  │                                  │                           │
  │  📁 Documents/                   │  📄 readme.md             │
  │  📁 Downloads/                   │                           │
  │  📁 Music/                       │  preview pane:            │
  │  📁 Pictures/                    │  ┌─────────────────────┐ │
  │  📄 document.pdf                 │  │ This is the content  │ │
  │  📄 script.sh                    │  │ of readme.md shown   │ │
  │                                  │  │ in the preview pane.  │ │
  │                                  │  └─────────────────────┘ │
  ├──────────────────────────────────┴───────────────────────────┤
  │  fish ➜ █                    ← embedded terminal (F4)       │
  └──────────────────────────────────────────────────────────────┘

  Features: split pane (F3) · tabs · preview panel (F11) ·
            embedded terminal (F4) · breadcrumbs · network · search
```

**Dolphin features:**
- 📑 Tabs (open multiple folders in one window)
- ⬅️➡️ Split pane (view two folders side by side)
- 💻 Embedded terminal (F4 — command line right in the file manager)
- 🔍 Preview panel (see file contents without opening)
- 🏠 Breadcrumb navigation (click path segments)
- 🌐 Network browsing (SMB, FTP, SFTP)
- 🖼️ Image/video previews in the file list

---

### 🪶 Thunar

| | |
|---|---|
| **What** | XFCE's file manager. Lightweight, fast, and simple. Good middle ground between Dolphin and Nautilus. |
| **Why** | Lighter than Dolphin but still feature-rich. Fast startup. Customizable toolbar. |
| **When** | When you want something lighter than Dolphin but more features than Nautilus. |
| **Config** | Settings via GUI |
| **Ref** | https://docs.xfce.org/apps/thunar/start |

```
  Thunar:

  ┌──────────────────────────────────────────────────────────────┐
  │  📁 Thunar - ~/Downloads                                □ ✕ │
  ├──────────────────────────────────────────────────────────────┤
  │  ← → ↑ │ 📁 ~/Downloads                            │ 🔍    │
  ├──────────────────────────────────────────────────────────────┤
  │                                                              │
  │  📁 Documents/       📄 file1.pdf      🖼️ image.png        │
  │  📁 Downloads/       📄 script.sh      🎵 song.mp3         │
  │  📁 Music/           📄 notes.txt      📦 archive.tar.gz   │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  Simple. Fast. No split pane, but has tabs and custom actions.
  Good balance of features and weight.
```

---

### 🗂️ Nautilus (Files)

| | |
|---|---|
| **What** | GNOME's file manager. Clean, simple, modern design. Minimal features by design. |
| **Why** | Cleanest design. Simple to use. Good for quick file browsing. GNOME integration. |
| **When** | When you want a simple, no-fuss file manager. Quick browsing only. |
| **Config** | Settings via GUI (GNOME Settings) |
| **Ref** | https://apps.gnome.org/Nautilus |

```
  Nautilus:

  ┌──────────────────────────────────────────────────────────────┐
  │  📁 Files                                            □ ✕    │
  ├──────────────────────────────────────────────────────────────┤
  │  ← → ↑ │ 📁 Home                                  │ 🔍     │
  ├──────────────────────────────────────────────────────────────┤
  │                                                              │
  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐      │
  │  │ 📁       │ │ 📁       │ │ 📄       │ │ 🖼️       │      │
  │  │ Docs     │ │ Downloads│ │ readme   │ │ photo    │      │
  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘      │
  │                                                              │
  └──────────────────────────────────────────────────────────────┘

  Clean. Grid view. Minimal features. "What you see is what you get."
  No split pane, no terminal, no custom actions. Just files.
```

---

### 📂 Yazi

| | |
|---|---|
| **What** | A terminal-based (TUI) file manager. Vim-like keybindings. Blazing fast. Image previews in terminal. |
| **Why** | Never leave your terminal. Vim keybindings (if you know Vim, you know Yazi). Image previews. Async (fast). |
| **When** | When you want to manage files without leaving the terminal. Vim users love this. |
| **Config** | `~/.config/yazi/` |
| **Ref** | https://github.com/sxyazi/yazi |

```
  Yazi (terminal file manager):

  ┌──────────────────────────────────────────────────────────────┐
  │  Yazi - ~/Documents                                         │
  ├──────────────────┬──────────────────┬────────────────────────┤
  │  ~/              │  ~/Documents/    │  Preview               │
  │                  │                  │                        │
  │  ▶ Documents/    │  ▶ Projects/     │  # Project README      │
  │    Downloads/    │    scripts/      │                        │
  │    Music/        │  📄 README.md    │  This project is a...  │
  │    Pictures/     │  📄 main.py      │  Built with Python.    │
  │    Videos/       │  📄 config.yaml  │                        │
  │                  │                  │                        │
  ├──────────────────┴──────────────────┴────────────────────────┤
  │  1/12 items  │ 2.3 KB selected  │ q: quit  /: search       │
  └──────────────────────────────────────────────────────────────┘

  Three columns: left (parent), middle (current), right (preview).
  Vim keybindings: j/k to move, Enter to open, dd to delete.
  Image previews in the right panel!
```

---

### 📄 lf

| | |
|---|---|
| **What** | A minimal terminal file manager inspired by `ranger`. Lightweight, fast, scriptable. |
| **Why** | Lighter than Yazi. Highly scriptable (shell scripting). Customizable with shell commands. |
| **When** | When you want a minimal TUI file manager with maximum scriptability. |
| **Config** | `~/.config/lf/lfrc` |
| **Ref** | https://github.com/gokcehan/lf |

```
  lf (terminal file manager):

  ┌──────────────────────────────────────────────────────────────┐
  │                                                              │
  │  ~/              │  ~/Documents/      │                      │
  │                  │                    │                      │
  │  Documents/      │  Projects/         │  README.md           │
  > Downloads/       │  README.md         │  ───────────         │
  │  Music/          │  main.py           │  This is a project   │
  │  Pictures/       │  config.yaml       │  readme file.        │
  │  Videos/         │                    │                      │
  │                  │                    │                      │
  │                  │                    │                      │
  │  12 items        │                    │                      │
  └──────────────────────────────────────────────────────────────┘

  Three-column layout like Yazi/ranger.
  Config is a shell script (lfrc) — you can do anything.
  Very scriptable — preview with any command you want.
```

---

### 📊 File Manager Comparison

| File Manager | Type | 🪟 Window | ⚡ Speed | 🔧 Features | Difficulty |
|---|---|---|---|---|---|
| 📁 **Dolphin** ★ | GUI | ✅ Yes | ⚡ Fast | Everything (split, terminal, preview, tabs) | Easy |
| 🪶 Thunar | GUI | ✅ Yes | ⚡⚡ Faster | Tabs, custom actions, basic | Easy |
| 🗂️ Nautilus | GUI | ✅ Yes | ⚡⚡ Fast | Minimal (clean design) | Easy |
| 📂 Yazi | TUI | ❌ Terminal | ⚡⚡ Fast | Vim keys, image preview, async | Medium |
| 📄 lf | TUI | ❌ Terminal | ⚡⚡⚡ Fastest | Vim keys, scriptable, minimal | Medium |

### 🤔 Which Should I Choose?

```
  Do you want a GUI or terminal file manager?
       │
       ├── GUI → Do you want maximum features?
       │            │
       │            ├── YES → 📁 Dolphin ★ (split pane, terminal, preview)
       │            │
       │            └── NO → 🗂️ Nautilus (simple) or 🪶 Thunar (middle ground)
       │
       └── TUI → Do you want image previews?
                    │
                    ├── YES → 📂 Yazi (image previews in terminal)
                    │
                    └── NO → 📄 lf (lighter, more scriptable)
```

---

## 🎯 Quick Reference: Your Current Stack

```
╔══════════════════════════════════════════════════════════════════════════╗
║                     🏗️ YOUR SYSTEM STACK                               ║
╠══════════════════════════════════════════════════════════════════════════╣
║                                                                         ║
║  💻 Hardware        │ Your CPU/GPU/RAM/SSD                              ║
║  🐧 OS             │ Arch Linux (pacman)                                ║
║  🎨 Display        │ Wayland                                            ║
║  🪟 Compositor     │ ★ Hyprland (tiling, animated, beautiful)          ║
║  ⚡ Widget Engine   │ ★ Quickshell (QML-based, GPU-accelerated)         ║
║  🎯 Shell Config   │ ★ II — Illogical Impulse (Material You)           ║
║  🖥️ Terminal       │ ★ Kitty (GPU-accelerated, tabs, kittens)          ║
║  🐚 Shell          │ ★ Fish (autosuggestions, syntax highlight)        ║
║  🔍 Launcher       │ ★ Fuzzel (Wayland-native, fast)                   ║
║  📁 File Manager   │ ★ Dolphin (feature-rich, split pane)              ║
║                                                                         ║
╠══════════════════════════════════════════════════════════════════════════╣
║                                                                         ║
║  Config locations:                                                      ║
║  ~/.config/hypr/           ← Hyprland                                   ║
║  ~/.config/kitty/          ← Kitty terminal                             ║
║  ~/.config/fish/           ← Fish shell                                 ║
║  ~/.config/illogical-impulse/ ← II bar config                          ║
║  ~/.config/fuzzel/         ← Fuzzel launcher                           ║
║                                                                         ║
║  Edit the file → save → restart → done.                                 ║
║  "Everything is a file. Edit the file. Done."                           ║
║                                                                         ║
╚══════════════════════════════════════════════════════════════════════════╝
```

---

## 📚 Related Files

| File | What It Covers |
|---|---|
| [README.md](README.md) | 🏁 **START HERE** — beginner guide with quick wins |
| [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) | 🧠 Full system deep-dive (every concept explained) |
| [KEYBINDS.md](KEYBINDS.md) | ⌨️ All keyboard shortcuts in one printable page |
| [FILE_GUIDE.md](FILE_GUIDE.md) | 📋 Every individual file explained |
| [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md) | 🗺️ Linux filesystem for beginners |
| [SETUP_GUIDE.md](SETUP_GUIDE.md) | 🚀 Install on a new machine step-by-step |

---

> **"Understanding your stack = understanding your system. Each layer is independent. Swap any piece. That's the beauty of Linux."** 🐧
