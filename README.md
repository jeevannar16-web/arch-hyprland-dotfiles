<div align="center">

```
╔════════════════════════════════════════════════════════════════════════╗
║   █████╗ ██████╗  ██████╗██╗  ██╗  ██╗  ██╗██╗   ██╗██████╗ ██████╗ ║
║  ██╔══██╗██╔══██╗██╔════╝██║  ██║  ██║  ██║╚██╗ ██╔╝██╔══██╗██╔══██╗║
║  ███████║██████╔╝██║     ███████║  ███████║ ╚████╔╝ ██████╔╝██████╔╝║
║  ██╔══██║██╔══██╗██║     ██╔══██║  ██╔══██║  ╚██╔╝  ██╔══██╗██╔═══╝ ║
║  ██║  ██║██║  ██║╚██████╗██║  ██║  ██║  ██║   ██║   ██║  ██║██║     ║
║  ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝  ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝     ║
║                                                                        ║
║     🚀 Arch · 🪟 Hyprland · ⚡ Quickshell · 🎨 II · 🐟 Fish          ║
║                                                                        ║
╚════════════════════════════════════════════════════════════════════════╝

</div>

<br>

<div align="center">

[![Hyprland](https://img.shields.io/badge/WM-Hyprland-🟢-89b4fa?style=for-the-badge&logo=linux&logoColor=white)](https://hyprland.org)
[![Fish](https://img.shields.io/badge/Shell-Fish-🐟-a6e3a1?style=for-the-badge&logo=gnubash&logoColor=white)](https://fishshell.com)
[![Kitty](https://img.shields.io/badge/Terminal-Kitty-🖥️-f9e2af?style=for-the-badge&logo=windowsterminal&logoColor=white)](https://sw.kovidgoyal.net/kitty)
[![II](https://img.shields.io/badge/Desktop-II-🎨-f38ba8?style=for-the-badge&logo=materialdesignicons&logoColor=white)](https://github.com/outfoxxed/illogical-impulse)
[![Arch](https://img.shields.io/badge/OS-Arch-🔵-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org)
[![MIT](https://img.shields.io/badge/License-MIT-📜-f9e2af?style=for-the-badge)](LICENSE)

<br>

[🐧 Distros](#distros) **·** [🪟 Display Servers](#display-servers) **·** [🏗️ Architecture](#architecture) **·** [🎯 3 Bars](#bars)
[✨ Features](#features) **·** [🚀 Install](#install) **·** [🎨 Customize](#customize) **·** [🗺️ Repo](#repo)
[⌨️ Shortcuts](KEYBINDS.md) **·** [📚 Learn](#learn)

</div>

---

Hey there! 👋 This repo is **two things in one**:

- **①** A fully-configured **Arch + Hyprland desktop** — install in 2 commands
- **②** A **Linux course** — every file explained, every concept broken down

Whether you've been using Linux for 10 years or you just installed it yesterday, **this repo meets you where you are.**

> ⭐ **The only dotfiles repo that teaches you Linux as you go**

---

## 🐧 Linux Distros — The Family Tree
<a id="distros"></a>

```
                    ┌─────────────────────────────────┐
                    │      🐧 LINUX KERNEL             │
                    │  (Heart of every Linux system)   │
                    └───────────────┬─────────────────┘
                                    │
                                    ▼
                    ┌─────────────────────────────────┐
                    │       PACKAGE MANAGER            │
                    │  (The tool that installs apps)   │
                    └───────────────┬─────────────────┘
                                    │
        ┌───────────────────────────┼───────────────────────────┐
        ▼                           ▼                           ▼
  ┌────────────┐             ┌────────────┐             ┌────────────┐
  │   pacman   │             │    apt     │             │    dnf     │
  └──────┬─────┘             └──────┬─────┘             └──────┬─────┘
         │                          │                          │
         ▼                          ▼                          ▼
  ┌────────────┐             ┌────────────┐             ┌────────────┐
  │ ★ ARCH ★  │             │  DEBIAN    │             │  FEDORA    │
  │  ═══════  │             │            │             │            │
  │ YOU ARE   │             │  Ubuntu    │             │            │
  │ HERE 🎯  │             │  Mint      │             │            │
  └───────────┘             │  Pop!_OS   │             └────────────┘
                            └────────────┘
