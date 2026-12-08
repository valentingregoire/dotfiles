#!/usr/bin/env bash
dir="$HOME/.config/rofi"

## Run
rofi \
    -show drun \
    -drun-show-actions \
    -theme ${dir}/style.rasi
