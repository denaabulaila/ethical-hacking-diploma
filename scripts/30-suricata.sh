#!/usr/bin/env bash
# Detect a port scan in a training capture (defence)
# Tool: suricata | Chapter: 30
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 30 "Detect a port scan in a training capture (defence)"

need suricata
D="$OUT/suricata"; mkdir -p "$D"; rm -f "$D"/*
R="$OUT/lab-count.rules"; sed '/possible SYN scan/s/count 50/count 10/' "$LABS/local.rules" > "$R"
[ -r /etc/suricata/suricata.yaml ] || die "Cannot read /etc/suricata/suricata.yaml (try with sudo)"
show suricata -r "$LABS/syn_scan.pcap" -S "$R" -k none -l "$D"
note "Alerts:"; cat "$D/fast.log"
note "The limit is 10 here and 50 in local.rules. Which one suits a real network, and why?"
