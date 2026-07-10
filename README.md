<div align="center">

```
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║     █████╗ ██████╗  ██████╗██╗  ██╗                         ║
║    ██╔══██╗██╔══██╗██╔════╝██║  ██║                         ║
║    ███████║██████╔╝██║     ███████║                         ║
║    ██╔══██║██╔══██╗██║     ██╔══██║                         ║
║    ██║  ██║██║  ██║╚██████╗██║  ██║                         ║
║    ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝                         ║
║                                                              ║
║     ██╗  ██╗██╗   ██╗██████╗ ██████╗ ██╗      █████╗ ███╗  ██╗██████╗
║     ██║  ██║╚██╗ ██╔╝██╔══██╗██╔══██╗██║     ██╔══██╗████╗ ██║██╔══██╗
║     ███████║ ╚████╔╝ ██████╔╝██████╔╝██║     ███████║██╔██╗██║██║  ██║
║     ██╔══██║  ╚██╔╝  ██╔══██╗██╔═══╝ ██║     ██╔══██║██║╚████║██║  ██║
║     ██║  ██║   ██║   ██║  ██║██║     ███████╗██║  ██║██║ ╚███║██████╔╝
║     ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝     ╚══════╝╚═╝  ╚═╝╚═╝  ╚══╝╚═════╝
║                                                              ║
║     🚀 Arch Linux + Hyprland + Illogical-Impulse             ║
║     ✨ Beautiful. Minimal. Fully Explained.                   ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝

```

