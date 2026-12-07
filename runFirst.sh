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
locate *.zip >> $output;
locate *.mp4 >> $output;
locate *.mp3 >> $output;
locate *.ogg >> $output;
locate *.png >> $output;
locate *.jpg >> $output;

