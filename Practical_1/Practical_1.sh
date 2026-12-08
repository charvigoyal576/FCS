#!/bin/bash
# Practical 1: Installation, configuration & customisation of Linux; introduction to GCC
# (Step 1 below is run in Windows PowerShell as Administrator, not in Ubuntu)
# wsl --install -d Ubuntu

sudo apt update
sudo apt upgrade -y

# verify Ubuntu
cat /etc/os-release | head -4
uname -m

# install and verify GCC
sudo apt install build-essential -y
gcc --version
which gcc
gcc -v 2>&1 | tail -1
make --version | head -1
git --version

# customisation
echo "alias ll='ls -alF'" >> ~/.bashrc
echo 'export EDITOR=nano' >> ~/.bashrc
tail -n 2 ~/.bashrc
alias ll='ls -alF'
ll
export EDITOR=nano
echo $EDITOR
TZ=Asia/Kolkata date
# sudo adduser username      # creates a new user
