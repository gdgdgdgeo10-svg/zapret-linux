Name: zapret-linux
Version: 1.4.0
Release: 1
Summary: GTK 4 controller for zapret2 profiles
License: MIT
URL: https://github.com/gdgdgdgeo10-svg/zapret-linux
ExclusiveArch: x86_64
Requires: python3, python3-gobject, gobject-introspection, gtk4, gsettings-desktop-schemas, polkit, nftables, systemd, /usr/bin/curl
Requires: libluajit-5.1.so.2()(64bit), libnetfilter_queue.so.1()(64bit)
Requires: libnfnetlink.so.0()(64bit), libmnl.so.0()(64bit), libz.so.1()(64bit)
Requires: libsystemd.so.0()(64bit), glibc >= 2.38
%global debug_package %{nil}
%global __os_install_post %{nil}

%description
Manage 24 profiles and compare connection times through a GTK interface.

%install
mkdir -p "%{buildroot}"
cp -a "%{_sourcedir}/usr" "%{buildroot}/"
ln -sfn ../lib/zapret-linux/flow "%{buildroot}/usr/bin/zapret-linux"
sed -i 's/Arch Linux/Fedora/g' "%{buildroot}/usr/lib/zapret-linux/flow" "%{buildroot}/usr/lib/systemd/system/flowseal.service"

%post
systemctl daemon-reload || :

%preun
if [ "$1" -eq 0 ]; then systemctl disable --now flowseal.service || :; fi

%postun
systemctl daemon-reload || :

%files
/usr/bin/zapret-linux
/usr/lib/zapret-linux
/usr/lib/systemd/system/flowseal.service
/usr/share/licenses/zapret-linux
/usr/share/applications/zapret-linux.desktop
/usr/share/polkit-1/actions/org.flowseal.arch.policy