[![Hyprland](https://img.shields.io/badge/WM-Hyprland-🪟-brightgreen?style=for-the-badge)]()
[![Fish](https://img.shields.io/badge/Shell-Fish-🐟-blue?style=for-the-badge)]()
[![Kitty](https://img.shields.io/badge/Terminal-Kitty-🖥️-purple?style=for-the-badge)]()
[![II](https://img.shields.io/badge/Shell-Illogical--Impulse-🎨-orange?style=for-the-badge)]()

---

[🌐 Home](#) • [🐧 Linux](#linux-basics) • [🏗️ Stack](#system-architecture) • [🚀 Install](#install) • [🎨 Customize](#customize) • [⌨️ Shortcuts](KEYBINDS.md) • [📚 Learn](#learn)

</div>

---

## 📡 The Signal

> **Most dotfile repos dump 50 files on you and say "good luck."**
>
> This one teaches you Linux as you go. Every file explained. Every concept broken down.
> No prior knowledge needed. Just curiosity.

---

## <a name="linux-basics"></a>🐧 Linux Basics (2-Minute Crash Course)

### What is a Linux Distro?

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│   A "distro" = Linux kernel + package manager + default apps        │
│                                                                     │
│   🏠  Arch      → You build everything yourself (what you use)     │
│   🟠  Ubuntu    → Everything comes pre-configured                   │
│   🔵  Fedora    → Mix of both, latest packages                     │
│   🌿  Debian    → Super stable, older packages                     │
│   🍭  Mint      │ Ubuntu-based, for Windows switchers              │
│                                                                     │
│   ★ This repo is built on Arch. Configs work on any distro          │
│     if you install Hyprland + the apps first.                       │
│                                                                     │
│   📖 Deeper → DIRECTORY_GUIDE.md (Linux filesystem explained)       │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### What is a Display Server / Compositor?

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│   The software that draws pixels on your screen and handles         │
│   your mouse/keyboard input.                                        │
│                                                                     │
│   🆕  Wayland  → Modern, secure, smooth (YOU HAVE THIS)            │
│   🧓  X11      → Old, less secure, screen tearing (being replaced) │
│                                                                     │
│   A "compositor" (like Hyprland) runs on top of Wayland and         │
│   manages: window positions, animations, borders, workspaces.       │
│                                                                     │
│   ★ Hyprland is a tiling compositor → windows auto-arrange          │
│     so you never overlap them.                                     │
│                                                                     │
│   📖 Deeper → KNOWLEDGE_BASE.md (all compositors compared)          │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### The One Rule: Everything Is A File

```
💻 Windows → Registry (hidden binary mess)
🍎 macOS   → .plist files (XML, hard to edit)
🐧 Linux   → PLAIN TEXT FILES 📄 ← YOU edit them

★ Change a file → change behavior.
★ Copy from GitHub → undo any mistake.
```

<details>
<summary>🖱️ Click to see examples</summary>

```
📄  Terminal font    → ~/.config/kitty/kitty.conf           (edit = bigger text)
📄  Bar colors       → ~/.config/illogical-impulse/config.json  (edit = new theme)
📄  Keyboard keys    → ~/.config/hypr/custom/keybinds.lua  (edit = new shortcut)
📄  Your mouse       → /dev/input/event4                   (read = raw data)
📄  Your keyboard    → /dev/input/event3                   (read = raw data)
```

</details>

---

## <a name="system-architecture"></a>🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│   🌐  WAYLAND (Display Protocol)                                    │
│   │   Draws pixels. The engine under everything.                   │
│   ▼                                                                │
│   ┌───────────────────────────────────────────────────────────┐    │
│   │  🪟  HYPRLAND (Tiling Compositor / Window Manager)        │    │
│   │  │   Arranges windows. Animations. Blur. Borders.         │    │
│   │  │   This is what YOU control with config files.          │    │
│   │  ▼                                                        │    │
│   │  ┌─────────────────────────────────────────────────────┐  │    │
│   │  │  ⚡  QUICKSHELL (Widget Engine)                     │  │    │
│   │  │  │   Draws your bar, lock screen, panels.           │  │    │
│   │  │  │   Analogy:                                       │  │    │
│   │  │  │   • Quickshell = Chrome browser                  │  │    │
│   │  │  │   • II config = a website in Chrome              │  │    │
│   │  │  │   • DMS config = a different website             │  │    │
│   │  │  ▼                                                  │  │    │
│   │  │  ┌──────────┐  ┌──────────┐                        │  │    │
│   │  │  │ 🎯 II    │  │ 🌸 DMS  │                        │  │    │
│   │  │  │ (active) │  │ (old)   │                        │  │    │
│   │  │  └──────────┘  └──────────┘                        │  │    │
│   │  └─────────────────────────────────────────────────────┘  │    │
│   └───────────────────────────────────────────────────────────┘    │
│                                                                     │
│   🖥️  KITTY (Terminal) → where you type                            │
│   🐟  FISH (Shell) → reads your typed commands                      │
│   🤖  OPENCODE (AI Assistant) → helps you code                     │
│                                                                     │
│   📖 Deeper → KNOWLEDGE_BASE.md (full stack + Quickshell explained) │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Why Every Folder Exists

```
arch-hyprland-dotfiles/
│
├── 🪟  hypr/                  ← WINDOW MANAGER
│                               Keybinds, lock screen, mouse speed,
│                               sleep timer, startup programs.
│
├── 🖥️  kitty/                 ← TERMINAL
│                               Font size, opacity, colors.
│
├── 🐟  shell/fish/            ← SHELL
│                               Prompt, aliases, opencode helpers.
│
├── 🎨  illogical-impulse/     ← BAR + THEME (the big one)
│                               Bar layout, clock, weather, fonts.
│                               ★ Change how your desktop LOOKS.
│
├── 🤖  opencode/              ← AI ASSISTANT
│                               Colors + keybinds.
│
├── 📜  scripts/               ← YOUR PERSONAL TOOLS
│                               Wallpaper, mouse boost, Nepali date.
│
├── 🔧  misc/                  ← GIT IDENTITY
│                               Name + email for git.
│
├── 📦  packages/              ← PACKAGE LISTS
│                               Every installed program (for reinstall).
│
├── ⌨️  KEYBINDS.md            ← SHORTCUTS CHEAT SHEET
│                               Print this. Memorize it.
│
└── 📚  guides/                ← README, FILE_GUIDE, DIRECTORY_GUIDE,
                                 KNOWLEDGE_BASE, SETUP_GUIDE

📖 Deeper → FILE_GUIDE.md (every file explained in detail)
```

---

## <a name="bars"></a>🔄 The 3 Bars

```
┌────────────────────────────────────────────────────────────────────┐
│  🎯  BAR 1: II (Current — The Best One)                           │
│  ╭────────────────────────────────────────────────────────────╮   │
│  │    │    │    │  ▓▓▓  │  📁 ~  │  🔊  │    │    │ 🕐│   │
│  ╰────────────────────────────────────────────────────────────╯   │
│  ★ Full desktop shell (bar + panels + lock screen + everything)   │
│  ★ 3 looks: Top / Side / Waffle  ★ Alt+N works (Nepali date)     │
├────────────────────────────────────────────────────────────────────┤
│  🌸  BAR 2: DMS (Dank Material Shell)                             │
│  ╭────────────────────────────────────────────────────────────╮   │
│  │  ⓿  │  ❶ ❷  │  ⬛  │    │  🔊  │    │    │  📅 │ 🕐│   │
│  ╰────────────────────────────────────────────────────────────╯   │
│  ★ Full desktop shell (different look)  ✖ Alt+N doesn't work     │
├────────────────────────────────────────────────────────────────────┤
│  🧱  BAR 3: Waybar (Simple Bar)                                   │
│  ╭────────────────────────────────────────────────────────────╮   │
│  │  1 2  │    │    │  🔊  │    │    │    │ 🕐          │   │
│  ╰────────────────────────────────────────────────────────────╯   │
│  ★ Just a bar (simple, fast)  ✖ No extras                       │
└────────────────────────────────────────────────────────────────────┘

📖 Deeper → KNOWLEDGE_BASE.md (switch commands, Quickshell analogy)
📖 Deeper → KEYBINDS.md (keyboard shortcuts for all 3 bars)
```

---

## <a name="customize"></a>🎨 5-Minute Customizations

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  🔤  BIGGER TEXT  →  ~/.config/kitty/kitty.conf                    │
│      Change font_size 14 → 16. Save. Open new terminal. Done.      │
│                                                                     │
│  🖼️  NEW WALLPAPER  →  Drop images in ~/Pictures/Wallpapers       │
│      Press Super+W. Instant.                                       │
│                                                                     │
│  🎨  BAR ON SIDE  →  ~/.config/illogical-impulse/config.json       │
│      Find "vertical": false → true. Then:                          │
│      killall quickshell && quickshell --config ii                  │
│                                                                     │
│  ⌨️  ADD ALIAS  →  ~/.config/fish/config.fish                      │
│      Add: alias ll "ls -la"  Save. New terminal. Type ll.         │
│                                                                     │
│  🖼️  CHANGE WALLPAPER FOLDER  →  ~/.local/bin/random_wallpaper.sh │
│      Change the folder path to your own Pictures folder.           │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘

📖 Deeper → FILE_GUIDE.md (every file + when to change it)
```

---

## <a name="install"></a>🚀 Install (Any Distro)

### Arch
```bash
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt
cp -r ~/dotfiles/hypr/*           ~/.config/hypr/
cp -r ~/dotfiles/kitty/*          ~/.config/kitty/
cp -r ~/dotfiles/opencode/*       ~/.config/opencode/
cp -r ~/dotfiles/shell/fish/*     ~/.config/fish/
cp    ~/dotfiles/illogical-impulse/config.json  ~/.config/illogical-impulse/config.json
cp -r ~/dotfiles/scripts/*        ~/.local/bin/
cp    ~/dotfiles/misc/gitconfig   ~/.gitconfig
```

### Ubuntu / Fedora / Others
Install Hyprland, Kitty, Fish, Quickshell, Illogical-Impulse via your package manager, then run the `cp` commands above. Configs work everywhere.

📖 Deeper → `SETUP_GUIDE.md` (step-by-step + troubleshooting)

---

## <a name="learn"></a>📚 Learning Path

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  🏁  START HERE → README.md (this file)                           │
│  ├── ⌨️  KEYBINDS.md         → Complete shortcut reference         │
│  ├── 🗺️  DIRECTORY_GUIDE.md  → Linux filesystem explained         │
│  ├── 📋  FILE_GUIDE.md       → What every file actually does       │
│  ├── 🧠  KNOWLEDGE_BASE.md   → Full system deep-dive              │
│  └── 🚀  SETUP_GUIDE.md      → New machine install guide           │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

<div align="center">

```
╔══════════════════════════════════════════════════════════════╗
║                                                              ║
║     🐧 "Everything is a file. Edit the file. Done."         ║
║                                                              ║
║     Made with ❤️ for beginners.                             ║
║     Questions? → Open a GitHub issue                        ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
```

</div>
