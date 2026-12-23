# gpg.nu

# Cache the GPG passphrase in gpg-agent by making a throwaway signature, so that
# fullscreen TUIs never need to show pinentry.
export def gpg-unlock [
    key?: string # Key to unlock (defaults to git's user.signingkey)
] {
    let key = $key | default { ^git config user.signingkey | complete | get stdout | str trim }
    let args = if ($key | is-empty) { [] } else { [--local-user $key] }
    let tty = ^tty | str trim

    try {
        with-env { GPG_TTY: $tty } {
            "" | ^gpg --quiet ...$args --sign o> /dev/null
        }
    } catch {
        error make --unspanned { msg: "GPG unlock failed" }
    }
    print "GPG key unlocked"
}
