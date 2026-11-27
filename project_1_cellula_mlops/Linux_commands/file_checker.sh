#!/bin/bash
# Assignment 10 - File Information Checker

# ask for a file or directory path
read -p "Enter a file or directory path: " path

# check that the path exists
if [ ! -e "$path" ]; then
    echo "Error: '$path' does not exist."
    exit 1
fi

if [ -f "$path" ]; then
    # it's a regular file: name, extension, size, permissions, number of lines
    echo "'$path' is a regular file."
    name=$(basename "$path")
    echo "File name:   $name"
    if [[ "$name" == *.* ]]; then
        echo "Extension:   ${name##*.}"
    else
        echo "Extension:   (none)"
    fi
    echo "Size:        $(stat -c %s "$path") bytes"
    echo "Permissions: $(stat -c %A "$path")"
    if [ -r "$path" ]; then
        echo "Lines:       $(wc -l < "$path")"
    else
        echo "Lines:       (can't count, no read permission)"
    fi

elif [ -d "$path" ]; then
    # it's a directory: count files and subdirectories, hidden ones included
    echo "'$path' is a directory."
    echo "Files:          $(find "$path" -mindepth 1 -maxdepth 1 -type f | wc -l)"
    echo "Subdirectories: $(find "$path" -mindepth 1 -maxdepth 1 -type d | wc -l)"

else
    echo "'$path' exists but is neither a regular file nor a directory."
fi

# readable, writable, executable?
if [ -r "$path" ]; then echo "It is readable."; else echo "It is not readable."; fi
if [ -w "$path" ]; then echo "It is writable."; else echo "It is not writable."; fi
if [ -x "$path" ]; then echo "It is executable."; else echo "It is not executable."; fi
