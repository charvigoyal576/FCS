#!/bin/bash
# Practical 12: cloud-based VM (Google Compute Engine)
# --- run on your computer with the Cloud SDK installed ---
# gcloud compute instances create fcs-lab-vm \
#     --zone=asia-south1-a --machine-type=e2-micro \
#     --image-family=ubuntu-2404-lts-amd64 --image-project=ubuntu-os-cloud
# gcloud compute ssh fcs-lab-vm --zone=asia-south1-a
# (delete afterwards to avoid charges)
# gcloud compute instances delete fcs-lab-vm --zone=asia-south1-a

# --- run inside the VM (over SSH) ---
uname -a
cat /etc/os-release | head -n 2
df -h /
free -h
nproc
mkdir cloud_demo
cd cloud_demo
echo 'Hello from the virtual machine' > hello.txt
cat hello.txt
ls -l
