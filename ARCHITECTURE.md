# Architecture and rules

Dotfiles for Arch Linux + Hyprland. Each folder holds one program's config and
`install.sh` links it into place (`~/.config/...`, `~/.claude/...`, etc.).

```
install.sh        links configs and reloads the session
setup.sh          checks pacman exists and calls setup_pacman.sh
setup_pacman.sh   packages, services and system tools
<program>/        config for each program (hypr, waybar, kitty, zsh, ...)
```

## Rules

### 1. `install.sh -r` reloads everything and is idempotent

- `./install.sh -r` must be safe to run any number of times and leave the
  session working with the current repo config.
- It installs whatever is missing (without `pacman -Syu`) so everything works.
- It reloads everything that is running: Hyprland, waybar, hyprpaper,
  hyprlauncher, dunst, kitty... When adding a program with a config, add its
  reload to the final block of `install.sh`.
- A reload is only skipped if it is too expensive computationally; if so, leave
  a comment explaining why.
- Prefer redoing things (e.g. `ln -sfn`, `pkill` + relaunch,
  `pacman --needed`) over adding "already exists" checks.

### 2. Every binary goes in the pacman list

- Any program that is used (binds, scripts, autostart...) is added to the
  package list of the main `pacman -S` call in `setup_pacman.sh`.
- Exceptions, only when there is no other way:
  - Hardware-dependent drivers (GPU), installed based on what is detected.
  - Tools not in the official repos or installed with their official installer
    (rustup, Claude Code), always guarded with `command -v` so they stay
    idempotent.

### 3. Colors: everything blue

The theme is night blue, taken from the wallpapers in `hypr/wallpapers/`
(frieren, gojo, slime, ranma, your-name). Every new config uses this palette:

| Role                   | Color     |
|------------------------|-----------|
| Background             | `#0a0e16` |
| Surface / panels       | `#122037` |
| Inactive border        | `#0a2d56` |
| Primary blue           | `#21568e` |
| Accent                 | `#4679b0` |
| Light accent / active  | `#6d9fd2` |
| Highlight              | `#a6d6f5` |
| Text                   | `#d9f4fb` |

No greens, reds or neutral greys as main colors. For errors or urgent alerts,
use the brightest blue (`#a6d6f5`) or bold text rather than red.