```

**What is a distro?** A **distro** = the Linux kernel + a package manager + default apps. Every distro runs the same kernel — the difference is how you install software and what comes pre-installed.

- **★ Arch** ← You are here. Total control. You build everything yourself.
- **★ Debian/Ubuntu** ← Pre-configured. Just works. Best for beginners.
- **★ Fedora** ← Latest packages + pre-configured. Middle ground.

> 📖 Filesystem deep-dive → [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md)

---

## 🪟 Display Servers & Compositors — The Family Tree
<a id="display-servers"></a>

```
                    ┌─────────────────────────────────┐
                    │       DISPLAY SERVER             │
                    │  (Draws pixels, handles input)   │
                    └───────────────┬─────────────────┘
                                    │
                                    ▼
        ┌───────────────────────────┼───────────────────────────┐
        ▼                           ▼                           ▼
  ┌────────────────────┐    ┌────────────────────┐    ┌────────────────────┐
  │  WAYLAND ★ YOU    │    │  X11 (X.Org)       │    │  Wayland +         │
  │  ═══════════════  │    │  Old way (1980s)   │    │  XWayland          │
  │  ✅ Modern        │    │  ❌ Screen tear     │    │  (backwards        │
  │  ✅ Secure        │    │  ❌ Insecure        │    │   compatibility)   │
  │  ✅ Smooth        │    │  ❌ Being replaced  │    │                    │
  └────────┬──────────┘    └────────────────────┘    └────────────────────┘
           │
           ▼
  ┌────────────────────────────────────────────────┐
  │              WAYLAND COMPOSITORS                │
  │  Programs that manage windows on top of Wayland │
  └────────┬───────────────────────────┬────────────┘
           │                           │
           ▼                           ▼
  ┌────────────────────┐    ┌────────────────────┐
  │  TILING            │    │  STACKING          │
  │  Auto-arrange      │    │  Free-floating     │
  │  windows           │    │  windows           │
  └────────┬───────────┘    └────────┬───────────┘
           │                         │
  ┌────────┴──────────┐    ┌────────┴──────────┐
  │ ★ Hyprland ★    │    │  KWin (KDE)       │
  │  Sway            │    │  Mutter (GNOME)   │
  │  River           │    │                   │
  │  Wayfire         │    │                   │
  └──────────────────┘    └──────────────────┘
```

**What is a compositor?** A **compositor** draws windows, runs animations, and handles input. It runs on top of a display server (Wayland or X11).

**Hyprland** is a **tiling compositor** — windows auto-arrange so nothing overlaps. Keyboard controls everything.

> 📖 All compositors compared → [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md)

---

## 🏗️ System Architecture — How Everything Fits
<a id="architecture"></a>

```
               ┌──────────────────────────────────────────────────────┐
               │                   🧑 YOU                             │
               │         (Keyboard + Mouse + Commands)               │
               └──────────────────────┬───────────────────────────────┘
                                      │
                                      ▼
               ┌──────────────────────────────────────────────────────┐
               │              🪟 HYPRLAND (Compositor)                │
               │                                                      │
               │  ┌──────────┐  ┌──────────┐  ┌──────────────────┐   │
               │  │ Window   │  │ Keybinds │  │ Animations       │   │
               │  │ tiling   │  │ Super+X  │  │ Blur / Glow      │   │
               │  └────┬─────┘  └────┬─────┘  └────────┬─────────┘   │
               └───────┼─────────────┼──────────────────┼─────────────┘
                       │             │                  │
                       ▼             ▼                  ▼
    ┌────────────────────────────────────────────────────────────────┐
    │                     QUICKSHELL (Widget Engine)                  │
    │           ┌─────────────────┐    ┌─────────────────┐           │
    │           │  🎯 II Config  │    │  🌸 DMS Config │           │
    │           │  ★ RECOMMENDED │    │  (alternative)  │           │
    │           │  Top / Side /  │    │  Workspace dots │           │
    │           │  Waffle look   │    │  Minimal look   │           │
    │           └────────────────┘    └─────────────────┘           │
    │  🧱 Waybar (simple bar — no Quickshell needed)                 │
    └────────────────────────────────────────────────────────────────┘
                                      │
                                      ▼
               ┌──────────────────────────────────────────────────────┐
               │  🖥️ Kitty  │  🐟 Fish  │  🌐 Browser  │  📁 Files  │
               └──────────────────────┬───────────────────────────────┘
                                      │
                                      ▼
               ┌──────────────────────────────────────────────────────┐
               │              🌐 WAYLAND (Display Protocol)           │
               │    Smooth · Secure · Modern · The Future             │
               └──────────────────────┬───────────────────────────────┘
                                      │
                                      ▼
               ┌──────────────────────────────────────────────────────┐
               │                🐧 LINUX KERNEL                       │
               │     CPU · RAM · GPU · Disks · USB · Network          │
               └──────────────────────────────────────────────────────┘
