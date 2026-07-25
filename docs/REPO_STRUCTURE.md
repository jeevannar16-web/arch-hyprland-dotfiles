# Repo Structure

> 1,067 files — one `git clone` + `bash setup.sh` = your exact desktop on any Arch machine.

```
arch-hyprland-dotfiles/
│
├── ★ ROOT
│   ├── README.md                  Main guide + install instructions
│   ├── LICENSE                    MIT license
│   ├── setup.sh                   Full setup (packages + configs + services)
│   ├── install.sh                 Config only (symlinks to ~/.config)
│   └── .gitignore                 Excludes auto-generated files
│
├── ★ DOCUMENTATION (docs/)
│   │
│   ├── LINUX_GUIDE.md             Complete Linux guide (22 sections)
│   ├── REPO_STRUCTURE.md          This file — full file tree
│   ├── KEYBINDS.md                All keyboard shortcuts
│   ├── DESKTOP_SHELLS.md          II vs DMS comparison
│   ├── AI_GUIDE.md                AI tools setup (Groq, voice assistant)
│   ├── SETUP_GUIDE.md             Full installation walkthrough
│   ├── ARCHITECTURE.md            System architecture
│   ├── COMPOSITORS.md             Compositor comparison
│   ├── DIRECTORY_GUIDE.md         Linux filesystem 101
│   ├── FILE_GUIDE.md              What every file does
│   ├── FILE_MANAGERS.md           File manager comparison
│   ├── KNOWLEDGE_BASE.md          Linux concepts explained
│   ├── LAUNCHERS.md               App launcher guide
│   ├── MEDIA_GUIDE.md             Media tools guide
│   ├── MY_TOOLS.md                Everything installed on this system
│   ├── SHELLS.md                  Shell comparison (Fish, Bash, Zsh)
│   ├── TERMINALS.md               Terminal comparison (Kitty, Alacritty, etc.)
│   ├── WIDGETS.md                 Widget engine guide
│   └── AGENTS.md                  AI agent handoff document
│
└── ★ CONFIGS (config/)
    │
    ├── ★ CORE DESKTOP
    │   ├── hypr/                       Hyprland config
    │   │   ├── hyprland/               Main (keybinds, rules, colors, scripts)
    │   │   ├── custom/                 Your overrides
    │   │   └── dms/                    DMS shell configs
    │   ├── quickshell/ii/              II shell (bar, sidebar, media, overview) — 893 files
    │   └── illogical-impulse/          II shell config (translations, extensions)
    │
    ├── ★ SHELL & TERMINALS
    │   ├── fish/                       Fish shell (functions, completions, theme)
    │   ├── kitty/                      Kitty terminal (Tokyo Night theme)
    │   ├── alacritty/                  Alacritty terminal (Tokyo Night theme)
    │   ├── shell/                      Bash/Zsh configs
    │   └── zshrc.d/                    Zsh configs
    │
    ├── ★ SCRIPTS & SERVICES
    │   ├── scripts/                    Utility scripts (BT, WiFi, audio, cursor)
    │   ├── systemd/user/               Systemd services (BT daemon, WiFi, AI)
    │   └── autostart/                  Autostart entries
    │
    ├── ★ THEMES & APPEARANCE
    │   ├── gtk-3.0/                    GTK3 theme
    │   ├── gtk-4.0/                    GTK4 theme
    │   ├── fontconfig/                 Font config
    │   ├── fuzzel/                     App launcher theme
    │   ├── btop/                       System monitor theme
    │   ├── waybar/                     Fallback bar
    │   └── wlogout/                    Logout screen
    │
    ├── ★ APPS & TOOLS
    │   ├── jeevan-ai/                  Voice AI assistant (Groq + Whisper)
    │   ├── opencode/                   opencode config
    │   ├── qutebrowser/                Browser config
    │   ├── mpv/                        Media player config
    │   ├── micro/                      Text editor config
    │   ├── songrec/                    Audio recorder config
    │   └── misc/                       Git config, etc.
    │
    ├── ★ PACKAGE LISTS
    │   └── packages/
    │       ├── official-packages.txt   pacman packages
    │       └── aur-packages.txt        yay (AUR) packages
    │
    ├── ★ KDE / PLASMA
    │   ├── kdedefaults/                KDE defaults
    │   ├── kde-material-you-colors/    KDE color scheme
    │   ├── Kvantum/                    Qt theme engine
    │   ├── dconf/                      KDE dconf settings
    │   └── (k*rc, plasma*, kdeglobals) KDE auto-generated configs
    │
    ├── ★ OTHER CONFIGS
    │   ├── cava/                       Audio visualizer
    │   ├── foot/                       Foot terminal
    │   ├── cosmic/                     COSMIC desktop
    │   ├── cursor/ + Cursor/           Cursor IDE
    │   ├── DankMaterialShell/          DMS shell
    │   ├── environment.d/              Environment variables
    │   ├── session/                    Session data
    │   ├── qt5ct/ + qt6ct/            Qt theming
    │   ├── goa-1.0/                    GNOME online accounts
    │   ├── pulse/ + procps/            Audio/system
    │   ├── qalculate/                  Calculator
    │   ├── wal/ + matugen/             Wallpaper/theme
    │   ├── obsidian/ + vesktop/        Apps
    │   ├── yay/ + uv/ + go/            Package managers
    │   ├── libaccounts-glib/           Accounts
    │   ├── dgop/ + kilo/               Tools
    │   └── (baloofilerc, gwenviewrc, etc.) KDE auto-generated
    │
    └── ★ CONFIG FILES
        ├── starship.toml               Starship prompt theme
        ├── mimeapps.list               Default apps
        ├── Trolltech.conf              Qt theme
        ├── chrome-flags.conf           Chrome flags
        ├── code-flags.conf             VS Code flags
        ├── electron40-flags.conf       Electron flags
        ├── thorium-flags.conf          Thorium flags
        ├── gtkrc + gtkrc-2.0           GTK legacy
        ├── darklyrc                    Darkly config
        ├── kamosorc                    Kamoso config
        ├── QtProject.conf              Qt project
        ├── user-dirs.dirs              User directories
        ├── user-dirs.locale            User locale
        ├── pavucontrol.ini             PulseAudio control
        └── trashrc                     Trash config
```

---

## What's NOT in the Repo

Excluded by `.gitignore`:
- API keys (`config/jeevan-ai/env`)
- KDE auto-generated files (`k*rc`, `plasma*`, etc.)
- Browsers, IDEs, Obsidian, Discord
- Systemd auto-symlinks
- Session data, conversation logs

---

## Quick Reference

| What | Where |
|------|-------|
| Window manager | `config/hypr/` |
| Bar + sidebar | `config/quickshell/ii/` |
| Terminal | `config/kitty/` + `config/alacritty/` |
| Shell | `config/fish/` |
| Scripts | `config/scripts/` |
| Services | `config/systemd/user/` |
| Themes | `config/gtk-3.0/` + `config/gtk-4.0/` |
| AI assistant | `config/jeevan-ai/` |
| Packages | `config/packages/` |
| Docs | `docs/` (19 guides) |
