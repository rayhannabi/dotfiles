#!/usr/bin/env fish

# notify.fish

function notify -d "Send a desktop notification"
    set -l message $argv[1]
    set -l title $argv[2]

    if test -z "$message"
        echo "Usage: notify \"Your message here\" [title]"
        return 1
    end

    if test -z "$title"
        set title "Notification 🔔"
    end

    if test (uname) = Darwin
        # macOS notification
        # Passed as arguments so quotes in the message can't break the script
        osascript \
            -e 'on run argv' \
            -e 'display notification (item 1 of argv) with title (item 2 of argv) sound name "Submarine"' \
            -e 'end run' \
            "$message" "$title"
    else if test (uname) = Linux
        # Linux notification
        notify-send "$title" "$message"
    end
end
