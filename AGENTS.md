# AGENTS — Handoff Document

You are continuing work on Jeevan's Arch/Hyprland dotfiles repo. Read this first before any task.

## Repo
- `~/.config/` is the git repo root → `https://github.com/jeevannar16-web/arch-hyprland-dotfiles`
- Public repo, already initialized, remote set. Just `git add -A && git commit -m "msg" && git push`
- `.gitignore` already configured — don't modify unless adding new exclusions

## System constraints
- **No sudo access** — everything must be local/user install
- **8GB RAM** — never run always-on background processes, never pull models >1.5B params
- **Shell** is bash, `~/.local/bin/` is in PATH
- **Default $EDITOR** is probably vim/nano — use kitty for terminals
- Hyprland on Wayland. GTK apps need `--password-store="basic"` sometimes

## Architecture — what exists

### Desktop shells (Quickshell-based) — 4 installed
All Quickshell-based = instant switch (~2 seconds). No build/install needed.

| Shell | Switch | Config Location | GitHub |
|-------|--------|----------------|--------|
| **II** (daily driver) | `Super+Shift+I` or `qs -c ii` | `~/.config/quickshell/ii/` | [illogical-impulse](https://github.com/clsty/illogical-impulse) |
| **Ambxst** (rich, 9 presets) | `Super+Shift+A` or `ambxst` | `~/.config/ambxst/` (12 JSON) | [ax-shell](https://github.com/Axenide/ax-shell) |
| **DMS** (Material Design) | `dms run` | `~/.config/DankMaterialShell/` | [DankMaterialShell](https://github.com/AvengeMedia/DankMaterialShell) |
| **sshell** (minimal) | `Super+Shift+S` | `~/.config/quickshell/sshell/` | (extracted from II) |
| **Tripathiji** (modular, pywal) | `Super+Shift+T` or `tripathiji` | `~/.config/quickshell/tripathiji/` | [tripathiji1312/quickshell](https://github.com/tripathiji1312/quickshell) |
| **Rumda** (cat-themed, vertical bar) | `Super+Shift+R` or `rumda` | `~/.config/rumda/common/quickshell/` | [Nytril-ark/rumda](https://github.com/Nytril-ark/rumda) |

Ambxst preset switcher: `~/.local/bin/ambxst-preset "Preset Name"`
- 9 presets: Ambxst Default, Caelestiax, Dotsquared, Frutiger Aero, Frutiger Aqua, GNOME, Liquid Glass, Manga, Retro
- Each has different bar position (top/left/bottom), dock theme (default/floating/integrated), colors

Keybinds for switching defined in `hypr/custom/keybinds.lua`

### EWW dashboard
Binary at `~/.local/bin/eww` (v0.5.0, cargo-built). Config at `~/.config/eww/dashboard/`.
Rust toolchain at `~/.cargo/env` — source before using cargo: `. "$HOME/.cargo/env"`
3 layouts switchable via `launch_dashboard [1|2|3]`:
- Layout 1 (Super+E): 3-column (lpanel, cpanel, rpanel)
- Layout 2 (Super+Shift+E): asymmetric (lpanel2, rpanel2)
- Layout 3 (Super+Alt+E): 2x2 grid (grid_tl/tr/bl/br)
Toggle = same keybind closes. Emergency kill = Super+Escape.
Widget modules: profile_w, quick_w, sys_w, clock_w, music_w, apps_w, folders_w, power_w

### Jarvis voice assistant
`~/.config/jarvis/` + `~/.local/bin/jarvis-cmd`. API keys in `~/.config/jarvis/env` (gitignored).
Modes: regex (Super+H) and AI (Super+J). Uses Groq + Whisper.
Web UI at `http://localhost:8765` (Super+F6 opens native desktop window via `jarvis-desktop`) — multi-AI backend: Groq, Ollama, Claude (OpenRouter), Gemini. Model selector in header.

### Ollama local AI
Systemd user service (`~/.config/systemd/user/ollama.service`). Models: `qwen2.5-coder:1.5b` and 0.5b.
Chat: `ollama-chat` (Super+K). Code assist: `code-assist` (Super+Shift+K).

### Other installed tools
Trae at `~/.local/opt/trae/`, Obsidian at `~/.local/opt/Obsidian/`
Wallpaper randomizer: `~/.local/bin/random_wallpaper.sh` (Super+W)

## Keybinds (defined in `hypr/custom/keybinds.lua`)
All the critical ones:
- **Super+E/Shift+E/Alt+E** — EWW dashboard layouts 1/2/3
- **Super+H/J/K/Shift+K** — Jarvis/Ollama AI tools
- **Super+Shift+I/S/A** — Switch shells
- **Super+Escape** — Kill EWW emergency
- **Super+W** — Wallpaper
- **Ctrl+Shift+P** — Media play/pause
- **Super+Shift+Z** — Swap workspaces 1 and 10
- **Ctrl+Super+Alt+Slash** — Edit this keybind file

## Recent changes (Jul 12 2026)
- II shell: fully restored from backup (ii-vynx overlay removed), fixed bar hiding, notification popup schema mismatch, AI model crashes, missing translation/wallpaper files
- Ambxst: installation verified, all 9 presets cycled and working, wallpaper picker tested, all features functional
- DMS: confirmed installed at `/usr/bin/dms`, config at `~/.config/DankMaterialShell/`
- **Tripathiji shell**: installed at `~/.config/quickshell/tripathiji/` (144 stars, 1.1.0). QML-based, pywal theming, bar+OSD+launcher+dashboard+sidebar+notifications+control center. Launches via `qs -c tripathiji` or `Super+Shift+T`. Fonts Inter+MateriaIcons installed locally to `~/.local/share/fonts/`; pywal (`~/.local/venv/pywal/bin/wal`) provides dynamic colors. shell.json symlinked via launcher script. Audio uses `wpctl`. Known: notification daemon may conflict with existing shell's notif server; dashboard/sidebar/launcher features rich.
- **Rumda shell**: installed at `~/.config/rumda/common/quickshell/` (243 stars, Nytril-ark/rumda). Unique vertical bar (48px wide, left side), cat mascot animation, dashboard, controls. Launches via `quickshell -p ~/.config/rumda/common/quickshell/shell.qml` or `rumda` or `Super+Shift+R`. Full repo at `~/.config/rumda/` (needed for SVG icons and config). Light/dark theme toggle. Uses its own QML module system (`qs.*`). Known: missing some SVG icons (non-critical), needs aww wallpaper daemon for full functionality.
- Noctalia: considered but blocked — needs `sudo pacman -S` for 30+ build deps (no sudo)
- hyprfabricated: skipped — archived repo, Fabric-based, needs sudo
- ML4W dotfiles: skipped — replaces entire ~/.config/, needs sudo
- Docs revamped: README.md, DESKTOP_SHELLS.md, AGENTS.md updated with current state

## Current state (known issues)
- EWW weather: needs OpenWeatherMap API key in `scripts/weather_info`
- EWW mail: needs Gmail credentials in `scripts/mails`
- EWW brightness: reports "0" if blight/xbacklight not installed
- Jarvis background mode: BLOCKED — caused system freezes
- Dashboard polish: user wants professional look, iterate on this

## Workflow rules
1. Always update SESSION_SUMMARY.md when making significant changes
2. Only commit when user asks
3. Push after every commit
4. Ask before installing new large packages (>100MB)
5. Keep this file updated as the system evolves
