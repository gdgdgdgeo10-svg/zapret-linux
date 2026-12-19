pkgname=zapret-linux
pkgver=1.2.1
pkgrel=3
arch=(x86_64)
pkgdesc='zapret-linux GTK controller for nfqws2'
license=(MIT)
depends=(curl python python-gobject gtk4 polkit nftables systemd luajit libnetfilter_queue libnfnetlink libmnl zlib glibc)
conflicts=(flowseal-arch)
options=(!strip !debug)
package() {
    cp -a "$startdir/usr" "$pkgdir/"
}