```

**💡 Analogy: Quickshell = Chrome Browser**

Quickshell is the engine (like Chrome). **II** and **DMS** are websites that run inside it. Switch "websites" without changing the browser.

> 📖 Full deep-dive → [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) **·** Every file explained → [FILE_GUIDE.md](FILE_GUIDE.md)

---

## 🎯 The 3 Bars — Side By Side
<a id="bars"></a>

```
  ┌──────────────────────────────────────────────────────────────────────────┐
  │                       🎯  BAR 1: II ★ RECOMMENDED                      │
  │                                                                          │
  │  ┌──────────────────────────────────────────────────────────────────┐    │
  │  │    │    │    │  ▓▓▓  │  📁 ~  │  🔊  │    │    │    │    │
  │  └──────────────────────────────────────────────────────────────────┘    │
  │                                                                          │
  │  ★ Full desktop: bar + panels + lock screen + notifications             │
  │  ★ 3 looks → Top / Side / Waffle (switch in config.json)                │
  │  ★ Alt+N = Nepali calendar  ★ Blur + transparency                       │
  │  ★ Most customizable. Use this one.                                     │
  │                                                                          │
  ├──────────────────────────────────────────────────────────────────────────┤
  │                       🌸  BAR 2: DMS                                     │
  │                                                                          │
  │  ┌──────────────────────────────────────────────────────────────────┐    │
  │  │  ⓿  │  ❶ ❷  │  ⬛  │    │  🔊  │    │    │  📅 │       │    │
  │  └──────────────────────────────────────────────────────────────────┘    │
  │                                                                          │
  │  ★ Full desktop shell (different aesthetic) ★ Workspace dots            │
  │  ✖ Alt+N doesn't work ✖ Less customizable                              │
  │                                                                          │
  ├──────────────────────────────────────────────────────────────────────────┤
  │                       🧱  BAR 3: Waybar (Simple Bar)                     │
  │                                                                          │
  │  ┌──────────────────────────────────────────────────────────────────┐    │
  │  │  1  2  3  │    │    │  🔊  │    │    │    │             │    │
  │  └──────────────────────────────────────────────────────────────────┘    │
  │                                                                          │
  │  ★ Just a bar. Fast. Light. ✖ No extras                                │
  └──────────────────────────────────────────────────────────────────────────┘
```

> 📖 How to switch bars → [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) **·** All shortcuts → [KEYBINDS.md](KEYBINDS.md)

---

## ✨ Features That Set This Apart
<a id="features"></a>

| ⚡ Keyboard-First | 🎨 3 Looks, 1 Switch |
|---|---|
| `Super+Enter` → terminal<br>`Super+W` → switch wallpaper<br>`Super+Q` → close window<br>`Super+[1-9]` → switch workspace<br>`Alt+N` → Nepali calendar | **Top bar** → `"panelFamily": "ii"`<br>**Side bar** → `"vertical": true`<br>**Waffle** → `"panelFamily": "waffle"`<br><br>Change → restart bar → done |
| 📖 [Full shortcut list](KEYBINDS.md) | |

| 🖱️ Mouse Speed Fix | 🌐 Nepali Calendar |
|---|---|
| Slow mouse? `mouse-accel.py` boosts it **3x** automatically.<br><br>Before: 🐢 10cm to cross screen<br>After: 🐇 3cm to cross screen | Press **Alt+N** → instant Nepali date popup.<br><br>Works with II bar only. |

| 🤖 AI Assistant | 📦 One-Command Reinstall |
|---|---|
| Ask me anything about this repo.<br>`"opencode what does X do?"` — I answer instantly. | All 100+ packages listed in `packages/`.<br>New PC → install packages → copy configs → you're home. |

---

## 🚀 Install
<a id="install"></a>

### 🟦 Arch Linux

```bash
# 1. Clone the repo
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles

# 2. Install official packages
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt

# 3. Install AUR packages (needs yay)
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt

