#!/bin/bash
set -e

# Root of the dotfiles repo (where this script lives), so it works from any cwd
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# Only the stock "linux" kernel is supported (uname -r ends in -archN-N),
# e.g. nvidia-open ships no module for linux-lts / linux-zen
case "$(uname -r)" in
  *-arch*) ;;
  *) echo "ERROR: non-standard kernel $(uname -r) not supported"; exit 1 ;;
esac

# -r: skip the full upgrade, only install what is missing
[ "$1" = "-r" ] || sudo pacman -Syu --noconfirm

# Vulkan driver for each GPU vendor present (needed by zed, otherwise
# --noconfirm picks nvidia-utils by default)
sudo pacman -S --needed --noconfirm pciutils
GPUS="$(lspci | grep -E 'VGA|3D|Display')"
echo "$GPUS" | grep -qi amd && sudo pacman -S --needed --noconfirm vulkan-radeon
echo "$GPUS" | grep -qi intel && sudo pacman -S --needed --noconfirm vulkan-intel
echo "$GPUS" | grep -qi nvidia && sudo pacman -S --needed --noconfirm nvidia-open nvidia-utils

sudo pacman -S --needed --noconfirm \
  hyprland hyprpaper hyprsunset hyprlock hypridle swayosd xdg-desktop-portal-hyprland waybar \
  kitty zsh dolphin ark hyprlauncher zed \
  btop starship fzf eza bat zoxide ripgrep fd zsh-autosuggestions zsh-syntax-highlighting dunst sound-theme-freedesktop ttf-jetbrains-mono \
  grim slurp wl-clipboard \
  wireplumber playerctl brightnessctl \
  networkmanager nm-connection-editor network-manager-applet papirus-icon-theme wireless-regdb iw \
  udisks2 hyprpolkitagent \
  bluez bluez-utils blueman pavucontrol filelight partitionmanager ntfsprogs pika-backup podman-desktop kwallet-pam kwalletmanager \
  base-devel cmake clang git github-cli just \
  python python-pip pre-commit \
  curl wget less openssh perf time strace ltrace valgrind hyperfine cups rsync \
  firefox discord noto-fonts-emoji vlc vlc-plugins-all \
  greetd greetd-regreet \
  pipewire-pulse alsa-utils \
  xdg-desktop-portal-gtk adw-gtk-theme qt6ct \
  docker docker-buildx docker-compose \
  openrgb coolercontrol

# Firefox policy: force-install Dark Reader so every website is dark
sudo install -Dm644 "$REPO_DIR"/firefox/policies.json /etc/firefox/policies/policies.json

# Login screen: greetd + ReGreet inside a minimal Hyprland on the main monitor
sudo install -Dm644 -t /etc/greetd "$REPO_DIR"/greetd/{config.toml,hyprland.lua,regreet.toml,regreet.css}
sudo install -Dm644 "$REPO_DIR"/gtk/gtk.css /etc/greetd/gtk.css
sudo install -Dm644 "$REPO_DIR"/hypr/wallpapers/frieren.png /etc/greetd/background.png
sudo install -Dm644 "$REPO_DIR"/greetd/pam /etc/pam.d/greetd

# Keep the ASM4242 USB4 controller out of D3cold (it hangs the GPU when waking up) 
# Bug seen on my machine (Arch), motherboard: Gigabyte X870E AORUS ELITE X3D ICE, GPU: RX 9060 XT
sudo install -Dm644 -t /etc/udev/rules.d "$REPO_DIR"/udev/80-asm4242-no-d3cold.rules

# Generate the en_US.UTF-8 locale used by LANG (waybar clock needs it)
sudo sed -i 's/^#\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen
sudo locale-gen

# Time zone and clock sync (systemd-timesyncd)
sudo timedatectl set-timezone America/Los_Angeles
sudo timedatectl set-ntp true

# Wi-Fi regulatory domain: without it the card stays in the world domain and
# cannot join 5 GHz networks on channels like 157 (stuck on 2.4 GHz, shared with Bluetooth)
sudo sed -i 's/^#WIRELESS_REGDOM="US"/WIRELESS_REGDOM="US"/' /etc/conf.d/wireless-regdom

sudo systemctl enable greetd.service
sudo systemctl enable --now NetworkManager.service
sudo systemctl enable --now bluetooth.service
sudo systemctl enable --now cups.service
sudo systemctl enable --now coolercontrold.service

# Docker
# daemon.json caps the build cache at 10GB (unused for 30 days or over the cap
# is pruned) and container logs at 3 x 10MB. Restart only when it changed,
# since restarting stops the running containers
if ! cmp -s "$REPO_DIR"/docker/daemon.json /etc/docker/daemon.json; then
  sudo install -Dm644 "$REPO_DIR"/docker/daemon.json /etc/docker/daemon.json
  sudo systemctl try-restart docker.service
fi
sudo systemctl enable docker.service
sudo systemctl start docker.service
sudo usermod -aG docker $USER

# Install Rust
(
  if ! command -v rustc >/dev/null 2>&1; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  fi
)

# Install yay (AUR helper, not in the official repos)
(
  if ! command -v yay >/dev/null 2>&1; then
    TMP_DIR="$(mktemp -d)"
    git clone --depth 1 https://aur.archlinux.org/yay-bin.git "$TMP_DIR"
    cd "$TMP_DIR" && makepkg -si --noconfirm
    rm -rf "$TMP_DIR"
  fi
)

# AUR packages
yay -S --needed --noconfirm mailspring-bin

# Install Claude Code (native installer, lands in ~/.local/bin)
(
  if ! command -v claude >/dev/null 2>&1; then
    curl -fsSL https://claude.ai/install.sh | bash
  fi
)
