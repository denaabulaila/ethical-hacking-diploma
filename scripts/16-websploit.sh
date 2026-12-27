#!/usr/bin/env bash
# Start the WebSploit console with the chapter steps
# Tool: websploit | Chapter: 16
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 16 "Start the WebSploit console with the chapter steps"

need websploit
note "Inside the console:  show  |  use scan_network  |  options  |  execute  |  back"
note "Set the interface to your host-only card before you execute anything."
confirm "Is this machine connected only to your isolated lab network?"
show as_root websploit
