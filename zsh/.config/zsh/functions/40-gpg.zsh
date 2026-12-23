#!/bin/zsh

# Cache the GPG passphrase in gpg-agent by making a throwaway signature, so that
# fullscreen TUIs never need to show pinentry.
# usage: gpg-unlock [key-id]   (defaults to git's user.signingkey)
gpg-unlock() {
  local key="${1:-$(git config user.signingkey)}"
  local tty="$(tty)" # read before stdin is redirected
  local args=()
  [[ -n "$key" ]] && args=(--local-user "$key")

  if GPG_TTY="$tty" gpg --quiet "${args[@]}" --sign </dev/null >/dev/null; then
    echo "GPG key unlocked"
  else
    echo "GPG unlock failed" >&2
    return 1
  fi
}
