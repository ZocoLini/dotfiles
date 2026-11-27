#!/bin/bash

# setup basic utilities, bin, etc
bash ./setup.sh

CURRENT_DIR=$(pwd)

# Symlink $1 to $2. If $2 is a real file/dir (not a symlink), back it up first.
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "Backing up $dst -> $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sfn "$src" "$dst"
}

# Git config
git config --global user.email "borjacastellano1@gmail.com"
git config --global user.name "Borja Castellano"

# copy the fonts
if [ ! -d ~/.local/share/fonts/ ]; then
  mkdir ~/.local/share/fonts/
fi

cp "$CURRENT_DIR"/fonts/otfs/*.otf ~/.local/share/fonts/
fc-cache -fv

# starship configuration file
link "$CURRENT_DIR"/starship/starship.toml ~/.config/starship.toml

# main zsh configuration file
link "$CURRENT_DIR"/zsh/.zshrc ~/.zshrc
link "$CURRENT_DIR"/zsh/.zalias ~/.zalias
link "$CURRENT_DIR"/zsh/.zlogin ~/.zlogin
link "$CURRENT_DIR"/zsh/.zprofile ~/.zprofile
link "$CURRENT_DIR"/zsh/.zshenv ~/.zshenv

# lazyvim config
link "$CURRENT_DIR"/nvim ~/.config/nvim

# kitty config
link "$CURRENT_DIR"/kitty ~/.config/kitty

# dunst config
link "$CURRENT_DIR"/dunst ~/.config/dunst

# waybar config
link "$CURRENT_DIR"/waybar ~/.config/waybar

# wofi configuration
link "$CURRENT_DIR"/wofi ~/.config/wofi

# btop configuration
link "$CURRENT_DIR"/btop ~/.config/btop

# hyprland config
link "$CURRENT_DIR"/hypr ~/.config/hypr
