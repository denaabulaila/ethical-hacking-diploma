#!/usr/bin/env bash
# Block repeated SSH guesses (defence)
# Tool: fail2ban | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "Block repeated SSH guesses (defence)"

need fail2ban-client fail2ban
J=/etc/fail2ban/jail.d/lab-sshd.local
note "Usage: $ME [--apply | --remove]   (without an option nothing is changed)"
case "${1:-}" in
  --apply) confirm "Write $J and restart fail2ban on THIS machine?"
    printf '[sshd]\nenabled = true\nbackend = systemd\nmaxretry = 5\nfindtime = 10m\nbantime = 15m\n' | as_root tee "$J"
    show as_root systemctl restart fail2ban; sleep 2 ;;
  --remove) show as_root rm -f "$J"; show as_root systemctl restart fail2ban; sleep 2 ;;
esac
if systemctl is-active -q fail2ban; then show as_root fail2ban-client status
else note "fail2ban is not running. Start it with: bash scripts/22-fail2ban.sh --apply"; fi
