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
        pkg=zapret-linux-1.4.0-1.x86_64.rpm
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/$pkg" 2a71f0ae5123b8ca00a9adf4d16148440aa357d7980fc7e818d8f13472d064a4
        sudo dnf install "./$pkg"
        ;;
    arch)
        pkg=zapret-linux-1.4.0-1-x86_64.pkg.tar.zst
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/$pkg" 29bc0fa9965fca0dd1f8019a910140576167d9eaca60fab79fa65be8e3f8397a
        sudo pacman -U "./$pkg"
        ;;
    debian|ubuntu|linuxmint)
        case "$ID:${VERSION_ID:-}" in
            debian:13|ubuntu:24.04|ubuntu:26.04) ;;
            linuxmint:22|linuxmint:22.*|linuxmint:27|linuxmint:27.*|linuxmint:7)
                libc=$(getconf GNU_LIBC_VERSION)
                if [[ $(printf "%s\n" 2.38 "${libc##* }" | sort -V | head -n1) != 2.38 ]]; then
                    echo 'Для nfqws2 нужна glibc 2.38 или новее.' >&2
                    exit 1
                fi
                ;;
            linuxmint:*) echo 'Требуется Linux Mint 22.x, 27.x или LMDE 7.' >&2; exit 1 ;;
            *) echo 'Требуется Debian 13 или Ubuntu 24.04 / 26.04 LTS' >&2; exit 1 ;;
        esac
        pkg=zapret-linux_1.4.0-1_amd64.deb
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/$pkg" 51b8f26709753eedeb9416b2543b76106fabc7924fce3c079c5a4425664d86ff
        sudo apt install "./$pkg"
        ;;
    *) echo 'Поддерживаются Linux Mint 22.x / 27.x, LMDE 7, Fedora, Arch Linux, Debian 13 и Ubuntu 24.04 / 26.04 LTS' >&2; exit 1 ;;
esac
echo 'Для запуска введите zapret-linux'
