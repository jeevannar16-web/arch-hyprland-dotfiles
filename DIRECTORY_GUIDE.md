# 🗺️ Linux Directory Tree — Beginner's Guide

> See README.md → "Before Anything: How Linux Works" for the big picture.
> This file explains every directory you see when you type `ls /`.

---

## 🌳 The Tree

When you type `ls /`, you see this:

```
📂  /              ← THE ROOT. Everything starts here.
│
├── 📁 home/       ← 👤 YOUR STUFF (files, configs, scripts)
│   └── Jeevan/         ← Your home (apartment)
│       ├── .config/    ← All app settings
│       ├── .local/     ← Personal programs
│       └── Pictures/   ← Wallpapers
│
├── ⚙️  etc/        ← System settings (rarely touch)
├── 📦 usr/         ← Programs (pacman manages)
├── 🛑 boot/        ← Linux kernel (DON'T TOUCH)
├── 🔧 dev/         ← Hardware as files (DON'T TOUCH)
├── 📊 proc/        ← Running processes (DON'T TOUCH)
├── 🔌 sys/         ← Kernel info (DON'T TOUCH)
├── 🗑️  tmp/         ← Temp files (auto-deleted)
├── 📝 var/         ← Logs and caches (auto-managed)
├── 📋 opt/         ← Optional apps (Chrome)
├── 💿 mnt/         ← USB drives show here
├── 🏃 run/         ← Runtime files (auto-managed)
├── 🌐 srv/         ← Server data (usually empty)
├── 🔗 bin → usr/bin     ← Commands (shortcut)
├── 🔗 lib → usr/lib     ← Libraries (shortcut)
├── 🔗 lib64 → usr/lib   ← 64-bit libs (shortcut)
├── 🔗 sbin → usr/bin    ← Admin commands (shortcut)
├── 🔐 root/        ← Root user's home (not you)
└── 💔 lost+found/  ← Recovered after crash (ignore it)
```

---

## 🏠 Your Home (`~`) — The Only Place You Touch

```
~
├── 📁 .config/
│   ├── 🐟 fish/              ← Shell settings
│   ├── 🪟 hypr/              ← Window manager
│   ├── 🖥️  kitty/             ← Terminal
│   ├── 🤖 opencode/          ← AI coding assistant
│   └── 🎨 illogical-impulse/ ← Bar + theme + clock
│
├── 📁 .local/bin/           ← Your personal scripts
│   ├── 🖼️  random_wallpaper.sh
│   ├── 🐭 mouse-accel.py
│   └── 🗓️  nepali_date.py
│
├── 📁 Pictures/Wallpapers/  ← Drop wallpapers here
├── 📁 Downloads/            ← Browser downloads
└── 📄 .bashrc              ← Bash shell settings
```

---

## ⚡ Quick Decision Guide

```
┌─────────────────────────────────────────────────────┐
│                                                     │
│   Want to...                    → Go to this file   │
│   ───────────────────────────────────────────────── │
│   🖼️ Change wallpaper           → scripts/          │
│   🐭 Fix mouse speed           → hypr/custom/      │
│   ⌨️ Add a command alias       → shell/fish/       │
│   🔤 Bigger terminal text      → kitty/            │
│   🔒 Change lock screen        → hypr/             │
│   🎯 Change keyboard shortcuts → hypr/custom/      │
│   😴 Change sleep timing       → hypr/             │
│   🎨 Change bar style/colors   → illogical-impulse/│
│   🤖 Change AI colors          → opencode/         │
│                                                     │
└─────────────────────────────────────────────────────┘
```

---

## 🧠 The 3 Rules

| # | Rule | Why |
|---|------|-----|
| 1️⃣ | **Only touch `~` (your home)** | Everything else is system plumbing |
| 2️⃣ | **Change a file → change behavior** | No registry, no hidden settings |
| 3️⃣ | **Broken? Copy from GitHub** | Every file is backed up |

---

## 📚 Related Files

| File | What it covers |
|------|---------------|
| `README.md` | 🏁 Start here — full beginner guide |
| `KNOWLEDGE_BASE.md` | 🧠 Everything: system stack, Wayland, compositors |
| `FILE_GUIDE.md` | 📋 What each config file actually does |
| `SETUP_GUIDE.md` | 🚀 Step-by-step install on a new machine |
