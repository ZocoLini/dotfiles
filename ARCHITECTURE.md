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
    (rustup, yay, Claude Code), always guarded with `command -v` so they stay
    idempotent.
  - AUR packages (e.g. `flutter-bin`), installed with `yay -S --needed`.

### 3. Colors: everything blue, dark by default

The theme is night blue, taken from the wallpapers in `hypr/wallpapers/`
(frieren, gojo, slime, ranma, your-name). Roles follow the
[Catppuccin style guide](https://github.com/catppuccin/catppuccin/blob/main/docs/style-guide.md)
and contrast follows the
[Material dark theme](https://m2.material.io/design/color/dark-theme) guidance
(text on base is 15.8:1, every body text color is at least 4.5:1, WCAG AA).

| Role       | Color     | Use                                                     |
|------------|-----------|---------------------------------------------------------|
| crust      | `#06090f` | darkest panes, text on accent backgrounds               |
| mantle     | `#0a0e16` | secondary panes, tab bars                               |
| base       | `#0d1626` | main background (terminal, bar modules, notifications)  |
| surface0   | `#132239` | raised surfaces, hover, alternate rows                  |
| surface1   | `#1b2f4c` | meters, ANSI black                                      |
| surface2   | `#25405f` | selection background, inactive window border            |
| overlay0   | `#3b5779` | borders, dividers, frames (never text)                  |
| overlay1   | `#5a789c` | subtle/inactive text only (4.0:1, not for body text)    |
| subtext0   | `#a3bad5` | labels, low priority text                               |
| subtext1   | `#c0d4ea` | secondary text                                          |
| text       | `#d9f4fb` | body text                                               |
| blue       | `#4679b0` | primary accent, active frames, graph start              |
| sapphire   | `#6d9fd2` | active element background (with crust text)             |
| sky        | `#8dbde7` | links, highlighted text                                 |
| ice        | `#a6d6f5` | focus, active border, cursor, urgent                    |

Semantic colors, only for terminal ANSI colors and states that need them:
red `#e8839b`, green `#8fd8b5`, yellow `#ebd391`, lavender `#a299d8`,
cyan `#5ddde9`.

How to use it:

- Backgrounds go from crust (darkest) to base; anything raised gets a lighter
  surface, never a lighter grey.
- Active / focused things use ice or sapphire, inactive things use surface2 or
  overlay0.
- Text on an accent background (sapphire, ice) is crust.
- No greens, reds or neutral greys as main colors. Urgent alerts use ice and a
  raised surface instead of red.
- Apps are dark by default: GTK through `gsettings` (`prefer-dark`,
  `Adwaita-dark`, blue accent, read via `xdg-desktop-portal-gtk`, see the
  [Arch Wiki](https://wiki.archlinux.org/title/Dark_mode_switching)), Qt
  apps through `qt6ct` (`qt6ct/colors/nightblue.conf`) and KDE apps (Dolphin)
  through `kde/kdeglobals`. Dolphin needs both: qt6ct for the window chrome and
  kdeglobals for the views.
