#!/usr/bin/env bash
set -euo pipefail

REPO="https://raw.githubusercontent.com/pixonp21-png/nixos-mango-setup/main"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Downloading minimal MangoWM setup..."
curl -fsSL "$REPO/flake.nix" -o "$TMP_DIR/flake.nix"
curl -fsSL "$REPO/config.conf" -o "$TMP_DIR/config.conf"

if [[ ! -f /etc/nixos/configuration.nix ]]; then
  echo "ERROR: /etc/nixos/configuration.nix was not found. Nothing was changed."
  exit 1
fi

if [[ -f /etc/nixos/flake.nix ]]; then
  sudo cp -n /etc/nixos/flake.nix "/etc/nixos/flake.nix.backup.$(date +%Y%m%d-%H%M%S)"
fi

sudo install -m 0644 "$TMP_DIR/flake.nix" /etc/nixos/flake.nix

mkdir -p "$HOME/.config/mango"
if [[ -f "$HOME/.config/mango/config.conf" ]]; then
  cp -n "$HOME/.config/mango/config.conf" "$HOME/.config/mango/config.conf.backup.$(date +%Y%m%d-%H%M%S)"
fi
install -m 0644 "$TMP_DIR/config.conf" "$HOME/.config/mango/config.conf"

echo "Building and activating NixOS configuration..."
sudo nixos-rebuild switch --flake /etc/nixos#nixos

echo
echo "Done. MangoWM, Kitty and Firefox are installed."
echo "Start MangoWM from this TTY with: mango"
echo "Inside MangoWM: Alt+Enter = Kitty, Super+Enter = Firefox, Super+M = exit."
