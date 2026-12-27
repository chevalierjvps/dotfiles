#!/usr/bin/env bash
# ══════════════════════════════════════════════════════════════════════════════
#  ⚡ AMBERGLOW DOTFILES — MODULAR INSTALLER & MANAGER ⚡
#  Supports modular installation, symlinking, automated backups, dependency
#  checks, and live reload for MangoWM, Waybar, Rofi, Mako, and Alacritty.
# ══════════════════════════════════════════════════════════════════════════════

set -euo pipefail

# Colors (Amberglow CRT Phosphor Palette)
AMBER='\033[38;2;232;149;45m'
BRIGHT_AMBER='\033[38;2;242;169;74m'
DIM_AMBER='\033[38;2;138;125;99m'
GREEN='\033[38;2;157;187;92m'
RED='\033[38;2;217;83;79m'
BOLD='\033[1m'
NC='\033[0m'

# Paths
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_HOME="${HOME}"
BACKUP_DIR="${HOME}/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

# Flags & Options
MODE="link"         # "link" or "copy"
DO_BACKUP=true
NON_INTERACTIVE=false
DRY_RUN=false
SELECTED_MODULES=()

log_info() {
    echo -e "${DIM_AMBER}[INFO]${NC} $1"
}

log_ok() {
    echo -e "${GREEN}[ OK ]${NC} $1"
}

log_warn() {
    echo -e "${AMBER}[WARN]${NC} $1"
}

log_err() {
    echo -e "${RED}[ERR ]${NC} $1" >&2
}

log_step() {
    echo -e "${BRIGHT_AMBER}${BOLD}❯ $1${NC}"
}

print_banner() {
    echo -e "${AMBER}${BOLD}"
    cat << "EOF"
    ░█████╗░███╗░░░███╗██████╗░███████╗██████╗░░██████╗░██╗░░░░░░█████╗░░██╗░░░░░░░██╗
    ██╔══██╗████╗░████║██╔══██╗██╔════╝██╔══██╗██╔════╝░██║░░░░░██╔══██╗░██║░░██╗░░██║
    ███████║██╔████╔██║██████╦╝█████╗░░██████╔╝██║░░██╗░██║░░░░░██║░░██║░╚██╗████╗██╔╝
    ██╔══██║██║╚██╔╝██║██╔══██╗██╔══╝░░██╔══██╗██║░░╚██╗██║░░░░░██║░░██║░░████╔═████║░
    ██║░░██║██║░╚═╝░██║██████╦╝███████╗██║░░██║╚██████╔╝███████╗╚█████╔╝░░╚██╔╝░╚██╔╝░
    ╚═╝░░╚═╝╚═╝░░░░░╚═╝╚═════╝░╚══════╝╚═╝░░╚═╝░╚═════╝░╚══════╝░╚════╝░░░░░╚═╝░░░╚═╝░░
EOF
    echo -e "${BRIGHT_AMBER}        Retro CRT Phosphor Rice • Modular Dotfiles Manager & Installer${NC}\n"
}

