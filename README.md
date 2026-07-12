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
║     ★ Your daily driver · 3 desktop shells · 9 Ambxst themes · 10 wallpapers║
║     🔗 github.com/jeevannar16-web/arch-hyprland-dotfiles                     ║
╚══════════════════════════════════════════════════════════════════════════════╝
```

# ▸ WHERE YOU ARE NOW

```
                    ┌──────────────────────────────────────┐
                    │         🐧 ARCH LINUX                 │
                    │         Package manager: pacman       │
                    └────────────────┬─────────────────────┘
                                     │
                                     ▼
                    ┌──────────────────────────────────────┐
                    │     🌐 WAYLAND (Display Protocol)     │
                    │  No screen tearing · Modern · Secure  │
                    └────────────────┬─────────────────────┘
                                     │
                                     ▼
                    ┌──────────────────────────────────────┐
                    │     🪟 HYPRLAND (Compositor)          │
                    │  Tiling WM · Blur · Animations       │
                    └────────────────┬─────────────────────┘
                                     │
                     ┌───────────────┼───────────────┐
                     ▼               ▼               ▼
          ┌──────────────────┐ ┌──────────┐ ┌──────────────┐
          │  ⚡ QUICKSHELL   │ │   EWW    │ │  WAYBAR      │
          │  (Widget Engine) │ │(Dashboard)│ │ (Fallback)  │
          └────────┬─────────┘ └──────────┘ └──────────────┘
                   │
        ┌──────────┼──────────┐
        ▼          ▼          ▼
   ┌────────┐ ┌────────┐ ┌────────┐
   │  🎯  │ │ 🌺    │ │ 🌸    │
   │  II   │ │Ambxst │ │ DMS   │
   │ ★main │ │ 9 thms│ │       │
   │daily  │ │presets │ │       │
   └───────┘ └────────┘ └────────┘
```

# ▸ DESKTOP SHELLS — WHICH ONE DOES WHAT

```
╔══════════════════════════════════════════════════════════════════════════════╗
║  🎯 II SHELL  (Super+Shift+I)  ★ THIS IS YOUR DAILY DRIVER ★              ║
╠══════════════════════════════════════════════════════════════════════════════╣
║  Framework:  Quickshell (QML)  │  Switch time: ~2 seconds                  ║
║  Config:     ~/.config/quickshell/ii/                                       ║
║  Features:   Bar · Notifications · AI Assistant · App Launcher             ║
║  Style:      Material You · Top bar · Minimal                               ║
╚══════════════════════════════════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════════════════════════════════╗
║  🌺 AMBXST SHELL  (Super+Shift+A)  ★ 9 BUILT-IN THEMES ★                  ║
╠══════════════════════════════════════════════════════════════════════════════╣
║  Framework:  Quickshell (QML)  │  Switch time: ~2 seconds                  ║
║  Config:     ~/.config/ambxst/  (12 JSON files)                             ║
║  Features:   Dashboard · Launcher · AI · Clipboard · Emoji · Notes         ║
║             tmux · Wallpaper · Screenshot · Record · OCR · Color Picker    ║
║             Overview · Power Menu · Lock · Weather · Calendar              ║
║  Switch themes:  ambxst-preset "Name"  or  Super+Shift+C → Presets tab    ║
╚══════════════════════════════════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════════════════════════════════╗
║  🌸 DMS SHELL  (dms run)  ★ Material Design ★                              ║
╠══════════════════════════════════════════════════════════════════════════════╣
║  Framework:  Quickshell (QML)  │  Switch time: ~2 seconds                  ║
║  Config:     ~/.config/DankMaterialShell/                                   ║
║  CLI:        dms run · dms doctor · dms config                              ║
╚══════════════════════════════════════════════════════════════════════════════╝
```

# ▸ AMBXST — ALL 9 THEMES VISUAL COMPARISON

```
BAR POSITION          DOCK THEME           PILL STYLE
═══════════════       ═══════════════      ═══════════════

  Top   ██████████ 6    Default  ██████ 4  Default ████████ 5
  Left  ████ 2          Floating ████ 3    Squished ███ 2
  Bottom ███ 1          Integrated ██ 2

