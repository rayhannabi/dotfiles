#!/bin/bash

# Functions

function mkcd() {
    mkdir -p "$1" && cd "$1"
}

function niceterm() {
    # Check if the terminal supports nice features
    local term_programs=(ghostty kitty iTerm.app vscode Apple_Terminal rex)
    local term_names=(xterm-ghostty xterm-kitty alacritty terminator konsole hyper wezterm xterm-256color xterm-rex)

    if [[ " ${term_programs[*]} " == *" $TERM_PROGRAM "* ]] || [[ " ${term_names[*]} " == *" $TERM "* ]]; then
        return 0
    else
        return 1
    fi
}

function lsip() {
    # Display your public and local IP addresses
    local trace_url="https://www.cloudflare.com/cdn-cgi/trace"
    case "$1" in
    local)
        case "$2" in
        v4 | 4)
            if [[ "$(uname)" == "Darwin" ]]; then
                ifconfig | grep inet | grep -v inet6 | awk '{ print $2 }'
            else
                ip a | grep inet | grep -v inet6 | awk '{ print $2 }' | cut -d/ -f1
            fi
            ;;
        v6 | 6)
            if [[ "$(uname)" == "Darwin" ]]; then
                ifconfig | grep inet6 | awk '{ print $2 }'
            else
                ip a | grep inet6 | awk '{ print $2 }' | cut -d/ -f1
            fi
            ;;
        all)
            lsip local v4
            lsip local v6
            ;;
        *)
            lsip local v4
            ;;
        esac
        ;;
    public)
        curl -s "$trace_url" | sed -n 's/^ip=\([^ ]*\)/\1/p'
        ;;
    *)
        echo "Usage: lsip [local|public] [v4,4|v6,6|all]"
        ;;
    esac
}

function preview() {
    "$XDG_CONFIG_HOME/bash/scripts/preview.sh" "$@"
}

function notify() {
    # Send a desktop notification
    local message="$1"
    local title="$2"

    if [[ -z "$message" ]]; then
        echo "Usage: notify \"Your message here\" [title]"
        return 1
    fi

    if [[ -z "$title" ]]; then
        title="Notification 🔔"
    fi

    if [[ "$(uname)" == "Darwin" ]]; then
        # macOS notification
        # Passed as arguments so quotes in the message can't break the script
        osascript \
            -e 'on run argv' \
            -e 'display notification (item 1 of argv) with title (item 2 of argv) sound name "Submarine"' \
            -e 'end run' \
            "$message" "$title"
    elif [[ "$(uname)" == "Linux" ]]; then
        # Linux notification
        notify-send "$title" "$message"
    fi
}

# Cache the GPG passphrase in gpg-agent by making a throwaway signature, so that
# fullscreen TUIs never need to show pinentry.
# usage: gpg-unlock [key-id]   (defaults to git's user.signingkey)
function gpg-unlock() {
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
