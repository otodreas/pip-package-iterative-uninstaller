#!/bin/bash

: '
program to loop through packages and delete them one by one. made safe by
the fact that pip uninstall prompts you (Y/n)
'

# list packages
PACKAGES=$(pip list | tail -n +3)

# start line counter
ROWCOL=0

# loop through packages & version
for p in $PACKAGES; do

# when loop is on a package name, uninstall the package
if [[ $((ROWCOL % 2)) -eq 0 ]];
then pip uninstall $p
fi

# increment counter
ROWCOL=$((ROWCOL + 1))
done
