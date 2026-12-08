#!/bin/bash

# specific install script Neovim

echo "nvim"

find . -maxdepth 2 -name install.sh |
    while read installer
    do
        module="$(basename "$(dirname "${installer}")")"
        echo "Installing ${module}"
        sh -c "${installer}"
        echo "Done installing ${module}"
    done

