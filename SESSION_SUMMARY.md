# Session Summary — Arch/Hyprland Dotfiles

**Repo:** https://github.com/jeevannar16-web/arch-hyprland-dotfiles  
**Started:** July 12, 2026  
**User:** Jeevan  

---

## What was built

### Jarvis — Voice Assistant (Super+J, Super+H)
- Recording pipeline with VAD (silence detection)
- Whisper (Groq API) for transcription + regex command parsing
- 100+ regex patterns for system control (apps, media, windows, workspaces)
- AI one-shot mode (Super+J): voice → Groq LLM → action
- Regex mode (Super+H): pattern matching for common commands
- Chat mode: interactive conversation with Groq
- `~/.config/jarvis/` — all scripts
- `~/.local/bin/jarvis-cmd` — CLI entry point

### Ollama — Local AI (Super+K, Super+Shift+K)
- Systemd user service for persistent background
- Chat (Super+K): interactive terminal chat
- Code assistant (Super+Shift+K): picks current folder, answers coding questions
- Models: `qwen2.5-coder:1.5b`, `qwen2.5-coder:0.5b`
- `~/.local/bin/ollama-chat`, `~/.local/bin/code-assist`

### Trae IDE
- Installed at `~/.local/opt/trae/`
- Desktop entry + PATH symlink
- `--password-store="basic"` flag for Hyprland compatibility

### Obsidian
- Installed at `~/.local/opt/Obsidian/`
- Desktop entry + PATH symlink

### Desktop Shells (3 installed, switchable)
| Shell | Keybind | Config Path |
|-------|---------|-------------|
| II / ii-vynx | Super+Shift+I | `~/.config/quickshell/ii/` |
| sshell | Super+Shift+S | `~/.config/quickshell/sshell/` |
| Ambxst | Super+Shift+A | `~/.config/ambxst/` |

- All 3 are Quickshell-based desktop shells for Hyprland
- Switch instantly with keybinds (kills current qs, launches new one)
- ii-vynx overlaid on II (backup at `~/.config/quickshell/ii.backup-20260712/`)

### EWW Dashboard (Super+E / Shift / Alt)
- Widget system for custom overlays
- 3 switchable layouts:
  - **Layout 1** (Super+E): 3-column — profile/quick/sys | clock/music/apps | folders/power
  - **Layout 2** (Super+Shift+E): asymmetric 2-panel
  - **Layout 3** (Super+Alt+E): 2x2 grid
- System sensors: CPU%, RAM%, DISK%, temp, network, battery
- Music controls (playerctl), app launcher, quick folders, power menu
- All icons have text labels
- Emergency kill: Super+Escape

### Keybinds (`~/.config/hypr/custom/keybinds.lua`)
- **Super+H** — Jarvis voice command (regex mode)
- **Super+Shift+H** — Jarvis voice test
- **Super+J** — Jarvis AI one-shot
- **Super+K** — Ollama chat
- **Super+Shift+K** — Ollama code assistant
- **Super+W** — Random wallpaper
- **Super+E** — EWW dashboard layout 1
- **Super+Shift+E** — EWW dashboard layout 2
- **Super+Alt+E** — EWW dashboard layout 3
- **Super+Shift+B** — EWW arin bar
- **Super+Escape** — EWW emergency kill
- **Super+A** — Ambxst dashboard
- **Super+D** — Ambxst launcher
- **Super+Shift+A** — Switch to Ambxst shell
- **Super+Shift+I** — Switch to II/ii-vynx shell
- **Super+Shift+S** — Switch to sshell shell
- **Alt+N** — Nepali calendar
- **Alt+E** — English calendar
- **Ctrl+Shift+P** — Media play/pause
- **Ctrl+Shift+B** — Restart media
- **Super+Shift+Z** — Swap workspaces 1 and 10
- **Ctrl+Super+Alt+Slash** — Edit keybinds file

### Documentation
- `AI_GUIDE.md` — Tree diagram of all AI tools (Jarvis, Ollama, Trae, Obsidian, opencode)
- `DESKTOP_SHELLS.md` — Comparison of II, sshell, Ambxst + JaKooLit option
- `AMBXST_GUIDE.md` — Ambxst features, vs II comparison, keybinds
- `SESSION_SUMMARY.md` — This file

### Repo structure
- `~/.config/` is the git repo root
- Public repo with security badge in README
- `.gitignore` excludes browser configs, IDE configs, KDE auto-generated, qt5ct/qt6ct, vesktop, systemd wants
- II backup excluded via gitignore

---

## System info
- Arch Linux, Hyprland, bash shell
- 8GB RAM — local models limited to 1.5B params
- No sudo access — all installs manual
- `~/.local/bin/` in PATH
- API keys stored in `~/.config/jarvis/env` (gitignored)
