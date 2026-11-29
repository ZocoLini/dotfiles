typeset -U path PATH

# I mean, basic stuff to have in the PATH
export PATH=$HOME/.local/bin:$PATH

# Flutter (fvm global)
export PATH=$HOME/fvm/default/bin:$PATH

# Rust
if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi
