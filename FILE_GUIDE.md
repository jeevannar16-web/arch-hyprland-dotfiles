# 📋 Complete File Guide

> See README.md → "How To Customize" for the quick version.
> This file tells you what EVERY file in the repo does.

---

## 📂 Repo Structure

```
arch-hyprland-dotfiles/
│
├── 📁 hypr/                 ← 🪟 Window manager
├── 📁 kitty/                ← 🖥️  Terminal
├── 📁 opencode/             ← 🤖 AI assistant
├── 📁 shell/                ← 🐟 Shell (fish + bash)
├── 📁 illogical-impulse/    ← 🎨 Bar + theme + clock
├── 📁 scripts/              ← 📜 Your personal tools
├── 📁 misc/                 ← 🔧 Miscellaneous configs
├── 📁 packages/             ← 📦 Package lists
│
├── 📄 README.md             ← 🏁 START HERE
├── 📄 KEYBINDS.md           ← ⌨️ Shortcuts cheat sheet
├── 📄 KNOWLEDGE_BASE.md     ← 🧠 Deep explanations
├── 📄 DIRECTORY_GUIDE.md    ← 🗺️ Linux filesystem
├── 📄 FILE_GUIDE.md         ← 📋 This file
└── 📄 SETUP_GUIDE.md        ← 🚀 Install instructions
```

---

## 🪟 `hypr/` — Window Manager (Hyprland)

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `hyprland.lua` | 🧠 Main config loader | Never — it just loads other files |
| `hypridle.conf` | 😴 Lock screen timing (5min), display off (10min), suspend (off) | Change timeout values |
| `hyprlock.conf` | 🔒 Lock screen appearance (clock, blur, colors) | Change clock color or background blur |
| `custom/general.lua` | 🐭 Mouse speed, touchpad, screen gaps | Fix mouse speed |
| `custom/keybinds.lua` | ⌨️ ALL keyboard shortcuts (Super+Q = close, etc.) | Add/change shortcuts |
| `custom/execs.lua` | 🚀 Programs that start when you log in | Add autostart apps |
| `custom/rules.lua` | 📐 Window rules (which apps float, which workspace) | If an app opens wrong |
| `custom/env.lua` | 🌍 Environment variables | Rarely |
| `custom/variables.lua` | 📊 Shared variables | Rarely |

### 🔑 Keybinds Reference (`custom/keybinds.lua`)

| Shortcut | Action |
|----------|--------|
| `Super+Return` | 🖥️ Open terminal |
| `Super+Q` | ❌ Close window |
| `Super+W` | 🖼️ Change wallpaper |
| `Super+Space` | ↔️ Toggle float/tile |
| `Super+1-9` | 🔢 Switch workspace |
| `Super+Shift+1-9` | 📦 Move window to workspace |
| `Alt+N` | 🗓️ Nepali calendar |
| `Alt+E` | 📅 English calendar |
| `Super+Shift+Q` | 🚪 Log out |

---

## 🖥️ `kitty/` — Terminal

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `kitty.conf` | 🔤 Font size, opacity, padding, tabs | Change font size or transparency |
| `dank-tabs.conf` | 📑 Tab bar colors and height | Change tab appearance |
| `dank-theme.conf` | 🎨 Color scheme | Change terminal colors |
| `search.py` | 🔍 Search with regex | Never |
| `scroll_mark.py` | 📌 Marks in scrollback | Never |

---

## 🤖 `opencode/` — AI Coding Assistant

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `opencode.jsonc` | 🎨 UI colors and theme | Change accent color |
| `tui.json` | ⌨️ Keybinds (Tab = autocomplete) | Change shortcuts |

---

## 🐟 `shell/fish/` — Fish Shell

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `config.fish` | ⚙️ Prompt, aliases, startup commands | Add aliases, change prompt |
| `fish_variables` | 🎨 Saved fish settings | Auto-saved, leave alone |
| `functions/opencode.fish` | 🤖 Open sessions by name (not ID) | Never |
| `functions/ocode.fish` | 📋 Colored help for opencode commands | Never |
| `functions/sessions.fish` | 📊 List opencode sessions | Never |
| `completions/opencode.fish` | ⏹️ Tab-completion for opencode | Never |

---

## 🎨 `illogical-impulse/` — Bar + Theme (II)

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `config.json` | ⚙️ **EVERYTHING** — bar layout, clock, weather, fonts, transparency, panel family | Change bar style, colors, clock, weather location |

### 🎯 Quick Config Changes

```
┌────────────────────────────────────────────────────────┐
│ Change bar style:                                      │
│   "panelFamily": "ii"      → Top bar (default)        │
│   "panelFamily": "waffle"  → Window-style bar         │
│                                                        │
│ Change bar position:                                   │
│   "vertical": false        → Top bar                  │
│   "vertical": true         → Side bar                 │
│                                                        │
│ Change transparency:                                   │
│   "transparency": { "enable": true }                   │
│                                                        │
│ Change clock style:                                    │
│   "style": "cookie"        → Analog clock             │
│   "style": "digital"       → Digital clock            │
│                                                        │
│ Change weather city:                                   │
│   "city": "Kathmandu"      → Your city                │
└────────────────────────────────────────────────────────┘
```

---

## 📜 `scripts/` — Personal Tools

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `random_wallpaper.sh` | 🖼️ Picks random wallpaper from `~/Pictures/Wallpapers` | Change wallpaper folder path |
| `mouse-accel.py` | 🐭 Boosts mouse speed 3x (for slow wireless mice) | Change multiplier value |
| `mouse-accel-start` | 🚀 Starts mouse-accel.py | Never (called by autostart) |
| `nepali_date.py` | 🗓️ Shows Nepali (Bikram Sambat) date | Never |

---

## 🔧 `misc/` — Miscellaneous

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `gitconfig` | 👤 Git name, email, editor | **Change before using on new machine** |

---

## 📦 `packages/` — Package Lists

| File | 📝 What it does | 🎯 When to change |
|------|----------------|-------------------|
| `official-packages.txt` | 📋 90 Arch repo packages | Run `pacman -S --needed - <` to reinstall |
| `aur-packages.txt` | 📋 27 AUR packages | Run `yay -S --needed - <` to reinstall |

---

## 🧭 Which File Should You Read?

```
┌─────────────────────────────────────────────────────────┐
│                                                         │
│  👋 I'm new to Linux!                                   │
│  → README.md — "Before Anything: How Linux Works"       │
│                                                         │
│  ⌨️ I want to learn keyboard shortcuts                  │
│  → KEYBINDS.md — complete cheat sheet                   │
│                                                         │
│  🧠 I want to understand the system                     │
│  → KNOWLEDGE_BASE.md — full stack explained             │
│                                                         │
│  🗺️ I'm confused about directories                      │
│  → DIRECTORY_GUIDE.md — Linux tree for beginners        │
│                                                         │
│  🎨 I want to customize something                       │
│  → This file (FILE_GUIDE.md) — find the right file      │
│                                                         │
│  🚀 I want to install on a new computer                 │
│  → SETUP_GUIDE.md — step-by-step instructions           │
│                                                         │
└─────────────────────────────────────────────────────────┘
```
