
# The following lines were added by compinstall
zstyle :compinstall filename '/home/borja/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -v
# End of lines configured by zsh-newuser-install

# Customize shell via starship (branch, curr path...)
eval "$(starship init zsh)"

# Adding compiled from source neovim to the path
export PATH="$HOME/neovim/bin:$PATH"

# Rust
. "$HOME/.cargo/env"
