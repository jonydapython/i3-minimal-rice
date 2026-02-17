#!/bin/bash

sudo apt update
sudo apt install x11-xserver-utils bluez cmst blueman pavucontrol sct pulsemixer i3lock i3 rofi brightnessctl systemctl flameshot feh xdg-user-dirs network-manager -y

chmod +x scripts/app_launcher.sh
chmod +x scripts/control_center.sh
chmod +x scripts/powermenu.sh

cp -r ~/Desktop/i3_minimal_rice/ ~/.config/i3 
cp -r ~/Desktop/i3_minimal_rice/ ~/.config/i3status
cp ~/Desktop/i3_minimal_rice/Gnulove.medium.jpg "$(xdg-user-dir PICTURES)"


