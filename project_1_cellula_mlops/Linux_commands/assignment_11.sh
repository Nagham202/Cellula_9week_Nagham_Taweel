#!/bin/bash
# Assignment 11 - set up the Downloads folder and run organizer.sh on it

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# start fresh so every run organizes the same files
rm -rf Downloads

# a Downloads folder with more than twenty files of different types
mkdir -p Downloads
cd Downloads
touch report.pdf invoice.pdf notes.txt todo.txt
touch photo1.jpg photo2.jpg logo.png screenshot.png
touch song1.mp3 song2.mp3 podcast.mp3
touch movie.mp4 clip.mp4
touch backup.zip photos.zip
touch install.sh cleanup.sh
touch data.xlsx slides.pptx unknown.xyz README
cd ..

echo "--- Downloads before"
ls Downloads

# organize it
echo "--- Running organizer.sh"
bash ../organizer.sh Downloads

echo "--- Downloads after"
tree Downloads
