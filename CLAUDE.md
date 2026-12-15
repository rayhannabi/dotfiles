# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles managed with GNU `stow`. Each top-level directory is a stow package mirroring the target layout under `$HOME` (e.g. `nvim/.config/nvim/...` → `~/.config/nvim/...`). There is no build, lint, or test suite — this is configuration, not code.

## Common commands

```sh
# Deploy a package's symlinks into $HOME (run from repo root)
stow nvim
stow zsh fish starship   # multiple packages at once

# Remove a package's symlinks
stow -D nvim

# Zsh plugins are git submodules, not stow packages
git submodule init
git submodule update --recursive
```

Zsh requires `$ZDOTDIR` to be set (in `~/.zshenv`) to `$XDG_CONFIG_HOME/zsh` *before* `stow zsh` is run — see `zsh/.config/zsh/README.md` for the exact setup steps.

## Architecture

- **Stow packages**: each top-level dir (`nvim/`, `zsh/`, `fish/`, `starship/`, `ghostty/`, `kitty/`, `lazygit/`, `bash/`, `nushell/`) is independent and stow-able on its own; adding a new tool means adding a new top-level dir with the same `.config/<tool>` nesting.
- **Zsh**: `.zshrc` sources `configs/*.zsh` and `functions/*.zsh` in lexical order, which is why those files are numerically prefixed (`00-`, `01-`, ...) — insertion order matters. Plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`, `zsh-completions`) live under `plugins/` as git submodules, manually sourced in `.zshrc`, not managed by a plugin manager.
- **Fish**: mirrors the same idea via fish's native `conf.d/*.fish` (auto-sourced, numerically prefixed for order) and `functions/*.fish` (lazy-loaded by filename).
- **Neovim**: LazyVim-based. `init.lua` → `lua/config/lazy.lua` bootstraps `lazy.nvim` and loads `{ import = "lazyvim.plugins" }` plus the local `{ import = "plugins" }` spec. Each file under `lua/plugins/` returns a lazy.nvim plugin spec table and either adds a new plugin or overrides/extends a LazyVim default (e.g. `colorscheme.lua` sets Yara Dark from `colors/`, `lspconfig.lua`/`conform.lua` extend LazyVim's LSP/formatting defaults). `lua/config/{options,keymaps,autocmds}.lua` hold non-plugin Neovim settings. `lazy-lock.json` pins plugin versions — update it via Neovim's `:Lazy` UI, not by hand.
- **Theming**: Yara (dark variant) is the theme across shells, editor and tools; when adding a new tool's config, match it rather than introducing a new one. Yara's theme files are generated in a separate repo (`~/Projects/design/yara`) and copied in here: `nvim/.config/nvim/colors/`, `nushell/.config/nushell/themes/`, `fzf/.config/fzf/`, and the theme in `lazygit/.config/lazygit/config.yml`. To change colors, regenerate them there and copy the output over; don't edit them by hand. Bat uses the `yara-dark` theme installed in bat's own config folder (not in this repo) through `BAT_THEME`. Ghostty and Kitty still use Tokyonight (Night).
