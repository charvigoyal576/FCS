#!/bin/bash
# Practical 9: command-line file management and help
mkdir Project
cd Project
touch report.txt notes.txt
echo 'Computer Science' > report.txt
ls -l
cp report.txt report_copy.txt
mv notes.txt ideas.txt
ls
cat report_copy.txt
rm report_copy.txt
ls

# help
ls --help | head -n 6
help pwd | head -n 3
type cd
cp --version | head -n 1
# man ls     (interactive)
whatis ls

# other operations
file report.txt
du -sh .
find . -name '*.txt'
grep -n 'Computer' report.txt
chmod 600 report.txt
ls -l report.txt
