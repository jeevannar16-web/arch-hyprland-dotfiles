```
╔══════════════════════════════════════════════════════════════════════════════╗
║   █████╗ ██████╗  ██████╗██╗  ██╗  ██╗  ██╗██╗   ██╗██████╗ ██████╗       ║
║  ██╔══██╗██╔══██╗██╔════╝██║  ██║  ██║  ██║╚██╗ ██╔╝██╔══██╗██╔══██╗      ║
║  ███████║██████╔╝██║     ███████║  ███████║ ╚████╔╝ ██████╔╝██████╔╝      ║
║  ██╔══██║██╔══██╗██║     ██╔══██║  ██╔══██║  ╚██╔╝  ██╔══██╗██╔═══╝       ║
║  ██║  ██║██║  ██║╚██████╗██║  ██║  ██║  ██║   ██║   ██║  ██║██║           ║
║  ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝  ╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚═╝           ║
║                                                                              ║
║     🚀  Arch  ·  🪟  Hyprland  ·  ⚡  Quickshell  ·  🎨  II  ·  🐟  Fish  ║
╚══════════════════════════════════════════════════════════════════════════════╝
```

<div align="center">

[![WM](https://img.shields.io/badge/WM-Hyprland-🟢-89b4fa?style=for-the-badge&logo=linux&logoColor=white)](https://hyprland.org)
[![Shell](https://img.shields.io/badge/Shell-🐟_Fish-a6e3a1?style=for-the-badge&logo=gnubash&logoColor=white)]()
[![Desktop](https://img.shields.io/badge/Desktop-🎯_II-f38ba8?style=for-the-badge)]()
[![Shells](https://img.shields.io/badge/Shells-3_installed-🟢-a6e3a1?style=for-the-badge)]()
[![Themes](https://img.shields.io/badge/Themes-9_Ambxst_presets-🟡-f9e2af?style=for-the-badge)]()
[![AI](https://img.shields.io/badge/AI-Ollama_+_Jarvis_+_Groq-🔵-89b4fa?style=for-the-badge)]()
[![OS](https://img.shields.io/badge/OS-Arch_Linux-🔵-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)]()
[![License](https://img.shields.io/badge/License-MIT-📜-f9e2af?style=for-the-badge)]()

</div>

> **Arch + Hyprland dotfiles** — Fully configured with II shell, 3 desktop shells, 9 Ambxst themes, local AI, voice assistant, and EWW dashboard. Every file explained, every tool compared.

---

## 📋 Current System State

| Layer | What's Running | Alternatives |
|---|---|---|
| **Compositor** | Hyprland (tiling) | Sway, Niri, River |
| **Desktop Shell** | 🎯 II (daily driver) | Ambxst, DMS, sshell |
| **Widget Engine** | Quickshell | EWW, Waybar, AGS |
| **Terminal** | Kitty | Alacritty, WezTerm |
| **CLI Shell** | Fish | Zsh, Bash, Nushell |
| **Launcher** | Fuzzel | Rofi, Wofi, Tofi |
| **File Manager** | Dolphin | Thunar, Yazi, lf |

---

## 🖥️ Desktop Shells — What I Have

I have **3 desktop shells** installed, all running on Quickshell (instant switch, ~2 seconds):

| Shell | Switch | Style | Best For |
|---|---|---|---|
| **🎯 II** | `Super+Shift+I` | Minimal top bar + notifications | Daily driver |
| **🌺 Ambxst** | `Super+Shift+A` | Rich — dashboard, AI, clipboard, emoji, etc. | When you want everything |
| **🌸 DMS** | `dms run` | Material Design | Minimal + clean |

### Ambxst has 9 built-in theme presets:
`ambxst-preset` to list, `ambxst-preset "Name"` to apply:
- Ambxst Default · Caelestiax · Dotsquared · Frutiger Aero · Frutiger Aqua
- GNOME · Liquid Glass · Manga · Retro

Each changes bar position (top/left/bottom), dock style (default/floating/integrated), and colors.

---

## 🤖 AI Tools — What's on This System

| Tool | Type | Access | Model |
|---|---|---|---|
| **Ollama** | Local AI chat | `Super+K` (chat), `Super+Shift+K` (code assist) | qwen2.5-coder:1.5b |
| **Jarvis** | Voice assistant | `Super+H` (regex mode), `Super+J` (AI mode) | Groq + Whisper |
| **Ambxst AI** | In-shell assistant | `Super+A` (inside Ambxst shell) | Configurable |

All run locally — no cloud dependency for Ollama. Jarvis uses Groq API (key in `~/.config/jarvis/env`, gitignored).

---

## 📊 What Changed Recently

| Date | Change |
|---|---|
| Jul 12 | II shell fully restored and fixed (bar hiding, AI crashes, missing translation/wallpaper files) |
| Jul 12 | Ambxst explored — all 9 presets tested, wallpaper picker, all features verified |
| Jul 12 | DMS confirmed installed and working |
| Jul 12 | Repo docs revamped with full visual guides |

---

## 🗺️ Repo Map

```
~/.config/                          ← This is the git repo
├── quickshell/ii/                  II shell config
├── ambxst/config/                  Ambxth shell (12 JSON files)
├── DankMaterialShell/              DMS shell config
├── eww/dashboard/                  EWW dashboard (3 layouts)
├── hypr/                           Hyprland + keybinds + startup
├── illogical-impulse/              II app config
├── jarvis/                         Voice assistant scripts
├── fuzzel/                         App launcher
├── kitty/                          Terminal config
├── gtk-3.0/  gtk-4.0/              GTK theme overrides
├── mako/                           Notifications
├── wallust/                        Wallpaper color generator
│
├── DESKTOP_SHELLS.md               ★ Guide to all desktop shells
├── KEYBINDS.md                     ★ All keyboard shortcuts
├── AGENTS.md                       ★ AI agent handoff (for opencode)
└── README.md                       ★ You are here
```

---

## ⌨️ Quick Keybinds

| Key | What It Does | Key | What It Does |
|---|---|---|---|
| `Super+Shift+I` | Switch to II shell | `Super+D` | EWW Dashboard |
| `Super+Shift+A` | Switch to Ambxst | `Super+Space` | App launcher |
| `Super+W` | Random wallpaper | `Super+L` | Lock screen |
| `Super+K` | Ollama AI chat | `Super+J` | Jarvis AI voice |
| `Super+H` | Jarvis regex voice | `Super+V` | Clipboard (Ambxst) |
| `Super+,` | Wallpaper picker | `Super+.` | Emoji picker |
| `Super+Tab` | Workspace overview | `Super+Escape` | Power menu |

Full reference: [KEYBINDS.md](KEYBINDS.md)

---

## 📚 Documentation Index

| File | What It Covers |
|---|---|
| [DESKTOP_SHELLS.md](DESKTOP_SHELLS.md) | All desktop shells compared (II, Ambxst, DMS) + 9 Ambxst presets |
| [KEYBINDS.md](KEYBINDS.md) | Every keyboard shortcut |
| [SHELLS.md](SHELLS.md) | CLI shells (Fish, Zsh, Bash, Nushell, Elvish) |
| [COMPOSITORS.md](COMPOSITORS.md) | Wayland compositors compared |
| [WIDGETS.md](WIDGETS.md) | Widget engines (Quickshell, EWW, Waybar) |
| [TERMINALS.md](TERMINALS.md) | Terminal emulators compared |
| [LAUNCHERS.md](LAUNCHERS.md) | App launchers compared |
| [FILE_MANAGERS.md](FILE_MANAGERS.md) | File managers compared |
| [MY_TOOLS.md](MY_TOOLS.md) | Every tool installed on this system |
| [AI_GUIDE.md](AI_GUIDE.md) | AI tools (Ollama, Jarvis, Groq) |
| [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) | Linux concepts explained |
| [FILE_GUIDE.md](FILE_GUIDE.md) | Every individual file explained |
| [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md) | Linux filesystem for beginners |

---

## 🔗 Quick Links

- **Repo:** https://github.com/jeevannar16-web/arch-hyprland-dotfiles
- **Issues:** Open an issue for questions or suggestions
- **PRs:** Contributions welcome

---

<div align="center">
<sub>Built with 🎯 II · 🌺 Ambxst · 🌸 DMS · 🐟 Fish · 🤖 Ollama · 🗣️ Jarvis</sub>
</div>
