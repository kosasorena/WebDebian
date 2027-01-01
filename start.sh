#!/bin/sh
# CheerpX には systemd がないので udev と X を直接起動する
mkdir -p /run/udev /tmp/.X11-unix
chmod 1777 /tmp /tmp/.X11-unix
/lib/systemd/systemd-udevd --daemon
udevadm trigger --action=add
udevadm settle --timeout=30
export HOME=/root
exec xinit /bin/sh /opt/xinitrc -- /usr/bin/Xorg :0
