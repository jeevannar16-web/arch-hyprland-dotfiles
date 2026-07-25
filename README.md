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

# Linux Guide — From Zero to This Desktop

> Everything below explains what Linux is, how distros work, and how this repo fits in.

---

## 1. What Is Linux?

Linux is a **kernel** — the core piece of software that talks to your hardware (CPU, RAM, screen, keyboard). It's like the engine of a car.

But a kernel alone doesn't do anything useful. You need:
- A **shell** to type commands (like Fish, Bash)
- A **display server** to draw windows (like Wayland, X11)
- A **window manager** to arrange windows (like Hyprland)
- **Apps** (browser, terminal, file manager, etc.)

All these pieces together = a **Linux distribution (distro)**.

---

## 2. What Is a Distro?

A **distro** is a complete Linux system — kernel + package manager + apps + defaults. Think of it like different car brands using the same engine type:

```
┌──────────────────────────────────────────────────────────────┐
│                    WHAT IS A DISTRO?                         │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  A distro = Linux kernel + Package manager + Default apps   │
│             + Configuration + Community                      │
│                                                              │
│  It's like choosing iPhone vs Android — same core tech,     │
│  different experience.                                       │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

| What you get | What it means |
|---|---|
| **Kernel** | The Linux core (same for all distros) |
| **Package manager** | Tool to install/update/remove apps |
| **Default apps** | Browser, file manager, text editor pre-installed |
| **Defaults** | Wallpapers, themes, keyboard shortcuts |
| **Community** | Forums, wikis, help |

---

## 3. Distro Families — The Family Tree

All distros come from a few **parent distros**. Each family shares a package manager:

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

### Arch Family — `pacman` package manager

```
                    ┌──────────────┐
                    │  ★ ARCH ★   │
                    │  (Parent)    │
                    └──────┬───────┘
                           │
         ┌─────────────────┼─────────────────┐
         ▼                 ▼                 ▼
   ┌──────────┐     ┌──────────┐     ┌──────────┐
   │ Endeavour │     │ CachyOS  │     │ Manjaro  │
   │    OS     │     │          │     │          │
   └──────────┘     └──────────┘     └──────────┘
   Arch-based       Arch-based       Arch-based
   Easy installer   Performance      Beginner-friendly
   No bloat         optimized        Pre-configured
```

| Distro | What It Is | Difficulty |
|--------|------------|------------|
| **Arch** | Minimal base. You build everything. | Hard |
| **EndeavourOS** | Arch with easy installer. Terminal-first. | Medium |
| **CachyOS** | Arch optimized for speed (CPU scheduling, BTRFS) | Medium |
| **Manjaro** | Arch with GUI installer. Beginner-friendly. | Easy |

### Debian Family — `apt` package manager

```
                    ┌──────────────┐
                    │   DEBIAN     │
                    │  (Parent)    │
                    └──────┬───────┘
                           │
         ┌─────────────────┼─────────────────┐
         ▼                 ▼                 ▼
   ┌──────────┐     ┌──────────┐     ┌──────────┐
   │ Ubuntu   │     │   Mint   │     │ Pop!_OS  │
   └──────────┘     └──────────┘     └──────────┘
   Most popular     Beginner         Made by
   for desktops     friendly         System76
```

| Distro | What It Is | Difficulty |
|--------|------------|------------|
| **Debian** | Stable, reliable, server-focused | Medium |
| **Ubuntu** | Most popular desktop Linux | Easy |
| **Linux Mint** | Ubuntu but simpler, Windows-like | Very Easy |
| **Pop!_OS** | Ubuntu + auto-tiling + GPU support | Easy |

### Fedora Family — `dnf` package manager

```
                    ┌──────────────┐
                    │   FEDORA     │
                    │  (Parent)    │
                    └──────┬───────┘
                           │
         ┌─────────────────┼─────────────────┐
         ▼                 ▼                 ▼
   ┌──────────┐     ┌──────────┐     ┌──────────┐
   │  Nobara  │     │  RHEL    │     │  CentOS  │
   └──────────┘     └──────────┘     └──────────┘
   Gaming +         Enterprise        Server
   streaming        server            (discontinued)
