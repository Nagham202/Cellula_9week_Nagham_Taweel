#!/bin/bash
# Assignment 03 - Reading and Analyzing Files

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# a Reports folder with the three monthly files
mkdir -p Reports
cd Reports

# fifteen lines of info in each file
for day in $(seq 1 15); do
    echo "January - Day $day: $((day * 12)) orders, $((day * 3)) returns"
done > january.txt

for day in $(seq 1 15); do
    echo "February - Day $day: $((day * 10)) orders, $((day * 2)) returns"
done > february.txt

for day in $(seq 1 15); do
    echo "March - Day $day: $((day * 15)) orders, $((day * 4)) returns"
done > march.txt

# the whole january file
echo "--- january.txt (full)"
cat january.txt

# only the first five lines of february
echo "--- february.txt (first 5 lines)"
head -n 5 february.txt

# the last seven lines of march
echo "--- march.txt (last 7 lines)"
tail -n 7 march.txt

# lines, words and characters in each file
echo "--- Lines, words, characters"
wc -l -w -m january.txt february.txt march.txt

# put the three months together in one quarterly report and show it
cat january.txt february.txt march.txt > quarterly_report.txt
echo "--- quarterly_report.txt"
cat quarterly_report.txt
