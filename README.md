# Hardened Linux Web Server Project 

This project demonstrates a secure implementation of a Web Server on **Fedora Linux**, focusing on network security and access control.

##  Technologies Used
- **OS:** Fedora Linux
- **Web Server:** Nginx
- **Security:** Firewalld, OpenSSH, SSH Keys
- **Networking:** TCP/IP, Port Management

##  Key Implementations

### 1. Web Server Configuration (Nginx)
- Configured Nginx to listen on a custom non-standard port (**8080**) instead of the default 80.
- Optimized `nginx.conf` for specific binding.

### 2. Security Hardening (Firewall)
- Implemented a **"Least Privilege"** firewall strategy.
- Blocked all incoming traffic by default.
- Explicitly allowed only:
  - Port `8080` (Web Traffic)
  - Port `22` (SSH Access)

### 3. Secure Access (SSH Keys)
- Generated **RSA 4096-bit** SSH Key pair.
- Disabled `PasswordAuthentication` in `sshd_config` to prevent Brute Force attacks.
- Enforced `PubkeyAuthentication` for secure login.

##  Repository Structure
- `nginx.conf`: The modified Nginx configuration file.
- `sshd_config`: The hardened SSH configuration (Password Auth disabled).
- `firewall_rules.sh`: Bash script showing the firewall commands used.

---
*Created by [Ismail Laakoubi]*
