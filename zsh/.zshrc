# The following lines were added by compinstall
zstyle :compinstall filename '/home/borja/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
# End of lines configured by zsh-newuser-install

# Bash-like line editing: emacs keymap plus the keys zsh leaves unbound
bindkey -e
bindkey '^[[H' beginning-of-line     # Home
bindkey '^[[F' end-of-line           # End
bindkey '^[[3~' delete-char          # Delete
bindkey '^[[1;5C' forward-word       # Ctrl+Right
bindkey '^[[1;5D' backward-word      # Ctrl+Left

# Customize shell via starship (branch, curr path...)
eval "$(starship init zsh)"

# aliases
source ~/.zalias