```

| Distro | What It Is | Difficulty |
|--------|------------|------------|
| **Fedora** | Cutting-edge packages, stable | Medium |
| **Nobara** | Fedora + gaming patches (proton, codecs) | Easy |
| **RHEL** | Enterprise server (Red Hat) | Hard |
| **Rocky Linux** | Free RHEL clone | Medium |

### Other Families

| Family | Package Manager | Distros |
|--------|----------------|---------|
| **SUSE** | `zypper` | openSUSE, SLES |
| **Arch-based** | `pacman` | Artix, Garuda, BlackArch |
| **Void** | `xbps` | Void Linux (independent) |
| **Gentoo** | `emerge` | Gentoo (compile everything) |
| **Nix** | `nix` | NixOS (declarative config) |

---

## 4. Package Managers — How You Install Apps

Every distro has a package manager — the tool that downloads and installs software:

```
┌──────────────────────────────────────────────────────────────┐
│                    PACKAGE MANAGERS                          │
├──────────┬──────────────┬────────────────────────────────────┤
│ Manager  │ Distro       │ Command Example                    │
├──────────┼──────────────┼────────────────────────────────────┤
│ pacman   │ Arch         │ sudo pacman -S firefox             │
│ yay      │ Arch (AUR)   │ yay -S google-chrome               │
│ apt      │ Debian/Ubuntu│ sudo apt install firefox            │
│ dnf      │ Fedora       │ sudo dnf install firefox            │
│ zypper   │ SUSE         │ sudo zypper install firefox         │
└──────────┴──────────────┴────────────────────────────────────┘
```

### AUR — Arch User Repository

Arch has a special thing called **AUR** — a community repository of 80,000+ packages:

```
Official repos (pacman)     AUR (yay)
├── firefox                 ├── google-chrome
├── vim                     ├── obsidian
├── python                  ├── visual-studio-code
└── ~13,000 packages        └── ~80,000 packages
```

**This repo uses `yay` to install from both.** That's why it's Arch-only for automatic install.

---

## 5. Display Servers — How Pixels Reach Your Screen

```
┌──────────────────────────────────────────────────────────────┐
│                    DISPLAY SERVERS                            │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Your monitor needs someone to draw windows on it.           │
│  That's the display server.                                  │
│                                                              │
│  ┌────────────────┐          ┌────────────────┐              │
│  │    X11         │          │   WAYLAND ★    │              │
│  │  (Old way)     │          │  (New way)     │              │
│  │  1987          │          │  2012+         │              │
│  │                │          │                │              │
│  │  ❌ Insecure   │          │  ✅ Secure     │              │
│  │  ❌ Screen tear│          │  ✅ Smooth     │              │
│  │  ❌ Being      │          │  ✅ Modern     │              │
│  │     replaced   │          │  ✅ Per-app    │              │
│  └────────────────┘          │     permissions│              │
│                              └────────────────┘              │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

| Display Server | Age | Security | Status |
|---|---|---|---|
| **Wayland** ★ | 2010s | ✅ Secure | The future |
| **X11** | 1987 | ❌ Insecure | Being replaced |

> **This repo uses Wayland.** Hyprland is a Wayland compositor.

---

## 6. Window Managers vs Desktop Environments

```
┌──────────────────────────────────────────────────────────────┐
│           WINDOW MANAGER vs DESKTOP ENVIRONMENT              │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  WINDOW MANAGER (WM)              DESKTOP ENVIRONMENT (DE)   │
│  ─────────────────────            ─────────────────────────  │
│  Only arranges windows            Everything included        │
│  You add everything else          (WM + panel + file mgr     │
│                                    + settings + apps)        │
│                                                              │
│  Examples:                         Examples:                 │
│  • Hyprland (tiling, Wayland)      • GNOME                   │
│  • i3 (tiling, X11)               • KDE Plasma              │
│  • sway (tiling, Wayland)         • XFCE                    │
│  • bspwm (tiling, X11)            • Cinnamon                │
│  • openbox (floating, X11)        • MATE                    │
│                                                              │
│  ★ THIS REPO = Hyprland (WM)                               │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

| Type | What You Get | Customization | Resources |
|------|-------------|---------------|-----------|
| **WM** (Hyprland) | Just window management. You choose everything else. | Total | Light |
| **DE** (GNOME, KDE) | Full desktop with file manager, settings, panels | Limited | Heavy |

---

## 7. Compositors — The Complete Guide

### What Is a Compositor?

When you open a window, someone needs to:
1. **Draw** it on your screen
2. **Move** it when you drag
3. **Add effects** (shadows, blur, transparency, animations)
4. **Handle** your keyboard/mouse input

That "someone" is the **compositor**. It's the most important piece of your desktop.

```
┌──────────────────────────────────────────────────────────────┐
│                    WHAT DOES A COMPOSITOR DO?                │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Without compositor:          With compositor:               │
│  ┌─────────────┐              ┌─────────────┐               │
│  │  Window      │              │  Window      │               │
│  │  (ugly box)  │              │  ✨ shadows  │               │
│  │              │              │  ✨ blur      │               │
│  │              │              │  ✨ animations│               │
│  └─────────────┘              └─────────────┘               │
│                                                              │
│  A compositor makes your desktop look modern and smooth.     │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Compositor vs Window Manager vs Desktop Environment

