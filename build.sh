#!/bin/bash
# Gera o ISO do Mini Servidor. Uso: ./build.sh [amd64|i386]
set -e
ARCH="${1:-amd64}"
KERNEL="amd64"; [ "$ARCH" = "i386" ] && KERNEL="686-pae"

lb clean --purge || true
lb config \
  --distribution bookworm \
  --architectures "$ARCH" \
  --linux-flavours "$KERNEL" \
  --binary-images iso-hybrid \
  --debian-installer none \
  --archive-areas "main contrib non-free non-free-firmware" \
  --iso-application "Mini Servidor" \
  --iso-volume "MINISERVIDOR" \
  --bootappend-live "boot=live components quiet splash username=admin hostname=mini-servidor locales=pt_BR.UTF-8 keyboard-layouts=br timezone=America/Sao_Paulo"

lb build
mv live-image-*.iso "mini-servidor-$ARCH.iso"
echo "ISO pronto: mini-servidor-$ARCH.iso"
