#!/bin/bash
# Assignment 04 - Finding Specific Files

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

# start fresh every time so the results are the same on each run
rm -rf ProjectFiles

# a ProjectFiles folder with Backup, Config and Scripts inside
mkdir -p ProjectFiles/Backup ProjectFiles/Config ProjectFiles/Scripts
cd ProjectFiles

# twenty files with txt, log, conf, sh and csv extensions
touch notes.txt todo.txt readme.txt changelog.txt
touch app.log system.log access.log error.log
touch server.conf database.conf network.conf app.conf
touch start.sh stop.sh deploy.sh backup.sh
touch users.csv sales.csv products.csv orders.csv

# some content, so a few files are bigger than 1KB and the logs have ERROR lines
for i in $(seq 1 60); do echo "2026-11-27 10:$((i % 60)) INFO request $i served in $((i * 3)) ms"; done > access.log
for i in $(seq 1 40); do echo "$i,customer_$i,$((i * 25)).00"; done > sales.csv
printf "INFO app started\nERROR could not connect to database\nINFO retrying\nERROR timeout after 30s\n" > app.log
printf "INFO disk check ok\nWARNING disk 85%% full\nERROR disk write failed\n" > system.log
printf "ERROR permission denied for user guest\n" > error.log
echo "port=8080" > server.conf

# spread some of the files across the three folders
mv database.conf network.conf app.conf Config/
mv start.sh stop.sh deploy.sh backup.sh Scripts/
mv changelog.txt error.log Backup/
cp server.conf Config/server.conf
cp server.conf Backup/server.conf

# all files ending with .txt
echo "--- Files ending with .txt"
find . -name "*.txt"

# every file named server.conf
echo "--- Every server.conf"
find . -name "server.conf"

# files larger than 1KB
echo "--- Files larger than 1KB"
find . -type f -size +1k

# the word ERROR inside all log files, saved into errors.txt
grep -rn --include="*.log" "ERROR" . > errors.txt
echo "--- errors.txt"
cat errors.txt

echo "--- Final structure"
tree
