#!/bin/bash
# Practical 13: examine the virtualized environment from inside the guest VM
# (VM creation itself is done in the VirtualBox GUI: New > Ubuntu 64-bit, 2048 MB, 2 CPU, 25 GB VDI)
lscpu | grep -E 'Architecture|^CPU\(s\)|Model name|Hypervisor|Virtualization type'
free -h | head -n 2
df -h / | tail -n 1
