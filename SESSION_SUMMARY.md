# Complete System State — Arch/Hyprland Dotfiles

**Last updated:** July 12, 2026  
**Repo:** https://github.com/jeevannar16-web/arch-hyprland-dotfiles  
**User:** Jeevan  
**Shell:** bash  
**RAM:** 8GB (local models ≤1.5B params, no always-on background)  
**Sudo:** NOT available  
**Display:** Hyprland on Wayland  
**Dotfiles root:** `~/.config/` (this is the git repo)

---

## 1. What was built

### Jarvis — Voice Assistant + Web UI
**Files:** `~/.config/jarvis/`, `~/.local/bin/jarvis-cmd`
**Keybinds:** Super+H (regex mode), Super+Shift+H (test), Super+J (AI one-shot), Super+F6 (web UI)
**API keys:** `~/.config/jarvis/env` (gitignored) — Groq, Gemini, OpenRouter
**Architecture:**
- Recording via `arecord` with VAD (silence detection at <1% volume for 1.2s)
- Transcription via Groq Whisper API
- Command matching: ~100 regex patterns → system actions (apps, media, windows, workspaces)
- AI mode: voice → Groq LLM (llama-3.3-70b) → JSON action → execute
- Chat mode: `jarvis-cmd chat` for interactive conversation
- **Web UI** at `http://localhost:8765` (Super+F6) — multi-AI backend selector in header
  - **Groq** (Llama 3.1 8B) — online, TTS enabled
  - **Ollama** (Qwen 2.5 1.5B) — local, text only
  - **Claude 3.5 Haiku** via OpenRouter — online, TTS enabled
  - **Gemini 2.0 Flash** — online, TTS enabled
  - Stop button kills TTS mid-speech
  - Hold mic button to record voice queries

### 1b. Ollama — Local AI
**Files:** `~/.local/bin/ollama`, `~/.local/bin/ollama-chat`, `~/.local/bin/code-assist`
**Keybinds:** Super+K (chat), Super+Shift+K (code assistant)
**Service:** systemd user service at `~/.config/systemd/user/ollama.service`
**Models:** `qwen2.5-coder:1.5b` (default), `qwen2.5-coder:0.5b`
**Startup:** auto-starts with Hyprland via `exec-once`

### 1c. Trae IDE
**Path:** `~/.local/opt/trae/` (~1.1GB)
**Symlink:** `~/.local/bin/trae`
**Flag:** `--password-store="basic"`

### 1d. Obsidian
**Path:** `~/.local/opt/Obsidian/` (~200MB)
**Symlink:** `~/.local/bin/obsidian`

### 1e. Desktop Shells (3 installed)
All are Quickshell-based shells for Hyprland. Switch with keybinds.

| Shell | Keybind | Config | Status |
|-------|---------|--------|--------|
| **II / ii-vynx** | Super+Shift+I | `~/.config/quickshell/ii/` | Installed, ii-vynx overlaid |
| **sshell** | Super+Shift+S | `~/.config/quickshell/sshell/` | Standalone QS config |
| **Ambxst** | Super+Shift+A | `~/.config/ambxst/` | 12 JSON config files |

**Switch mechanism:** `killall qs 2>/dev/null; qs -c ii &` (or `ambxst &` or `qs -p .../sshell/shell.qml &`)  
**Backup:** Original II at `~/.config/quickshell/ii.backup-20260712/` (gitignored)

### 1f. EWW Dashboard (Widget System)
**Binary:** `~/.local/bin/eww` (v0.5.0, built from source via cargo)  
**Config:** `~/.config/eww/dashboard/`  
**Rust toolchain:** `~/.cargo/env` (must source before using cargo)  

**3 switchable layouts:**
| Layout | Keybind | Panels | Description |
|--------|---------|--------|-------------|
| 1 | Super+E | lpanel, cpanel, rpanel | 3-column: profile/quick/sys \| clock/music/apps \| folders/power |
| 2 | Super+Shift+E | lpanel2, rpanel2 | Asymmetric: big left + wide right |
| 3 | Super+Alt+E | grid_tl, tr, bl, br | 2x2 equal grid |

**Toggle mechanism:** `launch_dashboard [1|2|3]` — uses `~/.cache/eww_launch.dashboard` as state file. Press same key again to close.
**Emergency kill:** Super+Escape (`killall eww`)

**Widget modules available:**
- `profile_w` — Avatar gradient + name + username
- `quick_w` — 5 AI shortcuts (Ollama, Voice, Trae, Notes, Kitty)
- `sys_w` — CPU/RAM/DISK bars + temp/network/battery status line
- `clock_w` — Digital clock (hour/min/meridian/day/date) + uptime
- `music_w` — Album art + song/artist + prev/play/next controls
- `apps_w` — Grouped app launcher (Dev Tools / System / Browsing)
- `folders_w` — Quick folder shortcuts (Docs/DL/Pics/Music/Config/Local)
- `power_w` — Power buttons (Logout/Sleep/Reboot/Shutdown) with labels

**Data polling intervals:** CPU 2s, MEM 2s, DISK 30s, TEMP 5s, BAT 10s, NET 3s, clock 1s, music 1s

### 1g. Documentation Files
- `~/.config/AI_GUIDE.md` — Tree diagram of all AI tools
- `~/.config/DESKTOP_SHELLS.md` — Shell comparison
- `~/.config/AMBXST_GUIDE.md` — Ambxst guide
- `~/.config/SESSION_SUMMARY.md` — This file

