#!/usr/bin/env bash
# Practise with Burp Suite on the local vulnerable app
# Tool: burpsuite | Chapter: 18
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 18 "Practise with Burp Suite on the local vulnerable app"

need burpsuite
start_app
note "In Burp: Proxy > Open browser, then visit $APP/user?q=1"
note "Send the request to Repeater and change q. Keep this window open."
show burpsuite
