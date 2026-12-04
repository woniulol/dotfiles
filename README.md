# dotfiles
My dotfiles.

Neovim configuration lives in `nvim/` (formerly `nvim-exp/`). Install it with
`stow nvim`. When upgrading an existing checkout, unlink `nvim-exp` before
updating, then run `stow nvim` to replace the old symlinks.

## Arch desktop and music

1. Install the applications using the relevant sections of `install-arch.sh`.
   On a fresh profile, run `dms setup` before linking the Niri config so DMS
   can generate its Niri fragments.
2. From this checkout, run:

   ```sh
   stow --no-folding -t "${HOME}" niri dms alacritty fcitx5 matugen btop fastfetch mpd rmpc bmusic
   ```

   If Stow reports a conflict, back up and move aside the named file, then
   rerun the command. DMS setup and the installer can create
   `~/.config/niri/config.kdl` and `~/.config/mpd/mpd.conf`, respectively.
   Keep any machine-specific GPU override in `~/.config/niri/local.kdl`.
3. Run `niri validate`, then start the Niri session. Choose a wallpaper in DMS
   to generate the themes. Leave the `yazi` package out of this Stow command
   because Matugen writes Yazi's `theme.toml`.
4. If MPD is already running, run `systemctl --user restart mpd.service` so it
   reads the linked config.