```
┌──────────────────────────────────────────────────────────────┐
│  TERM              WHAT IT IS               EXAMPLES         │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Compositor        Draws windows +          Hyprland, KWin,  │
│                    effects + animations     Mutter, Sway     │
│                                                              │
│  Window Manager    Arranges windows         i3, bspwm,       │
│                    (tile/float)             openbox          │
│                                                              │
│  Desktop Env       Everything together      GNOME, KDE,      │
│  (DE)              (WM + panel + apps)      XFCE, Cinnamon   │
│                                                              │
│  NOTE: Most modern Wayland "window managers" ARE compositors│
│  because Wayland requires compositing. So Hyprland = both.  │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### All Compositors — The Full List

#### Wayland Compositors (Modern)

| Compositor | Type | Animations | Difficulty | Default On |
|------------|------|-----------|------------|------------|
| **Hyprland** ★ | Tiling | ✅ Smooth, blur, rounded | Medium | This repo |
| **Sway** | Tiling | ❌ None (minimal) | Medium | Fedora Sway spin |
| **River** | Tiling | ❌ None | Hard | — |
| **Wayfire** | Floating | ✅ Basic | Medium | — |
| **Mir** | Floating | ✅ Good | Medium | Ubuntu (server) |
| **Cage** | Kiosk | ❌ None | Easy | — |

#### Wayland DE Compositors (Full Desktop)

| Compositor | Used By | Animations | Difficulty | Default On |
|------------|---------|-----------|------------|------------|
| **Mutter** | GNOME | ✅ Smooth | Easy | Ubuntu, Fedora, Debian |
| **KWin** | KDE Plasma | ✅ Smooth, customizable | Easy | Kubuntu, Fedora KDE, Manjaro KDE |
| **Enlightenment** | Bodhi Linux | ✅ Unique 3D | Medium | Bodhi Linux |

#### X11 Compositors/WMs (Older)

| Compositor | Type | Animations | Difficulty | Default On |
|------------|------|-----------|------------|------------|
| **Compiz** | Floating | ✅ 3D cubes, wobbly windows | Medium | — |
| **Picom** | Standalone | ✅ Transparency, blur | Medium | Used with i3/bspwm |
| **i3** | Tiling | ❌ None (use picom) | Hard | — |
| **bspwm** | Tiling | ❌ None (use picom) | Hard | — |
| **openbox** | Floating | ❌ None | Medium | — |

### What Each Major Distro Gives You by Default

```
┌──────────────────────────────────────────────────────────────┐
│  DISTRO            DEFAULT COMPOSITOR/DE     CAN YOU SWITCH? │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Ubuntu            GNOME (Mutter)           Yes, install     │
│                                         ▲    Hyprland manually│
│                                         │                   │
│  Kubuntu           KDE (KWin)              Yes               │
│                                          │                  │
│  Fedora            GNOME (Mutter)           Yes               │
│  Fedora Sway       Sway                     Yes               │
│                                          │                  │
│  Manjaro           KDE or GNOME             Yes               │
│                                          │                  │
│  Pop!_OS           COSMIC (custom)          Yes               │
│                                          │                  │
│  Linux Mint        Cinnamon (Muffin)        Yes               │
│                                          │                  │
│  EndeavourOS       Choice at install        ★ Hyprland ready │
│                                          │                  │
│  CachyOS           Choice at install        ★ Hyprland ready │
│                                          │                  │
│  ★ Arch            YOU choose everything    ★ Full control    │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Beginner's Decision Tree

