#!/bin/bash

# setup basic utilities, bin, etc
bash ./setup.sh

CURRENT_DIR=$(pwd)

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
ln -sf "$CURRENT_DIR"/starship/starship.toml ~/.config/starship.toml

# main zsh configuration file
ln -sf "$CURRENT_DIR"/zsh/.zshrc ~/.zshrc
ln -sf "$CURRENT_DIR"/zsh/.zalias ~/.zalias
ln -sf "$CURRENT_DIR"/zsh/.zlogin ~/.zlogin
ln -sf "$CURRENT_DIR"/zsh/.zprofile ~/.zprofile
ln -sf "$CURRENT_DIR"/zsh/.zshenv ~/.zshenv

# lazyvim config
rm ~/.config/nvim
ln -s "$CURRENT_DIR"/nvim ~/.config/nvim

# kitty config
rm ~/.config/kitty
ln -s "$CURRENT_DIR"/kitty ~/.config/kitty

# dunst config
rm ~/.config/dunst
ln -s "$CURRENT_DIR"/dunst ~/.config/dunst

# waybar config
rm ~/.config/waybar
ln -s "$CURRENT_DIR"/waybar ~/.config/waybar

# wofi configuration
rm ~/.config/wofi
ln -s "$CURRENT_DIR"/wofi ~/.config/wofi

# btop configuration
rm ~/.config/btop
ln -s "$CURRENT_DIR"/btop ~/.config/btop

# hyprland config
rm ~/.config/hypr
ln -s "$CURRENT_DIR"/hypr ~/.config/hypr
