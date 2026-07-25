# Linux Guide — Everything You Need to Know

> A complete guide from zero to understanding this dotfiles system.

---

## Table of Contents

1. [What Is Linux?](#1-what-is-linux)
2. [What Is a Distro?](#2-what-is-a-distro)
3. [Distro Families](#3-distro-families)
4. [Package Managers](#4-package-managers)
5. [Filesystem Hierarchy](#5-filesystem-hierarchy)
6. [Users & Permissions](#6-users--permissions)
7. [Display Servers](#7-display-servers)
8. [Window Managers vs Desktop Environments](#8-window-managers-vs-desktop-environments)
9. [Compositors](#9-compositors)
10. [Desktop Shells](#10-desktop-shells)
11. [Shells](#11-shells)
12. [Terminals](#12-terminals)
13. [Environment Variables](#13-environment-variables)
14. [Config Files](#14-config-files)
15. [Services (systemd)](#15-services-systemd)
16. [Networking](#16-networking)
17. [Boot Process](#17-boot-process)
18. [Text Editors](#18-text-editors)
19. [Git Basics](#19-git-basics)
20. [Shell Scripting Basics](#20-shell-scripting-basics)
21. [Security Basics](#21-security-basics)
22. [How This Repo Fits In](#22-how-this-repo-fits-in)

---

## 1. What Is Linux?

Linux is a **kernel** — the core software that talks to your hardware (CPU, RAM, screen, keyboard). It's like the engine of a car.

```
┌──────────────────────────────────────────────────────────────┐
│                    WHAT IS LINUX?                            │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  KERNEL = The core. Talks to hardware. Same for all distros. │
│                                                              │
│  But a kernel alone does nothing. You need:                  │
│  ├── Shell (to type commands)                                │
│  ├── Display server (to draw windows)                        │
│  ├── Window manager (to arrange windows)                     │
│  └── Apps (browser, terminal, etc.)                          │
│                                                              │
│  All these pieces together = a Linux DISTRIBUTION (distro)  │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Linux vs Windows vs macOS

| Feature | Linux | Windows | macOS |
|---------|-------|---------|-------|
| **Cost** | Free | Paid | Paid (with hardware) |
| **Source code** | Open (anyone can see) | Closed (secret) | Partially open |
| **Customization** | Total | Limited | Limited |
| **Hardware** | Runs on anything | Needs specific PCs | Only Apple hardware |
| **Virus risk** | Low | High | Low |
| **Learning curve** | Steep | Easy | Easy |
| **Gaming** | Improving (Proton) | Best | Limited |
| **Privacy** | Excellent | Poor | Moderate |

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

## 3. Distro Families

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

## 4. Package Managers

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

### Common Commands

| Action | pacman (Arch) | apt (Debian/Ubuntu) | dnf (Fedora) |
|--------|--------------|---------------------|--------------|
| Install | `sudo pacman -S pkg` | `sudo apt install pkg` | `sudo dnf install pkg` |
| Remove | `sudo pacman -R pkg` | `sudo apt remove pkg` | `sudo dnf remove pkg` |
| Update all | `sudo pacman -Syu` | `sudo apt update && sudo apt upgrade` | `sudo dnf upgrade` |
| Search | `pacman -Ss keyword` | `apt search keyword` | `dnf search keyword` |
| List installed | `pacman -Q` | `apt list --installed` | `dnf list installed` |

### AUR — Arch User Repository

Arch has a special thing called **AUR** — a community repository of 80,000+ packages:

```
Official repos (pacman)     AUR (yay)
├── firefox                 ├── google-chrome
├── vim                     ├── obsidian
├── python                  ├── visual-studio-code
└── ~13,000 packages        └── ~80,000 packages
```

---

## 5. Filesystem Hierarchy

Linux has a specific folder structure. Everything starts from `/` (root):

```
┌──────────────────────────────────────────────────────────────┐
│                    LINUX FILESYSTEM                           │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  /                    Root directory (everything starts here)│
│  ├── /home/           Your personal files (like C:\Users)   │
│  │   └── jeevan/      Your home folder (~)                  │
│  │       ├── Documents/                                      │
│  │       ├── Downloads/                                      │
│  │       ├── .config/    ← THIS REPO lives here             │
│  │       └── .local/bin/ Your custom scripts                 │
│  │                                                          │
│  ├── /etc/            System config files                   │
│  │   ├── passwd       User accounts                         │
│  │   ├── fstab        Mount points                          │
│  │   └── NetworkManager/ WiFi configs                       │
│  │                                                          │
│  ├── /var/            Variable data (logs, cache)           │
│  │   ├── log/         System logs                           │
│  │   ├── cache/       Package cache                         │
│  │   └── lib/         App data                              │
│  │                                                          │
│  ├── /tmp/            Temporary files (deleted on reboot)   │
│  ├── /usr/            User programs and libraries           │
│  │   ├── bin/         Executable programs                   │
│  │   ├── lib/         Libraries                             │
│  │   └── share/       Shared data (icons, docs)             │
│  │                                                          │
│  ├── /bin/            Essential commands (ls, cp, mv)       │
│  ├── /sbin/           System commands (fdisk, mount)        │
│  ├── /opt/            Optional software (manual installs)   │
│  ├── /proc/           Process info (virtual filesystem)     │
│  ├── /sys/            Device info (virtual filesystem)      │
│  └── /boot/           Kernel and bootloader                 │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Key Paths for This Repo

| Path | What It Is |
|------|-----------|
| `~/.config/` | App config files (XDG standard) — **this repo IS this directory** |
| `~/.local/bin/` | Your custom scripts (add to `$PATH`) |
| `~/.local/share/` | App data (themes, icons, models) |
| `/etc/systemd/` | System services (needs root) |
| `~/.config/systemd/user/` | User services (no root needed) |

---

## 6. Users & Permissions

Linux is multi-user — every file has an owner and permissions:

```
┌──────────────────────────────────────────────────────────────┐
│                    USERS & PERMISSIONS                        │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Two types of users:                                         │
│  ├── root (admin) — can do EVERYTHING                       │
│  └── regular user — limited (your account)                   │
│                                                              │
│  Every file has:                                             │
│  ├── Owner (who owns it)                                     │
│  ├── Group (who can share access)                            │
│  └── Permissions (read, write, execute)                      │
│                                                              │
│  Example: -rwxr-xr-- 1 jeevan jeevan 4096 Jul 12 script.sh │
│           │││││││││ │ │     │      │                        │
│           │││││││││ │ │     │      └── Size                 │
│           │││││││││ │ │     └── Group                       │
│           │││││││││ │ └── Owner                             │
│           │││││││││ └── Links                               │
│           └┴┴┴┴┴┴┴┴── Permissions                           │
│            │││││││││                                         │
│            ││││││└┴┴┴── Others: r-- (read only)             │
│            │││└┴┴┴───── Group: r-x (read + execute)         │
│            └┴┴┴──────── Owner: rwx (read + write + execute) │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Permission Numbers

| Number | Permission | Meaning |
|--------|-----------|---------|
| 0 | `---` | No access |
| 1 | `--x` | Execute only |
| 2 | `-w-` | Write only |
| 3 | `-wx` | Write + execute |
| 4 | `r--` | Read only |
| 5 | `r-x` | Read + execute |
| 6 | `rw-` | Read + write |
| 7 | `rwx` | Read + write + execute |

### Common Commands

| Command | What It Does |
|---------|-------------|
| `chmod 755 file` | Set permissions to rwxr-xr-x |
| `chmod +x file` | Make file executable |
| `chown user:group file` | Change file owner |
| `sudo command` | Run as root |
| `whoami` | Show current user |
| `id` | Show user ID and groups |

---

## 7. Display Servers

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

---

## 8. Window Managers vs Desktop Environments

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

## 9. Compositors

A **compositor** is a window manager that also handles **compositing** — drawing windows with effects:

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
└──────────────────────────────────────────────────────────────┘
```

### All Compositors

#### Wayland Compositors (Modern)

| Compositor | Type | Animations | Default On |
|------------|------|-----------|------------|
| **Hyprland** ★ | Tiling | ✅ Smooth, blur | This repo |
| **Sway** | Tiling | ❌ None | Fedora Sway spin |
| **River** | Tiling | ❌ None | — |
| **Wayfire** | Floating | ✅ Basic | — |
| **Mutter** | Floating | ✅ Smooth | Ubuntu, Fedora |
| **KWin** | Floating | ✅ Smooth | Kubuntu, Manjaro KDE |

#### X11 Compositors (Older)

| Compositor | Type | Animations | Default On |
|------------|------|-----------|------------|
| **Picom** | Standalone | ✅ Transparency | Used with i3/bspwm |
| **Compiz** | Floating | ✅ 3D cubes | — |
| **i3** | Tiling | ❌ None | — |
| **bspwm** | Tiling | ❌ None | — |

### What Each Distro Gives You

| Distro | Default Compositor/DE |
|--------|----------------------|
| Ubuntu | GNOME (Mutter) |
| Kubuntu | KDE (KWin) |
| Fedora | GNOME (Mutter) |
| Manjaro | KDE or GNOME |
| EndeavourOS | Choice at install |
| CachyOS | Choice at install |
| **Arch** | **YOU choose everything** |

### Beginner's Decision Tree

```
Q: "I just want Linux to work."
A: → Ubuntu or Linux Mint
   → You get GNOME/Cinnamon (full desktop)
   → No compositor knowledge needed

Q: "I want something modern and pretty."
A: → Fedora or Kubuntu
   → GNOME or KDE (both have nice effects)

Q: "I want to learn and customize everything."
A: → Arch + Hyprland (this repo)
   → Total control, but you need to understand components

Q: "I want the best of both worlds."
A: → EndeavourOS + Hyprland
   → Easy Arch installer, choose Hyprland at install
```

---

## 10. Desktop Shells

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

## 11. Shells

A **shell** is what you type commands into:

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

## 12. Terminals

A **terminal** is the window that shows the shell:

```
┌──────────────────────────────────────────────────────────────┐
│                    TERMINALS                                  │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Terminal = Window that shows the shell                      │
│  Shell = What runs inside the terminal                       │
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

## 13. Environment Variables

Environment variables are values that affect how programs run:

```
┌──────────────────────────────────────────────────────────────┐
│                    ENVIRONMENT VARIABLES                      │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  $HOME       → /home/jeevan          (your home directory)  │
│  $USER       → jeevan                (your username)        │
│  $SHELL      → /usr/bin/fish         (your default shell)   │
│  $PATH       → /usr/bin:/usr/local/  (where to find programs)│
│  $EDITOR     → vim or nano           (default text editor)  │
│  $LANG       → en_US.UTF-8           (language/locale)      │
│  $XDG_CONFIG_HOME → ~/.config        (config file location) │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Common Commands

| Command | What It Does |
|---------|-------------|
| `echo $HOME` | Print home directory |
| `echo $PATH` | Print program search path |
| `export MY_VAR=value` | Set a variable |
| `env` | Show all environment variables |
| `which command` | Find where a program is |

### PATH — How Linux Finds Programs

```
When you type "hyprctl", Linux searches:
1. /usr/bin/
2. /usr/local/bin/
3. ~/.local/bin/
4. (other directories in $PATH)

If it's not in any of these → "command not found"
```

---

## 14. Config Files

Linux apps store config in `~/.config/` (XDG standard):

```
┌──────────────────────────────────────────────────────────────┐
│                    CONFIG FILES                               │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  XDG Base Directory Specification:                           │
│                                                              │
│  ~/.config/          → App configs (THIS REPO)              │
│  ~/.local/share/     → App data (themes, icons)             │
│  ~/.local/bin/       → Your custom scripts                  │
│  ~/.cache/           → Temporary cache                      │
│                                                              │
│  Example:                                                    │
│  ~/.config/hypr/hyprland.conf    → Hyprland config          │
│  ~/.config/kitty/kitty.conf      → Kitty config             │
│  ~/.config/fish/config.fish      → Fish config              │
│  ~/.config/quickshell/ii/        → II shell config          │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Config File Formats

| Format | Extension | Used By |
|--------|-----------|---------|
| **Plain text** | `.conf`, no extension | Hyprland, Kitty, Fish |
| **TOML** | `.toml` | Starship, Rust apps |
| **JSON** | `.json` | Quickshell, VS Code |
| **Lua** | `.lua` | Hyprland (modular config) |
| **QML** | `.qml` | Quickshell widgets |
| **INI** | `.ini`, `.conf` | Qt apps, GTK |

---

## 15. Services (systemd)

Services are programs that run in the background:

```
┌──────────────────────────────────────────────────────────────┐
│                    SERVICES (SYSTEMD)                         │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  systemd = The init system (starts everything on boot)       │
│                                                              │
│  Two types:                                                  │
│  ├── System services    → Need root, run for all users      │
│  └── User services      → No root, run for your user        │
│                                                              │
│  This repo uses USER services:                               │
│  ├── bt-daemon.service  → Auto-reconnect Bluetooth          │
│  ├── wifi-auto.service  → Auto-connect WiFi                 │
│  ├── bt-volume.service  → Bluetooth volume adjust           │
│  └── jeevan-ai.service  → AI assistant server               │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Common Commands

| Command | What It Does |
|---------|-------------|
| `systemctl status service` | Check if running |
| `systemctl start service` | Start now |
| `systemctl stop service` | Stop now |
| `systemctl enable service` | Start on boot |
| `systemctl disable service` | Don't start on boot |
| `systemctl --user status service` | Check user service |
| `journalctl -u service` | View logs |

---

## 16. Networking

```
┌──────────────────────────────────────────────────────────────┐
│                    NETWORKING                                 │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  IP Address    → Your computer's address on the network      │
│  Subnet Mask   → Which part is network vs host               │
│  Gateway       → Router (exit to internet)                   │
│  DNS           → Translates names to IPs                     │
│                                                              │
│  WiFi = Wireless connection                                  │
│  Ethernet = Wired connection                                 │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Common Commands

| Command | What It Does |
|---------|-------------|
| `ip addr` | Show IP addresses |
| `ip route` | Show routing table |
| `ping google.com` | Test internet connection |
| `nmcli device wifi list` | Scan WiFi networks |
| `nmcli device wifi connect SSID` | Connect to WiFi |
| `nmcli connection show` | List saved connections |
| `ss -tlnp` | Show listening ports |

---

## 17. Boot Process

```
┌──────────────────────────────────────────────────────────────┐
│                    BOOT PROCESS                               │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  1. Power ON                                                 │
│  2. BIOS/UEFI (hardware check)                               │
│  3. Bootloader (GRUB/systemd-boot)                           │
│     └── Shows menu: "Which kernel to boot?"                  │
│  4. Kernel loads (Linux core)                                 │
│  5. systemd starts (PID 1)                                   │
│  6. Services start (network, display manager, etc.)          │
│  7. Display manager (SDDM/GDM) shows login screen           │
│  8. You log in → window manager starts                       │
│  9. Desktop ready!                                           │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Boot Components

| Component | What It Does | This Repo Uses |
|-----------|-------------|----------------|
| **BIOS/UEFI** | Hardware initialization | Motherboard firmware |
| **Bootloader** | Loads kernel | GRUB or systemd-boot |
| **Kernel** | Core OS | Linux |
| **Init** | Starts services | systemd |
| **Display Manager** | Login screen | SDDM |
| **Compositor** | Draws desktop | Hyprland |

---

## 18. Text Editors

```
┌──────────────────────────────────────────────────────────────┐
│                    TEXT EDITORS                               │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  GUI editors:                                                │
│  ├── VS Code / Cursor (heavy, feature-rich)                 │
│  ├── Sublime Text (fast, paid)                              │
│  └── GNOME Text Editor (simple)                             │
│                                                              │
│  Terminal editors:                                           │
│  ├── nano (easiest, for beginners)                          │
│  ├── vim / neovim (powerful, steep learning curve)          │
│  ├── micro ★ (this repo — modern, easy)                    │
│  └── emacs (extensible, different philosophy)               │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Vim Basics (everyone should know a little)

| Key | What It Does |
|-----|-------------|
| `i` | Enter insert mode (start typing) |
| `Esc` | Exit insert mode |
| `:w` | Save |
| `:q` | Quit |
| `:wq` | Save and quit |
| `dd` | Delete line |
| `yy` | Copy line |
| `p` | Paste |
| `/keyword` | Search |

---

## 19. Git Basics

Git tracks changes to files:

```
┌──────────────────────────────────────────────────────────────┐
│                    GIT BASICS                                 │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  Repository = Folder tracked by Git                          │
│  Commit = A snapshot of changes                              │
│  Remote = Online copy (GitHub)                               │
│  Branch = Parallel version of the project                    │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

### Common Commands

| Command | What It Does |
|---------|-------------|
| `git init` | Start a new repo |
| `git clone URL` | Copy a repo |
| `git status` | See what changed |
| `git add .` | Stage all changes |
| `git commit -m "message"` | Save changes |
| `git push` | Upload to GitHub |
| `git pull` | Download updates |
| `git log` | See commit history |

---

## 20. Shell Scripting Basics

Shell scripts automate tasks:

```bash
#!/bin/bash                    # Shebang (tells system this is bash)

# Variables
NAME="Jeevan"
echo "Hello $NAME"            # Print with variable

# If/else
if [ -f "/etc/passwd" ]; then
    echo "File exists"
else
    echo "File not found"
fi

# For loop
for i in 1 2 3; do
    echo "Number: $i"
done

# Functions
greet() {
    echo "Hello, $1!"         # $1 is first argument
}
greet "World"                 # Calls function with "World"
```

### Script Structure

```bash
#!/bin/bash
set -euo pipefail        # Exit on error, undefined vars, pipe failures

# Constants
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# Functions
info() { echo "[INFO] $1"; }
err()  { echo "[ERROR] $1"; exit 1; }

# Main logic
[ ! -d "$REPO_DIR/.git" ] && err "Not a git repo"
info "Starting..."
# ... commands here ...
info "Done!"
```

---

## 21. Security Basics

```
┌──────────────────────────────────────────────────────────────┐
│                    SECURITY BASICS                            │
├──────────────────────────────────────────────────────────────┤
│                                                              │
│  API Keys:                                                   │
│  ├── NEVER commit to git                                    │
│  ├── Store in env files (gitignored)                        │
│  └── Use keyring/secret-tool when possible                  │
│                                                              │
│  Permissions:                                                │
│  ├── Never run random scripts as root                       │
│  ├── Check what a script does before running                │
│  └── Use chmod 700 for private scripts                      │
│                                                              │
│  Network:                                                    │
│  ├── Use firewall (ufw, firewalld)                          │
│  ├── Don't expose services to 0.0.0.0                       │
│  └── Use SSH keys instead of passwords                      │
│                                                              │
│  Updates:                                                    │
│  ├── Regularly update: sudo pacman -Syu                     │
│  ├── Security patches are important                         │
│  └── Restart after kernel updates                           │
│                                                              │
└──────────────────────────────────────────────────────────────┘
```

---

## 22. How This Repo Fits In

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

## Further Reading

| Topic | Resource |
|-------|---------|
| Linux basics | [Linux Journey](https://linuxjourney.com) |
| Command line | [Explainshell](https://explainshell.com) |
| Arch Wiki | [wiki.archlinux.org](https://wiki.archlinux.org) |
| Hyprland wiki | [wiki.hyprland.org](https://wiki.hyprland.org) |
| Fish docs | [fishshell.com/docs](https://fishshell.com/docs/current/) |
| Git tutorial](https://git-scm.com/book/en/v2) |

---

> **"Everything is a file. Edit the file. Done."**
