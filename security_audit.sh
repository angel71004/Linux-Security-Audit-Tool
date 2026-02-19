#!/bin/bash

# =====================================================
#  Linux Security Audit Tool
#  Author: Angel A
#  Description:
#  This script performs a basic security audit on a
#  Linux system to identify misconfigurations and
#  potential security risks.
# =====================================================

# -------------------------
# Color Definitions
# -------------------------
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
RESET="\e[0m"

# -------------------------
# Report Setup
# -------------------------
REPORT_DIR="reports"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
REPORT_FILE="$REPORT_DIR/security_report_$TIMESTAMP.txt"

# Create reports directory if it does not exist
mkdir -p $REPORT_DIR

# -------------------------
# Banner
# -------------------------
clear
echo -e "${BLUE}"
echo "========================================="
echo "      Linux Security Audit Tool"
echo "========================================="
echo -e "${RESET}"

# =====================================================
# FUNCTION DEFINITIONS
# =====================================================

# Check Open Ports
check_ports() {
    echo -e "${YELLOW}Checking Open Ports...${RESET}"
    echo "=== Open Ports ===" >> $REPORT_FILE
    ss -tuln | tee -a $REPORT_FILE
}

# Check Running Services
check_services() {
    echo -e "${YELLOW}Checking Running Services...${RESET}"
    echo "=== Running Services ===" >> $REPORT_FILE
    systemctl list-units --type=service --state=running | tee -a $REPORT_FILE
}

# Optimized SUID Scan
check_suid() {
    echo -e "${YELLOW}Checking SUID Files...${RESET}"
    echo "=== SUID Files ===" >> $REPORT_FILE

    find / -perm -4000 -type f \
    -not -path "/proc/*" \
    -not -path "/sys/*" \
    -not -path "/run/*" \
    2>/dev/null | tee -a $REPORT_FILE
}

# Check World-Writable Files
check_world_writable() {
    echo -e "${YELLOW}Checking World-Writable Files...${RESET}"
    echo "=== World Writable Files ===" >> $REPORT_FILE

    find / -type f -perm -0002 \
    -not -path "/proc/*" \
    -not -path "/sys/*" \
    -not -path "/run/*" \
    2>/dev/null | tee -a $REPORT_FILE
}

# Check Firewall Status
check_firewall() {
    echo -e "${YELLOW}Checking Firewall Status...${RESET}"
    echo "=== Firewall Status ===" >> $REPORT_FILE
    ufw status | tee -a $REPORT_FILE
}

# Check SSH Root Login Configuration
check_ssh_root() {
    echo -e "${YELLOW}Checking SSH Root Login Configuration...${RESET}"
    echo "=== SSH Root Login ===" >> $REPORT_FILE

    if grep -Ei "^PermitRootLogin" /etc/ssh/sshd_config >/dev/null; then
        grep -Ei "^PermitRootLogin" /etc/ssh/sshd_config | tee -a $REPORT_FILE
    else
        echo "PermitRootLogin not explicitly set" | tee -a $REPORT_FILE
    fi
}

# Check Password Policy
check_password_policy() {
    echo -e "${YELLOW}Checking Password Policy...${RESET}"
    echo "=== Password Policy ===" >> $REPORT_FILE

    if [ -f /etc/login.defs ]; then
        grep -E "PASS_MAX_DAYS|PASS_MIN_DAYS|PASS_WARN_AGE" /etc/login.defs | tee -a $REPORT_FILE
    else
        echo "Password policy file not found." | tee -a $REPORT_FILE
    fi
}

# Run Full Audit
run_full_audit() {
    echo "Linux Security Audit Report - $(date)" >> $REPORT_FILE
    check_ports
    check_services
    check_suid
    check_world_writable
    check_firewall
    check_ssh_root
    check_password_policy

    echo -e "${GREEN}"
    echo "========================================="
    echo "Audit Complete!"
    echo "Report saved to: $REPORT_FILE"
    echo "========================================="
    echo -e "${RESET}"
}

# =====================================================
# MENU
# =====================================================

echo "1) Run Full Security Audit"
echo "2) Check Open Ports"
echo "3) Check Running Services"
echo "4) Check SUID Files"
echo "5) Check World-Writable Files"
echo "6) Check Firewall Status"
echo "7) Check SSH Root Login"
echo "8) Check Password Policy"
echo "9) Exit"
echo ""

read -p "Select an option: " choice

case $choice in
    1) run_full_audit ;;
    2) check_ports ;;
    3) check_services ;;
    4) check_suid ;;
    5) check_world_writable ;;
    6) check_firewall ;;
    7) check_ssh_root ;;
    8) check_password_policy ;;
    9) exit 0 ;;
    *) echo -e "${RED}Invalid Option!${RESET}" ;;
esac
