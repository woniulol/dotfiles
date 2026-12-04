# dotfiles
My dotfiles.

Neovim configuration lives in `nvim/` (formerly `nvim-exp/`). Install it with
`stow nvim`. When upgrading an existing checkout, unlink `nvim-exp` before
updating, then run `stow nvim` to replace the old symlinks.

## Niri and DMS on Arch

1. Back up and move aside any existing `settings.json` and `clsettings.json`
   under `~/.config/dms/`, then run `stow --no-folding -t "${HOME}" dms`
   from this checkout. Stow links only those two files. DMS can write its
   generated files to the live directory.

2. On a fresh profile, run `dms setup` to generate Niri's DMS fragments.
   Keep `~/.config/niri/dms/` writable so DMS can update those files.
3. Back up and move aside any regular file at `~/.config/niri/config.kdl`,
   and `~/.config/alacritty/alacritty.toml`, then run
   `stow --no-folding -t "${HOME}" niri alacritty`. Keep any GPU override in
   `~/.config/niri/local.kdl`, which the tracked config includes when present.
   DMS generates the `dank-theme.toml` file that Alacritty imports.
4. Run `niri validate` before starting the session. The tracked Niri config
   defines the Alacritty and Shotori shortcuts after the DMS includes, so the
   custom shortcuts apply regardless of the generated defaults.
