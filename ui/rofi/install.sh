#!/bin/bash

echo "Rofi"

mkdir -p ~/.config/rofi
ln -s ~/dotfiles/ui/rofi/style.rasi ~/.config/rofi/style.rasi
ln -s ~/dotfiles/ui/rofi/shared ~/.config/rofi/shared
ln -s ~/dotfiles/ui/rofi/launcher.sh ~/.config/rofi/launcher.sh
ln -s ~/dotfiles/ui/rofi/emoji-picker-style.rasi ~/.config/rofi/emoji-picker-style.rasi
ln -s ~/dotfiles/ui/rofi/emoji-launcher.sh ~/.config/rofi/emoji-launcher.sh
