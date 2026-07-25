# 🏗️ System Architecture — Hyprland + Arch Linux

> How all the pieces fit together. Start here, then read the dedicated guides.

---

## 1. 📐 Vertical Stack

```
┌────────────────────────────────────────────────────────────────────┐
│                        🖱️  YOU (Input)                            │
└────────────────────────────┬───────────────────────────────────────┘
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│  💻  LINUX KERNEL                                                  │
│  evdev (input) · DRM (GPU) · drivers · security · resource mgmt   │
└────────────────────────────┬───────────────────────────────────────┘
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│  🎨  WAYLAND  — display protocol                                   │
│  Secure by design · no tearing · XWayland for legacy X11 apps     │
└────────────────────────────┬───────────────────────────────────────┘
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│  🪟  COMPOSITOR  ★ Hyprland                                        │
│  Tiling · animations · blur · rounded corners · keybinds · input   │
└────────────────────────────┬───────────────────────────────────────┘
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│  ⚡  WIDGET ENGINE  ★ Quickshell                                    │
│  Draws bar, panels, notifications, lock screen via QML.            │
│  Runs shell configs: ★ II (Material You) · 🌸 Caelestia · 🌑 DMS  │
└────────────────────────────┬───────────────────────────────────────┘
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│  🐚  SHELL + TERMINAL                                              │
│  ★ Kitty (terminal) + ★ Fish (shell)                               │
│  Also: Alacritty, Ghostty · Zsh, Bash, Nushell                    │
└────────────────────────────┬───────────────────────────────────────┘
                             ▼
┌────────────────────────────────────────────────────────────────────┐
│  📱  YOUR APPS                                                      │
│  🌐 Browser (Opera)  📁 Files (Dolphin)  📝 Editor (NVim)         │
│  🎵 Music (Cava)     🤖 AI (opencode)   📸 Capture (grim+slurp)  │
└────────────────────────────────────────────────────────────────────┘
```

> **💡 Key insight:** Each layer is **independent**. Swap your shell without changing your terminal. Swap your compositor without changing your shell. Mix and match freely.

```
┌──────────────────────────────────────────────────────────────────────────────┐
│                                                                              │
│  📊 WHY THIS ARCHITECTURE WINS                                              │
│                                                                              │
│  Windows and macOS give you ONE stack (fixed). Linux gives you a buffet.    │
│                                                                              │
│        Windows:                        Linux (your setup):                   │
│        ─────────                       ────────────────                      │
│        Explorer (can't swap)           Hyprland  OR  Sway  OR  Niri          │
│        Terminal (can't swap)           Kitty     OR  Alacritty  OR  Foot     │
│        Notepad (can't swap)            Fish      OR  Zsh  OR  Bash          │
│        Taskbar (can't swap)            II        OR  DMS  OR  Waybar        │
│                                                                              │
│  The Unix philosophy: each tool does ONE thing. Choose the best for YOU.    │
│                                                                              │
│  This means:                                                                 │
│  • Loving Hyprland's animations but want a simpler bar? → Switch to Waybar  │
│  • Want to try Nushell while keeping all other tools? → Type "nu"           │
│  • Need a different terminal for coding? → Install wezterm alongside kitty  │
│                                                                              │
│  In 2026, the Linux Wayland ecosystem has reached "critical mass" —          │
│  every layer has multiple mature, production-ready choices.                  │
│                                                                              │
└──────────────────────────────────────────────────────────────────────────────┘
```

---

## 2. ⌨️ Input Interaction Flow

### Keyboard — pressing Super + Enter (open terminal)

```
  ⌨️  You press key
   │  ▼
  🐧 Kernel reads scancode via evdev
   │  ▼
  🎨 Wayland delivers key event to focused client
   │  ▼
  🪟 Hyprland checks keybind config → finds: Super+Enter = spawn kitty
   │  ▼
  🪟 Hyprland spawns Kitty in a tiled window (applies animation/blur)
   │  ▼
  🖥️ Kitty starts Fish shell inside the window
   │  ▼
  🐟 You type a command → Fish interprets → runs the program
   │  ▼
  🎨 Wayland composites → GPU → monitor displays pixels
```

### Mouse — click or drag

```
  🖱️  Mouse click → Kernel → evdev → Wayland → Hyprland
   │  Hyprland routes event to correct window
   │  (or handles it: drag, resize, workspace swipe)
   ▼
  App updates UI → Wayland composites → GPU → screen
```

