#!/bin/bash

# specific install script for development tools

# wezterm
mv ~/.wezterm.lua ~/.wezterm.lua.BAK
ln -s ~/dotfiles/dev-tools/.wezterm.lua ~/.wezterm.lua

# Helix
mv ~/.config/helix/config.toml ~/.config/helix/config.toml.BAK
ln -s ~/dotfiles/dev-tools/helix/config.toml ~/.config/helix/config.toml
mv ~/.config/helix/languages.toml ~/.config/helix/languages.toml.BAK
ln -s ~/dotfiles/dev-tools/helix/languages.toml ~/.config/helix/languages.toml

# vscode
ln -s ~/dotfiles/dev-tools/vscode/settings.json ~/.config/Code/User/settings.json
ln -s ~/dotfiles/dev-tools/vscode/keybindings.json ~/.config/Code/User/keybindings.json

