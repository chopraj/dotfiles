# dotfiles

This repo is `~/.config`. `.gitignore` ignores everything at the root except the folders below.

## New Mac

```sh
git clone https://github.com/chopraj/dotfiles.git ~/.config
~/.config/install.sh
```

`install.sh` links `~/.zshrc`, `~/.zprofile` and `~/.codex/config.toml` to their copies here. It moves a file that is already there to `<file>.backup-<time>`, and you can run it again at any time.

Then:

- Install oh-my-zsh. Use Homebrew for the shell tools `zoxide`, `atuin`, `bun` and `gt`.
- The `d` alias runs `erence diff`. With Rust and Cargo installed, run `cargo install --locked --git https://github.com/chopraj/erence.git --root ~/.local`.
- **Rex**: import the themes once. See the top of `rex/init.lua`.
- **Helium**: quit Helium, then run `helium/helium-prefs apply Raj`.
- **Rectangle**: quit Rectangle, run `defaults import com.knollsoft.Rectangle ~/.config/rectangle/com.knollsoft.Rectangle.plist`, then open Rectangle again.

## Folders

- `atuin`, `borders`, `ghostty`, `neru`, `nvim`, `paneru`, `sketchybar`, `tmux`
- `zsh`: `zshrc` and `zprofile`, linked from `~/.zshrc` and `~/.zprofile`.
- `zed`: settings, keymap and themes.
- `codex`: `config.toml` only, linked from `~/.codex/config.toml`. Codex writes machine state into this file too, such as plugin paths and trusted hooks.
- `rex`: `init.lua` holds the `ctrl+b` keybinds, the `ctrl+b t` dark theme toggle and the shortcuts from Rex Settings. `themes/` holds Kanagawa Wave, Kanagawa Lotus and GitHub Dark High Contrast.
- `rectangle`: an export of Rectangle's preferences (shortcuts, gap size, menu bar icon). Rectangle has no config file. After you change a setting, run `defaults export com.knollsoft.Rectangle - | plutil -convert xml1 -o ~/.config/rectangle/com.knollsoft.Rectangle.plist -` to update the copy here.
- `helium`: keybinds, toolbar, theme and font settings. Helium has no config file, so `helium/helium-prefs export` copies them out of a profile's `Preferences` JSON and `helium/helium-prefs apply [profile]` merges them into another profile (quit Helium first). `helium/profiles/<profile name>.json` holds per-profile changes, such as light mode for `chopraj`.
