#!/bin/bash

mkdir -p ~/mydir/subdir1 ~/mydir/subdir2
touch ~/mydir/subdir1/file1.txt ~/mydir/subdir2/file2.txt
tree ~/mydir

tar -cf "$HOME/mydir.tar" -C "$HOME" mydir
