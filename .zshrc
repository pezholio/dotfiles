#!/bin/bash
# shellcheck source=/dev/null

# Oh my zsh
. "$HOME/.dotfiles/ohmyzsh.sh"
. "$HOME/.dotfiles/utils.sh"
# Ruby and rbenv stuff
. "$HOME/.dotfiles/ruby/aliases.sh"
# Python Stuff
. "$HOME/.dotfiles/python/poetry.sh"
# Docker things
. "$HOME/.dotfiles/docker/aliases.sh"
# Add QT to path
. "$HOME/.dotfiles/qt/qt.sh"
# Add secrets
. "$HOME/.dotfiles/secrets.sh"
# Some useful aliases
. "$HOME/.dotfiles/aliases.sh"
# Add brew function to update Brewfile and create PR
. "$HOME/.dotfiles/brew/alias.sh"
# Activate mise for polyglot runtime management
. "$HOME/.dotfiles/mise/activate.sh"
# Add mise function to create a PR for settings changes
. "$HOME/.dotfiles/mise/alias.sh"
# Add Rubymine to path
. "$HOME/.dotfiles/rubymine/path.sh"

function sync_dotfiles_main() {
  (
    cd "$HOME/.dotfiles" || exit 1

    local changes
    changes=$(git status --porcelain) || exit 1
    if [[ -n "$changes" ]]; then
      printf 'Skipping dotfiles update: the worktree has uncommitted changes.\n' >&2
      exit 0
    fi

    git fetch --quiet origin main || exit 1
    if git show-ref --verify --quiet refs/heads/main; then
      git switch main || exit 1
    else
      git switch --track -c main origin/main || exit 1
    fi
    git pull --ff-only --quiet origin main
  ) || printf 'Could not switch to or update dotfiles main.\n' >&2
}

sync_dotfiles_main
