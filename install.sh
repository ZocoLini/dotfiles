#!/bin/bash

# setup basic utilities, bin, etc
bash ./setup.sh

CURRENT_DIR=$(pwd)

# copy the fonts
cp "$CURRENT_DIR"/fonts/otfs/*.otf ~/.local/share/fonts/
fc-cache -fv

# starship configuration file
ln -sf "$CURRENT_DIR"/starship/starship.toml ~/.config/starship.toml

# main zsh configuration file
ln -sf "$CURRENT_DIR"/zsh/.zshrc ~/.zshrc
ln -sf "$CURRENT_DIR"/zsh/.zlogin ~/.zlogin
ln -sf "$CURRENT_DIR"/zsh/.zprofile ~/.zprofile
ln -sf "$CURRENT_DIR"/zsh/.zshenv ~/.zshenv

# lazyvim config
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
ln -s "$CURRENT_DIR"/nvim ~/.config/nvim

# kitty config
mv ~/.config/kitty ~/.config/kitty.bak 2>/dev/null
ln -s "$CURRENT_DIR"/kitty ~/.config/kitty

# dunst config
mv ~/.config/dunst ~/.config/dunst.bak 2>/dev/null
ln -s "$CURRENT_DIR"/dunst ~/.config/dunst

# waybar config
mv ~/.config/waybar ~/.config/waybar.bak 2>/dev/null
ln -s "$CURRENT_DIR"/waybar ~/.config/waybar

# wofi configuration
mv ~/.config/wofi ~/.config/wofi.bak 2>/dev/null
ln -s "$CURRENT_DIR"/wofi ~/.config/wofi

# btop configuration
mv ~/.config/btop ~/.config/btop.bak 2>/dev/null
ln -s "$CURRENT_DIR"/btop ~/.config/btop

# hyprland config
mv ~/.config/hypr ~/.config/hypr.bak 2>/dev/null
ln -s "$CURRENT_DIR"/hypr ~/.config/hypr
