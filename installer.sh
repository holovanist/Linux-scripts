#!/usr/bin/env bash
sudo echo "deb https://deb.debian.org/debian bookworm main" | sudo tee /etc/apt/sources.list.d/custom-repo.list;
sudo echo "deb https://deb.debian.org/debian bookworm-updates main" | sudo tee -a /etc/apt/sources.list.d/custom-repo.list; 
sudo echo "deb https://security.debian.org/debian-security bookworm-security main" | sudo tee -a /etc/apt/sources.list.d/custom-repo.list;
sudo apt install members;
sudo apt install ufw;
sudo apt install libpam-pwquality;
sudo apt install net-tools;
