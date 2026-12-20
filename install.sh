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
        pkg=zapret-linux-1.3.0-1.x86_64.rpm
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.3.0-1/$pkg" fe63ff279fb9498bdde149fc446636f35d62b543e0ef5c4fd6948099e331eb9f
        sudo dnf install "./$pkg"
        ;;
    arch)
        pkg=zapret-linux-1.3.0-1-x86_64.pkg.tar.zst
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.3.0-1/$pkg" 421908246de288789f81b97aed59ab21387234a7734a4f9521f8bf91760c4186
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
        pkg=zapret-linux_1.3.0-1_amd64.deb
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.3.0-1/$pkg" bec0a50744c53fd6fe876b1d2856152e41887ada40276734795975b463617e4c
        sudo apt install "./$pkg"
        ;;
    *) echo 'Поддерживаются Linux Mint 22.x / 23.x, LMDE 7, Fedora, Arch Linux, Debian 13 и Ubuntu 24.04 / 26.04 LTS' >&2; exit 1 ;;
esac
echo 'Для запуска введите zapret-linux'
