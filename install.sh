#!/bin/bash

# loc=$PWD
# echo "$loc"

sudo -v

# Extract archives
for filename in ./*.zip;
do
    echo Extracting $filename

    unzip -o -q "$filename"
done

# Installing
find . -maxdepth 1 -mindepth 1 -type d -name "SDL3*" | while read -r dir; do
    echo Installing "$dir"

    cd "$dir"

    cmake -S . -B build
    cmake --build build
    sudo cmake --install build --prefix /usr/local

    cd ..
done