```
WHAT SHOULD A BEGINNER DO?
──────────────────────────

Q: "I just want Linux to work."
A: → Ubuntu or Linux Mint
   → You get GNOME/Cinnamon (full desktop)
   → No compositor knowledge needed
   → Everything works out of the box

Q: "I want something modern and pretty."
A: → Fedora or Kubuntu
   → GNOME or KDE (both have nice effects)
   → Still no compositor knowledge needed

Q: "I want to learn and customize everything."
A: → Arch + Hyprland (this repo)
   → You learn what each piece does
   → Total control over your desktop
   → But you need to understand the components

Q: "I want the best of both worlds."
A: → EndeavourOS + Hyprland
   → Easy Arch installer
   → Choose Hyprland at install
   → Good middle ground
```

### What This Repo Uses

```
THIS REPO'S STACK:
├── Compositor:    Hyprland (tiling, Wayland, smooth animations)
├── Display:       Wayland (modern, secure)
├── Widget Engine: Quickshell (bar, sidebar, media, overview)
├── Shell:         Fish (auto-suggestions, beautiful)
├── Terminal:      Kitty + Alacritty (GPU-accelerated)
└── Apps:          Thunar, qutebrowser, btop, etc.

WHAT THIS MEANS FOR YOU:
✅ Smooth animations (blur, transparency, rounded corners)
✅ Auto-tiling windows (no manual arrangement)
✅ Beautiful bar with workspaces, media, battery, clock
✅ Left sidebar (notifications, clipboard)
✅ Right sidebar (AI chat, settings)
✅ Overview (see all windows at once)
✅ Lock screen, power menu
✅ Everything themed (Tokyo Night colors)
```

### Can You Use Hyprland on Other Distros?

| Distro | Hyprland Install | Difficulty |
|--------|-----------------|------------|
| **Arch** | `sudo pacman -S hyprland` | Easy |
| **EndeavourOS** | `sudo pacman -S hyprland` | Easy |
| **CachyOS** | `sudo pacman -S hyprland` | Easy |
| **Fedora** | `sudo dnf install hyprland` | Easy |
| **Ubuntu 23.04+** | `sudo snap install hyprland` or build | Medium |
| **Debian** | Build from source | Hard |
| **NixOS** | Add to config | Medium |

> **But** even if Hyprland installs, this repo's `illogical-impulse-*` packages are **AUR-only** (Arch). On other distros, you'd need to build them manually or use the II installer script.

---

## 8. Desktop Shells — What Quickshell Is

```
┌──────────────────────────────────────────────────────────────┐
│                    DESKTOP SHELLS                             │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Hyprland handles windows.                                   │
│  But who handles the BAR, SIDEBAR, NOTIFICATIONS?            │
│                                                              │
│  That's where desktop shells come in.                        │
│                                                              │
│  QUICKSHELL (Widget Engine)                                  │
│  ├── II shell (★ daily driver)                              │
│  │   ├── Top bar (workspaces, media, clock, battery)        │
│  │   ├── Left sidebar (notifications, clipboard)            │
│  │   ├── Right sidebar (AI chat, settings)                  │
│  │   ├── Overview (all windows visible)                     │
│  │   └── Power menu, lock screen                            │
│  │                                                          │
│  └── DMS (Material Design shell)                            │
│      ├── Material Design 3 aesthetic                        │
│      ├── Workspace dots                                     │
│      └── Minimal bar                                        │
│                                                              │
│  Switch between II ↔ DMS in ~2 seconds!                     │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 9. Shells — What Fish Is

A **shell** is what you type commands into. It's the interface between you and the Linux kernel:

```
┌──────────────────────────────────────────────────────────────┐
│                    SHELLS                                     │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  SHELL = The program that runs when you open a terminal      │
│                                                              │
│  ┌──────────────────────────────────────────────────┐       │
│  │  Bash (default on most Linux)                    │       │
│  │  ├── Works everywhere, no config needed          │       │
│  │  └── Verbose, old syntax                         │       │
│  │                                                  │       │
│  │  Fish ★ (this repo)                              │       │
│  │  ├── Auto-suggestions as you type               │       │
│  │  ├── Syntax highlighting                        │       │
│  │  ├── Tab completions out of the box             │       │
│  │  └── Looks beautiful with minimal config        │       │
│  │                                                  │       │
│  │  Zsh (popular alternative)                       │       │
│  │  ├── Bash-compatible + plugins                   │       │
│  │  └── Needs oh-my-zsh for good defaults          │       │
│  └──────────────────────────────────────────────────┘       │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 10. Terminals — Where You Type

