#!/bin/bash

sudo ufw allow from 127.0.0.1 to any port 3306  
sudo ufw allow from 192.168.32.55 to any port 3005  
sudo ufw reject 3005  
sudo ufw allow in on eth0 to any port 8099  
sudo ufw limit 6050:6055/tcp   

if [[ -n "$1" ]]; then  
    sudo ufw status verbose > "$1"
else
    sudo ufw status verbose
fi
