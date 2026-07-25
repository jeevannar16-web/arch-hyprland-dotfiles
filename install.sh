#!/bin/bash
set -euo pipefail

# ============================================================
#  arch-hyprland-dotfiles — Installer
#  Symlinks ~/.config to this repo. Safe, reversible, clean.
# ============================================================

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_CONFIG="$REPO_DIR/config"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

info()  { echo -e "${CYAN}[INFO]${NC} $1"; }
ok()    { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
err()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# ── Pre-flight checks ──────────────────────────────────────
echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════╗"
echo "║  arch-hyprland-dotfiles — Installer             ║"
echo "╚══════════════════════════════════════════════════╝"
echo -e "${NC}"

[ ! -d "$REPO_DIR/.git" ] && err "Not a git repo. Run from the cloned directory."
command -v hyprctl &>/dev/null || warn "Hyprland not detected. Install it first."
command -v quickshell &>/dev/null || warn "Quickshell not detected. Required for II/DMS shells."

# ── Directories to symlink (each becomes ~/.config/<name>) ─
# Add or remove entries here to customize what gets linked.
LINK_DIRS=(
    alacritty
    autostart
    btop
    fish
    fontconfig
    fuzzel
    gtk-3.0
    gtk-4.0
    hypr
    illogical-impulse
    jeevan-ai
    kitty
    micro
    misc
    mpv
    opencode
    packages
    quickshell
    scripts
    shell
    songrec
    systemd
    waybar
    wlogout
    zshrc.d
)

# ── Files to symlink (each becomes ~/.config/<file>) ───────
LINK_FILES=(
    starship.toml
    mimeapps.list
)

# ── Backup existing configs ─────────────────────────────────
backup_config() {
    local target="$1"
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mkdir -p "$BACKUP_DIR"
        local rel="${target#$CONFIG_DIR/}"
        mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
        cp -a "$target" "$BACKUP_DIR/$rel"
        warn "Backed up: $rel"
        rm -rf "$target"
    elif [ -L "$target" ]; then
        rm -f "$target"
    fi
}

# ── Create symlinks ─────────────────────────────────────────
info "Linking directories..."
for dir in "${LINK_DIRS[@]}"; do
    src="$REPO_CONFIG/$dir"
    dst="$CONFIG_DIR/$dir"
    [ ! -d "$src" ] && warn "Skip (not found): $dir" && continue
    backup_config "$dst"
    ln -sf "$src" "$dst"
    ok "$dir"
done

info "Linking files..."
for file in "${LINK_FILES[@]}"; do
    src="$REPO_CONFIG/$file"
    dst="$CONFIG_DIR/$file"
    [ ! -f "$src" ] && warn "Skip (not found): $file" && continue
    backup_config "$dst"
    ln -sf "$src" "$dst"
    ok "$file"
done

# ── Copy .gitignore ─────────────────────────────────────────
cp "$REPO_DIR/.gitignore" "$CONFIG_DIR/.gitignore" 2>/dev/null || true

# ── Environment setup ───────────────────────────────────────
ENV_FILE="$REPO_CONFIG/jeevan-ai/env"
ENV_EXAMPLE="$REPO_CONFIG/jeevan-ai/env.example"

if [ ! -f "$ENV_FILE" ] && [ -f "$ENV_EXAMPLE" ]; then
    cp "$ENV_EXAMPLE" "$ENV_FILE"
    warn "Created jeevan-ai/env from template — add your API keys"
fi

# ── BT device setup ─────────────────────────────────────────
echo ""
info "Bluetooth device setup (for toggle-audio, bt-auto, bt-daemon):"
echo "  Set these in your shell profile (~/.config/fish/config.fish or ~/.bashrc):"
echo ""
echo "    set -gx BT_DEVICE_MAC 'XX:XX:XX:XX:XX:XX'"
echo "    set -gx BT_DEVICE_NAME 'Your Device Name'"
echo ""

# ── Reload ──────────────────────────────────────────────────
if command -v hyprctl &>/dev/null; then
    info "Reloading Hyprland..."
    hyprctl reload &>/dev/null && ok "Hyprland reloaded" || warn "Hyprland reload failed"
fi

if command -v qs &>/dev/null; then
    info "Reloading Quickshell..."
    qs -c ii &>/dev/null &  ok "Quickshell restarted"
fi

# ── Done ────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  Install complete!                              ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════╝${NC}"
echo ""
echo "  Repo:    $REPO_DIR"
echo "  Config:  $CONFIG_DIR"
[ -d "$BACKUP_DIR" ] && echo "  Backup:  $BACKUP_DIR"
echo ""
echo "  Next steps:"
echo "    1. Add API keys:    nano jeevan-ai/env"
echo "    2. Set BT device:   export BT_DEVICE_MAC='XX:XX:XX:XX:XX:XX'"
echo "    3. Reload:          hyprctl reload"
echo ""
