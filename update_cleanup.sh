#!/usr/bin/env bash
# update_cleanup.sh - update system packages and clean apt cache (Debian/Ubuntu)
# Run as root or with sudo
if [ "$(id -u)" -ne 0 ]; then
  echo "Please run as root or with sudo"
  exit 1
fi
echo "Updating package lists..."
apt update -y
echo "Upgrading packages..."
apt upgrade -y
echo "Removing unnecessary packages..."
apt autoremove -y
apt autoclean -y
echo "Update and cleanup complete."
