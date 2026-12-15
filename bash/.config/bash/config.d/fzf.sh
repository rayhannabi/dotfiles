#!/bin/bash

if niceterm; then
    prompt='󰍉 '
    pointer=' '
    marker='✓ '
else
    prompt='? '
    pointer='> '
    marker='+ '
fi

preview="$XDG_CONFIG_HOME/bash/scripts/preview.sh"

# Yara theme: one name:value entry per line, joined into a --color value.
fzf_theme="${XDG_CONFIG_HOME:-$HOME/.config}/fzf/yara-dark"
fzf_colors=""
if [ -r "$fzf_theme" ]; then
    fzf_colors="$(paste -sd, "$fzf_theme")"
fi

export FZF_DEFAULT_OPTS="--style full
--layout reverse
--prompt '$prompt'
--pointer '$pointer'
--marker '$marker'
--gutter ' '
--color '$fzf_colors'
--preview '$preview {}'
--bind 'ctrl-e:become(nvim {+})'
--bind 'ctrl-o:become(bat {+})'
--bind 'ctrl-y:execute(echo {} | pbcopy && echo Copied path to clipboard: {})+become(exit 0)'
--bind 'ctrl-u:execute(cat {} | pbcopy && echo Copied contents to clipboard: {})+become(exit 0)'
--bind 'ctrl-/:change-preview-window(hidden|)'
--bind 'esc:become(exit 0)'"

export FZF_ALT_C_OPTS="
--preview 'eza -T {}'
--bind 'ctrl-/:change-preview-window(hidden|)'"

eval "$(fzf --bash)"
