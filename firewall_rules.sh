#!/bin/bash
# Firewall Hardening Script

# 1. Block broad port ranges (Security Best Practice)
sudo firewall-cmd --remove-port=1025-65535/tcp --permanent
sudo firewall-cmd --remove-port=1025-65535/udp --permanent

# 2. Allow only necessary services
sudo firewall-cmd --add-port=8080/tcp --permanent # Web Server
sudo firewall-cmd --add-service=ssh --permanent   # SSH Access

# 3. Reload Firewall
sudo firewall-cmd --reload
