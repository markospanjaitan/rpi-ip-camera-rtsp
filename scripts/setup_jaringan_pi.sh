#!/usr/bin/env bash
set -euo pipefail

if ! nmcli -t -f NAME con show | grep -qx kamera; then
  sudo nmcli con add type ethernet ifname eth0 con-name kamera \
    ipv4.method manual ipv4.addresses 192.168.50.1/24 \
    ipv4.never-default yes ipv6.method disabled \
    connection.autoconnect-priority 10
fi
sudo nmcli con up kamera
ping -c 4 192.168.50.77
