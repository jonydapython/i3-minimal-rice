#!/usr/bin/bash

THEME='
* {
    background-color: #000000;
    text-color: #ffffff;
    font: "monospace 12";
}
window {
    width: 400px;
    border: 2px;
    border-color: #5294e2;
    location: center;
    padding: 0px;
}
mainbox {
    children: [ message, listview ];
    border: 0px;
    padding: 10px;
}
message {
    padding: 10px;
    border: 0px 0px 1px;
    border-color: #5294e2;
}
textbox {
    text-color: #5294e2;
    horizontal-align: 0.5;
}
listview {
    columns: 1;
    lines: 5;
    spacing: 5px;
    padding: 10px;
    scrollbar: false;
}
element, element normal.normal, element alternate.normal {
    background-color: #000000;
    text-color: #ffffff;
    padding:10px;
}
element-text {
    background-color: inherit;
    text-color: inherit;
    horizontal-align: 0.5;
}
element selected.normal {
    background-color: #5294e2;
    text-color: #000000;
}
'

options=$(echo -e "Wifi\nAudio\nBluetooth\nNight light\nScreenshot" | rofi -dmenu -no-config -mesg "SYSTEM" -theme-str "$THEME")

toggle_night_light() {
    night_light=$(echo -e "Off\nLight\nMedium\nHigh\nVery High" | rofi -dmenu -no-config -mesg "Night Light" -theme-str "$THEME")
    
    case "$night_light" in
        "Off") sct ;;
        "Light") sct 5000 ;;
        "Medium") sct 3750 ;;
        "High") sct 2500 ;;
        "Very High") sct 1500 ;;
    esac
}

case "$options" in
    "Wifi")  cmst ;;    
    "Audio") pavucontrol ;;
    "Bluetooth") blueman-manager ;;
    "Night light") toggle_night_light ;;
    "Screenshot") flameshot gui ;;
esac