PRESET           BAR     DOCK     PILL      FRAME    NOTES
────────────────────────────────────────────────────────────────
Ambxst Default   Top     Default  Default   No       ★ Original
Caelestiax       Left    Default  Squished  Yes      Minimal side bar
Dotsquared       Top     Floating Squished  No       Floating dock
Frutiger Aero    Top     Floating Default   No       Teal/cyan scheme
Frutiger Aqua   Bottom  Integrated Default  No       Teal+gold (Luwiblu)
GNOME            Top     Floating Default   Yes      GNOME-like layout
Liquid Glass     Top     Floating Default   No       Glassy UI
Manga            Top     Default  Default   Yes      Clean look
Retro           Bottom  Integrated Default  Yes      Vintage + frame
```

# ▸ REPO FILE TREE — WHAT GOES WHERE

```
~/.config/                                   ← ★ This IS your git repo
│
├── quickshell/                              ← Quickshell widget configs
│   ├── ii/                                  ←   II shell (daily driver)
│   ├── sshell/                              ←   sshell (minimal alt)
│   └── ii.backup-20260712/                  ←   Original II backup
│
├── ambxst/                                  ← Ambxst shell config
│   └── config/                              ←   12 JSON files (theme, bar, etc.)
│       ├── theme.json                       ←     Colors, fonts, rounded corners
│       ├── bar.json                         ←     Bar position, pill style
│       ├── dock.json                        ←     Dock theme (default/floating/integrated)
│       ├── workspaces.json                  ←     Workspace settings
│       ├── notch.json                       ←     Notch/dynamic island
│       ├── compositor.json                  ←     Compositor integration
│       ├── overview.json                    ←     Mission control view
│       ├── desktop.json                     ←     Desktop background/icons
│       ├── lockscreen.json                  ←     Lock screen
│       ├── performance.json                 ←     Performance tuning
│       ├── system.json                      ←     Idle, power, OCR
│       └── ai.json                          ←     AI assistant config
│
├── DankMaterialShell/                       ← DMS shell config
│   ├── settings.json                        ←   DMS settings
│   └── firefox.css                          ←   Firefox theme
│
├── illogical-impulse/                       ← II app config
│   ├── config.json                          ←   Main II config
│   └── translations/en_US.json              ←   English translations
│
├── eww/                                     ← EWW dashboard (overlay, not shell)
│   └── dashboard/                           ←   EWW widgets
│       ├── eww.yuck                         ←   EWW layout (XML-like)
│       ├── eww.scss                         ←   EWW styles
│       ├── scripts/                         ←   EWW backend scripts
│       └── launch_dashboard                 ←   Dashboard launcher
│
├── hypr/                                    ← Hyprland config
│   ├── hyprland.conf                        ←   Main Hyprland config
│   ├── hyprland/                            ←   Modular configs
│   │   ├── monitors.lua                     ←     Monitor setup
│   │   ├── keybinds.lua                     ←     All keyboard shortcuts
│   │   ├── rules.lua                        ←     Window rules
│   │   ├── startup.lua                      ←     Autostart apps
│   │   └── colors.lua                       ←     Theme colors
│   ├── hyprlock.conf                        ←   Lock screen
│   ├── hypridle.conf                        ←   Idle management
│   └── custom/                              ←   Custom overrides
│       └── keybinds.lua                     ←     User keybinds
│
├── jarvis/                                  ← Voice assistant
│   ├── jars/                                ←   Plugin scripts
│   └── env                                  ←   API keys (gitignored)
│
├── fuzzel/                                  ← App launcher (Super+Space)
├── gtk-3.0/  gtk-4.0/                       ← GTK theme overrides
├── kitty/                                   ← Kitty terminal config
├── qt5ct/  qt6ct/                           ← Qt theme settings
├── wallust/                                 ← Wallpaper-based color generator
├── mako/                                    ← Notification daemon
├── waybar/                                  ← Fallback bar config
├── dunst/                                   ← Alternative notifications
├── rofi/                                    ← Alternative launcher
│
├── DESKTOP_SHELLS.md                        ← ★ This doc → all shells compared
├── KEYBINDS.md                              ← All keyboard shortcuts
├── AGENTS.md                                ← AI agent handoff doc
└── .gitignore                               ← Git ignore rules
```

# ▸ KEYBOARD SHORTCUTS — VISUAL MAP

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           SUPER KEY (Windows Key)                           │
├────────────┬────────────────────────────────────────────────────────────────┤
│ Super+D    │  EWW Dashboard layout 1    │ Super+Shift+D  │  Layout 2       │
│ Super+A    │  Ambxst AI Assistant       │ Super+Shift+A  │  Ambxst shell   │
│ Super+S    │  Ambxst Tools              │ Super+Shift+S  │  Screenshot     │
│ Super+C    │  Close window              │ Super+Shift+C  │  Ambxst Config  │
│ Super+E    │  EWW Dashboard             │ Super+Shift+E  │  Layout 2       │
│ Super+W    │  Random wallpaper          │ Super+Shift+W  │  Color picker   │
│ Super+Q    │  Close focused window      │ Super+Shift+Q  │  Quit app       │
│ Super+T    │  Open terminal (kitty)     │ Super+Shift+T  │  tmux           │
│ Super+Tab  │  Workspace overview        │ Super+Shift+I  │  II shell       │
│ Super+Space│  App launcher (fuzzel)     │ Super+Shift+Z  │  Swap ws 1↔10  │
│ Super+V    │  Clipboard manager         │ Super+Shift+R  │  Screen record  │
│ Super+,    │  Wallpaper picker          │ Super+Shift+L  │  Lock screen    │
│ Super+.    │  Emoji picker              │                │                 │
│ Super+N    │  Quick notes               │                │                 │
├────────────┴────────────────────────────────────────────────────────────────┤
│  Super+H  │ Jarvis voice (regex mode)  │  Super+J  │  Jarvis voice (AI)    │
│  Super+K  │ Ollama chat                │  Super+Shift+K  │  Code assist    │
│  Super+Esc│ Kill EWW (emergency)       │  Super+L  │  Lock screen         │
└─────────────────────────────────────────────────────────────────────────────┘
```

