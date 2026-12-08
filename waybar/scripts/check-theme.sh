#!/usr/bin/bash
THEME=$(gsettings get "org.gnome.desktop.interface" color-scheme)
if [[ "$THEME" == "'prefer-dark'" ]]; then
    echo ""
else
    echo ""
fi
