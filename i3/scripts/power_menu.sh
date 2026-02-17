#!/usr/bin/bash

uptime=$(uptime -p | cut -d' ' -f2-)

THEME='
* {
    bg: #0f0f0f;      
    bg-soft: #1a1a1a;  
    accent: #5294e2;   
    fg: #ffffff;
    border: 0;
    margin: 0;
    padding: 0;
    spacing: 0;
}

window {
    width: 750px;
    background-color: @bg;
    border: 2px;
    border-color: @accent;
    location: center;
}

mainbox { 
    children: [ "message", "listview" ]; 
    background-color: @bg;
}

message {
    padding: 15px;
    background-color: @bg-soft;
    border: 0px 0px 2px;
    border-color: @accent;
}

textbox {
    text-color: @accent;
    horizontal-align: 0.5;
    background-color: transparent;
}

listview {
    columns: 5;
    lines: 1;
    spacing: 10px;
    padding: 20px;
    scrollbar: false;
    background-color: @bg;
    fixed-height: true;
    border: 0px;        
    outline: none;     
}

element {
    padding: 15px;
    background-color: @bg-soft;
}

element-text {
    text-color: @fg;
    horizontal-align: 0.5;
    background-color: transparent;
    cursor: pointer;
}

element selected.normal, element selected.active {
    background-color: @accent;
}

element-text selected {
    text-color: #000000; 
    font: "monospace bold 14";
}

element normal.normal, element alternate.normal {
    background-color: transparent;
}
'

confirm() {
    echo -e "Yes\nNo" | rofi -dmenu -no-config -p "Confirmation" -mesg "$1" -theme-str "$THEME" -theme-str 'listview { columns: 2; }'
}

options=$(echo -e "Lock\nSuspend\nExit\nReboot\nShutdown" | rofi -dmenu -no-config -mesg "Uptime: $(uptime -p | sed 's/up //')" -theme-str "$THEME")

case "$options" in
    "Lock")
        [[ $(confirm "Lock?") == "Yes" ]] && i3lock
        ;;
    "Suspend")
        [[ $(confirm "Suspend?") == "Yes" ]] && sudo pm-suspend
        ;;
    "Exit")
        [[ $(confirm "Exit i3") == "Yes" ]] && i3-msg exit
        ;;
    "Reboot")
        [[ $(confirm "Reboot?") == "Yes" ]] && sudo reboot
        ;;
    "Shutdown")
        [[ $(confirm "Shutdown?") == "Yes" ]] && sudo poweroff
        ;;
esac
