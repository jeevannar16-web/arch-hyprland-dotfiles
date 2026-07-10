# 🏠 Arch + Hyprland Dotfiles

> Complete beginner-friendly guide to what this is, how it works, and how to use it.

---

## 📖 Where To Start (Pick Your Level)

| If you... | Start here |
|-----------|-----------|
| **Know nothing about Linux** 🤔 | [1. How Linux Files Work](#1-how-linux-files-work) |
| **Want to understand your system** 🖥️ | [2. What's Running On Your Computer](#2-whats-running-on-your-computer) |
| **Want to customize something** 🎨 | [3. What Each File Does](#3-what-each-file-does) |
| **Want to install on a new PC** 🚀 | [4. Full Install Guide](#4-full-install-guide) |
| **Just want a quick reference** 📋 | [5. Quick Reference](#5-quick-reference) |

---

## 1. How Linux Files Work

### The Directory Tree (Simplified)

```
/                    ← Root (like your C:\ drive)
├── home/Jeevan/     ← YOUR HOME (your apartment, you control everything here)
│   ├── .config/          ← All app settings live here
│   ├── .local/bin/       ← Your personal scripts
│   └── Pictures/         ← Your wallpapers
├── usr/             ← Programs and code (pacman manages this, leave alone)
├── etc/             ← System settings (rarely touch, needs sudo)
├── boot/            ← Linux kernel (DON'T TOUCH)
└── ...              ← Everything else is system plumbing (leave alone)
```

**Golden rule:** You only customize things in `/home/Jeevan/`. Everything else is the operating system.

### What is `~` ?

```
~    =   /home/Jeevan/   (shorthand for your home)
~/.config/kitty/kitty.conf   =   /home/Jeevan/.config/kitty/kitty.conf
```

You can use `~` from anywhere — no need to `cd /home` first.

---

## 2. What's Running On Your Computer

```
┌─────────────────────────────────────────────────────────────┐
│                    YOUR SYSTEM STACK                        │
├─────────────────────────────────────────────────────────────┤
│  Wayland (display protocol) — draws everything on screen    │
│                                                             │
│  Hyprland (window manager) — arranges windows, animations   │
│                                                             │
│  Quickshell (widget engine) — draws bar, panels, lock screen│
│  ├── II (Illogical-Impulse) ← current bar + panels         │
│  ├── DMS (Dank Material Shell) ← different look            │
│  └── Waybar (simple bar, separate program)                 │
│                                                             │
│  Kitty (terminal emulator) — where you type commands        │
│  Fish (shell) — reads your typed commands                   │
│  opencode (AI coding assistant)                             │
└─────────────────────────────────────────────────────────────┘
```

### What Each Piece Does

| Layer | What it is | Analogy |
|-------|-----------|---------|
| **Wayland** | The system that draws pixels on screen | The engine in a car |
| **Hyprland** | Manages windows (tiling, animations, borders) | The steering wheel and pedals |
| **Quickshell** | Draws your bar, lock screen, panels | The dashboard and infotainment |
| **II / DMS** | Config for Quickshell (tells it what to draw) | The dashboard layout/style |
| **Waybar** | A simple bar (alternative to Quickshell) | A simple gauge cluster |
| **Kitty** | Terminal program | The window into the computer |
| **Fish** | Shell (reads commands, shows prompt) | The language you speak to the computer |

### The 3 Bars You Can Choose From

```
BAR OPTION 1: II (current) ──────────────────────────────────
┌────┬──────┬─────┬──────────┬──────────┬──────┬──────┬────┐
│  │ Apps │ ▓▓▓ │ 📁 ~/.c  │ Terminal │ 🔈  │    │ 🕐 │
└────┴──────┴─────┴──────────┴──────────┴──────┴──────┴────┘
Full desktop shell — bar + panels + app launcher + lock screen

BAR OPTION 2: DMS ──────────────────────────────────────────
┌────┬──────┬──────┬──────────┬──────┬──────┬──────┬───┬───┐
│ ⓿  │ ❶ ❷  │ ⬛  │ Terminal │ 🔊   │    │    │ 📅 │ 🕐│
└────┴──────┴──────┴──────────┴──────┴──────┴──────┴───┴───┘
Different look, same engine (Quickshell)

BAR OPTION 3: Waybar ───────────────────────────────────────
┌──────┬──────┬──────────┬──────┬──────┬──────┬──────┬─────┐
│ 1 2  │    │ Terminal │ 🔊   │    │    │    │ 🕐  │
└──────┴──────┴──────────┴──────┴──────┴──────┴──────┴─────┘
Just a bar (simple, no panels or extras)
```

---

## 3. What Each File Does

### Your Customization Files (backed up on GitHub)

| Repo folder | Goes to your system at | What it controls |
|------------|----------------------|------------------|
| `hypr/` | `~/.config/hypr/` | Window manager, keybinds, mouse, lock screen, sleep |
| `kitty/` | `~/.config/kitty/` | Terminal font, opacity, colors, tabs |
| `opencode/` | `~/.config/opencode/` | AI coding assistant colors/shortcuts |
| `shell/fish/` | `~/.config/fish/` | Shell prompt, aliases, opencode helpers |
| `illogical-impulse/` | `~/.config/illogical-impulse/` | **ALL your II settings** — bar, theme, clock, weather, fonts |
| `scripts/` | `~/.local/bin/` | Wallpaper randomizer, mouse speed booster, Nepali date |
| `misc/gitconfig` | `~/.gitconfig` | Your git name/email |
| `packages/` | (reference only) | List of everything installed on this system |

### Quick Reference Card

| Want to... | Edit this file |
|-----------|---------------|
| Change wallpaper | `~/.local/bin/random_wallpaper.sh` |
| Change mouse speed | `~/.config/hypr/custom/general.lua` |
| Add a command alias (shortcut) | `~/.config/fish/config.fish` |
| Change terminal font/opacity | `~/.config/kitty/kitty.conf` |
| Change lock screen look | `~/.config/hypr/hyprlock.conf` |
| Change keyboard shortcuts | `~/.config/hypr/custom/keybinds.lua` |
| Change lock/sleep timings | `~/.config/hypr/hypridle.conf` |
| Change bar style/theme | `~/.config/illogical-impulse/config.json` |
| Change opencode colors | `~/.config/opencode/opencode.jsonc` |
| Add a program to autostart | `~/.config/hypr/custom/execs.lua` |
| See what packages are installed | `packages/official-packages.txt` |

### Switching Between Bar Styles

```bash
# Switch to II top bar (current)
killall waybar 2>/dev/null
sed -i 's/"panelFamily": "waffle"/"panelFamily": "ii"/' ~/.config/illogical-impulse/config.json
sed -i 's/"vertical": true/"vertical": false/' ~/.config/illogical-impulse/config.json
quickshell --config ii

# Switch to II side bar
sed -i 's/"vertical": false/"vertical": true/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii

# Switch to II waffle style
sed -i 's/"panelFamily": "ii"/"panelFamily": "waffle"/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii

# Switch to Waybar
killall quickshell
waybar

# Switch to DMS
killall waybar quickshell 2>/dev/null
quickshell --path /usr/share/quickshell/dms/shell.qml
```

---

## 4. Full Install Guide

### On a New Arch + Hyprland System

```bash
# 1. Clone the repo
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles

# 2. Install all packages
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt

# 3. Copy configuration files to their places
cp -r ~/dotfiles/hypr/* ~/.config/hypr/
cp -r ~/dotfiles/kitty/* ~/.config/kitty/
cp -r ~/dotfiles/opencode/* ~/.config/opencode/
cp -r ~/dotfiles/shell/* ~/.config/
cp -r ~/dotfiles/illogical-impulse/* ~/.config/illogical-impulse/
cp -r ~/dotfiles/scripts/* ~/.local/bin/
cp ~/dotfiles/misc/gitconfig ~/.gitconfig

# 4. Log out and back in (or reboot)
```

### On Ubuntu / Fedora (partial)

Only shell, kitty, opencode, and scripts will work. You'd need to install Hyprland and II manually.

---

## 5. Quick Reference

### Shortcuts That Always Work (no matter which bar you use)

| Key | Does what |
|-----|-----------|
| `Super+Return` | Open terminal (Kitty) |
| `Super+Q` | Close current window |
| `Super+W` | Change wallpaper |
| `Alt+N` | Show Nepali calendar |
| `Alt+E` | Show English calendar |
| `Super+Space` | Toggle window floating/tiled |
| `Super+Shift+Q` | Exit Hyprland (log out) |

### Important Paths

| Path | What's there |
|------|-------------|
| `~/.config/illogical-impulse/config.json` | **ALL** your II settings |
| `~/.config/hypr/custom/keybinds.lua` | All keyboard shortcuts |
| `~/.config/hypr/hypridle.conf` | Lock/sleep timings |
| `~/.config/hypr/hyprlock.conf` | Lock screen appearance |
| `~/.config/hypr/custom/execs.lua` | Programs that start automatically |
| `~/.local/bin/` | Your personal scripts |
| `~/Pictures/Wallpapers/` | Put wallpapers here |

---

## 📚 Deeper Reading

| File | What it covers |
|------|---------------|
| `KNOWLEDGE_BASE.md` | Complete system explanation + all concepts |
| `DIRECTORY_GUIDE.md` | Beginner-friendly Linux directory tree guide |
| `FILE_GUIDE.md` | What each file in the repo does |
| `SYSTEM_MAP.md` | Your system filesystem mapped out |
| `WHY_EVERYTHING.md` | Why everything is on your system |
| `SETUP_GUIDE.md` | Full reinstall steps |

---

> **Questions?** Open an issue at github.com/jeevannar16-web/arch-hyprland-dotfiles
