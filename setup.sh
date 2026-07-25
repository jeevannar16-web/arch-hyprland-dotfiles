#!/bin/bash
set -euo pipefail

# ============================================================
#  arch-hyprland-dotfiles — Full System Setup
#  One script to replicate this exact system on a new machine.
# ============================================================

RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'
info()  { echo -e "${CYAN}[INFO]${NC} $1"; }
ok()    { echo -e "${GREEN}[ OK ]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
err()   { echo -e "${RED}[ERR]${NC} $1"; exit 1; }

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════╗"
echo "║  arch-hyprland-dotfiles — Full Setup            ║"
echo "╚══════════════════════════════════════════════════╝"
echo -e "${NC}"

# ── Pre-flight ──────────────────────────────────────────────
[ "$(id -u)" -eq 0 ] && err "Don't run as root."
command -v pacman &>/dev/null || err "Not Arch Linux (pacman not found)."

# ── Step 1: System packages ────────────────────────────────
info "Step 1/6: Installing system packages..."

CORE_PKGS=(
    hyprland
    quickshell
    kitty
    alacritty
    fish
    git
    wget
    curl
    base-devel
    yay
    pipewire-audio
    wireplumber
    network-manager-applet
    blueman
    power-profiles-daemon
    zram-generator
    linux-firmware
    intel-ucode
    intel-media-driver
    vulkan-intel
    mesa-utils
    gvfs
    thunar
    file-roller
    nano
    less
)

II_PKGS=(
    illogical-impulse-basic
    illogical-impulse-hyprland
    illogical-impulse-audio
    illogical-impulse-widgets
    illogical-impulse-portal
    illogical-impulse-python
    illogical-impulse-screencapture
    illogical-impulse-toolkit
    illogical-impulse-fonts-themes
    illogical-impulse-bibata-modern-classic-bin
    illogical-impulse-backlight
    illogical-impulse-kde
    illogical-impulse-microtex-git
)

FONT_PKGS=(
    ttf-material-symbols-variable-git
    ttf-readex-pro
    ttf-rubik-vf
    ttf-twemoji
    otf-space-grotesk
)

OTHER_PKGS=(
    wlogout
    waybar
    fuzzel
    btop
    mpv
    micro
    opencode
    dconf-editor
    seahorse
)

# Check what's already installed
ALL_PKGS=("${CORE_PKGS[@]}" "${II_PKGS[@]}" "${FONT_PKGS[@]}" "${OTHER_PKGS[@]}")
MISSING=()
for pkg in "${ALL_PKGS[@]}"; do
    if ! pacman -Qi "$pkg" &>/dev/null; then
        MISSING+=("$pkg")
    fi
done

if [ ${#MISSING[@]} -gt 0 ]; then
    info "Installing ${#MISSING[@]} packages..."
    yay -S --needed --noconfirm "${MISSING[@]}" || {
        warn "Some packages failed. Install manually:"
        printf '  %s\n' "${MISSING[@]}"
    }
    ok "Packages installed"
else
    ok "All packages already installed"
fi

# ── Step 2: Shell ──────────────────────────────────────────
info "Step 2/6: Setting Fish as default shell..."
if [ "$SHELL" != "$(which fish)" ]; then
    chsh -s "$(which fish)" 2>/dev/null || warn "Run: chsh -s $(which fish)"
    ok "Fish set as default shell"
else
    ok "Fish already default"
fi

# ── Step 3: Symlink configs ────────────────────────────────
info "Step 3/6: Linking configs to ~/.config..."
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

REPO_CONFIG="$REPO_DIR/config"

LINK_DIRS=(
    alacritty autostart btop fish fontconfig fuzzel
    gtk-3.0 gtk-4.0 hypr illogical-impulse jeevan-ai
    kitty micro misc mpv opencode packages quickshell
    scripts shell songrec systemd waybar wlogout zshrc.d
)

LINK_FILES=(
    starship.toml mimeapps.list
)

for dir in "${LINK_DIRS[@]}"; do
    [ ! -d "$REPO_CONFIG/$dir" ] && continue
    dst="$CONFIG_DIR/$dir"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mkdir -p "$BACKUP_DIR"
        cp -a "$dst" "$BACKUP_DIR/$dir" 2>/dev/null || true
        rm -rf "$dst"
    elif [ -L "$dst" ]; then
        rm -f "$dst"
    fi
    ln -sf "$REPO_CONFIG/$dir" "$dst"
done

for file in "${LINK_FILES[@]}"; do
    [ ! -f "$REPO_CONFIG/$file" ] && continue
    dst="$CONFIG_DIR/$file"
    [ -e "$dst" ] && [ ! -L "$dst" ] && { mkdir -p "$BACKUP_DIR"; cp "$dst" "$BACKUP_DIR/$file"; rm "$dst"; }
    [ -L "$dst" ] && rm -f "$dst"
    ln -sf "$REPO_CONFIG/$file" "$dst"
done

cp "$REPO_DIR/.gitignore" "$CONFIG_DIR/.gitignore" 2>/dev/null || true
ok "Configs linked"

# ── Step 4: API keys ───────────────────────────────────────
info "Step 4/6: Setting up API keys..."
ENV_FILE="$REPO_CONFIG/jeevan-ai/env"
if [ ! -f "$ENV_FILE" ]; then
    cp "$REPO_CONFIG/jeevan-ai/env.example" "$ENV_FILE"
    warn "Created jeevan-ai/env — add your Groq API key:"
    warn "  nano $ENV_FILE"
else
    ok "jeevan-ai/env exists"
fi

# ── Step 5: Enable services ────────────────────────────────
info "Step 5/6: Enabling systemd services..."
systemctl --user daemon-reload 2>/dev/null || true
systemctl --user enable --now pipewire.service 2>/dev/null || true
systemctl --user enable --now wireplumber.service 2>/dev/null || true
ok "Services enabled"

# ── Step 6: Reload ─────────────────────────────────────────
info "Step 6/6: Reloading desktop..."
hyprctl reload 2>/dev/null && ok "Hyprland reloaded" || warn "Hyprland reload failed"
qs -c ii &>/dev/null &  ok "Quickshell restarted"

# ── Done ───────────────────────────────────────────────────
echo ""
echo -e "${GREEN}╔══════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  Setup complete!                                ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════╝${NC}"
echo ""
echo "  Installed packages:  $(yay -Q | wc -l) total"
echo "  Config linked:       ~/.config → $REPO_DIR"
[ -d "$BACKUP_DIR" ] && echo "  Old configs backed up: $BACKUP_DIR"
echo ""
echo "  Still need to do:"
echo "    1. Add Groq API key:   nano jeevan-ai/env"
echo "    2. Set BT device:      set -gx BT_DEVICE_MAC 'XX:XX:XX:XX:XX:XX'"
echo "    3. Restart session:    Log out and back in"
echo ""
