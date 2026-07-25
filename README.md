# Arch Hyprland Dotfiles

> Arch Linux + Hyprland + Quickshell — fully configured, ready to clone.

[![WM](https://img.shields.io/badge/WM-Hyprland-89b4fa?style=flat-square&logo=linux&logoColor=white)](https://hyprland.org)
[![Shell](https://img.shields.io/badge/Shell-Fish-a6e3a1?style=flat-square)](https://fishshell.com)
[![Desktop](https://img.shields.io/badge/Desktop-II-f38ba8?style=flat-square)](https://github.com/clsty/illogical-impulse)
[![OS](https://img.shields.io/badge/OS-Arch-1793D1?style=flat-square&logo=archlinux&logoColor=white)](https://archlinux.org)
[![License](https://img.shields.io/badge/License-MIT-f9e2af?style=flat-square)](LICENSE)

---

## Quick Install

**Option A: Full setup (new machine)**
```bash
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles
cd ~/dotfiles && bash setup.sh
```
Installs all packages + links configs + enables services.

**Option B: Config only (packages already installed)**
```bash
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git ~/dotfiles
cd ~/dotfiles && bash install.sh
```
Just symlinks configs. Backs up existing ones.

---

## What's Included

```
~/dotfiles/                     ← This IS ~/.config
│
├── hypr/                       Hyprland config (keybinds, rules, colors, scripts)
├── quickshell/ii/              II shell — daily driver (bar, sidebar, media, overview)
├── kitty/                      Kitty terminal (Tokyo Night theme)
├── alacritty/                  Alacritty terminal (Tokyo Night theme)
├── fish/                       Fish shell (functions, completions, theme)
├── scripts/                    Utility scripts (BT, WiFi, audio, cursor toggle)
├── jeevan-ai/                  Voice AI assistant (Groq + Whisper)
├── systemd/user/               Systemd services (BT daemon, WiFi, AI server)
├── gtk-3.0/                    GTK3 theme overrides
├── gtk-4.0/                    GTK4 theme overrides
├── autostart/                  Autostart entries
├── packages/                   Package lists (pacman + AUR)
├── opencode/                   opencode config
├── btop/                       System monitor theme
├── fuzzel/                     App launcher theme
├── waybar/                     Fallback bar config
├── wlogout/                    Logout screen
├── illogical-impulse/          II shell config (translations, extensions)
├── scripts/                    All utility scripts
├── misc/                       Git config, etc.
│
├── install.sh                  ★ One-click installer
├── README.md                   This file
├── KEYBINDS.md                 All keyboard shortcuts
├── DESKTOP_SHELLS.md           Shell comparison guide
├── AI_GUIDE.md                 AI tools setup
├── SETUP_GUIDE.md              Full setup walkthrough
└── docs/                       Additional guides
```

---

## Keyboard Shortcuts

| Keybind | Action |
|---------|--------|
| `Super+Return` | Kitty terminal |
| `Ctrl+Return` | Alacritty terminal |
| `Super+Q` | Close window |
| `Super+M` | Maximize toggle |
| `Super+V` | Clipboard history |
| `Super+Y` | Toggle cursor |
| `Super+L` | Lock screen |
| `Super+Shift+I` | Switch to II shell |
| `Super+9` | Toggle extra workspaces (6-10) |
| `Alt+M` | System info |
| `Alt+P` | Power menu |
| `Super+Shift+V` | Toggle audio output |
| `Super+W` | Random wallpaper |

Full list: [KEYBINDS.md](KEYBINDS.md)

---

## Requirements

| Requirement | Why |
|-------------|-----|
| **Arch Linux** | Uses `pacman` + `yay` (AUR) |
| **Intel iGPU** | Vulkan, media driver, UCode |
| **8GB RAM** | zram swap handles it |
| **Bluetooth** | For S10 Pro audio toggle |

**Core packages** (auto-installed by `setup.sh`):
- Hyprland, Quickshell, Fish, Kitty, Alacritty
- illogical-impulse-* (II shell ecosystem)
- PipeWire, WirePlumber (audio)
- NetworkManager, Blueman
- Material Symbols, Twemoji fonts

---

## Environment Setup

After install, set your API keys:

```bash
# Jeevan AI (voice assistant)
cp jeevan-ai/env.example jeevan-ai/env
nano jeevan-ai/env  # Add your Groq API key

# Bluetooth device (optional)
# Add to fish config:
set -gx BT_DEVICE_MAC '41:42:AE:86:53:A3'
set -gx BT_DEVICE_NAME 'Your Device'
```

---

## Structure

This repo follows the XDG Base Directory spec — it IS your `~/.config/`. The installer creates symlinks so you can:

- **Edit configs** — modify files in the repo, changes apply instantly
- **Track changes** — `git status` shows what's different
- **Update** — `git pull` to get latest changes
- **Backup** — the repo IS your backup
- **Share** — make it public, help others

---

## Docs

| Guide | What it covers |
|-------|---------------|
| [KEYBINDS.md](KEYBINDS.md) | All keyboard shortcuts |
| [DESKTOP_SHELLS.md](DESKTOP_SHELLS.md) | II vs DMS comparison |
| [AI_GUIDE.md](AI_GUIDE.md) | AI tools setup |
| [SETUP_GUIDE.md](SETUP_GUIDE.md) | Full walkthrough |
| [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md) | Linux filesystem 101 |
| [FILE_GUIDE.md](FILE_GUIDE.md) | What every file does |

---

## License

MIT — use it, fork it, make it yours.

---

> **"Everything is a file. Edit the file. Done."**