> **💡 Why Wayland?** On old X11, any app could snoop on any other app's input. On Wayland, the compositor is the **gatekeeper** — apps only see their own input. 🔒

---

## 3. 🧩 Component Summary

| # | Layer | Component | Description | Guide |
|---|-------|-----------|-------------|-------|
| 1 | OS | ★ **Arch Linux** | Rolling-release distro — always current | [SETUP_GUIDE.md](SETUP_GUIDE.md) |
| 2 | Display | ★ **Wayland** | Modern display protocol — secure, no tearing | [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) |
| 3 | Compositor | ★ **Hyprland** | Tiling WM with animations, blur, rounded corners | [COMPOSITORS.md](COMPOSITORS.md) |
| 4 | Widget Engine | ★ **Quickshell** | Qt/QML engine — draws bar, panels, lock screen | [WIDGETS.md](WIDGETS.md) |
| 5 | Shell Config | ★ **Illogical Impulse (II)** | Material You desktop — bar + notifications + panels | [WIDGETS.md](WIDGETS.md) |
| 6 | Terminal | ★ **Kitty** | GPU-accelerated — tabs, splits, image support | [TERMINALS.md](TERMINALS.md) |
| 7 | Shell | ★ **Fish** | Autosuggestions + syntax highlighting out of the box | [SHELLS.md](SHELLS.md) |
| 8 | Launcher | ★ **Fuzzel** | Fast Wayland-native app launcher | [LAUNCHERS.md](LAUNCHERS.md) |
| 9 | File Manager | ★ **Dolphin** | Split pane, embedded terminal, file previews | [FILE_MANAGERS.md](FILE_MANAGERS.md) |
| 10 | Keybinds | ★ **Hyprland keybinds** | Keyboard shortcuts for everything | [KEYBINDS.md](KEYBINDS.md) |
| 11 | Media | ★ **grim + slurp + wf-recorder** | Screenshots and screen recording | [MEDIA_GUIDE.md](MEDIA_GUIDE.md) |
| 12 | Repo Configs | ★ **dotfiles** | All config files organized by component | [FILE_GUIDE.md](FILE_GUIDE.md) |
| 13 | Filesystem | ★ **Linux directories** | Where everything lives (`~/.config/`, `/usr/`, etc.) | [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md) |

---

## 4. 🔄 IPC & Communication

```
  ┌──────────────┐  Hyprland IPC  ┌──────────────┐  Wayland  ┌──────────────┐
  │  Hyprland    │◄──────────────►│  Quickshell  │◄─────────►│  Your Apps   │
  │  (compositor)│  (socket)      │  (II shell)  │  protocol │  (Kitty etc) │
  └──────┬───────┘                └──────┬───────┘           └──────────────┘
         │ Wayland protocol              │ D-Bus
         ▼                               ▼
  ┌──────────────┐              ┌──────────────────┐
  │   Wayland    │              │  System services │
  │   Display    │              │  (audio, network) │
  └──────────────┘              └──────────────────┘
```

- **Hyprland ↔ Quickshell:** Hyprland IPC socket — queries workspaces, windows, focused app
- **Hyprland ↔ Apps:** Wayland protocol — apps request surfaces, Hyprland places them
- **Quickshell ↔ System:** D-Bus — reads audio volume, network status, brightness

---

## 5. 📚 Guide Index

| Guide | What it covers |
|-------|----------------|
| [README.md](../README.md) | 🏁 Start here — overview + install |
| [SETUP_GUIDE.md](SETUP_GUIDE.md) | 🚀 Step-by-step installation |
| [MY_TOOLS.md](MY_TOOLS.md) | 🧰 Your system inventory — everything installed + how to try it |
| [KEYBINDS.md](KEYBINDS.md) | ⌨️ All keyboard shortcuts |
| [MEDIA_GUIDE.md](MEDIA_GUIDE.md) | 🎬 Screenshots, recording, screen sharing |
| [KNOWLEDGE_BASE.md](KNOWLEDGE_BASE.md) | 🧠 Deep Linux concepts |
| [FILE_GUIDE.md](FILE_GUIDE.md) | 📋 What every file in this repo does |
| [DIRECTORY_GUIDE.md](DIRECTORY_GUIDE.md) | 🗺️ Linux filesystem explained |

> **📖 Reading order for beginners:** README → ARCHITECTURE → SETUP_GUIDE → MY_TOOLS → KEYBINDS → MEDIA_GUIDE