# ▸ SPEED COMPARISON — WHY SOME SWITCH FAST, OTHERS SLOW

```
INSTANT (~2 sec)                        TAKES TIME (5 min - 1+ hour)
═══════════════                         ═══════════════════════════════

  II          ████████████████████       Noctalia   ██████░░░░░░░░░░░░░░
  Ambxst      ████████████████████       (C++23)    Needs meson + gcc +
  DMS         ████████████████████                  30+ libs + sudo
  sshell      ████████████████████
              ────────────────           hyprfab.   ██████░░░░░░░░░░░░░░
  WHY? All    All use Quickshell         (Python)   Archived. Needs
  Quickshell  Same process (qs),         ────────   sudo + Fabric + deps
  based!      different QML file.
              No build, no install.      ML4W       ██████░░░░░░░░░░░░░░
                                         (QML)      Replaces ~/.config/.
                                                    Needs sudo for pacman
```

# ▸ SYSTEM COMPARISON — ALL INSTALLED TOOLS

```
LAYER            ★ CURRENT        ALTERNATIVES          GUIDE
═══════════════════════════════════════════════════════════════════════
Compositor       Hyprland         Sway · Niri · River    COMPOSITORS.md
Shell (daily)    II               Ambxst · DMS · sshell DESKTOP_SHELLS.md
Widget Engine    Quickshell       EWW · Waybar · AGS    WIDGETS.md
Terminal         Kitty            Alacritty · WezTerm   TERMINALS.md
CLI Shell        Fish             Zsh · Bash · Nushell  SHELLS.md
Launcher         Fuzzel           Rofi · Wofi · Tofi    LAUNCHERS.md
File Manager     Dolphin          Thunar · Yazi · lf    FILE_MANAGERS.md
AI Assistant     Ollama AI         Groq API · Jarvis     AI_GUIDE.md
Voice Control    Jarvis           (custom scripts)       AI_GUIDE.md
Dashboard        EWW              Ambxst dashboard      EWW dashboard/
```

# ▸ WHAT EACH TOOL IS FOR — VISUAL GUIDE

