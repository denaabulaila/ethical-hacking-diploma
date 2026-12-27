#!/usr/bin/env bash
# Disassemble the training program with radare2
# Tool: r2 | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 27 "Disassemble the training program with radare2"

need r2 radare2
build_check
show r2 -q -e scr.color=0 -c 'aaa; afl~check_code; pdf @ sym.check_code' "$BIN"
