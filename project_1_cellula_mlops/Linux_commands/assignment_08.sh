#!/bin/bash
# Assignment 08 - Process Monitoring and Control

cd "$(dirname "$0")"
mkdir -p workspace
cd workspace

rm -rf ProcessLab
mkdir -p ProcessLab
cd ProcessLab

# three scripts that print their name and the time every five seconds, forever
for n in 1 2 3; do
    cat > process$n.sh << EOF
#!/bin/bash
while true; do
    echo "process$n.sh - \$(date '+%H:%M:%S')"
    sleep 5
done
EOF
done

# run all three in the background and save their PIDs into processes.txt
bash process1.sh > process1.log &
echo $! > processes.txt
bash process2.sh > process2.log &
echo $! >> processes.txt
bash process3.sh > process3.log &
echo $! >> processes.txt

echo "--- processes.txt"
cat processes.txt

PID1=$(sed -n 1p processes.txt)
PID2=$(sed -n 2p processes.txt)
PID3=$(sed -n 3p processes.txt)

# give them time to print a few lines
sleep 11

# all running processes related to the scripts
echo "--- Running processes"
ps -ef | grep "[p]rocess[123].sh"

# their resource usage
echo "--- Resource usage"
ps -o pid,%cpu,%mem,etime,cmd -p "$PID1,$PID2,$PID3"

echo "--- What they printed so far"
cat process1.log process2.log process3.log

# stop process2.sh using its PID
kill "$PID2"
sleep 1

# check that the other two are still running
echo "--- After killing process2.sh ($PID2)"
ps -o pid,cmd -p "$PID1,$PID2,$PID3"

# stop the remaining two
kill "$PID1" "$PID3"
sleep 1

# confirm all three have stopped
echo "--- After killing all of them"
if ps -p "$PID1,$PID2,$PID3" > /dev/null; then
    echo "some processes are still running"
else
    echo "all three processes have stopped"
fi
