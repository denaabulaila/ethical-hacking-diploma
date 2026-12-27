#!/usr/bin/env bash
# Switch YOUR adapter to monitor mode and back
# Tool: airmon-ng | Chapter: 17
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 17 "Switch YOUR adapter to monitor mode and back"

need airmon-ng aircrack-ng
case "${1:-}" in
  start) [ -n "${2:-}" ] || die "Usage: $ME start wlan0"
         confirm "This disconnects Wi-Fi on $2. Continue?"
         show as_root airmon-ng start "$2" ;;
  stop)  [ -n "${2:-}" ] || die "Usage: $ME stop wlan0mon"
         show as_root airmon-ng stop "$2"; note "If Wi-Fi does not return: sudo systemctl restart NetworkManager" ;;
  *)     show as_root airmon-ng; note "Usage: $ME start wlan0   |   $ME stop wlan0mon" ;;
esac
