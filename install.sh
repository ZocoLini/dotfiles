#!/bin/bash

# Root of the dotfiles repo (where this script lives), so it works from any cwd
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# setup basic utilities, bin, etc (-r skips the full system upgrade, only installs missing)
bash "$REPO_DIR"/setup.sh "$1" || exit 1

# Symlink $1 to $2. If $2 is a real file/dir (not a symlink), back it up first.
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "Backing up $dst -> $dst.bak"
    rm -rf "$dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sfn "$src" "$dst"
}

# git config
link "$REPO_DIR"/git/.gitconfig ~/.gitconfig

# copy the fonts
mkdir -p ~/.local/share/fonts
cp "$REPO_DIR"/fonts/otfs/*.otf ~/.local/share/fonts/
fc-cache -f

# starship configuration file
link "$REPO_DIR"/starship/starship.toml ~/.config/starship.toml

# main zsh configuration file
link "$REPO_DIR"/zsh/.zshrc ~/.zshrc
link "$REPO_DIR"/zsh/.zalias ~/.zalias
link "$REPO_DIR"/zsh/.zlogin ~/.zlogin
link "$REPO_DIR"/zsh/.zprofile ~/.zprofile
link "$REPO_DIR"/zsh/.zshenv ~/.zshenv

# kitty config
link "$REPO_DIR"/kitty ~/.config/kitty

# dunst config
link "$REPO_DIR"/dunst ~/.config/dunst

# waybar config
link "$REPO_DIR"/waybar ~/.config/waybar

# btop configuration
link "$REPO_DIR"/btop ~/.config/btop

# hyprland config
link "$REPO_DIR"/hypr ~/.config/hypr

# Qt apps: qt6ct sets the palette for the whole window (borders, toolbars)
link "$REPO_DIR"/qt6ct ~/.config/qt6ct

# KDE apps: without kdeglobals KF6 falls back to BreezeLight, both are needed
link "$REPO_DIR"/kde/kdeglobals ~/.config/kdeglobals
# Dolphin view defaults shared by every folder (show hidden files)
link "$REPO_DIR"/kde/dolphin-view.directory ~/.local/share/dolphin/view_properties/global/.directory

# dark theme for GTK apps (read through xdg-desktop-portal-gtk), adw-gtk3 makes
# GTK 3 apps look like libadwaita and both read the palette from gtk.css
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3-dark
link "$REPO_DIR"/gtk/gtk.css ~/.config/gtk-3.0/gtk.css
link "$REPO_DIR"/gtk/gtk.css ~/.config/gtk-4.0/gtk.css
gsettings set org.gnome.desktop.interface accent-color blue
# Papirus has the tray icons nm-applet uses, Adwaita does not
gsettings set org.gnome.desktop.interface icon-theme Papirus-Dark
# file chooser shows hidden files, like Dolphin
gsettings set org.gtk.Settings.FileChooser show-hidden true
gsettings set org.gtk.gtk4.Settings.FileChooser show-hidden true

# claude code settings (only these files, ~/.claude also holds sessions/credentials)
link "$REPO_DIR"/claude/settings.json ~/.claude/settings.json
link "$REPO_DIR"/claude/CLAUDE.md ~/.claude/CLAUDE.md

# cargo config
link "$REPO_DIR"/cargo/config.toml ~/.cargo/config.toml

# swayosd popup style
link "$REPO_DIR"/swayosd/style.css ~/.config/swayosd/style.css

# reload the running session so config changes apply
if [ -n "$HYPRLAND_INSTANCE_SIGNATURE" ]; then
  hyprctl reload
  pkill -x waybar; setsid -f waybar >/dev/null 2>&1
  pkill -x hyprpaper; setsid -f hyprpaper >/dev/null 2>&1
  pkill -f hypr/wallpaper.sh; setsid -f ~/.config/hypr/wallpaper.sh >/dev/null 2>&1
  # wait for the old one to release the color filter before starting again
  pkill -x hyprsunset; pidwait -x hyprsunset; setsid -f hyprsunset >/dev/null 2>&1
  pkill -x hyprlauncher; setsid -f hyprlauncher -d >/dev/null 2>&1
  pkill -x nm-applet; setsid -f nm-applet --indicator >/dev/null 2>&1
  pkill -x blueman-applet; setsid -f blueman-applet >/dev/null 2>&1
  pkill -x hypridle; setsid -f hypridle >/dev/null 2>&1
  pkill -x swayosd-server; setsid -f swayosd-server >/dev/null 2>&1
  dunstctl reload
  systemctl --user restart hyprpolkitagent
  # picks up newly installed portal backends (dark mode setting)
  systemctl --user restart xdg-desktop-portal
  pkill -USR1 -x kitty
fi
