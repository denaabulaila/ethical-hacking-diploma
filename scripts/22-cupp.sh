#!/usr/bin/env bash
# Why personal passwords are easy to guess
# Tool: cupp | Chapter: 22
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 22 "Why personal passwords are easy to guess"

need cupp
note "Enter INVENTED data only, for example: sara / 01012000. Files are saved in results/."
cd "$OUT" || exit 1
show cupp -i
