#!/usr/bin/env bash
set -euo pipefail

if ! command -v pacman >/dev/null 2>&1; then
  echo "Error: skrip ini khusus untuk distribusi berbasis Arch Linux (pacman tidak ditemukan)." >&2
  exit 1
fi

PACMAN_CONF="/etc/pacman.conf"
REPO_BLOCK='
[arca]
SigLevel = Optional TrustAll
Server = https://fathanra-20.github.io/arca-releases/$arch'

if ! grep -q '^\[arca\]' "$PACMAN_CONF"; then
  echo "Menambahkan repositori [arca] ke $PACMAN_CONF ..."
  printf '%s\n' "$REPO_BLOCK" | sudo tee -a "$PACMAN_CONF" >/dev/null
else
  echo "Repositori [arca] sudah terdaftar di $PACMAN_CONF."
fi

if command -v paru >/dev/null 2>&1; then
  echo "Memasang arca-money-manager-bin via paru..."
  paru -Sy --needed arca-money-manager-bin
else
  echo "Memasang arca-money-manager-bin via pacman..."
  sudo pacman -Sy --needed arca-money-manager-bin
fi

echo "Selesai! Jalankan aplikasi lewat menu atau perintah: arca-money-manager"
