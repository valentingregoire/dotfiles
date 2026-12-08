#!/usr/bin/env bash
dir="$HOME/.config/rofi"


    # -theme ${dir}/emoji-picker-style.rasi
    # -theme /usr/lib/python3.14/site-packages/picker/contrib/grid-icons-only.rasi
## Run
rofimoji \
    --action copy \
    --hidden-description \
    --selector-args="-theme ${dir}/emoji-picker-style.rasi"

