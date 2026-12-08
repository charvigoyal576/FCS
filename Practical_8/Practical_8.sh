#!/bin/bash
# Practical 8: version control and fundamental Git operations
git --version
git config --global user.name "Charvi Goyal"
git config --global user.email "charvi@example.com"
git config --global init.defaultBranch main
git config --list | grep user

mkdir fcs-repo
cd fcs-repo
git init
echo 'Fundamentals of Computer Science Lab' > readme.txt
git status

git add readme.txt
git status -s
git commit -m "Add readme file"
git log --oneline

echo 'Practical File - Charvi Goyal' >> readme.txt
echo 'print("hello")' > hello.py
git status -s
git diff
git add .
git commit -m "Update readme and add hello.py"
git log --oneline
git log -n 1
