<div align="center">

```
╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║      █████╗ ██████╗  ██████╗██╗  ██║    ██╗  ██╗██╗   ██╗██████╗ ██████╗   ║
║     ██╔══██╗██╔══██╗██╔════╝██║  ██║    ██║  ██║╚██╗ ██╔╝██╔══██╗██╔══██╗  ║
║     ███████║██████╔╝██║     ███████║    ███████║ ╚████╔╝ ██████╔╝██████╔╝  ║
║     ██╔══██║██╔══██╗██║     ██╔══██║    ██╔══██║  ╚██╔╝  ██╔══██╗██╔═══╝   ║
║     ██║  ██║██║  ██║╚██████╗██║  ██║    ██║  ██║   ██║   ██║  ██║██║       ║
║     ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝    ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝       ║
║                                                                              ║
║     ┌─────────────────────────────────────────────────────────────────┐     ║
║     │  🚀  Arch Linux  │  🪟  Hyprland  │  ⚡  Quickshell           │      ║
║     │  🎨  Illogical-Impulse  │  🐟  Fish  │  🖥️  Kitty             │     ║
║     └─────────────────────────────────────────────────────────────────┘     ║
║                                                                              ║
║     ★  The only dotfiles repo that teaches you Linux as you go  ★           ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝

```

[![Hyprland](https://img.shields.io/badge/WM-Hyprland-🟢-brightgreen?style=for-the-badge&logo=linux&logoColor=white)](https://hyprland.org)
[![Fish](https://img.shields.io/badge/Shell-Fish-🐟-blue?style=for-the-badge&logo=gnubash&logoColor=white)](https://fishshell.com)
[![Kitty](https://img.shields.io/badge/Terminal-Kitty-🖥️-purple?style=for-the-badge&logo=windowsterminal&logoColor=white)](https://sw.kovidgoyal.net/kitty)
[![II](https://img.shields.io/badge/Desktop-II-🎨-orange?style=for-the-badge&logo=materialdesignicons&logoColor=white)](https://github.com/outfoxxed/illogical-impulse)
[![Arch](https://img.shields.io/badge/OS-Arch-🔵-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org)
[![MIT](https://img.shields.io/badge/License-MIT-📜-yellow?style=for-the-badge)](LICENSE)

<br>

```
╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║                           ⚡  INSTALL IN 2 COMMANDS                          ║
║                                                                              ║
║   ┌──────────────────────────────────────────────────────────────────────┐  ║
║   │  git clone [url] ~/dotfiles                                          │  ║
║   │  sudo pacman -S --needed - < ~/dotfiles/packages/pkgs.txt            │  ║
║   │  cp -r ~/dotfiles/hypr ~/.config/hypr/                               │  ║
║   │  cp -r ~/dotfiles/kitty ~/.config/kitty/                             │  ║
║   │  cp -r ~/dotfiles/shell/fish/* ~/.config/fish/                       │  ║
║   │  cp -r ~/dotfiles/scripts/* ~/.local/bin/                            │  ║
║   │  cp ~/dotfiles/illogical-impulse/config.json ~/.config/illogical-    │  ║
║   │  impulse/config.json                                                 │  ║
║   └──────────────────────────────────────────────────────────────────────┘  ║
║                                                                              ║
║                   🔄  Log out → Select Hyprland → 🎯 You're in              ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝

```

</div>

---

## 📡 What Is This?

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  This repository is two things in one:                                       │
│                                                                              │
│    ┌─ ① A fully-configured Arch + Hyprland desktop — ready in 2 commands    │
│    │                                                                         │
│    └─ ② A Linux course — every file explained, every concept broken down     │
│                                                                              │
│  Whether you've been using Linux for a decade or you just installed it       │
│  yesterday, this repo meets you where you are.                               │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 🌳 The Big Picture — How Everything Connects

```
┌──────────────────────────────────────────────────────────────────────────────────┐
│                                                                                  │
│               ┌──────────────────────────────────────────────────────┐           │
│               │                   🧑 YOU (THE USER)                  │           │
│               │    You press keys, move mouse, open windows          │           │
│               └──────────────────────┬───────────────────────────────┘           │
│                                      │                                          │
│                                      ▼                                          │
│               ┌──────────────────────────────────────────────────────┐           │
│               │              🪟 HYPRLAND (Compositor)                │           │
│               │  ┌─────────────┐ ┌─────────────┐ ┌───────────────┐ │           │
│               │  │  Window Mgmt │ │  Keybinds   │ │  Animations   │ │           │
│               │  │  Tile/Split  │ │  Super+...  │ │  Blur/Glow    │ │           │
│               │  └──────┬──────┘ └──────┬──────┘ └───────┬───────┘ │           │
│               └─────────┼───────────────┼─────────────────┼─────────┘           │
│                         │               │                 │                     │
│                         ▼               ▼                 ▼                     │
│    ┌────────────────────────────────────────────────────────────────────────┐  │
│    │                         QUICKSHELL ENGINE                              │  │
│    │          (Widget System — thinks: "Chrome browser")                    │  │
│    │                                                                        │  │
│    │    ┌─────────────────────────┐       ┌─────────────────────────┐       │  │
│    │    │  🎯 II Config (Website) │       │  🌸 DMS Config (Site)   │       │  │
│    │    │  ┌───────────────────┐  │       │  ┌───────────────────┐  │       │  │
│    │    │  │  Top Bar / Side   │  │       │  │  Workspace Dots   │  │       │  │
│    │    │  │  Waffle           │  │       │  │  Minimal Aesthetic│  │       │  │
│    │    │  └───────────────────┘  │       │  └───────────────────┘  │       │  │
│    │    └─────────────────────────┘       └─────────────────────────┘       │  │
│    │                                                                        │  │
│    │    🧱 Waybar (Simple bar — no Quickshell needed)                       │  │
│    └────────────────────────────────────────────────────────────────────────┘  │
│                                      │                                          │
│                                      ▼                                          │
│               ┌──────────────────────────────────────────────────────┐           │
│               │     🖥️  Kitty Terminal    🐟  Fish Shell            │           │
│               │     🌐  Browser           📁  File Manager          │           │
│               │     📦  All Your Applications                        │           │
│               └──────────────────────┬───────────────────────────────┘           │
│                                      │                                          │
│                                      ▼                                          │
│               ┌──────────────────────────────────────────────────────┐           │
│               │              🌐 WAYLAND (Display Protocol)           │           │
│               │    Draws pixels. Handles input. Smooth. Secure.      │           │
│               └──────────────────────┬───────────────────────────────┘           │
│                                      │                                          │
│                                      ▼                                          │
│               ┌──────────────────────────────────────────────────────┐           │
│               │                🐧 LINUX KERNEL                       │           │
│               │    Talks to CPU, RAM, GPU, disks, USB, network      │           │
│               └──────────────────────────────────────────────────────┘           │
│                                                                                  │
└──────────────────────────────────────────────────────────────────────────────────┘
```

---

## 🌲 Linux Distros — The Family Tree

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                    ┌─────────────────────────────────┐                       │
│                    │      🐧 LINUX KERNEL            │                       │
│                    │  (Heart of every Linux system)  │                       │
│                    └───────────────┬─────────────────┘                       │
│                                    │                                         │
│                                    ▼                                         │
│                    ┌─────────────────────────────────┐                       │
│                    │       PACKAGE MANAGER            │                      │
│                    │  (The tool that installs apps)   │                      │
│                    └───────────────┬─────────────────┘                       │
│                                    │                                         │
│        ┌───────────────────────────┼───────────────────────────┐             │
│        ▼                           ▼                           ▼             │
│  ┌────────────┐             ┌────────────┐             ┌────────────┐       │
│  │   pacman   │             │    apt     │             │    dnf     │       │
│  └──────┬─────┘             └──────┬─────┘             └──────┬─────┘       │
│         │                          │                          │             │
│         ▼                          ▼                          ▼             │
│  ┌────────────┐             ┌────────────┐             ┌────────────┐       │
│  │ ★ ARCH ★  │             │  DEBIAN    │             │  FEDORA    │       │
│  │  YOU ARE   │             │            │             │            │       │
│  │  HERE 🎯  │             │            │             │            │       │
│  └──────┬─────┘             └──────┬─────┘             └────────────┘       │
│         │                          │                                         │
│  ┌──────┴──────┐           ┌──────┴───────┐                                 │
│  │  Endeavour  │           │   UBUNTU     │                                 │
│  │  Manjaro    │           │   Linux Mint │                                 │
│  │  Garuda     │           │   Pop!_OS    │                                 │
│  └─────────────┘           │   Kali       │                                 │
│                            └──────────────┘                                 │
│                                                                              │
│  ★ Arch gives you total control. You build the system piece by piece.       │
│  ★ Ubuntu/Debian give you stability with pre-configured defaults.           │
│  ★ Fedora sits in between — modern packages, pre-configured.                │
│  ★ All distros share the same Linux kernel. The difference is package       │
│    manager and default apps.                                                 │
│                                                                              │
│  📖 Filesystem deep-dive → DIRECTORY_GUIDE.md                                │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 🪟 Display Servers — The Family Tree

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│                    ┌─────────────────────────────────┐                       │
│                    │       DISPLAY SERVER             │                      │
│                    │  (Draws pixels, handles input)   │                      │
│                    └───────────────┬─────────────────┘                       │
│                                    │                                         │
│                                    ▼                                         │
│        ┌───────────────────────────┼───────────────────────────┐             │
│        ▼                           ▼                           ▼             │
│  ┌────────────┐             ┌────────────┐             ┌────────────┐       │
│  │  WAYLAND   │             │    X11     │             │  Wayland   │       │
│  │  ★ YOU     │             │  (X.Org)   │             │  + XWayland│       │
│  │  ARE HERE  │             │  Old way   │             │  (backward │       │
│  └──────┬─────┘             └──────┬─────┘             │  compat)  │       │
│         │                          │                   └────────────┘       │
│         │                          │                                         │
│         ▼                          ▼                                         │
│  ┌────────────────────┐    ┌────────────────────┐                            │
│  │  WAYLAND COMPOSITORS│   │  X11 WINDOW MANAGERS│                           │
│  │  Manage windows on │   │  (i3, bspwm,        │                           │
│  │  top of Wayland    │   │   awesome, Openbox) │                           │
│  └──────────┬─────────┘   └────────────────────┘                            │
│             │                                                               │
│        ┌────┴────────────────────────────┐                                  │
│        ▼                                  ▼                                 │
│  ┌────────────┐                    ┌────────────┐                           │
│  │  TILING    │                    │  STACKING  │                           │
│  │  (auto-    │                    │  (free-    │                           │
│  │  arrange)  │                    │  floating) │                           │
│  └──────┬─────┘                    └──────┬─────┘                           │
│         │                                  │                                │
│  ┌──────┴──────────┐              ┌──────┴──────────┐                      │
│  │ ★ Hyprland ★   │              │  KWin (KDE)     │                      │
│  │  Sway           │              │  Mutter (GNOME) │                      │
│  │  River          │              └─────────────────┘                      │
│  │  Wayfire        │                                                       │
│  └─────────────────┘                                                       │
│                                                                              │
│  ★ Wayland is modern (2010s+). X11 is from the 80s and being replaced.      │
│  ★ Hyprland is the most popular Wayland tiling compositor.                  │
│  ★ This repo configures Hyprland with animations, blur, and keybinds.       │
│                                                                              │
│  📖 All compositors compared → KNOWLEDGE_BASE.md                             │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 🎯 The 3 Bars — Side By Side

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  ┌────────────────────────────────────────────────────────────────────────┐  │
│  │                             🎯  II (RECOMMENDED)                      │  │
│  │                                                                        │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │  │
│  │  │  /    │    │    │  ▓▓▓  │  📁 ~  │  🔊  │    │    │    │  │  │
│  │  └──────────────────────────────────────────────────────────────────┘  │  │
│  │                                                                        │  │
│  │  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐     │  │
│  │  │   Top Bar        │  │   Side Bar       │  │   Waffle        │     │  │
│  │  │   Classic look   │  │  Vertical panel  │  │  Desktop icons  │     │  │
│  │  └──────────────────┘  └──────────────────┘  └──────────────────┘     │  │
│  │                                                                        │  │
│  │  ★ Full desktop shell — bar + panels + lock screen + notifications    │  │
│  │  ★ Alt+N works (Nepali calendar popup)                                │  │
│  │  ★ Blur, transparency, weather, clock, system tray                    │  │
│  │  ★ Switch between 3 looks by changing one setting in config.json       │  │
│  └────────────────────────────────────────────────────────────────────────┘  │
│                                                                              │
│  ┌────────────────────────────────────────────────────────────────────────┐  │
│  │                             🌸  DMS                                   │  │
│  │                                                                        │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │  │
│  │  │  ⓿  │  ❶ ❷  │  ⬛  │    │  🔊  │    │    │  📅 │       │  │  │
│  │  └──────────────────────────────────────────────────────────────────┘  │  │
│  │                                                                        │  │
│  │  ★ Full desktop shell with a different aesthetic                      │  │
│  │  ★ Workspace dots instead of numbers ★ Cleaner, minimal look          │  │
│  │  ✖ No Alt+N (Nepali calendar unavailable)                             │  │
│  │  ✖ Less customizable than II                                          │  │
│  └────────────────────────────────────────────────────────────────────────┘  │
│                                                                              │
│  ┌────────────────────────────────────────────────────────────────────────┐  │
│  │                            🧱  WAYBAR                                 │  │
│  │                                                                        │  │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │  │
│  │  │  1  2  3  │    │    │  🔊  │    │    │    │             │  │  │
│  │  └──────────────────────────────────────────────────────────────────┘  │  │
│  │                                                                        │  │
│  │  ★ Just a bar. Pure and simple.                                       │  │
│  │  ★ Fastest option. Least resource usage.                              │  │
│  │  ✖ No lock screen ✖ No panels ✖ No calendar ✖ No system tray extras  │  │
│  └────────────────────────────────────────────────────────────────────────┘  │
│                                                                              │
│  📖 How to switch bars → KNOWLEDGE_BASE.md                                   │
│  📖 All keyboard shortcuts → KEYBINDS.md                                     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## ✨ Features That Set This Apart

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  ⚡  KEYBOARD-FIRST                                                          │
│     ┌──────────────────────────────────────────────────────────────────┐     │
│     │  Super+Enter  → Open terminal     Super+Q  → Close window       │     │
│     │  Super+W      → Switch wallpaper  Super+D  → App launcher       │     │
│     │  Super+[1-9]  → Switch workspace  Super+SH → Reload config      │     │
│     │  Super+Shift+[1-9] → Move window to workspace                    │     │
│     │  Alt+N        → Nepali calendar (II only)                       │     │
│     │                                                                  │     │
│     │  Your mouse is for browsing. Your keys control the desktop.      │     │
│     └──────────────────────────────────────────────────────────────────┘     │
│     📖 Full list → KEYBINDS.md                                                │
│                                                                              │
│  🎨  3 LOOKS, 1 SWITCH                                                       │
│     ┌──────────────────────────────────────────────────────────────────┐     │
│     │  You're not stuck with one look. Run:                          │     │
│     │                                  ┌────────────┐                 │     │
│     │  II Top bar      ◄─── "panelFamily": "ii"                      │     │
│     │  II Side bar     ◄─── "panelFamily": "ii" + "vertical": true   │     │
│     │  II Waffle       ◄─── "panelFamily": "waffle"                  │     │
│     │                                  └────────────┘                 │     │
│     │  Change → killall quickshell && quickshell -c ii → new look   │     │
│     └──────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  🖱️  MOUSE SPEED FIX (Built-in)                                             │
│     ┌──────────────────────────────────────────────────────────────────┐     │
│     │  If your mouse feels like it's moving through molasses:         │     │
│     │                                                                  │     │
│     │  mouse-accel.py boosts it 3x using evdev (low-level Linux       │     │
│     │  input system). Runs automatically on login.                    │     │
│     │                                                                  │     │
│     │  ┌────────────────┐    ┌────────────────┐    ┌───────────────┐  │     │
│     │  │  Before: 🐢   │ →  │  3x Boost      │ →  │  After: 🐇   │  │     │
│     │  │  10cm to cross│    │  (evdev magic)  │    │  3cm to cross│  │     │
│     │  │  the screen   │    │                 │    │  the screen  │  │     │
│     │  └────────────────┘    └────────────────┘    └───────────────┘  │     │
│     └──────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  🌐  NEPALI CALENDAR (Alt+N)                                                 │
│     ┌──────────────────────────────────────────────────────────────────┐     │
│     │  IIIIIIII  IIII                                                    │    │
│     │  Press Alt+N → a popup with today's Nepali date appears.         │     │
│     │  Only works with the II bar (uses Quickshell II IPC).            │     │
│     └──────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  🤖  AI ASSISTANT (opencode)                                                 │
│     ┌──────────────────────────────────────────────────────────────────┐     │
│     │  "opencode what does the bar config do?" — and I answer.         │     │
│     │  Built-in AI assistant that knows this repo inside out.          │     │
│     └──────────────────────────────────────────────────────────────────┘     │
│                                                                              │
│  📦  ONE-COMMAND REINSTALL                                                   │
│     ┌──────────────────────────────────────────────────────────────────┐     │
│     │  All 100+ packages listed in packages/                          │     │
│     │  → New computer → 2 commands → you're home                      │     │
│     └──────────────────────────────────────────────────────────────────┘     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 🗺️ Repo Map — Every Directory Explained

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  arch-hyprland-dotfiles/                                                     │
│  │                                                                          │
│  ├── 🪟  hypr/              ── Window manager (Hyprland)                   │
│  │   ├── hyprland.conf      ── Screen resolution, gaps, borders, blur      │
│  │   ├── hyprlock.conf      ── Lock screen appearance                      │
│  │   ├── hypridle.conf      ── When to sleep / turn off display            │
│  │   └── custom/            ── Keybinds, startup programs, mouse settings  │
│  │                                                                          │
│  ├── 🖥️  kitty/             ── Terminal (Kitty)                           │
│  │   └── kitty.conf         ── Font size, opacity, background color        │
│  │                                                                          │
│  ├── 🐟  shell/fish/        ── Shell (Fish)                               │
│  │   ├── config.fish        ── Aliases, environment variables              │
│  │   ├── functions/         ── Custom commands (sessions, ocode, etc.)     │
│  │   └── completions/       ── Tab completion for opencode                 │
│  │                                                                          │
│  ├── 🎨  illogical-impulse/ ── ★ THE MAIN CONFIG ★                       │
│  │   └── config.json        ── Bar layout, colors, clock, weather, fonts  │
│  │                            ★ Change this = change your whole desktop    │
│  │                                                                          │
│  ├── 🤖  opencode/          ── AI assistant config                         │
│  │   └── tui.json           ── Colors, keybinds for the AI TUI             │
│  │                                                                          │
│  ├── 📜  scripts/           ── Personal tools                              │
│  │   ├── random_wallpaper.sh  ── Cycle wallpapers (Super+W)                │
│  │   ├── mouse-accel.py       ── 3x mouse speed boost (evdev)              │
│  │   └── mouse-accel-start    ── Start/stop the mouse fix                  │
│  │                                                                          │
│  ├── 🔧  misc/              ── Git identity                                │
│  │   └── gitconfig          ── Name + email for git commits                │
│  │                                                                          │
│  ├── 📦  packages/          ── ★ REINSTALL PACKAGES ★                     │
│  │   ├── official-packages.txt  ── pacman -S --needed -                    │
│  │   └── aur-packages.txt       ── yay -S --needed -                       │
│  │                                                                          │
│  └── 📚  Guide Files (what you're reading right now)                       │
│      ├── ⌨️  KEYBINDS.md      ── All shortcuts on one page                 │
│      ├── 📋  FILE_GUIDE.md    ── Every file explained (deeper)            │
│      ├── 🗺️  DIRECTORY_GUIDE.md ── Linux filesystem for beginners         │
│      ├── 🧠  KNOWLEDGE_BASE.md  ── Full system explained                  │
│      └── 🚀  SETUP_GUIDE.md     ── Step-by-step install                   │
│                                                                              │
│  📖 Every file with line-by-line explanation → FILE_GUIDE.md                 │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 🎮 Customization Playground

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  Each of these takes under 60 seconds:                                      │
│                                                                              │
│  ┌──────────────────────────────────────────────────────────────────────────┐│
│  │  🔤  BIGGER TEXT                                                        ││
│  │                                                                          ││
│  │  File:  ~/.config/kitty/kitty.conf                                       ││
│  │  Find:  font_size 14                                                     ││
│  │  Edit:  font_size 18      ← change just the number                      ││
│  │  Done:  Open a new terminal window                                      ││
│  └──────────────────────────────────────────────────────────────────────────┘│
│                                                                              │
│  ┌──────────────────────────────────────────────────────────────────────────┐│
│  │  🖼️  NEW WALLPAPER                                                      ││
│  │                                                                          ││
│  │  1. Drop .jpg files in ~/Pictures/Wallpapers/                            ││
│  │  2. Press  Super+W                                                       ││
│  │  3. Done. Instant background change.                                    ││
│  └──────────────────────────────────────────────────────────────────────────┘│
│                                                                              │
│  ┌──────────────────────────────────────────────────────────────────────────┐│
│  │  🎨  BAR ON THE SIDE                                                   ││
│  │                                                                          ││
│  │  File:  ~/.config/illogical-impulse/config.json                          ││
│  │  Find:  "vertical": false                                                ││
│  │  Edit:  "vertical": true      ← swap false → true                       ││
│  │  Reload:  killall quickshell && quickshell -c ii                        ││
│  └──────────────────────────────────────────────────────────────────────────┘│
│                                                                              │
│  ┌──────────────────────────────────────────────────────────────────────────┐│
│  │  ⌨️  NEW SHORTCUT                                                       ││
│  │                                                                          ││
│  │  File:  ~/.config/hypr/custom/keybinds.lua                               ││
│  │  Add:  keys = { "SUPER", "B" }, command = "firefox"                     ││
│  │  Reload:  Super+Shift+R         ← reloads entire Hyprland config        ││
│  └──────────────────────────────────────────────────────────────────────────┘│
│                                                                              │
│  ┌──────────────────────────────────────────────────────────────────────────┐│
│  │  🌈  NEW COLOR SCHEME                                                   ││
│  │                                                                          ││
│  │  File:  ~/.config/illogical-impulse/config.json                          ││
│  │  Find:  "colors": { ... }                                                ││
│  │  Edit:  Change any hex color (e.g., "#ff00ff" for pink)                  ││
│  │  Reload:  killall quickshell && quickshell -c ii                        ││
│  └──────────────────────────────────────────────────────────────────────────┘│
│                                                                              │
│  📖 Every file explained → FILE_GUIDE.md                                     │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 🚀 Install

<details>
<summary><b>🟦 Arch Linux — click to expand</b></summary>

```bash
# 1. Clone the repo
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles

# 2. Install packages
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt

# 3. Copy configs
cp -r ~/dotfiles/hypr/*              ~/.config/hypr/
cp -r ~/dotfiles/kitty/*             ~/.config/kitty/
cp -r ~/dotfiles/opencode/*          ~/.config/opencode/
cp -r ~/dotfiles/shell/fish/*        ~/.config/fish/
cp    ~/dotfiles/illogical-impulse/config.json  ~/.config/illogical-impulse/
cp -r ~/dotfiles/scripts/*           ~/.local/bin/
cp    ~/dotfiles/misc/gitconfig      ~/.gitconfig

# 4. Log out, select Hyprland at the login screen
```

</details>

<details>
<summary><b>🟠 Ubuntu / 🟣 Fedora / 🌿 Debian — click to expand</b></summary>

```bash
# Configs work on any distro. Install the pieces first:

# Hyprland
sudo apt install hyprland          # Ubuntu / Debian
sudo dnf install hyprland          # Fedora

# Terminal + Shell
sudo apt install kitty fish        # Ubuntu / Debian
sudo dnf install kitty fish        # Fedora

# Bar (Illogical-Impulse) + Quickshell
# See: github.com/outfoxxed/illogical-impulse
# See: github.com/Quickshell/quickshell

# Then run the cp commands from the Arch section above
```

</details>

<br>

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  🔄  After install → Log out → Select "Hyprland" → You're in 🎉             │
│                                                                              │
│  First thing: Press Super + /  to see the keybind menu.                      │
│                                                                              │
│  📖 Detailed step-by-step → SETUP_GUIDE.md                                   │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 📚 Learning Path — Where To Go From Here

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│   Here's the recommended order for a beginner:                              │
│                                                                              │
│                                                                              │
│   ① 📖  README.md          ← YOU ARE HERE                                   │
│       System overview. What's in the repo. How it all connects.             │
│                                                                              │
│         │  ▼                                                                │
│                                                                              │
│   ② ⌨️  KEYBINDS.md       ← PRINT THIS FIRST                               │
│       Every shortcut listed. Tape it to your monitor until you memorize.    │
│                                                                              │
│         │  ▼                                                                │
│                                                                              │
│   ③ 🗺️  DIRECTORY_GUIDE.md ← LINUX FILESYSTEM 101                         │
│       What is /home? /etc? /usr? /var? Explained with pictures.             │
│                                                                              │
│         │  ▼                                                                │
│                                                                              │
│   ④ 📋  FILE_GUIDE.md      ← REPO DEEP-DIVE                                │
│       What every single file in this repo does and when to change it.       │
│                                                                              │
│         │  ▼                                                                │
│                                                                              │
│   ⑤ 🧠  KNOWLEDGE_BASE.md  ← FULL STACK EXPLAINED                         │
│       Distros, display servers, compositors, bars — the whole picture.     │
│                                                                              │
│         │  ▼                                                                │
│                                                                              │
│   ⑥ 🚀  SETUP_GUIDE.md     ← WHEN YOU START FRESH                         │
│       Install Arch + Hyprland + this config on a new machine.              │
│                                                                              │
│                                                                              │
│   🔄  You can jump to any guide at any time.                                │
│   🔄  Each one is written for complete beginners.                           │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

<br>

<div align="center">

```
╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║                                                                              ║
║          ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░              ║
║          ░                                                          ░        ║
║          ░     🐧  "Everything is a file.  Edit the file. Done."    ░        ║
║          ░                                                          ░        ║
║          ░     Built with ❤️  for the Linux curious.                ░        ║
║          ░                                                          ░        ║
║          ░     ⭐  Star this repo if you learned something          ║        ║
║          ░                                                          ░        ║
║          ░     Questions? → Open a GitHub issue                     ║        ║
║          ░                                                          ░        ║
║          ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░              ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝

```

</div>
