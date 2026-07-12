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

[![WM](https://img.shields.io/badge/WM-Hyprland-🟢-89b4fa?style=for-the-badge&logo=linux&logoColor=white)]()
[![Shell](https://img.shields.io/badge/II-🎯_daily_driver-f38ba8?style=for-the-badge)]()
[![Shells](https://img.shields.io/badge/Shells-4_installed-🟢-a6e3a1?style=for-the-badge)]()
[![Themes](https://img.shields.io/badge/Themes-9_Ambxst-🟡-f9e2af?style=for-the-badge)]()
[![AI](https://img.shields.io/badge/AI-Ollama_+_Jarvis_+_Groq-🔵-89b4fa?style=for-the-badge)]()
[![OS](https://img.shields.io/badge/OS-Arch_Linux-🔵-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)]()

</div>

> Central hub for my Arch + Hyprland dotfiles. Each section below links to the full dedicated guide.

---

## 🗺️ REPO AT A GLANCE

```
~/.config/
│
├── 🖥️ DESKTOP SHELLS ─────────────────────────────────────────────
│   ├── quickshell/ii/           II shell (★ daily driver)
│   ├── ambxst/config/           Ambxst shell (9 theme presets)
│   ├── DankMaterialShell/       DMS shell (Material Design)
│   └── quickshell/sshell/       sshell (minimal)
│   ⇒ 📄 DESKTOP_SHELLS.md
│
├── 🤖 AI TOOLS ────────────────────────────────────────────────────
│   ├── jarvis/                  Voice assistant (Groq + Whisper)
│   ├── ollama/                  Local AI (qwen2.5-coder:1.5b)
│   └── ambxst AI               In-shell assistant (Super+A)
│   ⇒ 📄 AI_GUIDE.md
│
├── 📊 EWW DASHBOARD ──────────────────────────────────────────────
│   └── eww/dashboard/           3 layouts (Super+E)
│   ⇒ 📄 (inline below)
│
├── 🪟 HYPRLAND CONFIG ─────────────────────────────────────────────
│   ├── hypr/hyprland.conf       Main config
│   ├── hypr/hyprland/           Modular (monitors, keybinds, rules)
│   ├── hypr/hyprlock.conf       Lock screen
│   └── hypr/hypridle.conf       Idle management
│   ⇒ 📄 COMPOSITORS.md
│
├── 🎨 THEMING ─────────────────────────────────────────────────────
│   ├── wallust/                 Wallpaper-based colors
│   ├── gtk-3.0/  gtk-4.0/       GTK overrides
│   ├── qt5ct/  qt6ct/           Qt settings
│   └── fuzzel/fuzzel_theme.ini  Launcher theme
│
├── 🔧 APPS ────────────────────────────────────────────────────────
│   ├── kitty/                   Terminal
│   ├── fuzzel/                  App launcher
│   ├── mako/                    Notifications
│   ├── waybar/                  Fallback bar
│   └── dunst/                   Alt notifications
│   ⇒ 📄 MY_TOOLS.md
│
├── 📚 GUIDES ──────────────────────────────────────────────────────
│   ├── DESKTOP_SHELLS.md        ★ All shells compared + 9 presets
│   ├── KEYBINDS.md              ★ All keyboard shortcuts
│   ├── SHELLS.md                CLI shells (Fish, Zsh, Bash...)
│   ├── COMPOSITORS.md           Wayland compositors compared
│   ├── WIDGETS.md               Widget engines (Quickshell, EWW...)
│   ├── TERMINALS.md             Terminals compared
│   ├── LAUNCHERS.md             Launchers compared
│   ├── FILE_MANAGERS.md         File managers compared
│   ├── AI_GUIDE.md              AI tools (Ollama, Jarvis, Groq)
│   ├── MY_TOOLS.md              Everything installed
│   ├── KNOWLEDGE_BASE.md        Linux concepts
│   ├── FILE_GUIDE.md            Each file explained
│   ├── DIRECTORY_GUIDE.md       Linux filesystem for beginners
│   ├── AGENTS.md                AI agent handoff
│   └── AMBXST_GUIDE.md          Ambxst-specific instructions
```

---

## 🖥️ 1. DESKTOP SHELLS — What's Running

All on **Quickshell** (same engine, different configs — switch in ~2 seconds):

```
┌──────────────────────────────────────────────────────────────────────┐
│                    QUICKSHELL ENGINE (qs process)                    │
├──────────────────┬───────────────────┬──────────────────┬────────────┤
│   🎯 II SHELL   │  🌺 AMBXST SHELL  │  🌸 DMS SHELL   │ sshell     │
│   ★ Daily driver│  9 theme presets  │  Material Design │ Minimal    │
│   Top bar       │  Full dashboard   │  Go CLI tool     │            │
│   Notifications │  AI + clipboard   │  dms run         │            │
│   AI assistant  │  + emoji + notes  │                  │            │
│   Launcher      │  + wallpaper etc  │                  │            │
├──────────────────┴───────────────────┴──────────────────┴────────────┤
│  Switch: Super+Shift+I  │  Super+Shift+A  │  dms run  │  Super+S  │
└──────────────────────────────────────────────────────────────────────┘
```

### Ambxst — 9 Theme Presets

| Preset | Bar | Dock | Pill | Frame |
|--------|-----|------|------|-------|
| Ambxst Default | Top | Default | Default | No |
| Caelestiax | Left | Default | Squished | Yes |
| Dotsquared | Top | Floating | Squished | No |
| Frutiger Aero | Top | Floating | Default | No |
| Frutiger Aqua | Bottom | Integrated | Default | No |
| GNOME | Top | Floating | Default | Yes |
| Liquid Glass | Top | Floating | Default | No |
| Manga | Top | Default | Default | Yes |
| Retro | Bottom | Integrated | Default | Yes |

```bash
ambxst-preset                    # List all presets
ambxst-preset "Frutiger Aqua"    # Apply one
```

> 📖 **Full guide:** [`DESKTOP_SHELLS.md`](DESKTOP_SHELLS.md) — all shells compared, speed explanations, feature table, decision tree

---

## 🤖 2. AI TOOLS — Local & Voice

```
┌────────────────────────────────────────────────────────────────────┐
│                    AI ON THIS SYSTEM                               │
├────────────────────┬─────────────────────┬─────────────────────────┤
│  🦙 OLLAMA         │  🗣️ JARVIS          │  🤖 AMBXST AI          │
│  Local AI chat     │  Voice assistant    │  In-shell assistant    │
│ ─────────────      │ ─────────────       │ ─────────────          │
│  Model:            │  Modes:             │  Available when        │
│  qwen2.5-coder:1.5b│  • Regex (Super+H)  │  Ambxst is running     │
│                    │  • AI (Super+J)     │  (Super+A)             │
│  Commands:         │  Engine:            │                        │
│  • ollama-chat     │  Groq + Whisper API │                        │
│    (Super+K)       │                     │                        │
│  • code-assist     │  Config:            │                        │
│    (Super+Shift+K) │  ~/.config/jarvis/  │                        │
└────────────────────┴─────────────────────┴─────────────────────────┘
```

> 📖 **Full guide:** [`AI_GUIDE.md`](AI_GUIDE.md) — Ollama setup, Jarvis commands, API keys

---

## 📊 3. EWW DASHBOARD — System Overlay

```
┌────────────────────────────────────────────────────────────────────┐
│  EWW Dashboard (Super+E) — on-demand overlay, not a full shell    │
├────────────────────────────────────────────────────────────────────┤
│  Layout 1 (Super+E)       │  3 columns: lpanel + cpanel + rpanel │
│  Layout 2 (Super+Shift+E) │  Asymmetric: lpanel2 + rpanel2       │
│  Layout 3 (Super+Alt+E)   │  2x2 grid: tl/tr/bl/br              │
├────────────────────────────────────────────────────────────────────┤
│  Widgets: profile · quick actions · system stats · clock · music  │
│           favorite apps · folders · power buttons                 │
├────────────────────────────────────────────────────────────────────┤
│  Toggle: same keybind to open/close  │  Emergency kill: Super+Esc │
└────────────────────────────────────────────────────────────────────┘
```

Binary at `~/.local/bin/eww`, config at `~/.config/eww/dashboard/`.

---

## ⌨️ 4. KEYBOARD SHORTCUTS — Quick Reference

| Shell Switching | AI Tools | System | Media |
|---|---|---|---|
| `Super+Shift+I` → II | `Super+K` → Ollama chat | `Super+D/E` → EWW dashboard | `Ctrl+Shift+P` → Play/pause |
| `Super+Shift+A` → Ambxst | `Super+Shift+K` → Code assist | `Super+L` → Lock screen | `Super+,` → Wallpaper picker |
| `dms run` → DMS | `Super+H` → Jarvis regex | `Super+Space` → App launcher | `Super+.` → Emoji picker |
| `Super+Shift+S` → sshell | `Super+J` → Jarvis AI | `Super+W` → Random wallpaper | `Super+V` → Clipboard |

> 📖 **Full reference:** [`KEYBINDS.md`](KEYBINDS.md) — every single shortcut documented

---

## 🎯 5. WHAT I USE & WHY — Layer by Layer

```
LAYER           ★ MY CHOICE       ALSO TRIED        WHY THIS?
────────────────────────────────────────────────────────────────────
Compositor      Hyprland          Sway, Niri        Animations + blur
Desktop Shell   II                Ambxst, DMS       Minimal + clean
Widget Engine   Quickshell        EWW, Waybar       Same engine, swap shells
Terminal        Kitty             Alacritty         Image support + GPU
CLI Shell       Fish              Zsh, Bash         Zero config, works OOTB
Launcher        Fuzzel            Rofi, Wofi        Simple, fast
File Manager    Dolphin           Thunar, Yazi      Feature rich
Notifications   mako              dunst             Simple + pretty
AI Chat         Ollama            Groq API          Runs locally, no cloud
Voice           Jarvis            —                 Custom-built
```

> 📖 **Full comparisons:** [`SHELLS.md`](SHELLS.md) · [`COMPOSITORS.md`](COMPOSITORS.md) · [`TERMINALS.md`](TERMINALS.md) · [`LAUNCHERS.md`](LAUNCHERS.md) · [`FILE_MANAGERS.md`](FILE_MANAGERS.md) · [`WIDGETS.md`](WIDGETS.md)

---

## 📋 RECENT CHANGES — What's Been Done

| Date | What | Details |
|---|---|---|
| Jul 12 | II shell restored | Removed ii-vynx overlay, restored from backup, fixed bar hiding + AI crashes + missing files |
| Jul 12 | Ambxst explored | All 9 presets tested, wallpaper picker, all features verified working |
| Jul 12 | DMS checked | Confirmed installed at `/usr/bin/dms`, config at `~/.config/DankMaterialShell/` |
| Jul 12 | Other shells evaluated | Noctalia (blocked: needs sudo for 30+ build deps), hyprfabricated (archived, needs sudo), ML4W (replaces whole config, needs sudo) |
| Jul 12 | Docs revamped | README.md · DESKTOP_SHELLS.md · AGENTS.md — all updated |

---

## 🚫 KNOWN LIMITATIONS

- **No sudo** — can't install system packages or AUR builds requiring root
- **8GB RAM** — no always-on background processes, keep AI models ≤1.5B
- **EWW weather** — needs OpenWeatherMap API key
- **EWW mail** — needs Gmail credentials
- **EWW brightness** — reports 0 if `blight`/`xbacklight` not installed
- **Jarvis background mode** — blocked (caused system freezes)

---

## 📚 FULL DOCUMENTATION INDEX

| File | What It Covers | Read Time |
|---|---|---|
| 🖥️ [`DESKTOP_SHELLS.md`](DESKTOP_SHELLS.md) | All 4 shells compared + 9 Ambxst presets + speed explanation | 5 min |
| ⌨️ [`KEYBINDS.md`](KEYBINDS.md) | Every keyboard shortcut on the system | 3 min |
| 🤖 [`AI_GUIDE.md`](AI_GUIDE.md) | Ollama, Jarvis, Groq setup and usage | 4 min |
| 🐚 [`SHELLS.md`](SHELLS.md) | CLI shells: Fish vs Zsh vs Bash vs Nushell vs Elvish | 8 min |
| 🪟 [`COMPOSITORS.md`](COMPOSITORS.md) | Wayland compositors compared | 5 min |
| ⚡ [`WIDGETS.md`](WIDGETS.md) | Widget engines: Quickshell, EWW, Waybar, AGS, Fabric | 5 min |
| 🖥️ [`TERMINALS.md`](TERMINALS.md) | Kitty vs Alacritty vs WezTerm vs Ghostty vs Foot | 5 min |
| 🔍 [`LAUNCHERS.md`](LAUNCHERS.md) | Fuzzel vs Rofi vs Wofi vs Tofi vs Anyrun | 4 min |
| 📁 [`FILE_MANAGERS.md`](FILE_MANAGERS.md) | Dolphin vs Thunar vs Yazi vs lf | 4 min |
| 🧰 [`MY_TOOLS.md`](MY_TOOLS.md) | Every installed app on this system | 6 min |
| 🎓 [`KNOWLEDGE_BASE.md`](KNOWLEDGE_BASE.md) | Linux concepts explained from scratch | 10 min |
| 📂 [`FILE_GUIDE.md`](FILE_GUIDE.md) | Every individual config file explained | 7 min |
| 📂 [`DIRECTORY_GUIDE.md`](DIRECTORY_GUIDE.md) | Linux filesystem for beginners | 5 min |
| 🌺 [`AMBXST_GUIDE.md`](AMBXST_GUIDE.md) | Ambxst-specific features and config | 3 min |

---

## 🔗 REPO LINKS

- **GitHub:** https://github.com/jeevannar16-web/arch-hyprland-dotfiles
- **Issues:** Open for questions or suggestions
- **PRs:** Welcome

---

<div align="center">
<sub>
🎯 II · 🌺 Ambxst · 🌸 DMS · 🐟 Fish · 🦙 Ollama · 🗣️ Jarvis · 📊 EWW
</sub>
</div>
