#!/usr/bin/sh

THEME='
* {
    bg: #0f0f0f;      
    bg-soft: #1a1a1a; 
    accent: #5294e2;  
    fg: #ffffff;      
}

window {
    width: 750px;
    background-color: @bg;
    border: 2px;
    border-color: @accent;
    location: center;
}

mainbox { 
    children: [ "mode-switcher", "inputbar", "listview" ]; 
    background-color: @bg;
}

mode-switcher {
    background-color: @bg;
    spacing: 0px;
}

button {
    padding: 10px;
    background-color: @bg;
    text-color: #555555; 
}

button selected {
    background-color: @bg;
    text-color: @accent;
    border: 0px 0px 3px;
    border-color: @accent;
}

inputbar {
    padding: 12px;
    background-color: @bg-soft;
    children: [ prompt, entry ];
    border: 0px 0px 2px;
    border-color: @accent;
}

prompt, entry { 
    text-color: @accent; 
}

listview {
    columns: 3;
    lines: 8;
    spacing: 8px;
    padding: 15px;
    scrollbar: false;
    background-color: @bg;
}

element {
    padding: 10px;
    background-color: @bg-soft;
}

element-text {
    text-color: @fg;
    horizontal-align: 0.5;
    background-color: transparent;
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

rofi -no-config -show drun -theme-str "$THEME"