```
┌──────────────────────────────────────────────────────────────┐
│                    TERMINALS                                  │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  A terminal is the WINDOW that shows the shell.              │
│  The shell is what RUNS inside the terminal.                 │
│                                                              │
│  ┌──────────────────────────────────────────────────┐       │
│  │  Kitty ★ (this repo — Super+Return)              │       │
│  │  ├── GPU-accelerated (fast)                      │       │
│  │  ├── Image display in terminal                   │       │
│  │  ├── Tabs + splits                               │       │
│  │  └── Highly configurable                         │       │
│  │                                                  │       │
│  │  Alacritty ★ (this repo — Ctrl+Return)           │       │
│  │  ├── Minimal, fast                               │       │
│  │  ├── GPU-accelerated                             │       │
│  │  └── No tabs (use tmux)                          │       │
│  │                                                  │       │
│  │  Others: WezTerm, foot, st, GNOME Terminal       │       │
│  └──────────────────────────────────────────────────┘       │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 11. How This Repo Fits In

```
┌──────────────────────────────────────────────────────────────┐
│                    THE FULL PICTURE                           │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  YOUR SYSTEM                                                 │
│  └── Arch Linux (distro)                                    │
│      ├── pacman + yay (package manager)                     │
│      ├── Linux kernel                                       │
│      │                                                      │
│      ├── Hyprland (compositor — draws windows)              │
│      │   ├── Wayland (display protocol)                     │
│      │   ├── Animations, blur, transparency                 │
│      │   └── Window rules, keybinds                         │
│      │                                                      │
│      ├── Quickshell (widget engine)                         │
│      │   ├── II shell (bar, sidebar, media, overview)      │
│      │   └── DMS (Material Design alternative)              │
│      │                                                      │
│      ├── Fish (shell — you type commands here)              │
│      ├── Kitty / Alacritty (terminal — shows the shell)    │
│      │                                                      │
│      ├── Scripts (BT, WiFi, audio, cursor)                 │
│      ├── Jeevan AI (voice assistant — Groq API)            │
│      └── Configs (themes, colors, keybinds)                │
│                                                              │
│  THIS REPO = All the configs above, ready to clone           │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 12. What You Need (Requirements)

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
| **NixOS / Guix** | Advanced | Package names differ, configs need adaptation |

> **The configs work anywhere.** Only the `setup.sh` installer is Arch-specific. On other distros, clone the repo and symlink `~/.config/` contents manually.

### Required — Desktop Will Not Work Without These

| Component | What It Is | Why Needed |
|-----------|------------|------------|
| **Hyprland** | Tiling window manager for Wayland | Draws windows, handles input, animations |
| **Quickshell** | Widget engine (like EWW but better) | Powers the bar, sidebar, media widget, overview |
| **Fish shell** | User-friendly terminal shell | Default shell, prompt, completions |
| **Kitty** or **Alacritty** | GPU-accelerated terminals | `Super+Return` opens Kitty, `Ctrl+Return` opens Alacritty |

### Optional — Nice to Have

| Component | What It Is | What You Miss Without It |
|-----------|------------|--------------------------|
| **Bluetooth adapter** | For wireless audio | Audio toggle won't connect to BT devices |
| **Groq API key** | Free AI API (groq.com) | Jeevan AI voice assistant won't work |
| **PipeWire** | Modern audio server | No sound |
| **NetworkManager** | WiFi/Ethernet manager | No internet |

---

## Quick Install

**Option A: Full setup (new Arch machine)**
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
├── btop/                       System monitor theme
├── fuzzel/                     App launcher theme
├── waybar/                     Fallback bar config
├── wlogout/                    Logout screen
├── illogical-impulse/          II shell config (translations, extensions)
├── misc/                       Git config, etc.
│
├── setup.sh                    ★ Full installer (packages + configs)
├── install.sh                  ★ Config-only installer (symlinks)
├── README.md                   This file
├── KEYBINDS.md                 All keyboard shortcuts
├── DESKTOP_SHELLS.md           Shell comparison guide
├── AI_GUIDE.md                 AI tools setup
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

## Environment Setup

After install, set your API keys:

```bash
# Jeevan AI (voice assistant)
cp jeevan-ai/env.example jeevan-ai/env
nano jeevan-ai/env  # Add your Groq API key

# Bluetooth device (optional)
# Add to fish config:
set -gx BT_DEVICE_MAC 'XX:XX:XX:XX:XX:XX'
set -gx BT_DEVICE_NAME 'Your Device'
```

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
