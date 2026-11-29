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

### 3. Colors: dark grey with blue accents, dark by default

The theme is JetBrains New Dark, from the `intellij-newui-theme` Zed
extension that Zed itself uses: neutral dark greys with a soft blue accent.
Roles follow the
[Catppuccin style guide](https://github.com/catppuccin/catppuccin/blob/main/docs/style-guide.md)
and contrast follows the
[Material dark theme](https://m2.material.io/design/color/dark-theme) guidance
(text on base is 12.6:1, every body text color is at least 4.5:1, WCAG AA).

| Role       | Color     | Use                                                     |
|------------|-----------|---------------------------------------------------------|
| crust      | `#1E1F22` | darkest panes, text on accent backgrounds               |
| mantle     | `#2B2D30` | secondary panes, tab bars                               |
| base       | `#1E1F22` | main background (terminal, bar modules, notifications)  |
| surface0   | `#393B40` | raised surfaces, hover, alternate rows                  |
| surface1   | `#43454A` | meters, ANSI black                                      |
| surface2   | `#214283` | selection background                                    |
| overlay0   | `#4E5157` | borders, dividers, frames, inactive window border       |
| overlay1   | `#6F737A` | subtle/inactive text only (3.5:1, not for body text)    |
| subtext0   | `#9DA0A8` | labels, low priority text                               |
| subtext1   | `#BCBEC4` | secondary text                                          |
| text       | `#DFE1E5` | body text                                               |
| blue       | `#3574F0` | primary accent, active frames, graph start              |
| sapphire   | `#6B9BFA` | active element background (with crust text)             |
| sky        | `#548AF7` | links, highlighted text                                 |
| ice        | `#70AEFF` | focus, active border, cursor, urgent                    |

Semantic colors, only for terminal ANSI colors, syntax and states that need them:
red `#DB5C5C`, green `#73BD79`, yellow `#F2C55C`, lavender `#A771BF`.
Kitty uses the theme's own terminal ANSI colors.

How to use it:

- Backgrounds go from crust (darkest) to mantle; anything raised gets a
  lighter surface.
- Active / focused things use ice or sapphire, inactive things use overlay0.
- Text on an accent background (sapphire, ice) is crust.
- Greys for surfaces, blue only for accents. Urgent alerts use ice and a
  raised surface instead of red.
- App icons keep their own colors (waybar workspaces use each app's brand
  color), so the UI is not monochrome. The icon theme is Papirus-Dark for
  GTK, Qt/KDE, dunst and hyprlauncher (it also covers the nm-applet tray
  icons, which Adwaita lacks).
- Apps are dark by default: GTK through `gsettings` (`prefer-dark`,
  `adw-gtk3-dark`, read via `xdg-desktop-portal-gtk`, see the
  [Arch Wiki](https://wiki.archlinux.org/title/Dark_mode_switching)) with the
  palette in `gtk/gtk.css` for GTK 3 and 4, Qt apps through `qt6ct`
  (`qt6ct/colors/nightblue.conf`) and KDE apps (Dolphin) through
  `kde/kdeglobals`. Dolphin needs both: qt6ct for the window chrome and
  kdeglobals for the views. Zed uses the JetBrains New Dark theme from its
  extension, set from Zed itself.
