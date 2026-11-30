#!/bin/sh
# WireGuard tunnels from NetworkManager (nm-applet does not list them)
# usage: vpn.sh        prints waybar JSON with the active tunnels
#        vpn.sh menu   picks a tunnel in hyprlauncher and toggles it

# shortcut: nmcli -t escapes ':' in names as '\:', fine unless a tunnel name has one
tunnels() { nmcli -t -f NAME,TYPE,ACTIVE connection show | awk -F: '$2 == "wireguard" { print $1 ($3 == "yes" ? " (on)" : "") }'; }

if [ "$1" = menu ]; then
  choice=$(tunnels | hyprlauncher -m)
  [ -n "$choice" ] || exit 0
  name=${choice% (on)}
  if [ "$name" != "$choice" ]; then
    nmcli connection down "$name"
  else
    nmcli connection up "$name"
  fi
  exit
fi

active=$(tunnels | sed -n 's/ (on)$//p' | paste -sd, -)
printf '{"text": "%s"}\n' "$active"
