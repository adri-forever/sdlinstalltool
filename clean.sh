#!/bin/bash

find . -maxdepth 1 -mindepth 1 -type d -name "SDL3*" | while read -r dir; do
    rm -rf "$dir";
done
