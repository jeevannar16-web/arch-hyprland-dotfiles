# 🏠 Arch Hyprland Dotfiles

> Beautiful, minimal, fully-explained. For beginners who want to understand their system.

---

## 🧠 Before Anything: How Linux Works

**Everything in Linux is a file.**

```
Your keyboard  →  /dev/input/event3   (a file)
Your mouse     →  /dev/input/event4   (a file)
Your hard disk →  /dev/sda            (a file)  
A program      →  /usr/bin/python3    (a file)
Your settings  →  ~/.config/kitty/kitty.conf  (a file)
A running app  →  Look in /proc/      (files)
System info    →  Look in /sys/       (files)
```

This is the superpower of Linux. **Everything is connected through files.** Change a file → change the behavior. No registry, no hidden databases. Just text files.

### The Only 2 Directories You Need To Know

```
/                     ← Everything starts here (the root)
│
├── home/YOU/         ← YOUR WORLD (everything you customize)
│   ├── .config/           ← All app settings
│   ├── .local/bin/        ← Your personal scripts
│   └── Pictures/          ← Your wallpapers
│
└── everything else   ← The system (you never touch this)
```

**That's it.** The system is plumbing. Your home is your apartment. You only decorate your apartment.

---

## ✨ Why These Dotfiles?

**Most dotfile repos assume you already know Linux. This one doesn't.**

| Other repos | This repo |
|------------|-----------|
| Just dump config files, figure it out yourself | Every file explained in plain English |
| Assume you know terminal commands | Tells you exactly what to type |
| Arch-only packages | **Works on any distro + Hyprland** |
| No roadmap for beginners | Start here → understand system → customize → done |

---

## 📦 What You Get

```
┌───────────────────────────────────────────────────────────┐
│                      YOUR DESKTOP                         │
├───────────────────────────────────────────────────────────┤
│                                                           │
│  🔝 II BAR (top bar)                                      │
│  ┌────┬──────┬─────┬──────────┬──────────┬──────┬──────┐ │
│  │  │ 1 2 3 │ ▓▓▓ │ Terminal │  📁 ~/  │ 🔊  │ 🕐  │ │
│  └────┴──────┴─────┴──────────┴──────────┴──────┴──────┘ │
│                                                           │
│  ┌────────────────────────────────────────────────────┐   │
│  │                                                    │   │
│  │            Kitty Terminal                          │   │
│  │            Beautiful, transparent                  │   │
│  │            Fish shell with autocomplete            │   │
│  │                                                    │   │
│  │  ~ ❯ ls                                           │   │
│  │  ~ ❯ _                                            │   │
│  │                                                    │   │
│  └────────────────────────────────────────────────────┘   │
│                                                           │
│  🖼️ Auto-changing wallpapers                              │
│  🐭 Mouse speed boost (for slow wireless mice)            │
│  🗓️ Nepali calendar (Alt+N)                              │
│  🤖 opencode AI assistant ready                          │
│                                                           │
└───────────────────────────────────────────────────────────┘
```

---

## 🚀 Install On Any Distro With Hyprland

### Step 1: Get the files
```bash
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles
```

### Step 2: Install what you need

**Arch:**
```bash
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt
```

**Ubuntu / Fedora / Others:**
```bash
# Install these manually via your package manager:
#   kitty, fish, waybar, quickshell, python-evdev
# Then install Illogical-Impulse from its GitHub releases
```

### Step 3: Copy configs
```bash
mkdir -p ~/.config/hypr ~/.config/kitty ~/.config/opencode ~/.config/fish ~/.config/illogical-impulse ~/.local/bin

cp -r ~/dotfiles/hypr/*           ~/.config/hypr/
cp -r ~/dotfiles/kitty/*          ~/.config/kitty/
cp -r ~/dotfiles/opencode/*       ~/.config/opencode/
cp -r ~/dotfiles/shell/fish/*     ~/.config/fish/
cp    ~/dotfiles/illogical-impulse/config.json  ~/.config/illogical-impulse/config.json
cp -r ~/dotfiles/scripts/*        ~/.local/bin/
cp    ~/dotfiles/misc/gitconfig   ~/.gitconfig
```

### Step 4: Logout and back in

Select "Hyprland" at the login screen. Done.

---

## 🎨 How To Customize (No Coding Required)

All customization is just **editing text files**. Here's everything you can change:

### Quick Wins (5 minutes each)

