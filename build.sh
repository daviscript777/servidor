#!/bin/bash
# Gera o ISO do Mini Servidor.
# Uso: bash build.sh [amd64|i386]
set -e

ARCH="${1:-amd64}"
case "$ARCH" in
  amd64) KERNEL="amd64" ;;
  i386)  KERNEL="686-pae" ;;   # PCs de 32 bits COM suporte a PAE (quase todos pós-2005)
  *) echo "Arquitetura inválida: '$ARCH' (use amd64 ou i386)"; exit 1 ;;
esac

# Limpa restos de builds anteriores (não mexe na pasta config/)
lb clean --purge || true

lb config \
  --distribution bookworm \
  --architectures "$ARCH" \
  --linux-flavours "$KERNEL" \
  --binary-images iso-hybrid \
  --debian-installer none \
  --memtest none \
  --archive-areas "main contrib non-free non-free-firmware" \
  --iso-application "Mini Servidor" \
  --iso-volume "MINISERVIDOR" \
  --bootappend-live "boot=live components quiet splash hostname=mini-servidor locales=pt_BR.UTF-8 keyboard-layouts=br timezone=America/Sao_Paulo"

lb build

mv live-image-*.iso "mini-servidor-$ARCH.iso"
echo "ISO pronto: mini-servidor-$ARCH.iso"
