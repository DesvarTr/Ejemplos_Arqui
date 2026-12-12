#!/bin/bash
set -e

echo "=== Preparando entorno de ensamblador ARM64 en Linux ==="

if command -v apt-get >/dev/null 2>&1; then
    echo "Gestor detectado: apt-get (Debian / Ubuntu)"
    sudo apt-get update
    sudo apt-get install -y binutils-aarch64-linux-gnu qemu-user qemu-user-static
elif command -v dnf >/dev/null 2>&1; then
    echo "Gestor detectado: dnf (Fedora / RHEL)"
    sudo dnf install -y binutils-aarch64-linux-gnu qemu-user-static
elif command -v pacman >/dev/null 2>&1; then
    echo "Gestor detectado: pacman (Arch Linux)"
    sudo pacman -Sy --noconfirm aarch64-linux-gnu-binutils qemu-user-static
else
    echo "Error: No se detectó un gestor de paquetes compatible (apt-get, dnf o pacman)."
    exit 1
fi

echo ""
echo "=== Verificando herramientas instaladas ==="
aarch64-linux-gnu-as --version | head -n 1
aarch64-linux-gnu-ld --version | head -n 1
qemu-aarch64 --version | head -n 1

echo ""
echo "Entorno listo para ensamblar y ejecutar archivos .s con ARM64."