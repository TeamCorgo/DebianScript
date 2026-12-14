#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

# POSIX-compatible root check
if [ "$(id -u)" -ne 0 ]; then
    whiptail --title "Permission Denied" --msgbox "You must run this script as root!" 8 40
    exit 1
fi

# Disable ipv6, force ipv4
echo "Acquire::ForceIPv4 \"true\";" >> /etc/apt/apt.conf.d/99force-ipv4
apt update
apt install -y curl fastfetch fail2ban dialog whiptail nano
cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
systemctl enable fail2ban --now

# Clear the old configs
sed -i '/#--CUSTOM--/,$d' "/root/.bashrc"

# Backup the default (.bashrc) once
if [ ! -f "/root/.bashrcbk" ]; then
    cp /root/.bashrc /root/.bashrcbk
fi

# Customize root shell
cat <<'EOF' | tee -a /root/.bashrc > /dev/null

#--CUSTOM--
#--COLORS--
PS1='\[\033[1;36m\]\u\[\033[1;31m\]@\[\033[1;32m\]\h:\[\033[1;35m\]\w\[\033[1;31m\]\$\[\033[0m\] '

#--FASTFETCH--
if [ -x /usr/bin/pveversion ]; then
    # Proxmox VE
    fastfetch --logo-color-2 yellow
elif [ -x /usr/sbin/proxmox-backup-manager ]; then
    # Proxmox Backup Server
    fastfetch --logo proxmox --logo-color-2 cyan
elif grep -qi '^ID=debian' /etc/os-release; then
    # Debian
    fastfetch --logo-color-2 red
else
    # Everything else
    fastfetch
fi
EOF

# Refresh .bashrc for root
source ~/.bashrc


