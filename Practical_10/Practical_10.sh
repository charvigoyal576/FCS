#!/bin/bash
# Practical 10: GitHub repository and synchronising local / remote repositories
# (a bare repository is used as the remote; replace the path with your GitHub URL, e.g.
#  git clone https://github.com/username/fcs-lab.git)

git init --bare ~/remote/fcs-lab.git
git clone ~/remote/fcs-lab.git fcs-lab
cd fcs-lab
echo '# FCS Lab' > README.md
git add README.md
git commit -m "Initial commit"
git branch -M main
git push -u origin main
git remote -v
git status

# second copy: push a change, then pull it in the first copy
cd ~
git clone ~/remote/fcs-lab.git fcs-lab-copy
cd fcs-lab-copy
echo 'Program 10 completed' >> README.md
git commit -am "Update README"
git push
cd ../fcs-lab
git pull
git log --oneline
cat README.md

# branching and merging
git checkout -b feature1
echo 'new feature' > feature.txt
git add feature.txt
git commit -m "Add feature file"
git branch
git checkout main
git merge feature1
git push
git log --oneline
