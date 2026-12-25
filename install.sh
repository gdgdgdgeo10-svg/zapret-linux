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
        pkg=button-zapret-linux-1.4.0-1.x86_64.rpm
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/$pkg" 82343dc7cd2f351592afc19a712f1274d7f37b8a7015121b53d01165ad57b160
        if [[ $(rpm -q --qf '%{VERSION}-%{RELEASE}' zapret-linux 2>/dev/null) == 1.4.0-1 ]]; then
            sudo dnf reinstall "./$pkg"
        else
            sudo dnf install "./$pkg"
        fi
        ;;
    arch)
        pkg=button-zapret-linux-1.4.0-1-x86_64.pkg.tar.zst
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/$pkg" bfe11e6e225ce8891548d1b699f6bf4bfb3e94656eb8059b4ded74640983aea4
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
        pkg=button-zapret-linux_1.4.0-1_amd64.deb
        fetch "$pkg" "https://github.com/gdgdgdgeo10-svg/zapret-linux/releases/download/v1.4.0-1/$pkg" a242a478b1e2d438b0986c014b2f9ce830f3f85852c479dc5b5877152f3530e2
        sudo apt install --reinstall "./$pkg"
        ;;
    *) echo 'Поддерживаются Linux Mint 22.x / 27.x, LMDE 7, Fedora, Arch Linux, Debian 13 и Ubuntu 24.04 / 26.04 LTS' >&2; exit 1 ;;
esac
echo 'Для запуска введите zapret-linux'
