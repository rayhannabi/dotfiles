#!/bin/zsh

# Send a desktop notification (macOS and Linux)
# usage: notify "Your message here" [title]
notify() {
  local message="$1"
  local title="${2:-Notification 🔔}"

  if [[ -z "$message" ]]; then
    echo "Usage: notify \"Your message here\" [title]"
    return 1
  fi

  if os_is_darwin; then
    # Passed as arguments so quotes in the message can't break the script
    osascript \
      -e 'on run argv' \
      -e 'display notification (item 1 of argv) with title (item 2 of argv) sound name "Submarine"' \
      -e 'end run' \
      "$message" "$title"
  elif os_is_linux; then
    notify-send "$title" "$message"
  fi
}
