#!/bin/bash
# Practical 14: system performance monitoring
sudo apt install -y htop sysstat

top -b -n 1 -w 96 -u $USER | head -n 14
vmstat 1 5
vmstat -d | head -n 5
free -h

# monitor a CPU-intensive background process
yes > /dev/null &
ps -u $USER -o pid,pcpu,pmem,vsz,rss,comm --sort=-pcpu | head -n 4
top -b -n 1 -w 96 -u $USER | head -n 9 | tail -n 3
kill %1
ps -u $USER -o pid,pcpu,pmem,vsz,rss,comm --sort=-pmem | head -n 4

# interactive tools
# htop
# iostat -x 1
