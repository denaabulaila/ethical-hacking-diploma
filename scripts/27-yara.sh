#!/usr/bin/env bash
# Match the training sample with a YARA rule
# Tool: yara | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 27 "Match the training sample with a YARA rule"

need yara
show yara -s "$LABS/lab.yar" "${1:-$LABS/sample.bin}"
note "False-positive test on system programs (no output is good):"
show yara -r "$LABS/lab.yar" /usr/bin
