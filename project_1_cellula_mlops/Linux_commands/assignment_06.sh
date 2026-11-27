#!/bin/bash
# Assignment 06 - Redirection and Command Pipelines

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# start fresh, summary.txt is appended to and would grow on every run
rm -rf PipelineLab

# a PipelineLab folder
mkdir -p PipelineLab
cd PipelineLab

# numbers 1 to 100, one per line
seq 1 100 > numbers.txt

# even numbers into even.txt
grep -E "[02468]$" numbers.txt > even.txt

# odd numbers into odd.txt
grep -E "[13579]$" numbers.txt > odd.txt

# count the lines of both files and append the results to summary.txt
wc -l even.txt >> summary.txt
wc -l odd.txt >> summary.txt
echo "--- summary.txt"
cat summary.txt

# error message from an invalid command goes into errors.log
not_a_real_command 2> errors.log
echo "--- errors.log"
cat errors.log

# the ten largest numbers using a pipeline
echo "--- Ten largest numbers"
sort -n -r numbers.txt | head -n 10
