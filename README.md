# Arch Hyprland Dotfiles

> Arch Linux + Hyprland + Quickshell — fully configured, ready to clone.

[![WM](https://img.shields.io/badge/WM-Hyprland-89b4fa?style=flat-square&logo=linux&logoColor=white)](https://hyprland.org)
[![Shell](https://img.shields.io/badge/Shell-Fish-a6e3a1?style=flat-square)](https://fishshell.com)
[![Desktop](https://img.shields.io/badge/Desktop-II-f38ba8?style=flat-square)](https://github.com/clsty/illogical-impulse)
[![OS](https://img.shields.io/badge/OS-Arch-1793D1?style=flat-square&logo=archlinux&logoColor=white)](https://archlinux.org)
[![License](https://img.shields.io/badge/License-MIT-f9e2af?style=flat-square)](LICENSE)

---

## What Is This?

This repo is your entire `~/.config/` directory. Clone it on any Arch Linux machine, run one command, and you get the exact same desktop — same keybinds, same themes, same bar, same everything.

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

## Repository Structure

```
arch-hyprland-dotfiles/
│
├── README.md                  ← You are here
├── LICENSE                    ← MIT license
├── setup.sh                   ← Full installer (packages + configs + services)
├── install.sh                 ← Config-only installer (symlinks only)
│
├── docs/                      ← Documentation (19 guides)
│   ├── LINUX_GUIDE.md         Complete Linux guide (22 sections)
│   ├── REPO_STRUCTURE.md      Full file tree with every file explained
│   ├── KEYBINDS.md            All keyboard shortcuts
│   ├── DESKTOP_SHELLS.md      II vs DMS comparison
│   ├── AI_GUIDE.md            AI tools setup
│   ├── SETUP_GUIDE.md         Full installation walkthrough
│   ├── ARCHITECTURE.md        System architecture
│   ├── COMPOSITORS.md         Compositor comparison
│   ├── DIRECTORY_GUIDE.md     Linux filesystem 101
│   ├── FILE_GUIDE.md          What every file does
│   ├── FILE_MANAGERS.md       File manager comparison
│   ├── KNOWLEDGE_BASE.md      Linux concepts explained
│   ├── LAUNCHERS.md           App launcher guide
│   ├── MEDIA_GUIDE.md         Media tools guide
│   ├── MY_TOOLS.md            Everything installed on this system
│   ├── SHELLS.md              Shell comparison (Fish, Bash, Zsh)
│   ├── TERMINALS.md           Terminal comparison (Kitty, Alacritty, etc.)
│   ├── WIDGETS.md             Widget engine guide
│   └── AGENTS.md              AI agent handoff document
│
└── config/                    ← All dotfile configs (symlinked to ~/.config)
    │
    ├── ★ CORE DESKTOP
    │   ├── hypr/                  Hyprland config (keybinds, rules, colors, scripts)
    │   ├── quickshell/ii/         II shell (bar, sidebar, media, overview) — ~893 files
    │   └── illogical-impulse/     II shell config (translations, extensions)
    │
    ├── ★ SHELL & TERMINALS
    │   ├── fish/                  Fish shell (functions, completions, theme)
    │   ├── kitty/                 Kitty terminal (Tokyo Night theme)
    │   ├── alacritty/             Alacritty terminal (Tokyo Night theme)
    │   ├── shell/                 Bash/Zsh configs
    │   └── zshrc.d/               Zsh configs
    │
    ├── ★ SCRIPTS & SERVICES
    │   ├── scripts/               Utility scripts (BT, WiFi, audio, cursor)
    │   ├── systemd/user/          Systemd services (BT daemon, WiFi, AI)
    │   └── autostart/             Autostart entries
    │
    ├── ★ THEMES & APPEARANCE
    │   ├── gtk-3.0/               GTK3 theme
    │   ├── gtk-4.0/               GTK4 theme
    │   ├── fontconfig/            Font config
    │   ├── fuzzel/                App launcher theme
    │   ├── btop/                  System monitor theme
    │   ├── waybar/                Fallback bar
    │   └── wlogout/               Logout screen
    │
    ├── ★ APPS & TOOLS
    │   ├── jeevan-ai/             Voice AI assistant (Groq + Whisper)
    │   ├── opencode/              opencode config
    │   ├── qutebrowser/           Browser config
    │   ├── mpv/                   Media player config
    │   ├── micro/                 Text editor config
    │   ├── songrec/               Audio recorder config
    │   └── misc/                  Git config, etc.
    │
    ├── ★ PACKAGE LISTS
    │   └── packages/
    │       ├── official-packages.txt  pacman packages
    │       └── aur-packages.txt       yay (AUR) packages
    │
    └── ★ CONFIG FILES
        ├── starship.toml           Shell prompt theme
        ├── mimeapps.list           Default apps
        └── Trolltech.conf          Qt theme
```

---

## Linux Distros — The Family Tree

```
                         ┌─────────────────────────┐
                         │      LINUX KERNEL        │
                         │  (Same for ALL distros)  │
                         └────────────┬────────────┘
                                      │
                                      ▼
                         ┌─────────────────────────┐
                         │     PACKAGE MANAGER      │
                         │  (How you install apps)  │
                         └────────────┬────────────┘
                                      │
           ┌──────────────────────────┼──────────────────────────┐
           ▼                          ▼                          ▼
     ┌──────────┐              ┌──────────┐              ┌──────────┐
     │ pacman   │              │   apt    │              │   dnf    │
     └────┬─────┘              └────┬─────┘              └────┬─────┘
          │                         │                         │
          ▼                         ▼                         ▼
   ┌────────────┐            ┌────────────┐            ┌────────────┐
   │   ARCH     │            │  DEBIAN    │            │  FEDORA    │
   │  ═══════   │            │            │            │            │
   │ ★ YOU ARE  │            │  Parent of │            │  Red Hat   │
   │   HERE     │            │  Ubuntu    │            │  family    │
   └────────────┘            └────────────┘            └────────────┘
```

### Arch Family — `pacman`

| Distro | What It Is | Difficulty |
|--------|------------|------------|
| **Arch** ★ | Minimal base. You build everything. | Hard |
| **EndeavourOS** | Arch with easy installer. Terminal-first. | Medium |
| **CachyOS** | Arch optimized for speed (CPU scheduling, BTRFS) | Medium |
| **Manjaro** | Arch with GUI installer. Beginner-friendly. | Easy |

### Debian Family — `apt`

| Distro | What It Is | Difficulty |
|--------|------------|------------|
| **Debian** | Stable, reliable, server-focused | Medium |
| **Ubuntu** | Most popular desktop Linux | Easy |
| **Linux Mint** | Ubuntu but simpler, Windows-like | Very Easy |
| **Pop!_OS** | Ubuntu + auto-tiling + GPU support | Easy |

### Fedora Family — `dnf`

| Distro | What It Is | Difficulty |
|--------|------------|------------|
| **Fedora** | Cutting-edge packages, stable | Medium |
| **Nobara** | Fedora + gaming patches (proton, codecs) | Easy |
| **RHEL** | Enterprise server (Red Hat) | Hard |
| **Rocky Linux** | Free RHEL clone | Medium |

> **Full guide:** [docs/LINUX_GUIDE.md](docs/LINUX_GUIDE.md) — complete Linux education from zero

---

## What You Need

### Compulsory — Must Have

| Requirement | What It Is | Why Needed |
|-------------|------------|------------|
| **Arch Linux** | The operating system | `setup.sh` uses `pacman` + `yay` (AUR) |
| **Intel CPU with iGPU** | Integrated graphics | Vulkan drivers, media acceleration |
| **Internet connection** | To download packages | `setup.sh` installs ~80 packages |

### Can Other Distros Use This?

| Distro | Support Level | What to Do |
|--------|--------------|------------|
| **Arch / EndeavourOS / CachyOS** | Full | Run `setup.sh` — everything installs automatically |
| **Fedora** | Manual | Install Hyprland + Quickshell + Fish manually, then symlink configs |
| **Ubuntu / Debian** | Manual | Same — install deps yourself, copy configs |

> **The configs work anywhere.** Only the `setup.sh` installer is Arch-specific.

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

> **Full list:** [docs/KEYBINDS.md](docs/KEYBINDS.md) — all shortcuts with descriptions

---

## How It Works

```
┌──────────────────────────────────────────────────────────────┐
│                         YOU                                   │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────────┐
│                   HYPRLAND (Compositor)                      │
│            Draws windows, handles input, animations          │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────────┐
│                 QUICKSHELL (Widget Engine)                   │
│   ┌──────────┐  ┌──────────┐                                │
│   │  II ★   │  │   DMS    │   Switch in ~2 seconds        │
│   │  daily   │  │ Material │                                │
│   └──────────┘  └──────────┘                                │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────────┐
│  Kitty  │  Alacritty  │  Fish  │  Jeevan AI  │  Scripts     │
│  Term   │  Term        │  Shell │  Voice AI   │  BT/WiFi     │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────────┐
│                   WAYLAND (Display Protocol)                 │
└──────────────────────────┬───────────────────────────────────┘
                           │
                           ▼
┌──────────────────────────────────────────────────────────────┐
│                   LINUX KERNEL                               │
└──────────────────────────────────────────────────────────────┘
```

> **Full guide:** [docs/LINUX_GUIDE.md](docs/LINUX_GUIDE.md) — distros, compositors, shells, everything

---

## Environment Setup

After install, set your API keys:

```bash
# Jeevan AI (voice assistant)
cp config/jeevan-ai/env.example config/jeevan-ai/env
nano config/jeevan-ai/env  # Add your Groq API key

# Bluetooth device (optional)
# Add to fish config:
set -gx BT_DEVICE_MAC 'XX:XX:XX:XX:XX:XX'
set -gx BT_DEVICE_NAME 'Your Device'
```

---

## Documentation

| Guide | What It Covers |
|-------|---------------|
| [LINUX_GUIDE.md](docs/LINUX_GUIDE.md) | Complete Linux guide — distros, compositors, shells, filesystem, permissions, systemd, networking, git, scripting |
| [REPO_STRUCTURE.md](docs/REPO_STRUCTURE.md) | Full file tree with every file explained |
| [KEYBINDS.md](docs/KEYBINDS.md) | All keyboard shortcuts |
| [DESKTOP_SHELLS.md](docs/DESKTOP_SHELLS.md) | II vs DMS comparison |
| [AI_GUIDE.md](docs/AI_GUIDE.md) | AI tools setup (Groq, voice assistant) |
| [SETUP_GUIDE.md](docs/SETUP_GUIDE.md) | Full installation walkthrough |
| [ARCHITECTURE.md](docs/ARCHITECTURE.md) | System architecture |
| [COMPOSITORS.md](docs/COMPOSITORS.md) | Compositor comparison |
| [DIRECTORY_GUIDE.md](docs/DIRECTORY_GUIDE.md) | Linux filesystem 101 |
| [FILE_GUIDE.md](docs/FILE_GUIDE.md) | What every file does |
| [FILE_MANAGERS.md](docs/FILE_MANAGERS.md) | File manager comparison |
| [KNOWLEDGE_BASE.md](docs/KNOWLEDGE_BASE.md) | Linux concepts explained |
| [LAUNCHERS.md](docs/LAUNCHERS.md) | App launcher guide |
| [MEDIA_GUIDE.md](docs/MEDIA_GUIDE.md) | Media tools guide |
| [MY_TOOLS.md](docs/MY_TOOLS.md) | Everything installed on this system |
| [SHELLS.md](docs/SHELLS.md) | Shell comparison (Fish, Bash, Zsh) |
| [TERMINALS.md](docs/TERMINALS.md) | Terminal comparison (Kitty, Alacritty, etc.) |
| [WIDGETS.md](docs/WIDGETS.md) | Widget engine guide |
| [AGENTS.md](docs/AGENTS.md) | AI agent handoff document |

---

## License

MIT — use it, fork it, make it yours.

---

> **"Everything is a file. Edit the file. Done."**
