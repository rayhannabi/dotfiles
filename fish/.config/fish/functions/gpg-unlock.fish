#!/usr/bin/env fish

# Makes a throwaway signature so that fullscreen TUIs never need to show pinentry.
# usage: gpg-unlock [key-id]   (defaults to git's user.signingkey)
function gpg-unlock -d "Cache the GPG passphrase in gpg-agent"
    set -l key $argv[1]
    test -n "$key"; or set key (git config user.signingkey)
    set -l args
    test -n "$key"; and set args --local-user $key
    set -l tty (tty) # read before stdin is redirected

    if GPG_TTY=$tty gpg --quiet $args --sign </dev/null >/dev/null
        echo "GPG key unlocked"
    else
        echo "GPG unlock failed" >&2
        return 1
    end
end
