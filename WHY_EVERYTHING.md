# Why Everything Is On Your System

## Your Desktop Environment Stack

These 4 things work together to create what you see on screen:

### 1. Hyprland (Window Manager) — `~/.config/hypr/`
**What it is:** The program that draws window borders, positions them, handles tiling/stacking, animations
**Why it's on your system:** It IS your desktop. Without it, you'd just see a black screen with a terminal.
**What you control:**
- `hypr/hypridle.conf` — When screen locks / sleeps
- `hypr/hyprlock.conf` — What the lock screen looks like
- `hypr/custom/general.lua` — Mouse speed, touchpad behavior
- `hypr/custom/keybinds.lua` — Keyboard shortcuts (Super+W = wallpaper, etc.)
- `hypr/custom/execs.lua` — What runs when you log in
- `hypr/custom/rules.lua` — Which apps float, which go to which workspace

### 2. Illogical-Impulse (Theme Engine) — `~/.config/illogical-impulse/`
**What it is:** A program that generates color themes from a wallpaper and applies them everywhere
**Why it's on your system:** So when you change wallpaper, your terminal, GTK apps, QT apps, and panels all change colors to match automatically
**What you control:** The wallpaper you pick determines the colors

### 3. Quickshell (Desktop Widgets) — `~/.config/quickshell/`
**What it is:** The top bar, app launcher, system tray, clock, and other on-screen UI
**Why it's on your system:** Without it, there's no clock, no wifi menu, no battery indicator — just windows on a background
**What you control:** Layout, position, what shows in the bar

### 4. Kitty (Terminal Emulator) — `~/.config/kitty/`
**What it is:** The window where you type commands
**Why it's on your system:** You need a terminal to run commands, and Kitty is fast (GPU-accelerated)
**What you control:** Font, font size, opacity/transparency, colors, keybinds, tabs

---

## The Shell Layer

### Fish Shell — `~/.config/fish/`
**What it is:** The program that reads your typed commands and runs them
**Why it's on your system:** You chose fish over bash for better autocomplete and syntax highlighting
**What you control:**
- `config.fish` — Your prompt, aliases, auto-start commands
- `functions/opencode.fish` — Lets you type `opencode -s "session name"` instead of the session ID
- `functions/sessions.fish` — The `sessions` command to list opencode sessions
- `functions/ocode.fish` — The `ocode` command showing colored help
- `completions/opencode.fish` — Tab-completion for opencode flags

### Bash — `~/.bashrc`
**What it is:** Same as fish, but for bash
**Why it's on your system:** Fallback — if fish breaks, you still have bash. Also some scripts expect bash.
**What you control:** Same as fish config (aliases, prompt, etc.)

### Starship — `~/.config/starship.toml`
**What it is:** A prompt customizer that shows git branch, time, exit codes
**Why it's on your system:** Makes your prompt look nicer with useful info
**What you control:** What info shows in the prompt

---

## Application Layer

### opencode — `~/.config/opencode/`
**What it is:** AI coding assistant (runs in terminal)
**Why it's on your system:** You installed it to help with coding
**What you control:**
- `opencode.jsonc` — UI colors
- `tui.json` — Keybinds (Tab = autocomplete, Ctrl+Tab = agent cycle)

### GTK (Gnome Toolkit) — `~/.config/gtk-3.0/` and `gtk-4.0/`
**What it is:** A library that draws buttons, menus, scrollbars for many apps
**Why it's on your system:** Firefox, file dialogs, and many Linux apps use GTK. Without config, they look ugly/default.
**What you control:** Theme name, icon theme, font

### QT / Kvantum — `~/.config/Kvantum/`
**What it is:** Same as GTK but for QT-based apps
**Why it's on your system:** Dolphin (file manager), Kate (text editor), and KDE apps use QT
**What you control:** Theme that matches your GTK theme (so all apps look consistent)

### Cursor — `~/.config/Cursor/` and `~/.config/cursor/`
**What it is:** VS Code fork with AI features
**Why it's on your system:** You code in it
**What you control:** Editor settings, extensions, keybinds

