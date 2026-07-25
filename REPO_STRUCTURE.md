# Repo Structure

> 1,067 files — one `git clone` + `bash setup.sh` = your exact desktop on any Arch machine.

```
~/dotfiles/                         ← This IS ~/.config
│
├── ★ INSTALLERS
│   ├── setup.sh                    Full setup (installs packages + links configs)
│   └── install.sh                  Config only (symlinks to ~/.config)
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
├── ★ DOCUMENTATION (14 guides)
│   ├── README.md                   Main guide + Linux education
│   ├── KEYBINDS.md                 All keyboard shortcuts
│   ├── DESKTOP_SHELLS.md           II vs DMS comparison
│   ├── AI_GUIDE.md                 AI tools setup
│   ├── SETUP_GUIDE.md              Full walkthrough
│   ├── ARCHITECTURE.md             System architecture
│   ├── COMPOSITORS.md              Compositor guide
│   ├── DIRECTORY_GUIDE.md          Linux filesystem 101
│   ├── FILE_GUIDE.md               What every file does
│   ├── FILE_MANAGERS.md            File manager comparison
│   ├── KNOWLEDGE_BASE.md           Linux concepts
│   ├── LAUNCHERS.md                App launcher guide
│   ├── MEDIA_GUIDE.md              Media tools guide
│   ├── MY_TOOLS.md                 Everything installed
│   ├── SHELLS.md                   Shell comparison
│   ├── TERMINALS.md                Terminal comparison
│   ├── WIDGETS.md                  Widget engine guide
│   ├── AGENTS.md                   AI agent handoff
│   └── LICENSE                     MIT license
│
├── ★ CONFIG FILES
│   ├── .gitignore                  Excludes auto-generated files
│   ├── starship.toml               Starship prompt theme
│   ├── mimeapps.list               Default apps
│   ├── Trolltech.conf              Qt theme
│   └── kde-material-you-colors/    KDE color scheme
```

---

## What's NOT in the Repo

Excluded by `.gitignore`:
- API keys (`jeevan-ai/env`)
- KDE auto-generated files (`k*rc`, `plasma*`, etc.)
- Browsers, IDEs, Obsidian, Discord
- Systemd auto-symlinks
- Session data, conversation logs

---

## Quick Reference

| What | Where |
|------|-------|
| Window manager | `hypr/` |
| Bar + sidebar | `quickshell/ii/` |
| Terminal | `kitty/` + `alacritty/` |
| Shell | `fish/` |
| Scripts | `scripts/` |
| Services | `systemd/user/` |
| Themes | `gtk-3.0/` + `gtk-4.0/` |
| AI assistant | `jeevan-ai/` |
| Packages | `packages/` |
| Docs | `*.md` (14 guides) |
