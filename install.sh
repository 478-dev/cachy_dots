#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

pacman_packages=(
    base-devel
    git
    stow
    niri
    xwayland-satellite
    xdg-desktop-portal
    xdg-desktop-portal-gnome
    xdg-desktop-portal-gtk
    kitty
    yazi
    mc
    dolphin
    ffmpeg
    imagemagick
    qt6-multimedia
    qt6-websockets
    wl-clipboard
    cliphist
    wtype
    grim
    slurp
    libnotify
    brightnessctl
    playerctl
    pipewire
    pipewire-pulse
    wireplumber
    networkmanager
    bluez
    bluez-utils
    upower
    power-profiles-daemon
    lsd
    zoxide
    duf
    dua-cli
    bat
    btop
    fastfetch
    starship
    bash-completion
    fzf
    cava
    chafa
    poppler
    mediainfo
    noto-fonts
    noto-fonts-emoji
    ttf-jetbrains-mono-nerd
)

aur_packages=(
    noctalia-shell
    carapace-bin
)

sudo pacman -Syu --needed "${pacman_packages[@]}"

if ! command -v paru >/dev/null 2>&1; then
    if ! sudo pacman -S --needed paru; then
        tmp_dir="$(mktemp -d)"
        git clone https://aur.archlinux.org/paru.git "$tmp_dir/paru"
        (cd "$tmp_dir/paru" && makepkg -si)
    fi
fi

paru -S --needed "${aur_packages[@]}"

sudo systemctl enable --now NetworkManager || true
sudo systemctl enable --now bluetooth || true
sudo systemctl enable --now power-profiles-daemon || true

mkdir -p \
    "$HOME/desktop" \
    "$HOME/downloads" \
    "$HOME/templates" \
    "$HOME/public" \
    "$HOME/documents" \
    "$HOME/music" \
    "$HOME/pictures/screenshots" \
    "$HOME/pictures/wallpapers" \
    "$HOME/videos/wallpapers"

cd "$repo_dir"
stow -t "$HOME" bash
stow -t "$HOME" bin
stow -t "$HOME" cava
stow -t "$HOME" kitty
stow -t "$HOME" niri
stow -t "$HOME" readline
stow -t "$HOME" starship
stow -t "$HOME" wallpapers
stow -t "$HOME" videos
stow -t "$HOME" xdg-user-dirs
stow -t "$HOME" yazi

chmod +x "$HOME/.local/bin/"*

echo
echo "Installed. Log out and choose the Niri session."
echo "Enable Noctalia plugins from NOCTALIA_PLUGINS.md."
echo "Put videos in ~/videos/wallpapers or run: video-wallpaper-set /path/to/video.mp4"
echo "Run noctalia-widgets-guide for widget placement."
