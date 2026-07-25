# ⚡ Widget Engines & Shell Configs

> Everything that draws your bar, panels, lock screen, and notifications on Hyprland/Arch Linux.
> If it ISN'T a regular app window — a widget engine drew it.

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│  WHAT THIS FILE COVERS:                                         │
│                                                                  │
│  Part 1: Widget Engines (the FRAMEWORKS)                        │
│          Quickshell, AGS, Eww, Fabric, Waybar                   │
│          The program that RENDERs your bar/panels.               │
│                                                                  │
│  Part 2: Quickshell Configs (the DESKTOP SHELLS)                │
│          II, Caelestia, DMS, SNRY, Lyne, Vroomies, Apertura    │
│          Complete "looks" that run ON Quickshell.                │
│                                                                  │
│  Think of it like:                                               │
│  ┌────────────┐  ┌────────────────────────────────┐             │
│  │ Widget     │  │ Shell Configs                  │             │
│  │ Engine     │  │ (websites that run inside it)  │             │
│  │ (browser)  │  │ II · Caelestia · DMS · ...     │             │
│  └────────────┘  └────────────────────────────────┘             │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

## 📖 Table of Contents

| # | Section | What You'll Learn |
|---|---------|-------------------|
| 1 | [⚡ Widget Engines](#1-widget-engines) | The frameworks that draw bars/panels — compared |
| 2 | [🎯 Quickshell Configs](#2-quickshell-configs) | Complete desktop shells that run on Quickshell |
| 3 | [📊 Comparison Tables](#3-comparison-tables) | Side-by-side feature matrices |
| 4 | [🤔 Which Should I Pick?](#4-which-should-i-pick) | Decision tree for beginners |

> 📖 Also see: [COMPOSITORS.md](COMPOSITORS.md) · [ARCHITECTURE.md](ARCHITECTURE.md) · [MY_TOOLS.md](MY_TOOLS.md)

---

## 1. Widget Engines

A **widget engine** is the framework that draws everything that ISN'T a regular app window — your bar, panels, lock screen, notifications, OSD popups (volume/brightness), and system monitors.

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│  YOUR SCREEN:                                                   │
│                                                                  │
│  ┌── ⚡ Widget Engine draws this ─────────────────────────────┐ │
│  │  🐧 │ ❶ ❷ ❸ │ ▓▓▓▓▓ │ Terminal │ 🔊 │ 🕐                 │ │
│  └────────────────────────────────────────────────────────────┘ │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │                                                            │ │
│  │         Hyprland draws THIS (app windows)                  │ │
│  │                                                            │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                  │
│  Hyprland = the window manager (tiles windows)                  │
│  Widget Engine = the bar/panel drawer (everything else)         │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

### ⚡ Quickshell ★

| | |
|---|---|
| **What** | A Qt/QML-based widget engine. Renders bars, panels, lock screens, and notifications using QML — Qt's declarative UI language with GPU-accelerated rendering. |
| **Why** | Smooth animations. Modern QML syntax. GPU-accelerated. The best-looking bars/panels in the Wayland ecosystem run on Quickshell. Active development. |
| **When** | When you want beautiful, animated, modern-looking desktop widgets. **Recommended for most users.** |
| **Config** | Each shell config (II, DMS, etc.) has its own directory under `~/.config/` |
| **Ref** | https://quickshell.outfoxxed.me |

```
  Quickshell architecture:

  ┌──────────────────────────────────────────────────────────┐
  │  ⚡ QUICKSHELL (engine / runtime)                        │
  │                                                          │
  │  ┌────────────────────┐    ┌────────────────────┐       │
  │  │  QML FILES         │    │  PLUGINS           │       │
  │  │  (UI layout)       │    │  (system info,     │       │
  │  │                    │    │   audio, network)  │       │
  │  └────────┬───────────┘    └────────┬───────────┘       │
  │           │                         │                    │
  │           └────────────┬────────────┘                    │
  │                        │                                 │
  │                        ▼                                 │
  │  ┌──────────────────────────────────────────────┐       │
  │  │  RENDERED OUTPUT (bar, panels, lock screen)  │       │
  │  └──────────────────────────────────────────────┘       │
  │                                                          │
  │  You don't run "Quickshell" directly — you run a        │
  │  CONFIG (like II or DMS) that tells Quickshell          │
  │  what to draw.                                          │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

> **💡 Analogy:** Quickshell is a web browser. II, DMS, Caelestia, etc. are different websites you can load in it. You can only run ONE config at a time.

**Key features:**
- 🎨 QML declarative UI (describes WHAT to draw, engine figures out HOW)
- ⚡ GPU-accelerated rendering (smooth even on complex panels)
- 🔌 Plugin system (Hyprland IPC, audio, network, system stats)
- 🧩 Multiple configs supported (switch between II, DMS, etc.)
- 📐 Built-in Wayland layer-shell support (bars float above windows)

---

### 🎯 AGS (Aylur's GTK Shell)

| | |
|---|---|
| **What** | A TypeScript + GTK widget engine. Uses TypeScript for logic and GTK widgets for rendering. |
| **Why** | TypeScript is familiar to web developers. Tight GTK integration. Great for keyboard-centric setups. Active community. |
| **When** | When you prefer TypeScript over QML, or want GTK-native widget rendering. |
| **Config** | TypeScript files in `~/.config/ags/` |
| **Ref** | https://github.com/Aylur/ags |

```
  AGS architecture:

  ┌──────────────────────────────────────────────────────────┐
  │  🎯 AGS (engine)                                         │
  │                                                          │
  │  ┌────────────────────┐    ┌────────────────────┐       │
  │  │  TYPESCRIPT FILES  │    │  GTK WIDGETS        │       │
  │  │  (logic, state)    │    │  (rendering)        │       │
  │  │                    │    │                     │       │
  │  │  event handlers    │    │  Box, Label, Button │       │
  │  │  system queries    │    │  Slider, Image      │       │
  │  └────────┬───────────┘    └────────┬───────────┘       │
  │           │                         │                    │
  │           └────────────┬────────────┘                    │
  │                        ▼                                 │
  │  ┌──────────────────────────────────────────────┐       │
  │  │  RENDERED BAR / PANELS / LOCK SCREEN         │       │
  │  └──────────────────────────────────────────────┘       │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

**Key features:**
- 📘 TypeScript (type-safe, modern, familiar to web devs)
- 🖼️ GTK widgets (native look on GNOME/GTK desktops)
- 🔌 Hyprland IPC plugin (reads workspaces, windows, etc.)
- 📝 Config is just TS files — full programmatic control

> **Quickshell vs AGS:** Quickshell uses QML (declarative markup). AGS uses TypeScript (imperative code). QML = "describe what you want." TS = "write code that builds it." Both are powerful; pick what feels natural.

---

### 🐛 Eww (Elkowar's Wacky Widgets)

| | |
|---|---|
| **What** | One of the original Wayland widget engines. Uses YAML-like "yuck" syntax + SCSS for styling. |
| **Why** | Simple config syntax. Pioneered the Wayland widget space. Good for very basic bars. |
| **When** | For simple bars only. Being superseded by Quickshell and AGS. Not recommended for new setups. |
| **Config** | `~/.config/eww/eww.yuck` (layout) + `eww.scss` (styling) |
| **Ref** | https://github.com/elkowar/eww |

```
  Eww config structure:

  ┌──────────────────────────────────────────────────────────┐
  │  🐛 EWW                                                 │
  │                                                          │
  │  ┌────────────────────┐    ┌────────────────────┐       │
  │  │  eww.yuck          │    │  eww.scss          │       │
  │  │  (layout/widgets)  │    │  (colors/fonts)    │       │
  │  │                    │    │                     │       │
  │  │  (defwindow bar    │    │  window#bar {       │       │
  │  │    (label          │    │    background: #000;│       │
  │  │      (text "...")))│    │  }                  │       │
  │  └────────┬───────────┘    └────────┬───────────┘       │
  │           └────────────┬────────────┘                    │
  │                        ▼                                 │
  │  ┌──────────────────────────────────────────────┐       │
  │  │  Simple bar (no panels, no lock screen)      │       │
  │  └──────────────────────────────────────────────┘       │
  │                                                          │
  └──────────────────────────────────────────────────────────┘
```

> **⚠️ Note:** Eww was the OG but is showing its age. No lock screen support, limited panel capabilities, slower development. Quickshell and AGS have largely replaced it.

---

### 🧵 Fabric

| | |
|---|---|
| **What** | A newer Python-based widget engine for Wayland. Write your bar/panels in Python. |
| **Why** | Python is easy to learn and widely known. Good for people who want to code their bar in Python. |
| **When** | When you prefer Python and want something newer/lighter than Eww. Still maturing. |
| **Config** | Python files in `~/.config/fabric/` |
| **Ref** | https://github.com/Fabric-Development/fabricpy |

```
  Fabric architecture:

  ┌──────────────────────────────────────────────────────────┐
  │  🧵 FABRIC                                              │
  │                                                          │
  │  ┌────────────────────┐    ┌────────────────────┐       │
  │  │  PYTHON FILES      │    │  GTK WIDGETS        │       │
  │  │  (your code)       │    │  (rendering)        │       │
  │  │                    │    │                     │       │
  │  │  import fabric     │    │  Widget()           │       │
  │  │  bar = Bar(...)    │    │  .add(label)        │       │
  │  └────────┬───────────┘    └────────┬───────────┘       │
  │           └────────────┬────────────┘                    │
  │                        ▼                                 │
  │  ┌──────────────────────────────────────────────┐       │
  │  │  RENDERED BAR / PANELS                       │       │
  │  └──────────────────────────────────────────────┘       │
  │                                                          │
  │  Still young. Growing ecosystem. Python-first.           │
  └──────────────────────────────────────────────────────────┘
```

**Key features:**
- 🐍 Pure Python config
- 🖼️ GTK-based rendering
- 🔌 Hyprland IPC support
- 📦 Growing module ecosystem

---

### 🧱 Waybar

| | |
|---|---|
| **What** | The simplest option — just a bar. No panels, no lock screen, no notifications. Just a status bar. |
| **Why** | Dead simple. Fast. CSS-like styling. One JSON config + one CSS file. No framework dependency. |
| **When** | When you just want a bar and nothing else. Quick 5-minute setup. |
| **Config** | `~/.config/waybar/config.jsonc` + `style.css` |
| **Ref** | https://github.com/Alexays/Waybar |

```
  Waybar:

  ┌──────────────────────────────────────────────────────────┐
  │  ┌── Waybar ──────────────────────────────────────────┐ │
  │  │  1 2 3  │  Terminal  │  🔊  │  📶  │  🔋  │ 3:45  │ │
  │  └────────────────────────────────────────────────────┘ │
  │                                                          │
  │  That's it. That's the whole thing.                     │
  │                                                          │
  │  ✖ No lock screen                                       │
  │  ✖ No notification panel                                │
  │  ✖ No system monitor                                    │
  │  ✖ No music widget                                      │
  │  ✖ No blur/transparency (just solid colors)             │
  │                                                          │
  │  ✅ Fast. Simple. CSS-styled. Just a bar.               │
  └──────────────────────────────────────────────────────────┘
```

> **Waybar vs Quickshell:** Waybar is a bar. Quickshell is a *widget engine* that can make bars, panels, lock screens, notifications, and anything else you can imagine. Waybar does one thing; Quickshell does everything.

---

### 📊 Widget Engine Comparison

| Engine | Language | Config Style | Bars | Lock Screen | Panels | Notifications | Animations | Difficulty |
|---|---|---|---|---|---|---|---|---|
| ⚡ **Quickshell** ★ | QML | Declarative markup | ✅ | ✅ | ✅ | ✅ | ✅ Smooth | Medium |
| 🎯 AGS | TypeScript | Imperative code | ✅ | ✅ | ✅ | ✅ | ✅ Yes | Medium |
| 🧱 Waybar | C++ (config: JSON+CSS) | JSON + CSS | ✅ | ❌ | ❌ | ❌ | ❌ Minimal | Easy |
| 🐛 Eww | C++ (config: yuck+SCSS) | YAML-like | ✅ | ❌ | ❌ | ❌ | ❌ No | Easy |
| 🧵 Fabric | Python | Python code | ✅ | ❌ | ✅ | ❌ | ✅ Yes | Medium |

```
  Feature power (more ★ = more capable):

  Quickshell  ★★★★★  ████████████████████  Full desktop shell
  AGS         ★★★★☆  ████████████████░░░░  Full desktop shell
  Fabric      ★★★☆☆  ████████████░░░░░░░░  Growing, panels only
  Waybar      ★★☆☆☆  ████████░░░░░░░░░░░░  Just a bar
  Eww         ★★☆☆☆  ████████░░░░░░░░░░░░  Just a bar (older)
```

---

## 2. Quickshell Configs

These are **complete desktop shells** — full configurations that run on the Quickshell engine. Each one gives your desktop a completely different look, feel, and feature set.

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│  QUICKSHELL (engine) = the browser                               │
│  SHELL CONFIGS below = the websites                             │
│                                                                  │
│  You load ONE at a time. You can't run II and DMS together.     │
│                                                                  │
│  ⚡ Quickshell + 🎯 II      = Material You desktop              │
│  ⚡ Quickshell + 🌸 Caelestia = Soft pastel desktop             │
│  ⚡ Quickshell + 🌑 DMS      = Minimalist dark desktop           │
│  ⚡ Quickshell + 🤖 SNRY     = AI-powered desktop               │
│  ⚡ Quickshell + 🎨 Lyne     = 11-theme desktop                 │
│  ⚡ Quickshell + 🏎️ Vroomies = Clean anime desktop              │
│  ⚡ Quickshell + 🌌 Apertura = Xray glass desktop               │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

### 🎯 II (Illogical Impulse) ★

| | |
|---|---|
| **What** | A full Material You desktop shell — bar, side panel, notifications, lock screen, music player, system monitor, AI assistant, and Nepali calendar, all in one package. |
| **Why** | The most feature-complete Quickshell config available. 3 visual modes (top bar, side bar, waffle). Material You design language. Everything built in. |
| **When** | When you want a full, beautiful, futuristic desktop with everything built in. **Recommended default.** |
| **Aesthetic** | Material You (like Android 12+). Rounded shapes. Vibrant colors extracted from wallpaper. Frosted glass. |
| **Ref** | https://ii.clsty.link |

```
  II — 3 Visual Modes:

  ┌── TOP BAR MODE ───────────────────────────────────────────────┐
  │  🐧 │ ❶ ❷ ❸ ❹ │ ▓▓▓▓▓ │ Terminal │ 📁 ~ │ 🔊 │ 🕐          │
  └──────────────────────────────────────────────────────────────┘

  ┌── SIDE BAR MODE ──────────────────────────────────────────────┐
  │ ┌──────┐  ┌──────────────────────────────────────────────┐    │
  │ │ 🐧   │  │                                              │    │
  │ │ ❶    │  │              Your Windows Here               │    │
  │ │ ❷    │  │                                              │    │
  │ │ ❸    │  │                                              │    │
  │ │──────│  │                                              │    │
  │ │ 📁   │  │                                              │    │
  │ │ 🔊   │  │                                              │    │
  │ │ 🕐   │  │                                              │    │
  │ └──────┘  └──────────────────────────────────────────────┘    │
  └──────────────────────────────────────────────────────────────┘

  ┌── WAFFLE MODE ────────────────────────────────────────────────┐
  │  ⓿ │ ❶ ❷ ❸ │  4  │  🔊  │  📶  │  🔋  │  🕐  │ 📋          │
  └──────────────────────────────────────────────────────────────┘

  Switch modes: edit config.json → change "panelFamily" and "vertical"
```

**What's built in:**
- 📊 Bar (top, side, or waffle)
- 🔔 Notification panel
- 🔒 Lock screen
- 🎵 Music player widget
- 📅 Nepali calendar (Alt+N)
- 🤖 AI assistant integration
- 🖼️ Wallpaper picker
- 📈 System monitor (CPU, RAM, disk)
- 🔊 Volume/brightness OSD
- 🌈 Color extraction from wallpaper

**Config file:** `~/.config/illogical-impulse/config.json`

### 📊 Why Quickshell + II? — The User Psychology

Quickshell + II is the "default" Hyprland setup for one reason: **it gives you a complete desktop experience in one package.**

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  BEFORE QUICKSHELL / II:                                                     │
│                                                                              │
│  To get a "modern desktop" on Hyprland, you needed:                         │
│  • Waybar (bar) + mako (notifications) + hyprlock (lock screen)             │
│  + wlogout (power menu) + rofi (launcher) + cliphist (clipboard)            │
│  + ...each with its own config, its own syntax, its own quirks.             │
│                                                                              │
│  WITH QUICKSHELL + II:                                                       │
│                                                                              │
│  One program. One config file. Does everything.                              │
│                                                                              │
│  Bar ─── Panel ─── Lock Screen ─── Notifications ─── Music Widget           │
│  ─── System Monitor ─── AI Assistant ─── Nepali Calendar                    │
│                                                                              │
│  All in one package. All styled consistently (Material You).                │
│  All configurable from one JSON file.                                       │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

**Quickshell vs Waybar — the choice is really about scope:**
| Factor | Waybar | Quickshell + II |
|---|---|---|
| What you get | Just a bar | Bar + panels + lock + notifications + more |
| Config format | JSON + CSS | QML (programmable) |
| Visual quality | Solid colors, basic icons | Material You, blur, glass, gradients |
| Learning curve | Low (JSON + CSS) | Medium (QML is new syntax) |
| Lock screen | ❌ Need separate tool | ✅ Built in |
| Wallpaper integration | ❌ Separate | ✅ Picks colors from wallpaper |
| Performance | 🪶 Lightweight | ⚡ GPU-accelerated |

**Who uses Quickshell + II?** People who want their desktop to look like a modern OS (Android 12+, macOS) without hacking together 7 separate tools. Hyprland enthusiasts who post on r/unixporn. Anyone who tried Waybar and thought "this is fine, but I want more."

**The tradeoff:** II is more complex than Waybar. It uses more resources (~200MB RAM vs Waybar's ~30MB). QML has a learning curve. But for most people, the all-in-one experience is worth it.

**One thing Quickshell users say:**
> *"I had 6 different programs managing my desktop. Now I have one. My config folder went from 12 files to 1."*

---

### 🌸 Caelestia

| | |
|---|---|
| **What** | A soft, pastel-colored Material You shell. Like II but with gentler colors — think Android's Material You with lavender, mint, and peach tones. |
| **Why** | Beautiful soft aesthetic. Less "techy" than II. Great for people who find II too dark or intense. |
| **When** | When you want Material You design but with calming, pastel colors. |
| **Aesthetic** | Soft pastels. Frosted glass with light tints. Gentle rounded corners. Like a watercolor painting of Android. |
| **Ref** | https://github.com/caelestia-dots/shell |

```
  Caelestia bar:

  ┌──────────────────────────────────────────────────────────────┐
  │  🐧 │ 1 2 3 │ ▒▒▒ │ Terminal │ 🔊 │ 🕐                     │
  └──────────────────────────────────────────────────────────────┘

  Color palette:
  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐
  │ #E8DEF8 │ │ #A8E6CF │ │ #FFD3B6 │ │ #B4D4F7 │
  │ Lavender│ │  Mint   │ │  Peach  │ │  Sky    │
  └─────────┘ └─────────┘ └─────────┘ └─────────┘

  Soft shadows. Frosted glass. Pastel everything.
  Material You but make it cozy ☁️
```

**What's built in:**
- 📊 Bar
- 🔔 Notifications
- 🔒 Lock screen
- 🎨 Unified pastel design system
- 🖼️ Wallpaper integration

---

### 🌑 DMS (Dank Material Shell)

| | |
|---|---|
| **What** | A minimalist, dark Material Design shell. Clean and stripped down — just what you need, nothing more. |
| **Why** | Less bloat than II. Dark, clean, Material aesthetic. Good if you want less on screen. |
| **When** | When you want a clean, dark desktop without II's extra features. |
| **Aesthetic** | Dark Material Design. Clean lines. Minimal widgets. Muted colors. "Dank" = dark + clean. |
| **Ref** | Comes bundled with Quickshell |

```
  DMS bar:

  ┌──────────────────────────────────────────────────────────────┐
  │  ⓿ │ ❶ ❷ │  ⬛  │  Terminal  │  🔊  │  📶  │  🕐           │
  └──────────────────────────────────────────────────────────────┘

  Dark background. Clean workspace dots. Minimal info.
  No clutter. Just essentials. 🌑

  Launch: quickshell --path /usr/share/quickshell/dms/shell.qml
```

**What's built in:**
- 📊 Bar
- 🔔 Notifications
- 🔒 Lock screen
- 📐 Workspace dots
- 🎨 Dark Material theme (built-in, no config needed)

---

### 🤖 SNRY Shell

| | |
|---|---|
| **What** | A Go daemon backend + QML frontend shell. The bar communicates with a Go service that provides system info, AI features, and smart suggestions. |
| **Why** | AI-powered features. Go backend means fast system queries. Modern two-process architecture. |
| **When** | When you want AI integration in your desktop shell and don't mind a more complex setup. |
| **Aesthetic** | Clean, modern, with subtle AI-powered widgets that adapt to your usage. |
| **Architecture** | Two processes: QML frontend (UI) + Go daemon (backend) |
| **Ref** | https://github.com/sonroyaalmerol/snry-shell |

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

**What's built in:**
- 📊 Bar
- 🔔 Notifications
- 🔒 Lock screen
- 🤖 AI daemon (smart suggestions, system insights)
- 📈 System monitoring (Go-powered, fast)

> **⚠️ Note:** More complex to set up than II or DMS. Requires Go installed. Two processes to manage.

---

### 🎨 Lyne Dots

| | |
|---|---|
| **What** | A custom QML bar with 11 built-in themes and a wallpaper picker. Focus on visual variety and easy switching. |
| **Why** | 11 themes out of the box — switch looks instantly without editing config files. Built-in wallpaper management. |
| **When** | When you want variety and easy theme switching. Great for people who get bored of one look. |
| **Aesthetic** | Varies by theme — can be minimal, colorful, frosted, dark, light. 11 options to pick from. |
| **Ref** | https://github.com/caioax/lyne-dots |

```
  Lyne Dots — Theme examples:

  Theme 1 (Dark):                     Theme 7 (Pastel):
  ┌────────────────────────────┐      ┌────────────────────────────┐
  │ 🎨 │ 1 2 3 4 5 │ ▓▓▓ │ 🔊 │      │ 🎨 │ ● ● ● ○ ○ │ ▒▒▒ │ 🔊 │
  └────────────────────────────┘      └────────────────────────────┘

  11 themes built-in. Switch with a click.
  Also has a wallpaper picker — browse and set wallpapers from the bar.
```

**What's built in:**
- 📊 Bar
- 🎨 11 built-in themes
- 🖼️ Wallpaper picker
- 🔔 Basic notifications

---

### 🏎️ Vroomies

| | |
|---|---|
| **What** | A clean, minimal shell with an anime aesthetic. No bloat — just the essentials with personality. |
| **Why** | Clean and fast. Anime-styled widgets. "No bloat" philosophy. Less is more. |
| **When** | When you want minimal with personality. You value speed over features. |
| **Aesthetic** | Clean lines. Anime-inspired accents. Minimalist. Fast. |
| **Ref** | https://github.com/maxchennn/vroomies |

```
  Vroomies bar:

  ┌──────────────────────────────────────────────────────────────┐
  │  1 2 3 │ Terminal │ 🔊 │ 🕐                                  │
  └──────────────────────────────────────────────────────────────┘

  Very clean. Almost nothing on screen. Speed over features.
  If II is a full dashboard, Vroomies is a single gauge.
```

**What's built in:**
- 📊 Minimal bar
- 🎨 Anime-styled theme

> **Note:** Intentionally minimal. No lock screen, no panels, no notification center. That's the point.

---

### 🌌 Apertura

| | |
|---|---|
| **What** | A shell with xray/see-through blur effects and a clean, futuristic look. |
| **Why** | Unique xray blur aesthetic. Clean, futuristic design. Great for glassmorphism fans. |
| **When** | When you want your desktop to look like it's made of frosted glass. |
| **Aesthetic** | Xray blur (see-through frosted glass). Clean lines. Futuristic. Glassmorphism. |
| **Ref** | https://github.com/natepayn3/Apertura |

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

**What's built in:**
- 📊 Bar with xray blur
- 🔒 Lock screen
- 🔔 Notifications
- 🎨 Glassmorphism design system

---

## 3. Comparison Tables

### Shell Configs — Feature Matrix

| Shell | Bar | Lock Screen | Panels | Notifications | Wallpaper Picker | AI | Nepali Cal | Themes |
|---|---|---|---|---|---|---|---|---|
| 🎯 **II** ★ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ Alt+N | 3 modes |
| 🌸 Caelestia | ✅ | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | 1 (pastel) |
| 🌑 DMS | ✅ | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | 1 (dark) |
| 🤖 SNRY | ✅ | ✅ | ✅ | ✅ | ❌ | ✅ | ❌ | 1 (modern) |
| 🎨 Lyne | ✅ | ❌ | ❌ | ✅ | ✅ | ❌ | ❌ | **11** |
| 🏎️ Vroomies | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ❌ | 1 (anime) |
| 🌌 Apertura | ✅ | ✅ | ❌ | ✅ | ❌ | ❌ | ❌ | 1 (glass) |

### Shell Configs — Aesthetic Comparison

| Shell | Look & Feel | Best For | Difficulty |
|---|---|---|---|
| 🎯 **II** ★ | Material You, futuristic, feature-rich | Full desktop experience | Easy (edit config.json) |
| 🌸 Caelestia | Soft pastels, calming, cozy | People who find II too dark | Easy |
| 🌑 DMS | Dark minimalist, clean lines | Less is more, dark theme fans | Easy |
| 🤖 SNRY | Modern, AI-powered, adaptive | Tech enthusiasts, AI fans | Hard (Go + QML) |
| 🎨 Lyne | 11 switchable themes | Variety seekers, indecisive users | Easy |
| 🏎️ Vroomies | Clean, anime, minimal | Speed, minimalism, anime fans | Easy |
| 🌌 Apertura | Xray glass, futuristic | Glassmorphism fans | Easy |

### Engine + Config Combos

```
  ┌──────────────────────────────────────────────────────────────────┐
  │                                                                  │
  │  COMBO                          WHAT YOU GET                     │
  │  ──────────────────────────────────────────────────────────      │
  │  Quickshell + II ★              Full Material You desktop        │
  │  Quickshell + Caelestia         Full pastel Material desktop     │
  │  Quickshell + DMS               Minimal dark desktop             │
  │  Quickshell + SNRY              AI-powered desktop               │
  │  Quickshell + Lyne              11-theme switchable desktop      │
  │  Quickshell + Vroomies          Minimal anime desktop            │
  │  Quickshell + Apertura          Xray glass desktop               │
  │  AGS + custom config            TypeScript-powered desktop       │
  │  Waybar + custom config         Just a bar (no extras)           │
  │                                                                  │
  └──────────────────────────────────────────────────────────────────┘
```

---

## 4. Which Should I Pick?

### Widget Engine Decision Tree

```
  Do you want MORE than just a bar?
       │
       ├── YES → Do you like QML (declarative markup)?
       │            │
       │            ├── YES → ⚡ Quickshell ★ (recommended)
       │            │
       │            └── NO → Do you like TypeScript?
       │                        │
       │                        ├── YES → 🎯 AGS
       │                        │
       │                        └── NO → Do you like Python?
       │                                    │
       │                                    ├── YES → 🧵 Fabric
       │                                    │
       │                                    └── NO → ⚡ Quickshell (learn QML)
       │
       └── NO → 🧱 Waybar (just a bar, dead simple)
```

### Shell Config Decision Tree (for Quickshell users)

```
  Do you want EVERYTHING built in?
       │
       ├── YES → Do you like Material You (Android-style)?
       │            │
       │            ├── YES, dark & futuristic → 🎯 II ★ (recommended)
       │            │
       │            ├── YES, soft & pastel → 🌸 Caelestia
       │            │
       │            └── YES, dark & minimal → 🌑 DMS
       │
       ├── YES, with AI → 🤖 SNRY Shell
       │
       └── NO, keep it simple →
                │
                ├── Want theme variety? → 🎨 Lyne Dots (11 themes)
                │
                ├── Want anime aesthetic? → 🏎️ Vroomies
                │
                └── Want glassmorphism? → 🌌 Apertura
```

### Quick Reference

```
┌──────────────────────────────────────────────────────────────────┐
│                                                                  │
│  🏆 RECOMMENDED FOR MOST PEOPLE:                                │
│                                                                  │
│     Widget Engine:  ⚡ Quickshell                                │
│     Shell Config:   🎯 II (Illogical Impulse)                   │
│                                                                  │
│     Why? Most features. 3 visual modes. Material You.           │
│     Easy to configure (just edit config.json).                  │
│     Nepali calendar. AI integration. Everything built in.       │
│                                                                  │
│  🪶 LIGHTER ALTERNATIVE:                                        │
│                                                                  │
│     Widget Engine:  ⚡ Quickshell                                │
│     Shell Config:   🌑 DMS (Dank Material Shell)                │
│                                                                  │
│     Why? Less bloat. Dark, clean look. Still has lock screen    │
│     and notifications. Just fewer extras.                       │
│                                                                  │
│  🧱 SIMPLEST POSSIBLE:                                          │
│                                                                  │
│     Widget Engine:  🧱 Waybar                                    │
│     Shell Config:   (none — Waybar is the config)               │
│                                                                  │
│     Why? Just a bar. 5-minute setup. No panels, no lock screen. │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

## 📚 Related Files

| File | What it covers |
|------|---------------|
| [COMPOSITORS.md](COMPOSITORS.md) | All Wayland compositors compared (Hyprland, Sway, Niri, etc.) |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Full system architecture — kernel to apps |
| [MY_TOOLS.md](MY_TOOLS.md) | 🧰 Your system inventory — everything installed + how to try it |
| [KEYBINDS.md](KEYBINDS.md) | All keyboard shortcuts in one printable page |
| [README.md](../README.md) | Start here — full beginner guide |
| [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) | Deep-dive into every system component |

---

> **"The widget engine is the browser. The shell config is the website. Pick your browser, then pick your favorite site."**
