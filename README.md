# dotfiles

## Introduction

The dotfiles project holds my personal configurations (mostly dotfiles) for the
tools I use.

Feel free to fork and alter it to your likings.

## Installation

First, clone the project into your home directory.  

```bash
git clone git@github.com:valentingregoire/dotfiles.git
```

Finally, just run the `bootstrap` script.

```bash
./bootstrap
```

> [!IMPORTANT]  
> Note that the submodule `dotfiles_basf` is a submodule specifically for my
> work related stuff. One could look at it as this is the parent project and the
> `dotfiles_basf` enherits everything and adds some extra stuff.

## Explanation

Running the `bootstrap` script, will look for all `install.sh` scripts and then
run them one by one. Symbolic links will be created so you can keep maintaining
your dotfiles project.
