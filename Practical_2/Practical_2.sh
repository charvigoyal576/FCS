#!/bin/bash
# Practical 2: execution of program, time stamping and Makefile
mkdir -p Program2 && cd Program2
cp ../Practical_2.c File1.c

# 1. compile and execute
gcc File1.c
./a.out
gcc File1.c -o hello
./hello
# compilation stages
# gcc -E File1.c ; gcc -S File1.c ; gcc -c File1.c ; gcc File1.c

# 2. time stamping
touch File2.txt
stat File2.txt
touch -a -t 202401151030.15 File2.txt
touch -m -t 202402201845.10 File2.txt
stat File2.txt

# 3. Makefile
cp -r ../makefile_project make_demo
cd make_demo
make
./app
make
touch greet.c
make
make clean
ls