print_help() {
    print_banner
    cat << EOF
Usage: ./install.sh [options]

Modes:
  -l, --link              Symlink files to \$HOME (Recommended for active maintenance)
  -c, --copy              Copy files to \$HOME instead of symlinking
  -b, --backup            Create timestamped backup before modifying files (Default: enabled)
  --no-backup             Skip backup creation
  -n, --dry-run           Preview actions without writing any files
  -y, --yes               Non-interactive mode (use defaults without prompting)

Components / Modules:
  -m, --module <name>     Install only a specific module. Can be specified multiple times.
                          Available modules:
                            • mango      (MangoWM compositor configs, rules, binds & scripts)
                            • waybar     (Waybar status bar config, styles, Pomodoro & scripts)
                            • rofi       (Rofi launcher themes & custom modal script modes)
                            • mako       (Mako notification daemon & OSD volume widget)
                            • alacritty  (Alacritty terminal emulator theme & font config)
                            • kitty      (Kitty terminal emulator theme, opacity & font config)
                            • cava       (CAVA audio visualizer Amberglow CRT theme & configs)
                            • bin        (Helper binaries, wrappers & utilities in ~/.local/bin)
                            • desktop    (Desktop application overrides & Chromium themes)
                            • env        (Environment.d configs, browser Wayland flags & .XCompose)
                            • mangohud   (MangoHud desktop silent configuration)
                            • mpv        (MPV media player hardware acceleration & Amberglow OSD)
                            • spotify    (Spicetify Gruvbox Amberglow theme & config)
                            • handy      (Handy offline speech-to-text config & Wayland input daemon)
                            • audio      (HyperX Cloud III S EasyEffects DSP presets & WirePlumber BT)
                            • all        (All of the above — Default)

Maintenance Actions:
  --install-deps          Install all required pacman & AUR packages from packages/
  --check                 Perform dependency and environment health check
  --reload                Reload MangoWM, Waybar, and Mako without logging out
  -u, --update            Pull latest git changes, re-link/refresh permissions & reload
  -h, --help              Show this help message

Examples:
  ./install.sh                      # Interactive modular installation
  ./install.sh --link --yes          # Full automated symlink setup
  ./install.sh -m waybar -m rofi     # Install only Waybar and Rofi
  ./install.sh --check              # Verify required dependencies
  ./install.sh --update             # Pull latest updates and reload environment
EOF
}

