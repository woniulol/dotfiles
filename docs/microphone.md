# Microphone noise suppression on Arch Linux

Lowering Mic Boost reduced electrical buzz from the 3.5 mm headset on the ASUS ROG Zephyrus G16 (Realtek ALC285). PipeWire then runs RNNoise with a 25% raw signal blend to retain some keyboard sound for livestreams. The headset → PipeWire filter → OBS route was checked on December 1, 2026.

## 1. Install the packages

The setup uses PipeWire and WirePlumber. Install the ALSA mixer tools and RNNoise plugin if needed.

```sh
sudo pacman -S --needed alsa-utils noise-suppression-for-voice
```

## 2. Link the configs and reload audio

The [ALSA card profile override](../alsa-card-profile/.config/alsa-card-profile/paths/analog-input-mic.conf) sets Mic Boost to 0 dB for the `analog-input-mic` port so the boost stays down when the headset reconnects. The override replaces the full vendor file, so compare the two after ALSA card profile updates.

The [PipeWire filter config](../pipewire/.config/pipewire/pipewire.conf.d/99-input-denoising.conf) takes audio from the physical node named by `target.object` and publishes **Noise Canceling Microphone**. On another machine, check the source with `wpctl status -n` and update the node name if needed.

```sh
cd ~/dotfiles &&
stow --adopt --target="${HOME}" alsa-card-profile pipewire &&
systemctl --user restart pipewire.service wireplumber.service
```

If regular files already exist at the destination paths, `--adopt` moves them into the repo and replaces them with symlinks. Any differences in those live files become changes to the repo copies. Omit `--adopt` if you want Stow to stop on conflicts. Restarting the services briefly interrupts audio.

Reconnect the headset and confirm Mic Boost stays at 0 dB with `alsamixer -c 2 -V capture`. The headset used ALSA card 2 in the original setup. Check the current card number with `arecord -l`.

## 3. Check the microphone

```sh
wpctl status
pw-link -l
```

Expected source/filter names: `capture.rnnoise_source` and `rnnoise_source`. In the setup session the filter appeared under `Filters` in `wpctl status`, not under `Sources`. Expected links while OBS is capturing:

```text
alsa_input.pci-0000_65_00.6.analog-stereo:capture_FL
    -> capture.rnnoise_source:input_FL
alsa_input.pci-0000_65_00.6.analog-stereo:capture_FR
    -> capture.rnnoise_source:input_FR
rnnoise_source:capture_MONO
    -> OBS:input_MONO
```

In OBS choose `Noise Canceling Microphone`. Disable the original OBS RNNoise filter to avoid processing twice. Other apps should select the virtual microphone as well. The last captured `wpctl status` still showed the physical microphone as default; a default-source change was not confirmed.

Optional, only if you want the virtual source to be the system default: identify its **current** numeric ID with `wpctl status`, then run `wpctl set-default ID` (replace `ID` with the actual number). Do not reuse old numeric IDs, as these change after restarts. Recheck `pw-link -l` to ensure the filter still consumes the physical microphone. Applications explicitly selecting the raw source can bypass the filter.

## Tuning

| Control | Value | Reason |
| --- | --- | --- |
| Mic Boost | 0 dB | Reduce analog amplification of unwanted noise |
| Capture | 100% baseline | Preserve usable voice level; verify actual setting |
| VAD Threshold (%) | 0.0 | Disable voice gating while retaining denoising |
| VAD Grace Period (ms) | 200 | Keep gate open after detected speech; largely irrelevant at zero threshold |
| Retroactive VAD Grace (ms) | 0 | Avoid added look-back delay |
| Dry Mix | 0.25 | Mix back a small amount of raw sound |
| Processing rate | 48000 Hz | Required by RNNoise |
| Channels | 1 | Mono microphone output |

Dry Mix is a raw-signal blend, not a direct percentage of noise removed. Values 0 and 1 correspond to fully processed and fully raw respectively. More dry signal also brings back electrical noise. Adjust only this control first if the keyboard sounds too quiet or too loud. RNNoise itself has a fixed 30 ms latency at zero retroactive grace in v1.22; total end-to-end latency may be higher.

## Troubleshooting

| Symptom | First check |
| --- | --- |
| Electrical noise after reconnecting headset | `alsamixer -c 2 -V capture`; confirm boost zero |
| Boost resets again | Check active port and diff the ACP override against vendor file; restart WirePlumber |
| Virtual microphone missing | Check plugin installation, configuration syntax and PipeWire journal |
| No audio from virtual microphone | Check `pw-link -l` while recording and confirm the physical target node still exists |
| Keyboard sounds disappear | Verify Dry Mix and VAD threshold; disable duplicate OBS noise suppression |
| Electrical noise becomes audible | Reduce Dry Mix; verify Mic Boost did not reset |
| Voice too quiet or clipped | Check Capture and input levels; do not automatically raise Mic Boost |
| Other applications receive raw noise | Select virtual microphone or verify system default |
| Issues after system update | Check package versions, node/port names and full ACP override compatibility |

Useful read-only diagnostics, run as needed:

```sh
pacman -Q noise-suppression-for-voice pipewire wireplumber
arecord -l
pactl list sources | grep 'Active Port'
amixer -c 2 scontents
diff -u /usr/share/alsa-card-profile/mixer/paths/analog-input-mic.conf \
    ~/.config/alsa-card-profile/paths/analog-input-mic.conf
wpctl status
pw-link -l
journalctl --user -b -u pipewire.service -u wireplumber.service
```

A nonzero `diff` exit status is expected when the files differ. If changes are made, restart only the relevant service and test silence, typing alone and speaking while typing. Verify after a reboot as well.

## Rollback

Run these commands from the repo to remove both sets of symlinks and reload the audio services. Then select the physical microphone in OBS.

```sh
cd ~/dotfiles &&
stow -D --target="${HOME}" alsa-card-profile pipewire &&
systemctl --user restart pipewire.service wireplumber.service
```

## References

- PipeWire ACP configuration search paths: https://docs.pipewire.org/page_man_pipewire-props_7.html
- PipeWire filter chain: https://docs.pipewire.org/page_module_filter_chain.html
- RNNoise plugin settings and setup: https://github.com/werman/noise-suppression-for-voice
- RNNoise releases: https://github.com/werman/noise-suppression-for-voice/releases/tag/v1.22
- WirePlumber routing policy: https://pipewire.pages.freedesktop.org/wireplumber/policies/linking.html
- wpctl manual: https://pipewire.pages.freedesktop.org/wireplumber/man/wpctl.html
