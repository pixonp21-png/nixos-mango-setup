# Minimal NixOS + MangoWM

A deliberately small starting point: MangoWM, Kitty and Firefox only. No panel, launcher, wallpaper daemon, display manager, or prebuilt rice.

## Install

From your NixOS TTY, run:

```sh
curl -fsSL https://raw.githubusercontent.com/pixonp21-png/nixos-mango-setup/main/install.sh | bash
```

The installer:
- keeps your existing `configuration.nix` and `hardware-configuration.nix`;
- backs up an existing `flake.nix` and MangoWM config before replacing them;
- adds the flake that imports the official MangoWM NixOS module;
- installs MangoWM, Kitty and Firefox;
- rebuilds the system.

It expects the hostname to be `nixos`, the system architecture to be `x86_64-linux`, and flakes to be enabled in your Nix configuration.

## Start

After installation, launch the compositor manually from the TTY:

```sh
mango
```

Shortcuts in the starter config:
- `Alt+Enter`: Kitty
- `Super+Enter`: Firefox
- `Alt+Q`: close focused window
- `Super+M`: exit MangoWM
- `Super+R`: reload config
- `Ctrl+1..9`: switch workspace
- `Alt+1..9`: move focused window to workspace

Edit `~/.config/mango/config.conf` to build your own setup.

## Notes

The flake follows the current `nixos-unstable` channel for the MangoWM package. Your existing `system.stateVersion` is not changed. No display manager or automatic graphical login is configured.
