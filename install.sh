#!/usr/bin/env bash
# Installs the tools of the book from the official Kali repositories, by group
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
. "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

declare -A G=(
  [recon]="whois bind9-dnsutils theharvester python3-shodan whatweb libimage-exiftool-perl"
  [scan]="fping nmap exploitdb smbclient"
  [network]="wireshark tshark tcpdump ettercap-graphical bettercap websploit arpwatch"
  [wifi]="aircrack-ng tshark"
  [web]="burpsuite nikto gobuster ffuf zaproxy caido sqlmap docker.io docker-cli"
  [social]="beef-xss set"
  [passwords]="crunch cupp cewl hydra john hashcat fail2ban"
  [crypto]="openssl gnupg"
  [exploit]="metasploit-framework"
  [reverse]="binutils gcc radare2 ghidra yara"
  [privacy]="tor proxychains4"
  [defence]="ufw lynis rkhunter chkrootkit suricata"
)
ORDER="recon scan network wifi web social passwords crypto exploit reverse privacy defence"

if [ $# -eq 0 ]; then
  banner "8-9" "Install the tools"
  for g in $ORDER; do printf '  %-10s %s\n' "$g" "${G[$g]}"; done
  note "Usage: bash install.sh recon scan      or: bash install.sh all"
  exit 0
fi
grep -qi '^ID=kali' /etc/os-release || die "This installer is for Kali Linux."
[ "$1" = all ] && read -ra WANT <<< "$ORDER" || WANT=("$@")
PK=(curl python3)
for g in "${WANT[@]}"; do
  [ -n "${G[$g]:-}" ] || die "Unknown group: $g. Groups: $ORDER"
  read -ra p <<< "${G[$g]}"; PK+=("${p[@]}")
done
show as_root apt-get update || die "apt update failed. Check the internet connection."
note "apt shows the download size and asks you before it installs."
show as_root apt-get install "${PK[@]}" || die "Installation did not finish."
note "Done. Start with: bash lab.sh"