```
TERMINALS                    SHELLS                       WIDGET ENGINES
┌──────────────┐            ┌──────────────┐              ┌──────────────┐
│ Where you    │            │ Your CLI     │              │ Powers bars  │
│ type commands│            │ interpreter  │              │ & panels     │
├──────────────┤            ├──────────────┤              ├──────────────┤
│ ★ Kitty      │            │ ★ Fish       │              │ ★ Quickshell │
│   Alacritty  │            │   Zsh        │              │   EWW        │
│   WezTerm    │            │   Bash       │              │   Waybar     │
└──────────────┘            └──────────────┘              └──────────────┘

LAUNCHERS                    COMPOSITORS                   FILE MANAGERS
┌──────────────┐            ┌──────────────┐              ┌──────────────┐
│ App finder   │            │ Window mgr   │              │ Browse files │
├──────────────┤            ├──────────────┤              ├──────────────┤
│ ★ Fuzzel     │            │ ★ Hyprland   │              │ ★ Dolphin    │
│   Rofi       │            │   Sway       │              │   Thunar     │
│   Wofi       │            │   Niri       │              │   Yazi       │
└──────────────┘            └──────────────┘              └──────────────┘

DESKTOP SHELLS               AI TOOLS                      NOTIFICATIONS
┌──────────────┐            ┌──────────────┐              ┌──────────────┐
│ Full desktop │            │ Local AI     │              │ System alerts│
│ experience   │            │ chat + code  │              │              │
├──────────────┤            ├──────────────┤              ├──────────────┤
│ ★ II (daily) │            │ ★ Ollama     │              │ ★ mako       │
│   Ambxst     │            │   Jarvis     │              │   dunst      │
│   DMS        │            │   Groq       │              │              │
└──────────────┘            └──────────────┘              └──────────────┘
```

# ▸ QUICK-START FOR VISITORS

```
═══════════════════════════════════════════════════════════════════
  WHAT DO YOU WANT?                          →  VISIT THIS FILE
═══════════════════════════════════════════════════════════════════
  Install this desktop                      →  Just clone + copy?
  Understand the architecture               →  DESKTOP_SHELLS.md
  See all keyboard shortcuts                →  KEYBINDS.md
  Compare desktop shells                    →  DESKTOP_SHELLS.md
  Understand each file                      →  FILE_GUIDE.md
  See all compositors compared              →  COMPOSITORS.md
  Compare CLI shells (Fish vs Zsh etc.)     →  SHELLS.md
  See all apps installed                    →  MY_TOOLS.md
  Learn Linux concepts                      →  KNOWLEDGE_BASE.md
  Know what each directory does             →  DIRECTORY_GUIDE.md
═══════════════════════════════════════════════════════════════════
```

# ▸ WHO THIS REPO IS FOR

```
┌────────────────────────────────────────────────────────────────┐
│  ★ FOR ME (the author)                                          │
│    → Dotfiles backup I can restore anywhere                     │
│    → AI agent memory (AGENTS.md tracks what we've done)         │
│                                                                 │
│  ★ FOR VISITORS                                                 │
│    → See what a fully-configured Arch/Hyprland setup looks like │
│    → Learn which tool does what and why                         │
│    → Steal ideas for your own config                            │
│    → All docs explain the WHY, not just the HOW                │
│                                                                 │
│  ★ FOR AI AGENTS (opencode, Cursor, etc.)                      │
│    → AGENTS.md has full handoff context                         │
│    → Knows system constraints (no sudo, 8GB RAM)               │
└────────────────────────────────────────────────────────────────┘
```

# ▸ SYSTEM STATE — CURRENT CONFIG

```
OS:         Arch Linux
Shell:      bash ($EDITOR not set)
RAM:        8GB (no always-on background processes)
Sudo:       NOT available (password rejected)
Display:    Wayland + Hyprland
Widget:     Quickshell (currently running: II shell)
Theme:      Ambxst presets available (9 total)
Wallpaper:  10 Ambxst example wallpapers
AI:         Ollama (qwen2.5-coder:1.5b) + Jarvis voice
Dashboard:  EWW (3 layouts)
Git repo:   github.com/jeevannar16-web/arch-hyprland-dotfiles
```

```
                                    ╔═╗
                                    ║ ║
                               ╔═══╝ ╚═══╗
                          ╔════╝         ╚════╗
                     ╔═══╝                   ╚═══╗
                ╔════╝                           ╚════╗
           ╔═══╝     ★  YOU ARE HERE  ★              ╚═══╗
      ╔════╝         Arch + Hyprland + II               ╚════╗
 ╔════╝                                                      ╚════╗
 ║  Every file explained · Every tool compared · Ready to explore ║
 ╚══════════════════════════════════════════════════════════════════╝
```
