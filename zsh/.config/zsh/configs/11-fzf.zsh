#!/bin/zsh
#
# FZF
#

# Yara theme: one name:value entry per line, joined into a --color value.
FZF_THEME="${XDG_CONFIG_HOME:-$HOME/.config}/fzf/yara-dark"
FZF_COLORS=""
if [[ -r $FZF_THEME ]]; then
  FZF_COLORS="${(j:,:)${(f)"$(<$FZF_THEME)"}}"
fi

if term_is_nice; then
  export FZF_DEFAULT_OPTS="
  --style=full \
  --layout=reverse \
  --prompt='󰍉 '\
  --pointer=' ' \
  --marker='✓ ' \
	--color=$FZF_COLORS"
else
  export FZF_DEFAULT_OPTS="
  --style=full \
  --layout=reverse \
  --prompt='? '\
  --pointer='> ' \
  --marker='+ ' \
	--color=$FZF_COLORS"
fi

source <(fzf --zsh)

alias fzp="fzf --preview='$ZDOTDIR/scripts/preview.sh {}'"
