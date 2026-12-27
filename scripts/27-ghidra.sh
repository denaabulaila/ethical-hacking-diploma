#!/usr/bin/env bash
# Build the training program and open Ghidra
# Tool: ghidra | Chapter: 27
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 27 "Build the training program and open Ghidra"

need ghidra
build_check
note "In Ghidra: File > New Project, then import $BIN"
note "Find check_code and recover the secret without reading check.c."
show ghidra
