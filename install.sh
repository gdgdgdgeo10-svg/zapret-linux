#!/bin/bash
set -euo pipefail
. /etc/os-release
if [[ $(uname -m) != x86_64 ]]; then echo 'Требуется x86_64' >&2; exit 1; fi
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
fetch() {
    curl -fsSL --retry 2 --proto '=https' -o "$1" "$2"
    printf '%s  %s\n' "$3" "$1" | sha256sum -c -
}
case "$ID" in
    fedora)
        if [[ -e /run/ostree-booted ]]; then
            echo 'Для Fedora Atomic этот установщик не подходит.' >&2
            exit 1
        fi
        pkg=zapret-linux-1.2.1-3.x86_64.rpm
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.2.1-3/$pkg" 2e0748f8c0f6e951fc0f49164a70e64ea38a39e414616b45062578fe892f0c13
        sudo dnf install "./$pkg"
        ;;
    arch)
        pkg=zapret-linux-1.2.1-3-x86_64.pkg.tar.zst
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.2.1-3/$pkg" 24c7c61c8fdba47cbba45ec8c6fb6e322a9fd601931df3abe2218ff7acc84756
        sudo pacman -U "./$pkg"
        ;;
    debian|ubuntu|linuxmint)
        case "$ID:${VERSION_ID:-}" in
            debian:13|ubuntu:24.04|ubuntu:26.04) ;;
            linuxmint:22|linuxmint:22.*|linuxmint:23|linuxmint:23.*|linuxmint:7)
                libc=$(getconf GNU_LIBC_VERSION)
                if [[ $(printf "%s\n" 2.38 "${libc##* }" | sort -V | head -n1) != 2.38 ]]; then
                    echo 'Для nfqws2 нужна glibc 2.38 или новее.' >&2
                    exit 1
                fi
                ;;
            linuxmint:*) echo 'Требуется Linux Mint 22.x, 23.x или LMDE 7.' >&2; exit 1 ;;
            *) echo 'Требуется Debian 13 или Ubuntu 24.04 / 26.04 LTS' >&2; exit 1 ;;
        esac
        pkg=zapret-linux_1.2.1-3_amd64.deb
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.2.1-3/$pkg" 3bb2b086a08336554fbf43cd642f156b8c53bf4108828429af8d35a2ab8a1631
        sudo apt install "./$pkg"
        ;;
    *) echo 'Поддерживаются Linux Mint 22.x / 23.x, LMDE 7, Fedora, Arch Linux, Debian 13 и Ubuntu 24.04 / 26.04 LTS' >&2; exit 1 ;;
esac
echo 'Для запуска введите zapret-linux'
