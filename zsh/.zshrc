# The following lines were added by compinstall
zstyle :compinstall filename '/home/borja/.zshrc'

autoload -Uz compinit
compinit
# case insensitive completion with a menu you can move through
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=50000
SAVEHIST=50000
# share history between open terminals and keep one copy of each command
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS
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

# z <part of a path> jumps to a folder you visited before
eval "$(zoxide init zsh)"

# fuzzy history (Ctrl+R) and file search (Ctrl+T)
source <(fzf --zsh)
# grey suggestions from history, accept with Right
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
# red for unknown commands, must be sourced last
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
