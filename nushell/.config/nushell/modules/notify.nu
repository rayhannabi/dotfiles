# notify.nu

# Send a desktop notification (macOS and Linux)
export def main [
    message: string # Notification body
    title: string = "Notification 🔔" # Notification title
] {
    match $nu.os-info.name {
        macos => {
            # Passed as arguments so quotes in the message can't break the script
            (^osascript
                -e "on run argv"
                -e 'display notification (item 1 of argv) with title (item 2 of argv) sound name "Submarine"'
                -e "end run"
                $message $title)
        }
        linux => { ^notify-send $title $message }
        _ => { error make --unspanned { msg: $"notify: unsupported OS ($nu.os-info.name)" } }
    }
}
