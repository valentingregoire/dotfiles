#!/bin/bash

# specific install script for bash and zsh

mv ~/.bashrc ~/.bashrc.BAK
ln -s ~/dotfiles/bash-zsh/.bashrc ~/.bashrc

mv ~/.zshrc ~/.zshrc.BAK
ln -s ~/dotfiles/bash-zsh/.zshrc ~/.zshrc

mv ~/.profile ~/.profile.BAK
ln -s ~/dotfiles/bash-zsh/.profile ~/.profile

mv ~/.p10k.zsh ~/.p10k.zsh.BAK
ln -s ~/dotfiles/bash-zsh/.p10k.zsh ~/.p10k.zsh

