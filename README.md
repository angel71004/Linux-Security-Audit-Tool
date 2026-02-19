# Linux Security Audit Tool 🛡

## Overview
The Linux Security Audit Tool is a Bash-based security auditing script designed to identify common misconfigurations and security risks in Linux systems.

This tool simulates real-world system hardening and security assessments performed by Blue Team analysts.

---

## Features

- Open Port Detection
- Running Services Enumeration
- SUID Binary Detection
- World-Writable File Detection
- Firewall Status Check
- SSH Root Login Configuration Check
- Password Policy Audit
- Report Generation with Timestamp
- Menu-Driven Interface
- Colored CLI Output

---

## Technologies Used

- Bash Scripting
- Linux System Commands
- Systemctl
- UFW
- Find
- Grep

---

## How to Run

```bash
chmod +x security_audit.sh
sudo ./security_audit.sh


---

## Sample Output

## Screenshot

![Security Audit Tool](screenshot.png)




After running the tool, a security report will be generated inside:


The report contains detailed information about:

- Open ports
- Running services
- SUID binaries
- World-writable files
- Firewall status
- SSH root login configuration
- Password policy settings

---

## Project Structure


---

## How It Works

The script performs the following checks:

1. Enumerates open TCP/UDP ports using `ss`
2. Lists active system services using `systemctl`
3. Identifies SUID binaries that may allow privilege escalation
4. Detects world-writable files that could pose security risks
5. Verifies firewall status using `ufw`
6. Checks SSH root login configuration
7. Reviews password policy settings from `/etc/login.defs`

Each scan result is displayed in the terminal and saved to a timestamped report file.

---

## Author

Angel A  
Cybersecurity Enthusiast  
Blue Team & Linux Security Focus
