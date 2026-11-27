# I mean, basic stuff to have in the PATH
export PATH=$HOME/.local/bin:$PATH

# Rust
if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi
