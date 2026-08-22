#!/bin/bash

echo "Sway Unsupported GPU Session Creator"
echo "github.com/ptc0"

if [ "$EUID" -ne 0 ]
  then echo "Please run as root"
  exit
fi

if test -f "/usr/share/wayland-sessions/sway-unsupported-gpu.desktop"; then
    echo "There's already an patched session file"
    exit
fi

cp /usr/share/wayland-sessions/sway.desktop /usr/share/wayland-sessions/sway-unsupported-gpu.desktop
sed -i -e "s/^Exec=sway$/Exec=sway --unsupported-gpu/" /usr/share/wayland-sessions/sway-unsupported-gpu.desktop
sed -i -e "s/^Name=Sway$/Name=Sway (Unsupported GPU)/" /usr/share/wayland-sessions/sway-unsupported-gpu.desktop

echo "Reboot your system and select 'Sway (Unsupported GPU)' on your session manager"
