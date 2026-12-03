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
- Delete anything you create in `/tmp` once it is no longer needed.

# Handling reviews on my pull requests

- Go one pull request at a time. Merge the base branch first if it is behind
  or conflicting.
- Ask me about each unresolved thread one at a time, with options: explain
  the case in plain words and mark your recommendation. Threads raising the
  same issue go in one question.
- Check whether we already answered a thread before, and say so.
- Each fix is its own commit with a regression test that fails without it.
  Show me the change before committing.
- Once I approve: commit, push, reply in short English sentences citing the
  commit or the pull request that fixes it, and resolve the thread. No
  `@mentions`.

# Environment

- Arch Linux with Hyprland (Lua config), kitty, zsh and Zed as editor.
- My dotfiles live in `~/.dotfiles`; `./install.sh -r` links configs, installs
  whatever is missing and reloads the session.
- For system settings I prefer GUI apps over TUIs.
