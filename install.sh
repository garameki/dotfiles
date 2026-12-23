#!/bin/bash
for file in .bashrc .bash_aliases .vimrc; do
    ln -snfv "$HOME/dotfiles/$file" "$HOME/$file"
done
