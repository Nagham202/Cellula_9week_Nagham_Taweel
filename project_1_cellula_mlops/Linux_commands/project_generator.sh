#!/bin/bash
# Assignment 09 - Automated Project Generator

# projects are created inside workspace/, next to this script
cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# ask for the project name and the number of directories
read -p "Enter the project name: " project_name
read -p "Enter the number of required directories (at least 4): " dir_count

# reject an empty project name
if [ -z "$project_name" ]; then
    echo "Error: the project name can't be empty."
    exit 1
fi

# reject a project that already exists
if [ -e "$project_name" ]; then
    echo "Error: '$project_name' already exists."
    exit 1
fi

# src, tests, docs and config are always needed, so the number must be 4 or more
if ! [[ "$dir_count" =~ ^[0-9]+$ ]] || [ "$dir_count" -lt 4 ]; then
    echo "Error: the number of directories must be a whole number, 4 or more."
    exit 1
fi

# the main project folder with src, tests, docs and config
mkdir -p "$project_name"/src "$project_name"/tests "$project_name"/docs "$project_name"/config

# if more than 4 were asked for, add extra folders
for i in $(seq 5 "$dir_count"); do
    mkdir -p "$project_name/extra_$((i - 4))"
done

# main.py, test_main.py, README.md and settings.conf in their folders
touch "$project_name"/src/main.py
touch "$project_name"/tests/test_main.py
touch "$project_name"/docs/README.md
touch "$project_name"/config/settings.conf

# show the generated structure
tree "$project_name"

# success message with the project name and the number of directories
created=$(find "$project_name" -mindepth 1 -type d | wc -l)
echo "Success: project '$project_name' was created with $created directories."
