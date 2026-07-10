# Your System Map — Where Everything Lives

## The Linux Filesystem Tree

```
/                  → The root. Everything starts here.
├── bin → usr/bin  → Commands you run (ls, cp, cat, python3)
├── boot           → Linux kernel & bootloader (vmlinuz-linux, grub)
├── dev            → Hardware as files (mouse, keyboard, disks)
├── etc            → System-wide config (what applies to ALL users)
│   ├── pacman.conf     → Package manager settings
│   ├── environment     → System environment variables
│   ├── sudoers         → Sudo permissions
│   └── systemd/        → System services config
├── home
│   └── Jeevan/    → YOUR HOME — all your personal files
├── mnt            → Temporary mounted drives (USB, etc.)
├── opt            → Optional apps (Google Chrome, MicroTeX)
├── proc           → Running processes (virtual)
├── root           → Root user's home (not /home/root)
├── run            → Runtime data since boot
├── srv            → Server data (ftp, http)
├── sys            → Kernel & device info (virtual)
├── tmp            → Temporary files (deleted on reboot)
├── usr            → User System Resources
│   ├── bin/           → 3,187 programs you can run
│   ├── lib/           → Shared libraries (.so files)
│   ├── share/         → Themes, icons, backgrounds, docs
│   └── local/         → Manually installed stuff
└── var            → Variable data
    ├── log/           → System logs (pacman.log, journal)
    ├── cache/         → Downloaded package cache
    └── lib/           → Databases, persistent data
```

## Your Home Folder (`/home/Jeevan`) Mapped

```
~/
├── .bashrc              → Bash shell settings
├── .bash_profile        → Bash login commands
├── .gitconfig           → Git username/email
├── .git-credentials     → Saved GitHub login
├── .ssh/                → SSH keys for remote servers
│
├── .config/             → ALL APPLICATION SETTINGS
│   ├── fish/            → Fish shell (your main shell)
│   ├── hypr/            → Window manager + lock screen
│   ├── kitty/           → Terminal emulator
│   ├── opencode/        → AI coding agent
│   ├── gtk-3.0/         → GTK app appearance
│   ├── gtk-4.0/         → GTK4 app appearance
│   ├── Kvantum/         → QT app appearance
│   ├── illogical-impulse/ → Theme engine config
│   ├── quickshell/      → Widgets/panels
│   ├── waybar/          → Status bar
│   ├── wofi/            → App launcher
│   ├── cava/            → Audio visualizer
│   ├── mpv/             → Video player
│   ├── starship.toml    → Prompt theme (if used)
│   ├── Cursor/          → Cursor IDE settings
│   ├── google-chrome/   → Chrome browser settings
│   ├── opera/           → Opera browser settings
│   └── pulse/           → Audio settings
│
├── .local/
│   ├── bin/             → Your personal scripts (wallpaper, mouse boost)
│   └── share/           → App data (fish history, themes, icons, fonts)
│
├── Pictures/
│   ├── Wallpapers/      → Your wallpaper collection
│   ├── Screenshots/     → Screenshots you take
│   └── Camera/          → Camera photos
│
├── Desktop/             → Files on your desktop
├── Downloads/           → Downloaded files
├── Documents/           → Your documents
├── Projects/            → Code projects
├── Music/               → Music files
├── Videos/              → Video files
├── Templates/           → Right-click → New file templates
└── Public/              → Public/shared files
```

## How Config Layers Work

When you change a setting, it can come from 3 places (higher = stronger):

```
1. Your config (~/.config/app/)          ← YOU control this
        ↓ overrides
2. System-wide config (/etc/app/)         ← Package defaults
        ↓ overrides
3. Built-in defaults (/usr/share/app/)    ← App developer defaults
```

**Example — Kitty terminal:**
```
~/.config/kitty/kitty.conf  → YOUR settings (font, opacity, theme)
/etc/kitty/kitty.conf       → (doesn't exist on your system)
/usr/share/kitty/           → Built-in defaults
```

**Example — opencode:**
```
~/.config/opencode/opencode.jsonc  → YOUR theme/keybind overrides
~/.config/opencode/tui.json        → YOUR TUI keybind settings
```

## What Changes When You Customize

