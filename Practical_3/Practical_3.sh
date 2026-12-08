#!/bin/bash
# Practical 3: navigation, file manipulation, viewing, whereis and whatis
mkdir LabClass
cd LabClass
touch notes.txt data.csv
mkdir Docs
ls
ls -l
ls -a
ls -lh ~
cd Docs
cd ..
pwd

# file manipulation
echo 'Linux is an open source operating system' > notes.txt
echo 'Ubuntu is a Linux distribution' >> notes.txt
cat notes.txt
cp notes.txt backup.txt
mv backup.txt Docs/
ls Docs
mv notes.txt linux.txt
ls
rm data.csv
ls

# viewing parts of a file
seq 1 20 > numbers.txt
head -n 3 numbers.txt
tail -n 3 numbers.txt
wc -l numbers.txt

# locating commands
whereis ls
whereis gcc
which cp
type -a mv
whatis ls
