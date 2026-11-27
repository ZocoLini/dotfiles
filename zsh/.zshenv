# I mean, basic stuff to have in the PATH
export PATH=$HOME/.local/bin:$PATH

# Adding compiled from source neovim to the path
export PATH="$HOME/neovim/bin:$PATH"

# Rust
if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi
