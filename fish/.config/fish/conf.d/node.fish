#!/usr/bin/env fish

# bun

set -gx BUN_BIN_DIR "$HOME/.cache/.bun/bin"

# check if bun bin dir is in path
# if not, add it to path
if not contains $BUN_BIN_DIR $PATH
    set -gx PATH $BUN_BIN_DIR $PATH
end