# ──────────────────────────────────────────────────────────────────────────────
#  DEPENDENCY CHECKER
# ──────────────────────────────────────────────────────────────────────────────
check_dependencies() {
    log_step "Checking System Dependencies..."
    local missing=()
    local optional_missing=()

    local required_pkgs=(
        "mango:mangowc or mango compositor"
        "waybar:waybar status bar"
        "rofi:rofi or rofi-wayland"
        "mako:mako notification daemon"
        "alacritty:alacritty terminal"
        "kitty:kitty terminal emulator"
        "fcitx5:fcitx5 input method"
        "jq:jq JSON processor"
        "playerctl:playerctl media controller"
        "wpctl:wireplumber audio control"
        "cava:cava console audio visualizer (clock spectrum analyzer)"
        "mpv:mpv hardware-accelerated media player"
        "notify-send:libnotify notification utility"
        "wl-copy:wl-clipboard Wayland clipboard"
        "cliphist:cliphist clipboard history manager"
        "grim:grim Wayland screenshot utility"
        "slurp:slurp Wayland region selector"
        "swaybg:swaybg wallpaper daemon"
        "swaylock:swaylock screen locker"
        "swayidle:swayidle idle daemon"
        "pavucontrol:pavucontrol PulseAudio/PipeWire mixer"
        "brightnessctl:brightnessctl backlight controller"
        "yazi:yazi terminal file manager"
        "wtype:wtype Wayland virtual keyboard (Handy STT)"
        "ydotool:ydotool uinput fallback (Handy STT)"
        "handy:handy-bin offline speech-to-text (AUR)"
        "easyeffects:EasyEffects 8 PipeWire DSP (HyperX tuning)"
    )

    for item in "${required_pkgs[@]}"; do
        local bin="${item%%:*}"
        local desc="${item#*:}"
        if command -v "$bin" >/dev/null 2>&1; then
            echo -e "  ${GREEN}✓${NC} ${bin} (${desc})"
        else
            echo -e "  ${RED}✗${NC} ${bin} (${desc}) — ${RED}MISSING${NC}"
            missing+=("$bin")
        fi
    done

    # Font check
    echo -n "  Checking font 'DepartureMono Nerd Font'... "
    if fc-list : family 2>/dev/null | grep -i "DepartureMono Nerd Font" >/dev/null; then
        echo -e "${GREEN}✓ Found${NC}"
    else
        echo -e "${AMBER}! Not found (recommended: install otf-departure-mono-nerd via yay/AUR)${NC}"
        optional_missing+=("otf-departure-mono-nerd")
    fi

    # Portal backend check
    echo -n "  Checking XDG Desktop Portal backends... "
    if [ -f /usr/lib/xdg-desktop-portal-gtk ] || [ -f /usr/libexec/xdg-desktop-portal-gtk ]; then
        echo -e "${GREEN}✓ Found (xdg-desktop-portal-gtk)${NC}"
    else
        echo -e "${AMBER}! Not found (xdg-desktop-portal-gtk recommended for file dialogs)${NC}"
        optional_missing+=("xdg-desktop-portal-gtk")
    fi
    echo -n "  Checking wlroots screen-cast portal... "
    if [ -f /usr/lib/xdg-desktop-portal-wlr ] || [ -f /usr/libexec/xdg-desktop-portal-wlr ]; then
        echo -e "${GREEN}✓ Found (xdg-desktop-portal-wlr)${NC}"
    else
        echo -e "${AMBER}! Not found (install xdg-desktop-portal-wlr for Wayland screen sharing)${NC}"
        optional_missing+=("xdg-desktop-portal-wlr")
    fi

    echo ""
    if [ ${#missing[@]} -eq 0 ]; then
        log_ok "All core dependencies are satisfied!"
    else
        log_warn "Missing required packages: ${missing[*]}"
        echo -e "Install all required packages automatically via:"
        echo -e "${AMBER}./install.sh --install-deps${NC}\n"
    fi
}

# ──────────────────────────────────────────────────────────────────────────────
#  PACKAGE LIST INSTALLER (packages/pacman.txt + packages/aur.txt)
# ──────────────────────────────────────────────────────────────────────────────
install_dependencies() {
    log_step "Installing Required Rice Packages..."
    local pacman_list="$REPO_DIR/packages/pacman.txt"
    local aur_list="$REPO_DIR/packages/aur.txt"

    if [ -f "$pacman_list" ]; then
        local pacman_pkgs=()
        mapfile -t pacman_pkgs < <(grep -vE '^\s*(#|$)' "$pacman_list")
        if [ ${#pacman_pkgs[@]} -gt 0 ]; then
            log_info "Installing ${#pacman_pkgs[@]} official repository packages via pacman..."
            if [ "$DRY_RUN" = true ]; then
                log_info "[DRY-RUN] sudo pacman -S --needed ${pacman_pkgs[*]}"
            else
                sudo pacman -S --needed "${pacman_pkgs[@]}"
            fi
        fi
    else
        log_warn "Package list not found: $pacman_list"
    fi

    if [ -f "$aur_list" ]; then
        local aur_pkgs=()
        mapfile -t aur_pkgs < <(grep -vE '^\s*(#|$)' "$aur_list")
        if [ ${#aur_pkgs[@]} -gt 0 ]; then
            local aur_helper=""
            if command -v yay >/dev/null 2>&1; then
                aur_helper="yay"
            elif command -v paru >/dev/null 2>&1; then
                aur_helper="paru"
            fi

            if [ -n "$aur_helper" ]; then
                log_info "Installing ${#aur_pkgs[@]} AUR packages via $aur_helper..."
                if [ "$DRY_RUN" = true ]; then
                    log_info "[DRY-RUN] $aur_helper -S --needed ${aur_pkgs[*]}"
                else
                    "$aur_helper" -S --needed "${aur_pkgs[@]}"
                fi
            else
                log_warn "No AUR helper (yay/paru) found. Install AUR packages manually: ${aur_pkgs[*]}"
            fi
        fi
    fi

    log_ok "Package installation step completed!"
}

# ──────────────────────────────────────────────────────────────────────────────
#  BACKUP HELPER
# ──────────────────────────────────────────────────────────────────────────────
backup_target() {
    local target="$1"
    if [ "$DO_BACKUP" = false ]; then
        return 0
    fi

    if [ -e "$target" ] || [ -L "$target" ]; then
        if [ "$DRY_RUN" = true ]; then
            log_info "[DRY-RUN] Would backup: $target -> $BACKUP_DIR/"
            return 0
        fi

        mkdir -p "$BACKUP_DIR"
        local rel_path="${target#"$TARGET_HOME"/}"
        local dest_dir="$BACKUP_DIR/$(dirname "$rel_path")"
        mkdir -p "$dest_dir"
        cp -a "$target" "$dest_dir/"
        log_info "Backed up: $rel_path"
    fi
}

# ──────────────────────────────────────────────────────────────────────────────
#  INSTALLATION ENGINE (LINK OR COPY)
# ──────────────────────────────────────────────────────────────────────────────
deploy_file() {
    local src="$1"
    local dest="$2"

    if [ ! -e "$src" ]; then
        return 0
    fi

    # Skip if src and dest are the exact same file path (e.g. repo is directly in $HOME)
    if [ "$src" = "$dest" ]; then
        return 0
    fi

    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY-RUN] Would deploy ($MODE): $src -> $dest"
        return 0
    fi

    mkdir -p "$(dirname "$dest")"
    backup_target "$dest"

    if [ "$MODE" = "link" ]; then
        ln -sfn "$src" "$dest"
    else
        rm -rf "$dest"
        cp -a "$src" "$dest"
    fi
}

deploy_directory_contents() {
    local src_dir="$1"
    local dest_dir="$2"

    if [ ! -d "$src_dir" ]; then
        return 0
    fi

    # If repo is already located directly in $HOME, directory contents are already in place
    if [ "$src_dir" = "$dest_dir" ]; then
        return 0
    fi

    mkdir -p "$dest_dir"
    for item in "$src_dir"/*; do
        [ -e "$item" ] || continue
        local basename
        basename="$(basename "$item")"
        deploy_file "$item" "$dest_dir/$basename"
    done
}

# ──────────────────────────────────────────────────────────────────────────────
#  MODULES
# ──────────────────────────────────────────────────────────────────────────────
install_mango() {
    log_step "Installing MangoWM Compositor Config..."
    if [ "$REPO_DIR/.config/mango" != "$TARGET_HOME/.config/mango" ]; then
        deploy_directory_contents "$REPO_DIR/.config/mango" "$TARGET_HOME/.config/mango"
    fi
    chmod +x "$TARGET_HOME"/.config/mango/scripts/*.sh "$TARGET_HOME"/.config/mango/autostart.sh 2>/dev/null || true
    log_ok "MangoWM configuration deployed."
}

install_waybar() {
    log_step "Installing Waybar & Pomodoro Module..."
    if [ "$REPO_DIR/.config/waybar/mango" != "$TARGET_HOME/.config/waybar/mango" ]; then
        deploy_directory_contents "$REPO_DIR/.config/waybar/mango" "$TARGET_HOME/.config/waybar/mango"
    fi
    chmod +x "$TARGET_HOME"/.config/waybar/mango/scripts/*.sh \
             "$TARGET_HOME"/.config/waybar/mango/scripts/*.py 2>/dev/null || true
    local tray_src="$TARGET_HOME/.config/waybar/mango/tray-amberglow.c"
    if [ "$DRY_RUN" = false ] && [ -f "$tray_src" ] && command -v gcc >/dev/null 2>&1 && pkg-config --exists gtk+-3.0 gdk-pixbuf-2.0 2>/dev/null; then
        mkdir -p "$TARGET_HOME/.local/lib"
        if gcc -shared -fPIC -O2 "$tray_src" -o "$TARGET_HOME/.local/lib/waybar-tray-amberglow.so" $(pkg-config --cflags gtk+-3.0 gdk-pixbuf-2.0) -ldl 2>/dev/null; then
            log_ok "Compiled Waybar universal Amberglow tray tint shim."
        else
            log_warn "Could not compile waybar-tray-amberglow.so (optional)."
        fi
    fi
    log_ok "Waybar configuration & scripts deployed."
}

install_rofi() {
    log_step "Installing Rofi Themes & Script Modes..."
    if [ "$REPO_DIR/.config/rofi" != "$TARGET_HOME/.config/rofi" ]; then
        deploy_directory_contents "$REPO_DIR/.config/rofi" "$TARGET_HOME/.config/rofi"
    fi
    chmod +x "$TARGET_HOME"/.config/rofi/scripts/*.sh 2>/dev/null || true
    log_ok "Rofi configurations deployed."
}

install_mako() {
    log_step "Installing Mako Notification Config..."
    if [ "$REPO_DIR/.config/mako" != "$TARGET_HOME/.config/mako" ]; then
        deploy_directory_contents "$REPO_DIR/.config/mako" "$TARGET_HOME/.config/mako"
    fi
    log_ok "Mako configuration deployed."
}

install_alacritty() {
    log_step "Installing Alacritty Terminal Config..."
    if [ "$REPO_DIR/.config/alacritty" != "$TARGET_HOME/.config/alacritty" ]; then
        deploy_directory_contents "$REPO_DIR/.config/alacritty" "$TARGET_HOME/.config/alacritty"
    fi
    log_ok "Alacritty configuration deployed."
}

install_kitty() {
    log_step "Installing Kitty Terminal Config..."
    if [ "$REPO_DIR/.config/kitty" != "$TARGET_HOME/.config/kitty" ]; then
        deploy_directory_contents "$REPO_DIR/.config/kitty" "$TARGET_HOME/.config/kitty"
    fi
    log_ok "Kitty configuration deployed."
}

install_cava() {
    log_step "Installing CAVA Audio Visualizer Config..."
    if [ "$REPO_DIR/.config/cava" != "$TARGET_HOME/.config/cava" ]; then
        deploy_directory_contents "$REPO_DIR/.config/cava" "$TARGET_HOME/.config/cava"
    fi
    log_ok "CAVA configuration deployed."
}

install_mangohud() {
    log_step "Installing MangoHud Silent Desktop Config..."
    if [ "$REPO_DIR/.config/MangoHud" != "$TARGET_HOME/.config/MangoHud" ]; then
        deploy_directory_contents "$REPO_DIR/.config/MangoHud" "$TARGET_HOME/.config/MangoHud"
    fi
    log_ok "MangoHud configuration deployed."
}

install_mpv() {
    log_step "Installing MPV Media Player Config..."
    if [ "$REPO_DIR/.config/mpv" != "$TARGET_HOME/.config/mpv" ]; then
        deploy_directory_contents "$REPO_DIR/.config/mpv" "$TARGET_HOME/.config/mpv"
    fi
    log_ok "MPV configuration deployed."
}

install_spotify() {
    log_step "Installing Spicetify Gruvbox Amberglow Theme & Config..."
    if [ "$REPO_DIR/.config/spicetify" != "$TARGET_HOME/.config/spicetify" ]; then
        deploy_file "$REPO_DIR/.config/spicetify/config-xpui.ini" "$TARGET_HOME/.config/spicetify/config-xpui.ini"
        deploy_directory_contents "$REPO_DIR/.config/spicetify/Themes/Gruvify" "$TARGET_HOME/.config/spicetify/Themes/Gruvify"
    fi
    if [ -x "$TARGET_HOME/.spicetify/spicetify" ] && [ -d "$TARGET_HOME/.local/share/spotify-launcher/install/usr/share/spotify" ]; then
        if [ "$DRY_RUN" = false ]; then
            "$TARGET_HOME/.spicetify/spicetify" config current_theme Gruvify color_scheme Amberglow >/dev/null 2>&1 || true
            "$TARGET_HOME/.spicetify/spicetify" apply >/dev/null 2>&1 && log_ok "Spicetify Amberglow theme applied to Spotify." || log_warn "Run ~/.local/bin/install-spotify-amberglow to finish patching Spotify."
        fi
    else
        log_info "Spotify/Spicetify binaries not yet installed. Run: ~/.local/bin/install-spotify-amberglow"
    fi
    log_ok "Spicetify theme files deployed."
}

install_handy() {
    log_step "Installing Handy Offline Speech-to-Text Config..."
    local src_cfg="$REPO_DIR/.config/handy/settings_store.json"
    local dest_cfg="$TARGET_HOME/.local/share/com.pais.handy/settings_store.json"
    if [ "$REPO_DIR/.config/handy" != "$TARGET_HOME/.config/handy" ]; then
        deploy_directory_contents "$REPO_DIR/.config/handy" "$TARGET_HOME/.config/handy"
    fi
    if [ -f "$src_cfg" ]; then
        if [ "$DRY_RUN" = true ]; then
            log_info "[DRY-RUN] Would deploy Handy settings: $src_cfg -> $dest_cfg"
        else
            mkdir -p "$(dirname "$dest_cfg")"
            if [ ! -f "$dest_cfg" ]; then
                cp "$src_cfg" "$dest_cfg"
                log_ok "Handy settings initialized at $dest_cfg"
            else
                backup_target "$dest_cfg"
                cp "$src_cfg" "$dest_cfg"
                log_ok "Handy settings updated at $dest_cfg"
            fi
        fi
    fi
    local handy_src="$TARGET_HOME/.config/handy/webkit-css-injector.c"
    if [ "$DRY_RUN" = false ] && [ -f "$handy_src" ] && command -v gcc >/dev/null 2>&1 && pkg-config --exists webkit2gtk-4.1 2>/dev/null; then
        mkdir -p "$TARGET_HOME/.local/lib"
        if gcc -shared -fPIC -O2 "$handy_src" -o "$TARGET_HOME/.local/lib/handy-amberglow.so" $(pkg-config --cflags webkit2gtk-4.1) -ldl 2>/dev/null; then
            log_ok "Compiled Handy Amberglow WebKitGTK CSS injector."
        else
            log_warn "Could not compile handy-amberglow.so (optional)."
        fi
    fi
    if [ "$DRY_RUN" = false ] && systemctl --user list-unit-files ydotool.service >/dev/null 2>&1; then
        systemctl --user enable --now ydotool.service >/dev/null 2>&1 || true
    fi
    log_ok "Handy STT configuration & Amberglow theme deployed (SUPER+Shift+Space / SUPER+H)."
}

install_audio() {
    log_step "Installing HyperX Cloud III S B&K 5128 DSP Presets, PipeWire Hi-Fi & WirePlumber..."
    if [ "$REPO_DIR/.local/share/easyeffects" != "$TARGET_HOME/.local/share/easyeffects" ]; then
        deploy_directory_contents "$REPO_DIR/.local/share/easyeffects/output" "$TARGET_HOME/.local/share/easyeffects/output"
        deploy_directory_contents "$REPO_DIR/.local/share/easyeffects/input" "$TARGET_HOME/.local/share/easyeffects/input"
        deploy_directory_contents "$REPO_DIR/.local/share/easyeffects/autoload/output" "$TARGET_HOME/.local/share/easyeffects/autoload/output"
    fi
    for pw_sub in pipewire.conf.d client.conf.d pipewire-pulse.conf.d; do
        if [ -d "$REPO_DIR/.config/pipewire/$pw_sub" ] && [ "$REPO_DIR/.config/pipewire/$pw_sub" != "$TARGET_HOME/.config/pipewire/$pw_sub" ]; then
            deploy_directory_contents "$REPO_DIR/.config/pipewire/$pw_sub" "$TARGET_HOME/.config/pipewire/$pw_sub"
        fi
    done
    if [ -d "$REPO_DIR/.config/wireplumber/wireplumber.conf.d" ] && [ "$REPO_DIR/.config/wireplumber/wireplumber.conf.d" != "$TARGET_HOME/.config/wireplumber/wireplumber.conf.d" ]; then
        deploy_directory_contents "$REPO_DIR/.config/wireplumber/wireplumber.conf.d" "$TARGET_HOME/.config/wireplumber/wireplumber.conf.d"
    fi
    log_ok "HyperX B&K 5128 EasyEffects presets, PipeWire Hi-Fi & WirePlumber deployed (SUPER+Shift+E / SUPER+Ctrl+A)."
}

install_bin() {
    log_step "Installing Helper Binaries & Custom Utilities (~/.local/bin)..."
    if [ "$REPO_DIR/.local/bin" != "$TARGET_HOME/.local/bin" ]; then
        deploy_directory_contents "$REPO_DIR/.local/bin" "$TARGET_HOME/.local/bin"
    fi
    chmod +x "$TARGET_HOME"/.local/bin/* 2>/dev/null || true
    log_ok "Helper binaries deployed."
}

install_desktop() {
    log_step "Installing Desktop Entries & Chromium Themes..."
    if [ "$REPO_DIR/.local/share/applications" != "$TARGET_HOME/.local/share/applications" ]; then
        deploy_directory_contents "$REPO_DIR/.local/share/applications" "$TARGET_HOME/.local/share/applications"
    fi
    if [ "$REPO_DIR/.local/share/chrome-themes" != "$TARGET_HOME/.local/share/chrome-themes" ]; then
        deploy_directory_contents "$REPO_DIR/.local/share/chrome-themes" "$TARGET_HOME/.local/share/chrome-themes"
    fi
    log_ok "Desktop entries and themes deployed."
}

install_env() {
    log_step "Installing Environment, Flags, Portals & Compose Tables..."
    if [ "$REPO_DIR/.config/environment.d" != "$TARGET_HOME/.config/environment.d" ]; then
        deploy_directory_contents "$REPO_DIR/.config/environment.d" "$TARGET_HOME/.config/environment.d"
    fi

    if [ -d "$REPO_DIR/.config/xdg-desktop-portal" ] && [ "$REPO_DIR/.config/xdg-desktop-portal" != "$TARGET_HOME/.config/xdg-desktop-portal" ]; then
        deploy_directory_contents "$REPO_DIR/.config/xdg-desktop-portal" "$TARGET_HOME/.config/xdg-desktop-portal"
    fi

    if [ -d "$REPO_DIR/.config/xdg-desktop-portal-wlr" ] && [ "$REPO_DIR/.config/xdg-desktop-portal-wlr" != "$TARGET_HOME/.config/xdg-desktop-portal-wlr" ]; then
        deploy_directory_contents "$REPO_DIR/.config/xdg-desktop-portal-wlr" "$TARGET_HOME/.config/xdg-desktop-portal-wlr"
    fi

    for f in "$REPO_DIR"/.config/*flags.conf; do
        [ -f "$f" ] || continue
        deploy_file "$f" "$TARGET_HOME/.config/$(basename "$f")"
    done

    if [ -f "$REPO_DIR/.XCompose" ]; then
        deploy_file "$REPO_DIR/.XCompose" "$TARGET_HOME/.XCompose"
    fi
    log_ok "Environment, portal, and IME configs deployed."
}

# ──────────────────────────────────────────────────────────────────────────────
#  LIVE RELOAD
# ──────────────────────────────────────────────────────────────────────────────
reload_environment() {
    log_step "Reloading Active Desktop Components..."

    # Reload MangoWM
    if command -v mmsg >/dev/null 2>&1; then
        echo -n "  Reloading MangoWM config... "
        if mmsg dispatch reload_config >/dev/null 2>&1; then
            echo -e "${GREEN}✓ Success${NC}"
        else
            echo -e "${AMBER}! Failed (Compositor may not be active)${NC}"
        fi
    fi

    # Reload Waybar & XDG Desktop Portals
    if [ -f "$TARGET_HOME/.local/bin/restart-waybar" ]; then
        echo -n "  Restarting Waybar & Portals... "
        "$TARGET_HOME/.local/bin/restart-waybar" >/dev/null 2>&1 || true
        echo -e "${GREEN}✓ Success${NC}"
    fi

    # Reload Mako
    if command -v makoctl >/dev/null 2>&1; then
        echo -n "  Reloading Mako notification daemon... "
        makoctl reload >/dev/null 2>&1 || true
        echo -e "${GREEN}✓ Success${NC}"
    fi

    # Reload Kitty
    if command -v killall >/dev/null 2>&1; then
        killall -SIGUSR1 kitty 2>/dev/null || true
    fi

    log_ok "Live reload completed!"
}

# ──────────────────────────────────────────────────────────────────────────────
#  GIT UPDATE
# ──────────────────────────────────────────────────────────────────────────────
update_dotfiles() {
    log_step "Updating Dotfiles from Git..."
    if [ -d "$REPO_DIR/.git" ]; then
        git -C "$REPO_DIR" pull --rebase origin main || {
            log_warn "Git pull failed or has conflicts. Continuing with local files."
        }
    fi
    SELECTED_MODULES=("all")
    execute_installation
    reload_environment
    log_ok "Dotfiles successfully updated and reloaded!"
}

# ──────────────────────────────────────────────────────────────────────────────
#  EXECUTE MODULES
# ──────────────────────────────────────────────────────────────────────────────
execute_installation() {
    local modules=("${SELECTED_MODULES[@]}")
    if [ ${#modules[@]} -eq 0 ] || [[ " ${modules[*]} " =~ " all " ]]; then
        modules=("mango" "waybar" "rofi" "mako" "alacritty" "kitty" "cava" "mangohud" "mpv" "spotify" "handy" "audio" "bin" "desktop" "env")
    fi

    log_info "Installation mode: ${BOLD}${MODE}${NC}"
    log_info "Selected modules: ${BOLD}${modules[*]}${NC}"
    echo ""

    for mod in "${modules[@]}"; do
        case "$mod" in
            mango)     install_mango ;;
            waybar)    install_waybar ;;
            rofi)      install_rofi ;;
            mako)      install_mako ;;
            alacritty) install_alacritty ;;
            kitty)     install_kitty ;;
            cava)      install_cava ;;
            mangohud)  install_mangohud ;;
            mpv)       install_mpv ;;
            spotify)   install_spotify ;;
            handy)     install_handy ;;
            audio)     install_audio ;;
            bin)       install_bin ;;
            desktop)   install_desktop ;;
            env)       install_env ;;
            *)         log_warn "Unknown module: $mod" ;;
        esac
    done

    if [ "$DO_BACKUP" = true ] && [ -d "$BACKUP_DIR" ]; then
        log_ok "Backups saved to: ${BOLD}$BACKUP_DIR${NC}"
    fi
}

# ──────────────────────────────────────────────────────────────────────────────
#  INTERACTIVE MENU
# ──────────────────────────────────────────────────────────────────────────────
run_interactive() {
    print_banner

    echo -e "${BOLD}Welcome to the Amberglow Dotfiles Installer!${NC}\n"
    echo -e "Choose your installation method:"
    echo -e "  ${AMBER}1)${NC} ${BOLD}Symlink Mode${NC} (Recommended — Live editing syncs directly to git)"
    echo -e "  ${AMBER}2)${NC} ${BOLD}Copy Mode${NC}    (Standalone copy into ~/.config)"
    echo -e "  ${AMBER}3)${NC} ${BOLD}Check Dependencies${NC}"
    echo -e "  ${AMBER}4)${NC} ${BOLD}Update & Reload${NC}"
    echo -e "  ${AMBER}5)${NC} ${BOLD}Exit${NC}"
    echo ""
    read -rp "Select an option [1-5] (default: 1): " choice
    choice="${choice:-1}"

    case "$choice" in
        1)
            MODE="link"
            SELECTED_MODULES=("all")
            execute_installation
            reload_environment
            ;;
        2)
            MODE="copy"
            SELECTED_MODULES=("all")
            execute_installation
            reload_environment
            ;;
        3)
            check_dependencies
            ;;
        4)
            update_dotfiles
            ;;
        5)
            echo "Exiting."
            exit 0
            ;;
        *)
            log_err "Invalid selection."
            exit 1
            ;;
    esac
}

# ──────────────────────────────────────────────────────────────────────────────
#  CLI ARGUMENT PARSER
# ──────────────────────────────────────────────────────────────────────────────
main() {
    if [ $# -eq 0 ]; then
        run_interactive
        exit 0
    fi

    while [ $# -gt 0 ]; do
        case "$1" in
            -l|--link)
                MODE="link"
                ;;
            -c|--copy)
                MODE="copy"
                ;;
            -b|--backup)
                DO_BACKUP=true
                ;;
            --no-backup)
                DO_BACKUP=false
                ;;
            -n|--dry-run)
                DRY_RUN=true
                ;;
            -y|--yes)
                NON_INTERACTIVE=true
                ;;
            -m|--module)
                shift
                if [ $# -gt 0 ]; then
                    SELECTED_MODULES+=("$1")
                fi
                ;;
            --install-deps)
                print_banner
                install_dependencies
                exit 0
                ;;
            --check)
                print_banner
                check_dependencies
                exit 0
                ;;
            --reload)
                reload_environment
                exit 0
                ;;
            -u|--update)
                update_dotfiles
                exit 0
                ;;
            -h|--help)
                print_help
                exit 0
                ;;
            *)
                log_err "Unknown argument: $1"
                print_help
                exit 1
                ;;
        esac
        shift
    done

    print_banner
    execute_installation
    if [ "$NON_INTERACTIVE" = false ]; then
        read -rp "Do you want to reload running desktop components now? [Y/n]: " do_reload
        if [[ ! "$do_reload" =~ ^[Nn] ]]; then
            reload_environment
        fi
    fi
}

main "$@"