| You edit this | This changes |
|--------------|-------------|
| `~/.config/hypr/hyprland.lua` | How your windows tile, animations, borders |
| `~/.config/hypr/hypridle.conf` | When screen locks/goes to sleep |
| `~/.config/hypr/custom/keybinds.lua` | What keyboard shortcuts do |
| `~/.config/kitty/kitty.conf` | Terminal font, transparency, colors |
| `~/.config/fish/config.fish` | Shell prompt, aliases, auto-run commands |
| `~/.bashrc` | Same as above but for bash |
| `~/.config/gtk-3.0/settings.ini` | How GTK apps look (file dialogs, buttons) |
| `~/.config/opencode/opencode.jsonc` | opencode UI accent colors |
| `~/.local/bin/random_wallpaper.sh` | Which image appears as wallpaper |
| `~/.config/illogical-impulse/config.json` | Theme colors, panel layout, widgets |

## Which Directories Are Important for Backup

### MUST SAVE (your personalization)
- `~/.config/fish/` — Shell config + custom functions
- `~/.config/hypr/custom/` — Your Hyprland overrides
- `~/.config/hypr/hypridle.conf` — Lock/sleep settings
- `~/.config/hypr/hyprlock.conf` — Lock screen look
- `~/.config/kitty/` — Terminal appearance
- `~/.config/opencode/` — AI coding config
- `~/.local/bin/` — Your custom scripts
- `~/.bashrc` — Bash settings
- `~/.gitconfig` — Git identity

### NICE TO SAVE (can be reinstalled)
- `~/.config/gtk-3.0/` — GTK theme preferences
- `~/.config/gtk-4.0/` — GTK4 theme preferences
- `~/.config/Kvantum/` — QT theme preferences
- `~/.config/starship.toml` — Prompt theme (if you use it)
- `~/.config/cava/` — Audio visualizer config
- `~/.config/mpv/` — Video player config
- `~/.config/pulse/` — Audio settings

### DON'T BACKUP (machine-specific)
- `~/.cache/` — Temporary cached data
- `~/.npm/` — Node modules cache
- `~/.local/share/fish/` — Fish history (has passwords/tokens)
- `~/.ssh/` — Contains private keys (backup separately!)
- `~/.git-credentials` — Contains GitHub token
- `~/.config/google-chrome/` — Browser profile (too large)
- `~/Downloads/` — Temporary files
- `node_modules/` anywhere — Can be reinstalled

## Understanding the Repo Structure

The GitHub repo mirrors your `~/.config/` directory:

```
GitHub Repo                     Your System
═══════════                     ═══════════
shell/                          ~/.config/fish/  +  ~/.bashrc
  fish/config.fish              → ~/.config/fish/config.fish
  fish/functions/opencode.fish  → ~/.config/fish/functions/opencode.fish
  bashrc                        → ~/.bashrc

hypr/                           ~/.config/hypr/
  hypridle.conf                 → ~/.config/hypr/hypridle.conf
  hyprlock.conf                 → ~/.config/hypr/hyprlock.conf
  custom/general.lua            → ~/.config/hypr/custom/general.lua

kitty/                          ~/.config/kitty/
  kitty.conf                    → ~/.config/kitty/kitty.conf

opencode/                       ~/.config/opencode/
  opencode.jsonc                → ~/.config/opencode/opencode.jsonc

scripts/                        ~/.local/bin/
  random_wallpaper.sh           → ~/.local/bin/random_wallpaper.sh
  mouse-accel.py                → ~/.local/bin/mouse-accel.py

misc/                           ~/
  gitconfig                     → ~/.gitconfig

packages/                       Your system
  official-packages.txt         → pacman -Qqe (all installed)
  aur-packages.txt              → pacman -Qqm (all AUR)
```

## Common Questions

**"I downloaded a program, where did it go?"**
→ Programs: `/usr/bin/` (system) or `~/.local/bin/` (user)
→ Config files: `~/.config/appname/`
→ Data files: `~/.local/share/appname/`
→ Cache: `~/.cache/appname/`

**"Where are my wallpapers?"**
→ `~/Pictures/Wallpapers/`

**"Where do I add aliases?"**
→ Fish: edit `~/.config/fish/config.fish`
→ Bash: edit `~/.bashrc`

**"Where do I change keyboard shortcuts?"**
→ `~/.config/hypr/custom/keybinds.lua`

**"Where do I change how my desktop looks?"**
→ Theme colors: `~/.config/illogical-impulse/config.json`
→ Lock screen: `~/.config/hypr/hyprlock.conf`
→ Terminal: `~/.config/kitty/kitty.conf`
→ GTK apps: `~/.config/gtk-3.0/settings.ini`
