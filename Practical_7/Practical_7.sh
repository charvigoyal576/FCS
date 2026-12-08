#!/bin/bash
# Practical 7: memory management commands and malloc/sbrk
free
free -h
free -m -t
grep -E 'MemTotal|MemFree|MemAvailable|SwapTotal' /proc/meminfo

vmstat
vmstat -s | head -n 6
vmstat 1 4

gcc mem1.c -o mem1
./mem1
gcc sbrk1.c -o sbrk1
./sbrk1
