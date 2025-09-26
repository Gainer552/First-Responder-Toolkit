#!/usr/bin/env bash
set -euo pipefail

echo "=== System Information ==="
uname -a
echo

echo "=== Running Processes ==="
ps aux
echo

echo "=== Network Connections ==="
ss -tulpn || netstat -tulpn
echo

echo "=== User Sessions ==="
who
last -n 10
echo

echo "=== Kernel Modules ==="
lsmod
echo

echo "=== Shell History Files ==="
for f in /home/*/.bash_history /root/.bash_history; do
  [[ -f $f ]] && { echo "--- $f ---"; tail -n 20 "$f"; }
done
echo

echo "=== Services and Startup Scripts ==="
systemctl list-unit-files --type=service --state=enabled || true
ls -1 /etc/rc*.d/ 2>/dev/null || true
echo