### Wallpaper Script — `~/.local/bin/random_wallpaper.sh`
**What it is:** A script that picks a random image from `~/Pictures/Wallpapers/` and sets it as wallpaper
**Why it's on your system:** So you don't stare at the same wallpaper forever
**What you control:** Which folder it picks from

### Mouse Booster — `~/.local/bin/mouse-accel.py`
**What it is:** A script that intercepts your mouse movements and multiplies them by 3x
**Why it's on your system:** Your YICHIP wireless mouse was too slow and Hyprland couldn't fix it
**What you control:** The multiplier value (3.0 → whatever you want)

### Nepali Date — `~/.local/bin/nepali_date.py`
**What it is:** Shows today's date in Bikram Sambat (Nepali calendar)
**Why it's on your system:** You wanted to see Nepali date somewhere
**What you control:** Nothing, works as-is

---

## What Each System Directory Actually Does For You

| Directory | What happens if it's missing? | Do you touch it? |
|-----------|------------------------------|------------------|
| `/bin` | No commands: can't run `ls`, `cp`, anything | ❌ Never |
| `/boot` | System won't start | ❌ Never |
| `/dev` | No keyboard, mouse, or screen | ❌ Never |
| `/etc` | Apps use ugly defaults, no wifi, no sound | ⚠️ Rarely (pacman does it) |
| `/home/Jeevan` | Your files and settings are gone | ✅ Your main space |
| `/opt` | Google Chrome won't run | ❌ Never |
| `/proc` | Programs can't see each other | ❌ Never |
| `/sys` | Kernel can't talk to hardware | ❌ Never |
| `/tmp` | Some apps crash waiting for temp files | ❌ Never |
| `/usr` | No programs at all | ❌ Never |
| `/var` | No logs, no package database, some apps break | ❌ Never |

---

## Package Managers — How Software Gets On Your System

### Pacman (official Arch repos)
- **Config:** `/etc/pacman.conf`
- **Cache:** `/var/cache/pacman/pkg/` (downloaded packages)
- **Database:** `/var/lib/pacman/`
- **What it does:** Installs/updates/removes system packages from `official-packages.txt`
- **How:** `sudo pacman -S package-name`

### Yay (AUR helper)
- **Config:** `~/.config/yay/`
- **What it does:** Installs community packages from `aur-packages.txt`
- **How:** `yay -S package-name`

### pip (Python packages)
- **User packages:** `~/.local/lib/python*/site-packages/`
- **How:** `pip3 install --user package-name`

### npm (Node.js packages)
- **Config:** `~/.npm/`
- **Global packages:** `~/.npm-global/` or system paths
- **How:** `npm install -g package-name`

---

## The Big Picture

```
YOU LOG IN
    │
    ▼
Hyprland starts ──────────────────────────────────┐
    │                                              │
    ├── Quickshell starts (top bar, clock, wifi)  │
    ├── Illogical-Impulse reads wallpaper          │
    │   └── applies colors to everything            │
    ├── execs.lua runs:                             │
    │   ├── random_wallpaper.sh                    │
    │   ├── mouse-accel.py                         │
    │   └── any other autostart apps               │
    │                                              │
    ▼                                              │
You open Kitty (terminal)                          │
    │                                              │
    ▼                                              │
Fish shell starts                                  │
    │                                              │
    ├── Reads config.fish (aliases, prompt)        │
    ├── Loads completions/opencode.fish            │
    ├── Loads functions/ (ocode, sessions, etc)    │
    │                                              │
    ▼                                              │
You type commands ─────────────────────────────────┘
```

**Everything in `~/.config/` and `~/.local/bin/` exists because YOU chose to customize it.** The system would work without most of it — but it would look default/ugly and lack the features you want.

If you're unsure whether something is important: it came from one of your package lists (`official-packages.txt` or `aur-packages.txt`), installed by pacman or yay. The ONLY files you created manually are in `~/.config/` and `~/.local/bin/`.
