#!/bin/bash
# Runs every networking command from the research and saves the real outputs in outputs/

cd "$(dirname "$0")"
mkdir -p outputs
cd outputs

# runs one command, shows it like a terminal prompt, and saves the output in a file
run() {
    local file="$1"; shift
    {
        echo "root@linux-lab:~# $*"
        timeout 90 bash -c "$*" 2>&1
        echo
    } >> "$file.txt"
}

rm -f ./*.txt

# two small services, so ss, netstat, nc and nmap have something to show
nc -lk 8080 > /dev/null 2>&1 &
LISTENER1=$!
nc -lk 9000 > /dev/null 2>&1 &
LISTENER2=$!
sleep 1

# ---------- part 1: basics ----------
run ip "ip addr show"
run ip "ip -brief addr"
run ip "ip link show eth0"
run ip "ip addr add 10.10.0.5/24 dev eth0"
run ip "ip -brief addr show eth0"
run ip "ip addr del 10.10.0.5/24 dev eth0"

run ifconfig "ifconfig"
run ifconfig "ifconfig eth0"

run hostname "hostname"
run hostname "hostname -I"
run hostname "hostname -f"

run ping "ping -c 4 8.8.8.8"
run ping "ping -c 3 -i 0.5 google.com"
run ping "ping -c 2 -W 1 10.255.255.1"

run traceroute "traceroute -n -m 12 8.8.8.8"
run traceroute "traceroute -n -I -m 12 8.8.8.8"

run mtr "mtr -r -n -c 5 8.8.8.8"

# ---------- part 2: diagnostics ----------
run ss "ss -tuln"
run ss "ss -tan"
run ss "ss -s"

run netstat "netstat -tuln"
run netstat "netstat -rn"
run netstat "netstat -i"

run nslookup "nslookup example.com"
run nslookup "nslookup -type=MX gmail.com"

run dig "dig example.com"
run dig "dig +short example.com"
run dig "dig +short MX gmail.com"
run dig "dig @1.1.1.1 example.com +noall +answer +stats"
run dig "dig -x 8.8.8.8 +short"

run host "host example.com"
run host "host -t MX gmail.com"
run host "host 8.8.8.8"

run curl "curl -sI https://example.com"
run curl "curl -s -o /dev/null -w 'status=%{http_code} time=%{time_total}s\n' https://example.com"

run wget "wget -O /tmp/page.html https://example.com"
run wget "wget --spider https://example.com"

run nc "nc -zv localhost 8080"
run nc "nc -zv localhost 8081"
run nc "nc -zv -w 3 example.com 80 443"

# ---------- part 3: advanced ----------
run tcpdump "(sleep 1; ping -c 3 8.8.8.8 > /dev/null) & tcpdump -i eth0 -n -c 6 icmp"

run ethtool "ethtool eth0"
run ethtool "ethtool -i eth0"
run ethtool "ethtool -S eth0"

run ip_route "ip route show"
run ip_route "ip route get 8.8.8.8"
run ip_route "ip route add 10.20.0.0/24 via \$(ip route | awk '/default/ {print \$3}')"
run ip_route "ip route show"
run ip_route "ip route del 10.20.0.0/24"

run arp "ping -c 1 \$(ip route | awk '/default/ {print \$3}') > /dev/null; arp -n"
run arp "ip neigh show"

run tracepath "tracepath -n -m 12 8.8.8.8"

run nmap "nmap localhost"
run nmap "nmap -p 22,8080,9000 localhost"
run nmap "nmap -sn \$(ip route | awk '/default/ {print \$3}')/30"

kill "$LISTENER1" "$LISTENER2" 2> /dev/null
echo "Saved $(ls ./*.txt | wc -l) output files in $(pwd)"
