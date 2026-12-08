#!/bin/bash

echo -e "\tCustom Gnome Shortcuts"

# Dump custom keybindings
# conf dump /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/ > custom_keybindings.txt
# Restore custom keybindings
cat custom_keybindings.txt | dconf load /org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/
