#!/usr/bin/bash
CONFIG_DIR=$HOME/.config/waybar


# Change theme
SCHEMA="org.gnome.desktop.interface"
CURRENT_MODE=$(gsettings get "$SCHEMA" "color-scheme")

rm $CONFIG_DIR/style.css


if [[ "$CURRENT_MODE" == "'prefer-dark'" ]]; then
    gsettings set "$SCHEMA" color-scheme "prefer-light"
    ln -s $CONFIG_DIR/style-light.css $CONFIG_DIR/style.css
else
    gsettings set "$SCHEMA" color-scheme "prefer-dark"
    ln -s $CONFIG_DIR/style-dark.css $CONFIG_DIR/style.css
fi


# Reload
pkill -SIGUSR2 waybar
