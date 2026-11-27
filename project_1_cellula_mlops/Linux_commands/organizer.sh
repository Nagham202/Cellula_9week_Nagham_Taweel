#!/bin/bash
# Assignment 11 - Automated File Organizer
# usage: bash organizer.sh <folder>   (default: Downloads)

target="${1:-Downloads}"
if [ ! -d "$target" ]; then
    echo "Error: '$target' is not a directory."
    exit 1
fi
cd "$target"

# the folders for each type of file
mkdir -p Documents Images Audio Videos Archives Scripts Others

declare -A moved
for folder in Documents Images Audio Videos Archives Scripts Others; do
    moved[$folder]=0
done

# move every file into its folder based on the extension
for file in *; do
    [ -f "$file" ] || continue
    [ "$file" = "organization_report.txt" ] && continue

    case "${file##*.}" in
        pdf|txt)  folder="Documents" ;;
        jpg|png)  folder="Images" ;;
        mp3)      folder="Audio" ;;
        mp4)      folder="Videos" ;;
        zip)      folder="Archives" ;;
        sh)       folder="Scripts" ;;
        *)        folder="Others" ;;   # anything not supported
    esac

    mv "$file" "$folder/"
    moved[$folder]=$((moved[$folder] + 1))
done

# how many files went into each folder, shown and saved in organization_report.txt
{
    echo "Organization report - $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Folder: $(pwd)"
    for folder in Documents Images Audio Videos Archives Scripts Others; do
        echo "$folder: ${moved[$folder]} files"
    done
} | tee organization_report.txt
