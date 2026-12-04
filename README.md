# dotfiles
My dotfiles.

## Stow packages

Run these commands from the dotfiles checkout. Choose the packages for the
applications you use. If Stow reports a conflict, back up and move aside the
named file, then rerun the command.

| Applications | Command |
| --- | --- |
| Zsh and Neovim | `stow --no-folding -t "${HOME}" zsh nvim` |
| Xournal++ | `stow --no-folding -t "${HOME}" xournalpp` |
| tmux, Starship, and Herdr | `stow --no-folding -t "${HOME}" tmux starship herdr` |
| Claude, Codex, and Pi | `stow --no-folding -t "${HOME}" claude codex pi` |
| Ghostty, for the config in this repo | `stow --no-folding -t "${HOME}" ghostty` |
| Yazi, when Matugen is not managing its theme | `stow --no-folding -t "${HOME}" yazi` |
| AeroSpace, Borders, and SketchyBar on macOS | `stow --no-folding -t "${HOME}" aerospace borders sketchybar` |

If an older checkout still uses `nvim-exp`, unstow it before updating, then run
the Neovim command above. For the Arch microphone setup, follow the
[PipeWire and ALSA instructions](docs/microphone.md).

## Arch desktop and music

1. Install the applications using the relevant sections of `install-arch.sh`.
   On a fresh profile, run `dms setup` before linking the Niri config so DMS
   can generate its Niri fragments.
2. From this checkout, run:

   ```sh
   stow --no-folding -t "${HOME}" niri dms alacritty fcitx5 matugen btop fastfetch mpd rmpc bmusic
   ```

   DMS setup and the installer can create
   `~/.config/niri/config.kdl` and `~/.config/mpd/mpd.conf`, respectively.
   Keep any machine-specific GPU override in `~/.config/niri/local.kdl`.
3. Run `niri validate`, then start the Niri session. Choose a wallpaper in DMS
   to generate the themes. Leave the `yazi` package out of this Stow command
   because Matugen writes Yazi's `theme.toml`.
4. If MPD is already running, run `systemctl --user restart mpd.service` so it
   reads the linked config.