---

## 2. Keybind Reference

All user keybinds are in `~/.config/hypr/custom/keybinds.lua`:

| Keybind | Action | Category |
|---------|--------|----------|
| Ctrl+Super+Alt+Slash | Edit keybinds file | Utility |
| Super+W | Random wallpaper | Desktop |
| Super+Escape | Kill all EWW widgets | Emergency |
| | | |
| **Super+E** | **EWW layout 1 (3-column)** | **Dashboard** |
| **Super+Shift+E** | **EWW layout 2 (asymmetric)** | **Dashboard** |
| **Super+Alt+E** | **EWW layout 3 (2x2 grid)** | **Dashboard** |
| **Super+Shift+B** | **EWW arin bar** | **Dashboard** |
| | | |
| **Super+H** | **Jarvis voice (regex mode)** | **AI** |
| **Super+Shift+H** | **Jarvis voice test** | **AI** |
| **Super+J** | **Jarvis AI one-shot** | **AI** |
| **Super+K** | **Ollama local chat** | **AI** |
| **Super+Shift+K** | **Ollama code assistant** | **AI** |
| | | |
| Super+A | Ambxst dashboard | Shell |
| Super+D | Ambxst launcher | Shell |
| **Super+Shift+A** | **Switch to Ambxst** | **Shell** |
| **Super+Shift+I** | **Switch to II/ii-vynx** | **Shell** |
| **Super+Shift+S** | **Switch to sshell** | **Shell** |
| | | |
| Alt+N | Nepali calendar | Utility |
| Alt+E | English calendar | Utility |
| Ctrl+Shift+P | Media play/pause | Media |
| Ctrl+Shift+B | Restart media track | Media |
| Super+Shift+Z | Swap workspaces 1 and 10 | Workspace |

---

## 3. Current State

### Working
- All 3 desktop shells install and switch
- EWW dashboard opens/closes cleanly with all 3 layouts
- Jarvis voice commands (regex and AI modes)
- Ollama local chat and code assistant
- Wallpaper randomizer
- Dotfiles repo is public with security badge

### Not working / Needs config
- **EWW weather widget** — needs OpenWeatherMap API key in `scripts/weather_info`
- **EWW mail script** — needs Gmail credentials in `scripts/mails` (IMAP login)
- **EWW brightness** — `blight` or `xbacklight` may not be installed: reports "0"
- **EWW album art** — music cover shows gradient fallback when no player active
- **EWW bar-fill widths** — static CSS classes, not dynamic (always full width)
- **Jarvis background mode** — permanently blocked (causes system freezes)

### Things the user wants
- Professional polished dashboard (in progress)
- AI integration into dashboard (Ollama/Voice buttons work)
- Fancy EWW widgets like the README examples

### Recent changes (Jul 17 2026)
- **OpenCode close confirmation**: Created `~/.local/bin/opencode-close` — a script that checks if the active window is the opencode kitty window and shows a zenity confirmation dialog before closing. Modified Super+Q keybind in `keybinds.lua:181` to use this script instead of `hl.dsp.window.close()`. The opencode-lock wrapper script also has a fallback zenity dialog that re-launches opencode if the user cancels after exit.

---

## 4. File Paths Reference

| Path | Purpose |
|------|---------|
| `~/.config/hypr/custom/keybinds.lua` | All user-defined keybinds |
| `~/.config/hypr/hyprland.lua` | Main Hyprland config (imports Ambxst conditionally) |
| `~/.config/jarvis/` | Jarvis voice assistant scripts |
| `~/.config/jarvis/env` | API keys (gitignored) |
| `~/.config/eww/` | EWW config root |
| `~/.config/eww/dashboard/` | Dashboard config (.yuck, .scss, scripts/) |
| `~/.config/eww/arin/` | Arin bar widget pack |
| `~/.config/systemd/user/ollama.service` | Ollama systemd service |
| `~/.config/quickshell/ii/` | II / ii-vynx shell config |
| `~/.config/quickshell/sshell/` | sshell config |
| `~/.config/quickshell/ii.backup-20260712/` | Original II backup (gitignored) |
| `~/.config/ambxst/` | Ambxst config (12 JSON files) |
| `~/.config/.gitignore` | Git ignores for the repo |
| `~/.local/bin/` | All CLI entry points (in PATH) |
| `~/.local/opt/trae/` | Trae IDE installation |
| `~/.local/opt/Obsidian/` | Obsidian installation |
| `~/.local/src/ambxst/` | Ambxst source repo clone |

---

## 5. How to verify things work

```bash
# Test EWW dashboard
eww daemon
eww --config ~/.config/eww/dashboard open lpanel
eww --config ~/.config/eww/dashboard close lpanel

# Test Jarvis
jarvis-cmd test

# Test Ollama
ollama-chat

# Switch shell
killall qs 2>/dev/null; qs -c ii &
```

---

## 6. Next Steps (when user says "continue")

1. **Shell picking** — user hasn't decided which shell to daily-drive. Ask which they prefer.
2. **JaKooLit** — another shell option (waybar/rofi approach), not installed yet
3. **EWW polish** — user wants professional look, currently iterating on dashboard
4. **Weather API** — set up free OpenWeatherMap key for weather widget
5. **More EWW widgets** — user wants the fancy community examples from the EWW README
