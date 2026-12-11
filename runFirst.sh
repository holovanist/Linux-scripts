#!/usr/bin/env bash
printf "type in the name of the output file";
printf "\n";
read output;
getent passwd | grep "home" > $output;
printf "sudo members" >> $output;
printf "\n" >> $output;
members sudo >> $output;
sudo chmod 640 /etc/shadow;
sudo passwd -l root
printf "\n" >> $output;
printf "CronTab" >> $output;
for user in $(getent passwd | cut -f1 -d: ); do echo $user; sudo crontab -u $user -l; done >> output.txt;

sudo touch /usr/share/pam-configs/faillock;
sudo touch /usr/share/pam-configs/faillock_reset;
sudo touch /usr/share/pam-configs/faillock_notify;
sudo echo "Name: Lockout on failed logins" | sudo tee /usr/share/pam-configs/faillock;
sudo echo "Default: no" | sudo tee -a  /usr/share/pam-configs/faillock;
sudo echo "Priority: 0" | sudo tee -a  /usr/share/pam-configs/faillock;
sudo echo "Auth-Type: Primary" | sudo tee -a  /usr/share/pam-configs/faillock;
sudo echo "Auth:" | sudo tee -a  /usr/share/pam-configs/faillock;
sudo echo "[default=die] pam_faillock.so authfail" | sudo tee -a  /usr/share/pam-configs/faillock;

sudo echo "Name: Reset lockut on success" | sudo tee /usr/share/pam-configs/faillock_reset;
sudo echo "Default: no" | sudo tee -a  /usr/share/pam-configs/faillock_reset;
sudo echo "Priority: 0" | sudo tee -a  /usr/share/pam-configs/faillock_reset;
sudo echo "Auth-Type: Additional" | sudo tee -a  /usr/share/pam-configs/faillock_reset;
sudo echo "Auth:" | sudo tee -a  /usr/share/pam-configs/faillock_reset;
sudo echo "required pam_faillock.so authsucc" | sudo tee -a  /usr/share/pam-configs/faillock_reset;

sudo echo "Name: Notify on account lockout" | sudo tee /usr/share/pam-configs/faillock_notify;
sudo echo "Default: no" | sudo tee -a  /usr/share/pam-configs/faillock_notify;
sudo echo "Priority: 1024" | sudo tee -a  /usr/share/pam-configs/faillock_notify;
sudo echo "Auth-Type: Primary" | sudo tee -a  /usr/share/pam-configs/faillock_notify;
sudo echo "Auth:" | sudo tee -a  /usr/share/pam-configs/faillock_notify;
sudo echo "requisite pam_faillock.so preauth" | sudo tee -a  /usr/share/pam-configs/faillock_notify;

sudo ufw deny 20;
sudo ufw deny 21;
sudo ufw deny 23;
sudo ufw logging on;
printf "\n";
printf "FIREWALL APPS" >> $output;
printf "\n";
sudo ufw applist >> $output;
printf "all active listening ports" $output;
ss -antp >> $output;
netstat -antpu >> $output;
printf "\n";
printf "ALL SERVICES";
service --status-all >> $output;
printf "\n";
printf "ALL PROCCESSES";
printf "\n";
ps aux >> $output;

