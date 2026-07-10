# 🚀 Setup Guide — New Machine Installation

> See README.md → "Install On Any Distro" for the quick version.
> This file has the complete step-by-step for setting up on a fresh system.

---

## 📋 Before You Start

You need:
- ✅ An Arch-based distro (Arch, EndeavourOS, Manjaro)
- ✅ Hyprland installed and running
- ✅ Internet connection
- ✅ This repo cloned: `git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git`

---

## 📦 Step 1: Install Packages

### Arch (pacman)
```bash
sudo pacman -S --needed - < ~/dotfiles/packages/official-packages.txt
```

### AUR (yay)
```bash
yay -S --needed - < ~/dotfiles/packages/aur-packages.txt
```

> ⚠️ If yay isn't installed: `sudo pacman -S --needed base-devel git && git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si`

### Other Distros
Install these manually via your package manager:
- `kitty` (terminal)
- `fish` (shell)
- `waybar` (bar — optional, II uses quickshell)
- `quickshell` (widget engine — required for II/DMS)
- `python-evdev` (mouse speed booster)
- `illogical-impulse` (from AUR/GitHub releases)

---

## 📁 Step 2: Copy Config Files

```bash
# Create directories if they don't exist
mkdir -p ~/.config/hypr ~/.config/kitty ~/.config/opencode ~/.config/fish/functions ~/.config/fish/completions ~/.config/illogical-impulse ~/.local/bin ~/Pictures/Wallpapers

# Copy everything
cp -r ~/dotfiles/hypr/*           ~/.config/hypr/
cp -r ~/dotfiles/kitty/*          ~/.config/kitty/
cp -r ~/dotfiles/opencode/*       ~/.config/opencode/
cp -r ~/dotfiles/shell/fish/*     ~/.config/fish/
cp    ~/dotfiles/illogical-impulse/config.json  ~/.config/illogical-impulse/config.json
cp -r ~/dotfiles/scripts/*        ~/.local/bin/
cp    ~/dotfiles/misc/gitconfig   ~/.gitconfig

# Make scripts executable
chmod +x ~/.local/bin/*
```

---

## 👤 Step 3: Update Git Identity

```bash
# Edit with YOUR name and email
nano ~/.gitconfig
```

Change these lines:
```
[user]
    name = Your Name
    email = your@email.com
```

---

## 🖼️ Step 4: Add Wallpapers

```bash
# Copy your wallpapers
cp /path/to/your/wallpapers/* ~/Pictures/Wallpapers/
```

Or just download a few:
```bash
mkdir -p ~/Pictures/Wallpapers
# Put any .jpg/.png files there
```

---

## 🔄 Step 5: Reload and Test

```bash
# Reload Hyprland config
hyprctl reload

# Start the II bar
quickshell --config ii

# Test that shortcuts work
# Super+W → should change wallpaper
# Super+Return → should open Kitty
```

---

## 🐭 Step 6: Test Mouse Speed

If your mouse feels slow:
```bash
bash ~/.local/bin/mouse-accel-start
```

To change the multiplier (3x is default):
```bash
nano ~/.local/bin/mouse-accel.py
# Find "multiplier = 3.0" and change the number
```

---

## 🎯 What To Customize First

```
┌────────────────────────────────────────────────────┐
│  1️⃣  🔤 Change terminal font size                 │
│      → ~/.config/kitty/kitty.conf                  │
│      → Find "font_size" → change number            │
│                                                     │
│  2️⃣  🖼️ Change wallpaper                          │
│      → Drop images in ~/Pictures/Wallpapers/       │
│      → Press Super+W                               │
│                                                     │
│  3️⃣  ⌨️ Add an alias                               │
│      → ~/.config/fish/config.fish                  │
│      → Add: alias ll "ls -la"                      │
│                                                     │
│  4️⃣  🎨 Change bar style                           │
│      → ~/.config/illogical-impulse/config.json     │
│      → Try "panelFamily": "waffle" or vertical     │
│                                                     │
│  5️⃣  😴 Change sleep timing                        │
│      → ~/.config/hypr/hypridle.conf                │
│      → Change the timeout numbers                  │
└────────────────────────────────────────────────────┘
```

---

## 🔁 Switching Bars On The New Machine

```bash
# II (default — recommended)
quickshell --config ii

# Waybar (simple)
killall quickshell
waybar
```

---

## 🆘 Something Broke?

```
┌────────────────────────────────────────────────────────┐
│                                                        │
│  🔧 No bar showing?                                    │
│  → Run: quickshell --config ii                        │
│                                                        │
│  🔧 Shortcuts not working?                             │
│  → Run: hyprctl reload                                │
│                                                        │
│  🔧 Wallpaper not changing?                            │
│  → Check ~/Pictures/Wallpapers/ has images             │
│                                                        │
│  🔧 Worst case: copy from GitHub                       │
│  → cp ~/dotfiles/illogical-impulse/config.json ~/.config/illogical-impulse/config.json
│  → killall quickshell && quickshell --config ii       │
│                                                        │
└────────────────────────────────────────────────────────┘
```

---

## 📚 Related Files

| File | 🏷️ What it covers |
|------|------------------|
| `README.md` | 🏁 Start here — beginner guide |
| `DIRECTORY_GUIDE.md` | 🗺️ Linux filesystem for beginners |
| `FILE_GUIDE.md` | 📋 What every file does |
| `KNOWLEDGE_BASE.md` | 🧠 Deep system explanation |
