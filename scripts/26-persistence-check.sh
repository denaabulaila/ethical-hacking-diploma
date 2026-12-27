#!/usr/bin/env bash
# Look for persistence on this machine (read only)
# Tool: rkhunter chkrootkit | Chapter: 26
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 26 "Look for persistence on this machine (read only)"

note "Scheduled jobs"; ls -l /etc/cron.d /var/spool/cron/crontabs 2>/dev/null; crontab -l 2>/dev/null
note "Services enabled at boot"; systemctl list-unit-files --type=service --state=enabled --no-pager 2>/dev/null | head -n 40
note "Timers"; systemctl list-timers --all --no-pager 2>/dev/null
note "SSH keys that may log in to this account"; [ -s "$HOME/.ssh/authorized_keys" ] && ssh-keygen -lf "$HOME/.ssh/authorized_keys" || echo none
note "SUID programs"; find / -xdev -perm -4000 -type f 2>/dev/null
if command -v rkhunter >/dev/null; then show as_root rkhunter --check --sk --rwo; else note "Optional: sudo apt install rkhunter"; fi
if command -v chkrootkit >/dev/null; then show as_root chkrootkit -q; else note "Optional: sudo apt install chkrootkit"; fi
note "Every warning needs checking. A clean result is not a guarantee."
