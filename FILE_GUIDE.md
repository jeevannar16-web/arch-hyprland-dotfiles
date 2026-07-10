# What Every File Does — Plain English

## Repository Map (from top)

### 📁 `shell/` — Your terminal + shell

| File | What it does | When to change it |
|------|-------------|-------------------|
| `bashrc` | Settings when you type `bash` | If you add aliases or change prompt |
| `bash_profile` | Runs when bash starts (login) | Rarely needed |
| `fish/config.fish` | **Main fish config** — prompt, colors, quit shell fix | When you want a different prompt look |
| `fish/fish_variables` | Saved fish settings (theme, colors) | Auto-saved by fish, leave alone |
| `fish/functions/opencode.fish` | Type `opencode -s "session name"` → auto-fills session ID | Only if opencode changes |
| `fish/functions/ocode.fish` | Type `ocode` → shows opencode help in a colored table | If you want different colors or commands listed |
| `fish/functions/sessions.fish` | Type `sessions` → lists all opencode sessions | Rarely |
| `fish/completions/opencode.fish` | Tab-completion for opencode in fish | Only if opencode adds new commands |

**Test on another machine:** Just copy `config.fish` and the `functions/` folder.

---

### 📁 `hypr/` — Window manager + lock screen

| File | What it does | When to change it |
|------|-------------|-------------------|
| `hyprland.conf` | **NOT used** — old format, kept as reference | Don't touch |
| `hyprland.lua` | Main config that loads everything | Don't touch |
| `hypridle.conf` | **Auto-lock & sleep** — locks at 5min, display off at 10min | Change timeouts |
| `hyprlock.conf` | **Lock screen appearance** (clock, background, colors) | Change colors/layout |
| `custom/general.lua` | **Mouse speed** (currently 0.0), accel profile (adaptive) | If mouse feels wrong |
| `custom/execs.lua` | **Startup commands** — runs mouse-accel script on boot | If you want different autostart apps |
| `custom/keybinds.lua` | **Keyboard shortcuts** — Super+W = wallpaper, Alt+N/E = calendar toggle | Add/change shortcuts |
| `custom/env.lua` | Environment variables | Empty — leave alone |
| `custom/rules.lua` | Window rules (make app float, move to workspace) | If an app opens wrong |
| `custom/variables.lua` | Shared variables | Empty — leave alone |

---

### 📁 `kitty/` — Terminal

| File | What it does | When to change it |
|------|-------------|-------------------|
| `kitty.conf` | Font size, opacity, padding, keybinds | Change font size, background opacity |
| `dank-tabs.conf` | Tab bar style (colors, height) | If you want different tab look |
| `dank-theme.conf` | Color scheme (dark theme colors) | If you want different colors |
| `search.py` | Search with regex highlighting | Leave alone |
| `scroll_mark.py` | Marks in scrollback | Leave alone |

---

### 📁 `opencode/` — AI coding agent

| File | What it does | When to change it |
|------|-------------|-------------------|
| `opencode.jsonc` | Theme colors for opencode TUI | Change accent colors |
| `tui.json` | Keybindings (Tab for autocomplete, Ctrl+Tab for agent cycle) | Change shortcuts |

---

### 📁 `scripts/` — Little programs

| File | What it does | When to change it |
|------|-------------|-------------------|
| `random_wallpaper.sh` | Picks a random wallpaper from `~/Pictures/Wallpapers` | Change folder path |
| `mouse-accel.py` | **Boosts mouse speed 3x** (for YICHIP wireless mouse) | Change multiplier (3.0 → higher/lower) |
| `mouse-accel-start` | Starts mouse-accel.py automatically | Don't touch |
| `nepali_date.py` | Shows Nepali (Bikram Sambat) date | Only if calendar breaks |

---

### 📁 `packages/` — Lists of everything installed

| File | What it does | When to change it |
|------|-------------|-------------------|
| `official-packages.txt` | 90 packages from Arch repos | Re-run `pacman -S` to reinstall |
| `aur-packages.txt` | 27 packages from AUR | Re-run `yay -S` to reinstall |

**Note:** These include EVERYTHING — browsers, games, dev tools. On a new machine, install only what you actually need.

---

### 📁 `misc/`

| File | What it does | When to change it |
|------|-------------|-------------------|
| `gitconfig` | Git username, email, editor | **Change name/email before using on new machine** |

---

## How to Test Fish Config on Another Machine

```bash
# On the other machine:
git clone https://github.com/jeevannar16-web/arch-hyprland-dotfiles.git
mkdir -p ~/.config/fish/functions ~/.config/fish/completions
cp arch-hyprland-dotfiles/shell/fish/config.fish ~/.config/fish/
cp arch-hyprland-dotfiles/shell/fish/functions/* ~/.config/fish/functions/
cp arch-hyprland-dotfiles/shell/fish/completions/* ~/.config/fish/completions/
```

Then restart fish or open a new terminal. The `opencode`, `ocode`, and `sessions` commands will work if opencode is installed.

## What You Can Safely Customize First (Beginner-friendly)

1. **`kitty/kitty.conf`** — Change `font_size`, `background_opacity` (instant visual change)
2. **`hypr/hyprlock.conf`** — Change clock color or background blur (visible at lock screen)
3. **`scripts/random_wallpaper.sh`** — Point to your wallpaper folder
4. **`shell/fish/config.fish`** — Add aliases like `alias ll='ls -la'`
5. **`opencode/opencode.jsonc`** — Change accent color theme

## What to Leave Alone (until you know what you're doing)

- `hypr/hyprland.lua` — The config loader
- `hypr/hyprland.conf` — Not used
- `scripts/mouse-accel.py` — Works as-is unless mouse is wrong speed
- `hypr/custom/execs.lua` — Autostart, change only if adding startup programs