# 4. Copy all configs
cp -r ~/dotfiles/hypr/*              ~/.config/hypr/
cp -r ~/dotfiles/kitty/*             ~/.config/kitty/
cp -r ~/dotfiles/opencode/*          ~/.config/opencode/
cp -r ~/dotfiles/shell/fish/*        ~/.config/fish/
cp    ~/dotfiles/illogical-impulse/config.json  ~/.config/illogical-impulse/
cp -r ~/dotfiles/scripts/*           ~/.local/bin/
cp    ~/dotfiles/misc/gitconfig      ~/.gitconfig

# 5. Log out → Select Hyprland → 🎉
```

<details>
<summary><b>🟠 Ubuntu / 🟣 Fedora / 🌿 Debian — click to expand</b></summary>

```bash
# The configs work on ANY distro. Just install the programs first.

# Hyprland
sudo apt install hyprland          # Ubuntu/Debian
sudo dnf install hyprland          # Fedora

# Terminal + Shell
sudo apt install kitty fish        # Ubuntu/Debian
sudo dnf install kitty fish        # Fedora

# Bar + Quickshell
# See: github.com/outfoxxed/illogical-impulse
# See: github.com/Quickshell/quickshell

# Then run the cp commands from the Arch section above
```

</details>

> 🔄 After install → **Log out** → Select **Hyprland** at login → You're in! 🎉
>
> 📖 Detailed step-by-step → [SETUP_GUIDE.md](SETUP_GUIDE.md)

---

## 🎨 Customization Playground
<a id="customize"></a>

| Want | File to Edit | What to Change |
|---|---|---|
| 🔤 **Bigger Text** | `~/.config/kitty/kitty.conf` | `font_size 14 → 18` |
| 🖼️ **New Wallpaper** | Drop `.jpg` in `~/Pictures/` | Press `Super+W` |
| 🎨 **Side Bar** | `illogical-impulse/config.json` | `"vertical": false → true` |
| ⌨️ **New Shortcut** | `hypr/custom/keybinds.lua` | Add `{ SUPER, B } → firefox` |
| 🌈 **New Colors** | `illogical-impulse/config.json` | Change hex in `"colors"` |
| 📂 **Wallpaper Folder** | `~/.local/bin/random_wallpaper.sh` | Change `WALLPAPER_DIR` |

> 📖 Every file explained → [FILE_GUIDE.md](FILE_GUIDE.md) **·** Linux filesystem → [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md)

---

## 🗺️ Repo Map — Every Directory & File
<a id="repo"></a>

```
arch-hyprland-dotfiles/
│
├── 🪟  hypr/                 ── Window manager
│   ├── hyprland.conf         ── Resolution, gaps, blur
│   ├── hyprlock.conf         ── Lock screen
│   ├── hypridle.conf         ── Sleep timers
│   └── custom/               ── Keybinds + startup + mouse
│
├── 🖥️  kitty/                ── Terminal
│   └── kitty.conf            ── Font size, opacity, colors
│
├── 🐟  shell/fish/           ── Shell
│   ├── config.fish           ── Aliases, env vars
│   ├── functions/            ── Custom commands
│   └── completions/          ── Tab completion
│
├── 🎨  illogical-impulse/    ── ★ THE MAIN CONFIG
│   └── config.json           ── Bar, colors, clock, weather
│
├── 🤖  opencode/             ── AI assistant
│   └── tui.json              ── Colors + keybinds
│
├── 📜  scripts/              ── Tools
│   ├── random_wallpaper.sh   ── Cycle wallpapers
│   ├── mouse-accel.py        ── 3x mouse boost
│   └── mouse-accel-start     ── Start/stop the fix
│
├── 🔧  misc/                 ── Git identity
│   └── gitconfig             ── Name + email
│
├── 📦  packages/             ── ★ PACKAGE LISTS
│   ├── official-packages.txt ── pacman -S --needed -
│   └── aur-packages.txt      ── yay -S --needed -
│
├── ⌨️  KEYBINDS.md           ── All shortcuts (print this!)
├── 📋  FILE_GUIDE.md         ── Every file explained
├── 🗺️  DIRECTORY_GUIDE.md    ── Linux filesystem for beginners
├── 🧠  KNOWLEDGE_BASE.md     ── Full system deep-dive
└── 🚀  SETUP_GUIDE.md        ── Step-by-step install guide
```

---

## 📚 Learning Path — Where To Go Next
<a id="learn"></a>

```
           🏁 START
             │
             ▼
    ① 📖 README.md
       (you are here)
             │
             ▼
    ② ⌨️ KEYBINDS.md
       (print this first!)
             │
             ▼
    ③ 🗺️ DIRECTORY_GUIDE.md
       (Linux filesystem 101)
             │
             ▼
    ④ 📋 FILE_GUIDE.md
       (what every file does)
             │
             ▼
    ⑤ 🧠 KNOWLEDGE_BASE.md
       (full system explained)
             │
             ▼
    ⑥ 🚀 SETUP_GUIDE.md
       (fresh install guide)
```

> **Start at the top. Work your way down. Or jump straight to what you need.**

---

<div align="center">

> **"Everything is a file. Edit the file. Done."**

<br>

[🐧 Distros](#distros) **·** [🪟 Display Servers](#display-servers) **·** [🏗️ Architecture](#architecture) **·** [🎯 3 Bars](#bars)
[✨ Features](#features) **·** [🚀 Install](#install) **·** [🎨 Customize](#customize) **·** [🗺️ Repo](#repo)
[⌨️ Shortcuts](KEYBINDS.md) **·** [📚 Learn](#learn)

<br>

```
╔════════════════════════════════════════════════════════════════════════╗
║             Built with ❤️  for the Linux curious                      ║
║             ⭐ Star if you learned something new                      ║
║             🙋 Questions? → Open a GitHub issue                       ║
║                                                                        ║
╚════════════════════════════════════════════════════════════════════════╝
```

</div>
