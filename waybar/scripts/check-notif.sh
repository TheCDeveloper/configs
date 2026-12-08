#!/usr/bin/bash
if makoctl mode | grep -q "do-not-disturb"; then
    echo '{"text":"󰂛"}'
else
    echo '{"text":"󰂚", "class":"enabled"}'
fi
