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

[🌐 Home](#) • [🚀 Install](#install) • [🎨 Customize](#customize) • [⌨️ Shortcuts](keybinds.md) • [📚 Learn](#learn)

</div>

---

## 📡 The Signal

> **Most dotfile repos dump 50 files on you and say "good luck."**
>
> This one teaches you Linux as you go. Every file explained. Every concept broken down.
> No prior knowledge needed. Just curiosity.

---

## 🧠 Linux In One Lesson

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│   💻 Windows → Settings hidden in a registry (㊙️)                │
│   🍎 macOS   → Settings hidden in .plist files (㊙️)               │
│   🐧 Linux   → Settings are PLAIN TEXT FILES (📄) ← YOU CONTROL    │
│                                                                     │
│   ★ Change a file → change the behavior. ★                         │
│   ★ Copy from GitHub → undo any mistake. ★                         │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

<details>
<summary>🖱️ Click to see: "Everything is a file" examples</summary>

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│   📄  Your keyboard     →  /dev/input/event3     (a file)          │
│   📄  Your mouse        →  /dev/input/event4     (a file)          │
│   📄  Your hard drive   →  /dev/sda              (a file)          │
│   📄  Terminal font     →  ~/.config/kitty/kitty.conf  (a file)    │
│   📄  Bar colors        →  ~/.config/illogical-impulse/config.json │
│   📄  Keyboard shortcuts → ~/.config/hypr/custom/keybinds.lua      │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

</details>

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│   🌐  WAYLAND (Display Protocol)                                    │
│   │   Draws pixels on screen. The engine.                          │
│   ▼                                                                │
│   ┌───────────────────────────────────────────────────────────┐    │
│   │  🪟  HYPRLAND (Window Manager / Compositor)               │    │
│   │  │   Arranges windows. Animations. Blur. Borders.         │    │
│   │  │   This is what YOU control with your config files.     │    │
│   │  ▼                                                        │    │
│   │  ┌─────────────────────────────────────────────────────┐  │    │
│   │  │  ⚡  QUICKSHELL (Widget Engine)                     │  │    │
│   │  │  │   Draws your bar, lock screen, panels.           │  │    │
│   │  │  │   Like Chrome browser:                           │  │    │
│   │  │  │   • Quickshell = Chrome                          │  │    │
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
└─────────────────────────────────────────────────────────────────────┘
```

---

## 🎯 Why Every Folder Exists

```
arch-hyprland-dotfiles/
│
├── 🪟  hypr/                  ← WINDOW MANAGER SETTINGS
│                               Everything Hyprland: keybinds, lock screen,
│                               mouse speed, startup programs, sleep timer.
│                               ⚡ Change how windows behave.
│
├── 🖥️  kitty/                 ← TERMINAL CONFIG
│                               Font size, opacity, colors.
│                               ⚡ Change what your terminal looks like.
│
├── 🐟  shell/fish/            ← SHELL CONFIG
│                               Prompt, aliases, opencode helpers.
│                               ⚡ Change how commands work.
│
├── 🎨  illogical-impulse/     ← BAR + THEME (THE BIG ONE)
│                               Your entire desktop shell: bar layout,
│                               clock, weather, fonts, transparency.
│                               ⚡ Change how your desktop looks.
│
├── 🤖  opencode/              ← AI ASSISTANT
│                               Colors and keybinds for opencode.
│                               ⚡ Change AI appearance.
│
├── 📜  scripts/               ← YOUR TOOLS
│                               Wallpaper randomizer, mouse speed booster,
│                               Nepali date script.
│                               ⚡ These are YOUR personal programs.
│
├── 🔧  misc/                  ← MISC CONFIGS
│                               Git name/email.
│                               ⚡ Change your identity.
│
├── 📦  packages/              ← PACKAGE LISTS
│                               Every program installed on this system.
│                               📋 Reference for reinstalling.
│
├── ⌨️  KEYBINDS.md            ← SHORTCUTS CHEAT SHEET
│                               Every keyboard shortcut in one file.
│                               🎯 Print this. Memorize it.
│
└── 📚  (guide files)          ← README.md, DIRECTORY_GUIDE.md,
                                 FILE_GUIDE.md, KNOWLEDGE_BASE.md,
                                 SETUP_GUIDE.md
```

---

## <a name="bars"></a>🔄 The 3 Bars — Choose Your Look

```
┌────────────────────────────────────────────────────────────────────┐
│  🎯  BAR 1: II (Current — The Best One)                           │
│  ╭────────────────────────────────────────────────────────────╮   │
│  │    │    │    │  ▓▓▓  │  📁 ~  │  🔊  │    │    │ 🕐│   │
│  ╰────────────────────────────────────────────────────────────╯   │
│  ★ Full desktop shell (bar + panels + lock screen + everything)   │
│  ★ 3 looks: Top / Side / Waffle                                   │
│  ★ Alt+N works (Nepali calendar)                                  │
├────────────────────────────────────────────────────────────────────┤
│  🌸  BAR 2: DMS (Dank Material Shell — Your Old One)              │
│  ╭────────────────────────────────────────────────────────────╮   │
│  │  ⓿  │  ❶ ❷  │  ⬛  │    │  🔊  │    │    │  📅 │ 🕐│   │
│  ╰────────────────────────────────────────────────────────────╯   │
│  ★ Full desktop shell (different look)                            │
│  ✖ Alt+N doesn't work                                             │
├────────────────────────────────────────────────────────────────────┤
│  🧱  BAR 3: Waybar (Simple Bar)                                   │
│  ╭────────────────────────────────────────────────────────────╮   │
│  │  1 2  │    │    │  🔊  │    │    │    │ 🕐          │   │
│  ╰────────────────────────────────────────────────────────────╯   │
│  ★ Just a bar (simple, fast)                                      │
│  ✖ No lock screen, no panels, no extras                          │
│  ✖ Alt+N doesn't work                                            │
└────────────────────────────────────────────────────────────────────┘
```

<details>
<summary>🔄 Click for bar switching commands</summary>

```bash
# 🎯 Switch to II (recommended)
killall waybar 2>/dev/null
sed -i 's/"panelFamily": "waffle"/"panelFamily": "ii"/' ~/.config/illogical-impulse/config.json
sed -i 's/"vertical": true/"vertical": false/' ~/.config/illogical-impulse/config.json
quickshell --config ii

# ↔️ Switch II to side bar
sed -i 's/"vertical": false/"vertical": true/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii

# 🧱 Switch to Waybar
killall quickshell
waybar
```

</details>

---

## <a name="customize"></a>🎨 Customization Quick Start

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  🕐  5 MINUTE CHANGES (Instant results)                            │
│                                                                     │
│  ┌─ 🔤  BIGGER TEXT ───────────────────────────────────────────┐   │
│  │  1. Open ~/.config/kitty/kitty.conf                          │   │
│  │  2. Find font_size 14                                        │   │
│  │  3. Change to font_size 16                                   │   │
│  │  4. Save → open new terminal → DONE                         │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─ 🖼️  NEW WALLPAPER ─────────────────────────────────────────┐   │
│  │  1. Drop images in ~/Pictures/Wallpapers/                     │   │
│  │  2. Press Super+W                                            │   │
│  │  3. DONE                                                     │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─ 🎨  BAR ON SIDE ───────────────────────────────────────────┐   │
│  │  1. Open ~/.config/illogical-impulse/config.json             │   │
│  │  2. Find "vertical": false → change to true                 │   │
│  │  3. Run: killall quickshell && quickshell --config ii       │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─ ⌨️  ADD ALIAS (shortcut command) ─────────────────────────┐   │
│  │  1. Open ~/.config/fish/config.fish                         │   │
│  │  2. Add: alias ll "ls -la"                                  │   │
│  │  3. Save → open new terminal → type ll → DONE             │   │
│  └──────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## <a name="install"></a>🚀 Install In 2 Minutes

```bash
# Step 1: Get the files
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles

# Step 2: One command to install everything (Arch only)
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt

# Step 3: Copy configs
cp -r ~/dotfiles/hypr/*           ~/.config/hypr/
cp -r ~/dotfiles/kitty/*          ~/.config/kitty/
cp -r ~/dotfiles/opencode/*       ~/.config/opencode/
cp -r ~/dotfiles/shell/fish/*     ~/.config/fish/
cp    ~/dotfiles/illogical-impulse/config.json  ~/.config/illogical-impulse/config.json
cp -r ~/dotfiles/scripts/*        ~/.local/bin/
cp    ~/dotfiles/misc/gitconfig   ~/.gitconfig

# Step 4: Log out → log back in → 🎉
```

> **Not on Arch?** Install Hyprland + Kitty + Fish + Quickshell + Illogical-Impulse via your package manager, then run Step 3. Configs work on any distro.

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
