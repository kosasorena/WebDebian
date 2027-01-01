#!/bin/sh
# udev を使わず、入力デバイスを直接指定して X を起動する

echo "start.sh 開始"
set -x
mkdir -p /tmp/.X11-unix
chmod 1777 /tmp /tmp/.X11-unix

CONF=/tmp/xorg.conf
printf 'Section "ServerFlags"\n Option "AutoAddDevices" "false"\nEndSection\n' > $CONF
LAYOUT=""
for dev in /dev/input/event*; do
  [ -e "$dev" ] || continue
  id=$(basename "$dev")
  printf 'Section "InputDevice"\n Identifier "%s"\n Driver "evdev"\n Option "Device" "%s"\nEndSection\n' "$id" "$dev" >> $CONF
  LAYOUT="$LAYOUT InputDevice \"$id\" \"SendCoreEvents\"\n"
  echo "input: $dev"
done
printf "Section \"ServerLayout\"\n Identifier \"layout\"\n${LAYOUT}EndSection\n" >> $CONF

export HOME=/root
exec xinit /bin/sh /opt/xinitrc -- /usr/bin/Xorg :0 -config $CONF