```
┌────────────────────────────────────────────────────┐
│  Want bigger text in terminal?                     │
│  → Open ~/.config/kitty/kitty.conf                 │
│  → Change font_size 14  →  font_size 16           │
│  → Save, close, open a new terminal                │
├────────────────────────────────────────────────────┤
│  Want transparent terminal?                        │
│  → Open ~/.config/kitty/kitty.conf                 │
│  → Change background_opacity 1.0  →  0.85         │
├────────────────────────────────────────────────────┤
│  Want a different wallpaper?                        │
│  → Drop images in ~/Pictures/Wallpapers/           │
│  → Press Super+W                                   │
├────────────────────────────────────────────────────┤
│  Want a shorter terminal prompt?                    │
│  → Open ~/.config/fish/config.fish                 │
│  → Change the fish_greeting line                   │
└────────────────────────────────────────────────────┘
```

### Bigger Changes

```
┌────────────────────────────────────────────────────┐
│  Want different keyboard shortcuts?                │
│  → Open ~/.config/hypr/custom/keybinds.lua         │
│  → See "Super+Q = close window" → change it       │
├────────────────────────────────────────────────────┤
│  Want your bar on the side instead of top?         │
│  → Open ~/.config/illogical-impulse/config.json    │
│  → Find "vertical": false → change to true        │
│  → Run: killall quickshell && quickshell --config ii│
├────────────────────────────────────────────────────┤
│  Want a different bar style (Waffle / Waybar)?     │
│  → See "Switching Bars" section below              │
├────────────────────────────────────────────────────┤
│  Want programs to start automatically?             │
│  → Open ~/.config/hypr/custom/execs.lua            │
│  → Add: hl.exec_cmd("name-of-program")            │
└────────────────────────────────────────────────────┘
```

---

## 🔄 Switching Between Bars

This repo comes with **3 different bars**. You can switch anytime:

### 1️⃣ II (Current — Recommended)
The default. Full-featured bar + lock screen + panels + everything.

```bash
killall waybar 2>/dev/null
sed -i 's/"panelFamily": "waffle"/"panelFamily": "ii"/' ~/.config/illogical-impulse/config.json
sed -i 's/"vertical": true/"vertical": false/' ~/.config/illogical-impulse/config.json
quickshell --config ii
```

### 2️⃣ II Side Bar
Same as above but on the side:

```bash
sed -i 's/"vertical": false/"vertical": true/' ~/.config/illogical-impulse/config.json
killall quickshell && quickshell --config ii
```

### 3️⃣ Waybar
Simple, clean, minimal:

```bash
killall quickshell
waybar
```

---

## ⌨️ Keyboard Shortcuts

| Key | What it does |
|-----|-------------|
| `Super+Return` | Open terminal |
| `Super+Q` | Close current window |
| `Super+W` | Change wallpaper |
| `Super+Space` | Float/unfloat window |
| `Super+1-9` | Switch to workspace 1-9 |
| `Super+Shift+1-9` | Move window to workspace |
| `Alt+N` | Nepali calendar |
| `Alt+E` | English calendar |
| `Super+Shift+Q` | Log out |

---

## 📁 What's In The Repo

| Folder | What's inside | Size |
|--------|--------------|------|
| `hypr/` | Window manager settings, keybinds, lock screen | ⭐ Your customization |
| `kitty/` | Terminal colors, font, opacity | ⭐ Your customization |
| `opencode/` | AI assistant colors | ⭐ Your customization |
| `shell/fish/` | Shell prompt, aliases, helpers | ⭐ Your customization |
| `illogical-impulse/` | Bar, clock, weather — ALL your II settings | ⭐ Your customization |
| `scripts/` | Wallpaper, mouse speed, Nepali date | ⭐ Your customization |
| `misc/` | Git identity | ⭐ Your customization |
| `packages/` | Lists of installed software | 📋 Reference only |

---

## 📚 If You Want To Understand Deeper

| File | What it explains |
|------|-----------------|
| `KNOWLEDGE_BASE.md` | Everything — system stack, Wayland, bars, keybinds |
| `DIRECTORY_GUIDE.md` | Linux filesystem for beginners |
| `WHY_EVERYTHING.md` | Why each program exists on your system |
| `FILE_GUIDE.md` | What every file in the repo does |
| `SYSTEM_MAP.md` | Where everything lives on disk |

---

## ❓ FAQ

**"Do I need to know programming?"**
No. You just edit text files. If you can use a text editor, you can customize this.

**"What if I break something?"**
Copy the file back from GitHub. Every file in this repo is backed up.

**"Can I use this on Ubuntu?"**
Yes, if you install Hyprland and Illogical-Impulse first. The config files work on any distro.

**"Why should I use these dotfiles instead of others?"**
Because every file is explained. Other repos drop 50 config files on you and say "figure it out." This repo teaches you as you go.

---

> Made with 🧠 for beginners. Questions? Open an issue on GitHub.
