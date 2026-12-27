#!/usr/bin/env bash
# Test the training Wi-Fi password offline
# Tool: aircrack-ng | Chapter: 17
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 17 "Test the training Wi-Fi password offline"

need aircrack-ng
W="$OUT/wifi-words.txt"
{ cat "$LABS/small.txt"; echo; printf '%s\n' labpass2024 labpass2025 labpass2026 labpass2027; } > "$W"
note "File only: no wireless card is needed and nothing is transmitted."
show aircrack-ng -a 2 -e Lab-WiFi -w "$W" "$LABS/wifi_attacks.pcap"
note "Why does WPA3-SAE stop this kind of offline guessing?"
