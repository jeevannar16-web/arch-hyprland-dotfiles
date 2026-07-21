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
