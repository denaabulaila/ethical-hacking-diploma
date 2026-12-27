#!/usr/bin/env bash
# Open SET for the awareness exercise
# Tool: setoolkit | Chapter: 21
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
# shellcheck source=../lib/common.sh
. "$(dirname "${BASH_SOURCE[0]}")/../lib/common.sh"
banner 21 "Open SET for the awareness exercise"

need setoolkit set
note "Read and accept the tool's own terms yourself. Never imitate a real organisation."
note "Goal: see how a simulation is organised, then write the warning signs for users."
confirm "Is this for training inside your own lab?"
show as_root setoolkit
