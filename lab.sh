#!/usr/bin/env bash
# Menu for all training scripts
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
. "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

mapfile -t FILES < <(find "$ROOT/scripts" -name '*.sh' | sort)
list() {
  local i=0 f tool state t
  for f in "${FILES[@]}"; do
    i=$((i+1)); tool=$(sed -n 's/^# Tool: \(.*\) | Chapter.*/\1/p' "$f"); state=ok
    for t in $tool; do command -v "$t" >/dev/null || command -v "$t-client" >/dev/null || state=--; done
    printf ' %2d) [%s] %-21s %s\n' "$i" "$state" "$(basename "$f" .sh)" "$(sed -n '2s/^# //p' "$f")"
  done
}
case "${1:-}" in
  list) list; exit ;;
  "") ;;
  *) f="$ROOT/scripts/$1.sh"; [ -f "$f" ] || die "Unknown script: $1. See: bash lab.sh list"; shift; bash "$f" "$@"; exit ;;
esac
while :; do
  banner "4-30" "Training menu"
  list
  echo "  [--] = tool not installed yet (bash install.sh)"
  read -rp "Number, or q to quit: " n || exit 0
  [ "$n" = q ] && exit 0
  [[ "$n" =~ ^[0-9]+$ ]] && [ $((10#$n)) -ge 1 ] && [ $((10#$n)) -le ${#FILES[@]} ] || { note "Choose a number from the list."; continue; }
  read -rp "Options (Enter = default training target): " -a args || true
  bash "${FILES[$((10#$n-1))]}" ${args[@]+"${args[@]}"}
  read -rp "Press Enter for the menu " _ || exit 0
done
