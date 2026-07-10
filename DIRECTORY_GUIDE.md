# Linux Directory Tree — Beginner's Guide

This is what you see when you type `ls /`:

```
/          ← THE ROOT. Everything starts here.
├── home   ← YOUR STUFF (files, configs, scripts)
├── etc    ← System settings (rarely touch)
├── usr    ← Programs and libraries (pacman manages)
├── boot   ← Linux kernel (DON'T TOUCH)
├── dev    ← Hardware as files (DON'T TOUCH)
├── proc   ← Running processes (DON'T TOUCH)
├── sys    ← Kernel info (DON'T TOUCH)
├── tmp    ← Temp files (auto-deleted)
├── var    ← Logs and caches (auto-managed)
├── opt    ← Optional apps like Chrome
├── mnt    ← USB drives show up here
├── run    ← Runtime files (auto-managed)
├── srv    ← Server data (empty unless you run a server)
├── bin    → usr/bin (shortcut)
├── lib    → usr/lib (shortcut)
├── lib64  → usr/lib (shortcut)
├── sbin   → usr/bin (shortcut)
├── root   ← Root user's home (not you)
└── lost+found ← Recovered files after crash
```

---

## The Only 3 That Matter For Customization

### ✅ `home/Jeevan/` — EVERYTHING YOU CUSTOMIZE

```
~/
├── .config/          → ALL app settings (fish, hypr, kitty, opencode)
├── .local/bin/       → Your personal scripts (wallpaper, mouse boost)
├── .bashrc           → Bash settings
├── .gitconfig        → Git identity (name, email)
├── Pictures/         → Your wallpapers
├── Downloads/        → Downloaded files
├── Documents/        → Your documents
└── Projects/         → Your code
```

**These are files YOU created or edited.** Without them, the system still works but looks default.

### ⚠️ `etc/` — System Settings (read-only, need sudo)

```
/etc/
├── pacman.conf        → Package manager settings
├── environment        → System PATH and variables
├── sudoers            → Who can use sudo
├── pacman.d/          → Mirror list for downloads
├── systemd/           → System services config
└── ... (90+ other files)
```

**You rarely touch these.** When you `sudo pacman -S package`, it manages these automatically.

### ❌ Everything Else — Never Touch

| Directory | What happens if you delete it? |
|-----------|-------------------------------|
| `bin/` | No commands — can't even type `ls` |
| `boot/` | Computer won't start |
| `dev/` | Keyboard and mouse stop working |
| `lib/` | Programs can't load — crash immediately |
| `opt/` | Chrome and MicroTeX disappear |
| `proc/` | Programs can't communicate — system freezes |
| `sys/` | Kernel loses hardware — system crashes |
| `tmp/` | Some apps crash (browser, etc.) |
| `var/` | Package manager breaks, no logs |

---

## Real-Life Analogy

```
/                           = The building entrance
├── home/Jeevan/            = YOUR apartment (you control everything inside)
├── etc/                    = Building rules & notices board
├── usr/bin/                = Shared toolbox (everyone uses these tools)
├── boot/                   = Building foundation (don't touch)
├── dev/                    = Pipes, electrical, plumbing (in the walls)
├── proc/                   = Building directory (who's in which room)
├── tmp/                    = Trash chute (emptied nightly)
├── var/                    = Maintenance logs
```

**You live in your apartment (`/home/Jeevan/`). The rest is building infrastructure.**

---

## Visual Flow: What happens when you start your computer

```
Power ON
    │
    ▼
BIOS/UEFI (firmware)                     ← stored on motherboard
    │
    ▼
Bootloader (GRUB) from /boot/            ← loads Linux kernel
    │
    ▼
Kernel starts                            ← initializes hardware via /sys/ & /dev/
    │
    ▼
Systemd starts services                  ← reads /etc/systemd/
    │
    ▼
Display Manager (SDDM) starts            ← login screen
    │
    ▼
YOU LOG IN
    │
    ▼
Hyprland starts                          ← from ~/.config/hypr/
    │
    ├── Quickshell (top bar, clock)      ← from ~/.config/quickshell/
    ├── Illogical-Impulse (themes)       ← from ~/.config/illogical-impulse/
    ├── scripts run (wallpaper, mouse)   ← from ~/.local/bin/
    │
    ▼
You open Kitty → Fish starts             ← from ~/.config/kitty/ + ~/.config/fish/
    │
    ▼
You type commands
```

**Everything YOU control is in `~/.config/` and `~/.local/bin/`. The rest is pre-installed plumbing.**

---

## Quick Reference Card

```
Want to...                    → Go to this file
─────────────────────────────────────────────────
Change wallpaper              → ~/.local/bin/random_wallpaper.sh
Change mouse speed            → ~/.config/hypr/custom/general.lua
Add command alias             → ~/.config/fish/config.fish
Change terminal font/opacity  → ~/.config/kitty/kitty.conf
Change lock screen look       → ~/.config/hypr/hyprlock.conf
Change keyboard shortcuts     → ~/.config/hypr/custom/keybinds.lua
Change sleep/lock timeouts    → ~/.config/hypr/hypridle.conf
Change opencode colors        → ~/.config/opencode/opencode.jsonc
Change GTK app theme          → ~/.config/gtk-3.0/settings.ini
Change QT app theme           → ~/.config/Kvantum/
Add startup program           → ~/.config/hypr/custom/execs.lua
See installed packages        → official-packages.txt / aur-packages.txt
```

---

## What Happens When You Reinstall

1. Install Arch
2. Install `pacman -S` everything from `official-packages.txt`
3. Install `yay -S` everything from `aur-packages.txt`
4. Copy `~/.config/` folder → all settings back
5. Copy `~/.local/bin/` → all scripts back

**That's it.** The 17 other directories are recreated automatically by installing packages and booting.
