#!/bin/bash

# setup basic utilities, bin, etc
bash ./setup.sh

# main zsh configuration file
ln -sf zsh/.zshrc ../.zshrc

# lazyvim config
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
ln -s ~/.dotfiles/nvim ~/.config/nvim

# kitty config
mv ~/.config/kitty ~/.config/kitty.bak 2>/dev/null
ln -s ~/.dotfiles/kitty ~/.config/kitty
