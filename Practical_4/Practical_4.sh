#!/bin/bash
# Practical 4: directory-oriented commands
pwd
mkdir Parent
mkdir -v Child1 Child2
mkdir -p Parent/Sub1/Sub2
ls -R Parent
cd Parent/Sub1/Sub2
pwd
cd ..
pwd
cd ~
pwd

# removing directories
mkdir -p Demo/A/B
cd Demo
cd A/B
pwd
cd -
rmdir A            # fails: directory not empty
rmdir -v A/B
rmdir -p -v A
ls
cd ..
rmdir Demo
ls
