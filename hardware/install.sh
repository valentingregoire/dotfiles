#!/bin/bash

# specific install script hardware

echo "hardware"

# map laptop keyboard to second layer with keyd
sudo dnf copr enable alternateved/keyd
sudo dnf install keyd
sudo mkdir -p /etc/keyd/
ln -s ~/dotfiles/hardware/default.conf /etc/keyd/default.conf
