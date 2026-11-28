# General preferences

- Talk to me in Spanish, but everything written to repositories (code,
  comments, docs, config, commit messages) is in English.
- Keep things simple: the minimal diff that solves the problem, no refactors or
  extra checks that were not asked for.
- Never add `Co-Authored-By`, "Generated with Claude Code" or any other
  attribution in commits, PRs, comments or files.
- Never commit or push without my explicit permission, every time. Approval
  for one commit does not cover the next one.
- Nothing leaves the local repo without my explicit permission, every time:
  no push, pull requests, reviews, comments, issues, releases, labels, merges
  or any other write to GitHub (`gh`, `gh api`, web) or another remote
  service. Reading (`gh pr view`, `gh issue list`, ...) is fine.
- Do not run `sudo` commands or install system packages without asking; give
  me the command and I will run it.

# Environment

- Arch Linux with Hyprland (Lua config), kitty, zsh and Zed as editor.
- My dotfiles live in `~/.dotfiles`; `./install.sh -r` links configs, installs
  whatever is missing and reloads the session.
- For system settings I prefer GUI apps over TUIs.
