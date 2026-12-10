#!/usr/bin/env bash
sudo echo "deb https://deb.debian.org/debian bookworm main" | sudo tee /etc/apt/sources.list.d/custom-repo.list;
sudo echo "deb https://deb.debian.org/debian bookworm-updates main" | sudo tee -a /etc/apt/sources.list.d/custom-repo.list; 
sudo echo "deb https://security.debian.org/debian-security bookworm-security main" | sudo tee -a /etc/apt/sources.list.d/custom-repo.list;
printf "type in the name of the output file";
printf "\n";
read output;
getent passwd | grep "home" > $output;
printf "sudo members" >> $output;
printf "\n" >> $output;
sudo apt install members;
sudo apt install ufw;
sudo apt install libpam-pwquality;
members sudo >> $output;
sudo chmod 640 /etc/shadow;
printf "\n" >> $output;
printf "files here may not be allowed" >> $output;
printf "\n" >> $output;
sudo locate '*.zip' >> $output;
sudo locate '*.mp4' >> $output;
sudo locate '*.mp3' >> $output;
sudo locate '*.ogg' >> $output;
sudo locate '*.png' >> $output;
sudo locate '*.jpg' >> $output;
sudo locate '*.py' >> $output;

sudo touch /usr/share/pam-configs/faillock
sudo touch /usr/share/pam-configs/faillock_reset
sudo touch /usr/share/pam-configs/faillock_notify
sudo echo "Name: Lockout on failed logins" | sudo tee /usr/share/pam-configs/faillock
sudo echo "Default: no" | sudo tee -a  /usr/share/pam-configs/faillock
sudo echo "Priority: 0" | sudo tee -a  /usr/share/pam-configs/faillock
sudo echo "Auth-Type: Primary" | sudo tee -a  /usr/share/pam-configs/faillock
sudo echo "Auth:" | sudo tee -a  /usr/share/pam-configs/faillock
sudo echo "[default=die] pam_faillock.so authfail" | sudo tee -a  /usr/share/pam-configs/faillock

