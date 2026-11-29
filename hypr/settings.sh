#!/bin/sh
# System settings menu: pick an entry in hyprlauncher (dmenu mode), opens a GUI app

choice=$(printf '%s\n' WiFi Bluetooth Audio Disks 'Disk usage' Backups Containers Passwords Lock Suspend Reboot Poweroff Logout | hyprlauncher -m)

case "$choice" in
  WiFi)      nm-connection-editor ;;
  Bluetooth) blueman-manager ;;
  Audio)     pavucontrol ;;
  Disks)     partitionmanager ;;
  'Disk usage') filelight ;;
  Backups)   pika-backup ;;
  Containers) podman-desktop ;;
  Passwords) kwalletmanager5 ;;
  Lock)      loginctl lock-session ;;
  Suspend)   systemctl suspend ;;
  Reboot)    systemctl reboot ;;
  Poweroff)  systemctl poweroff ;;
  Logout)    hyprctl dispatch 'hl.dsp.exit()' ;;
esac
