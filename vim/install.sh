#!/bin/bash

# specific install script for vim and vim like products

mv ~/.vimrc ~/.vimrc.BAK
ln -s ~/dotfiles/vim/.vimrc ~/.vimrc

mv ~/.ideavimrc ~/.ideavimrc.BAK
ln -s ~/dotfiles/vim/.ideavimrc ~/.ideavimrc

# git clone git@github.com:valentingregoire/nvim.git ~/.config/nvim
# git clone git@github.com:valentingregoire/lvim.git ~/.config/lvim
