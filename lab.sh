#!/usr/bin/env bash
# Menu for all training scripts
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
. "$(dirname "${BASH_SOURCE[0]}")/lib/common.sh"

if [ -t 1 ]; then C=$'\e[36m'; G=$'\e[32m'; W=$'\e[1;97m'; D=$'\e[90m'; else C=; G=; W=; D=; fi
DONE="$OUT/.done"; touch "$DONE"

# title | install groups | scripts
TOPICS=(
  "Reconnaissance|recon|12-whois 12-dig 12-whatweb 12-theharvester 12-exiftool 12-shodan"
  "Scanning and enumeration|scan|13-fping 13-nmap 14-nse 14-smbclient 13-searchsploit"
  "Networks and Wi-Fi|network wifi|15-wireshark 15-tshark 15-tcpdump 16-ettercap 16-bettercap 16-websploit 17-aircrack 17-monitor-mode"
  "Web applications|web|18-gobuster 18-ffuf 18-nikto 18-burp 19-caido 18-zap 20-sqlmap 19-juice-shop"
  "Passwords|passwords|22-crunch 22-cupp 22-cewl 22-john 22-hashcat 22-hydra"
  "Exploitation and social engineering|exploit social|24-metasploit 21-beef 21-set"
  "Malware analysis|reverse|27-strings 27-yara 27-radare2 27-ghidra"
  "Cryptography and privacy|crypto privacy|23-openssl 23-gpg 28-tor 28-proxychains"
  "Defence and detection|defence passwords network|16-arp-watch 17-wifi-detect 30-suricata 04-ufw 22-fail2ban 25-lynis 26-persistence-check 26-rkhunter 26-chkrootkit"
)
START="12-whatweb 13-nmap 15-wireshark 22-john 30-suricata"

desc()  { sed -n '2s/^# //p' "$ROOT/scripts/$1.sh"; }
ready() {
  local t
  for t in $(sed -n 's/^# Tool: \(.*\) | Chapter.*/\1/p' "$ROOT/scripts/$1.sh"); do
    command -v "$t" >/dev/null || command -v "$t-client" >/dev/null || return 1
  done
}
is_done() { grep -qx "$1" "$DONE"; }

show_items() {   # numbered lines for the names given
  local i=0 s mark
  for s in "$@"; do
    i=$((i+1))
    if is_done "$s"; then mark="$G done $N"; elif ready "$s"; then mark="$C ready$N"; else mark="$D  --  $N"; fi
    printf '  %s%2d%s  %s  %s%-21s%s %s\n' "$Y" "$i" "$N" "$mark" "$W" "$s" "$N" "$(desc "$s")"
  done
}

run_item() {
  local s=$1 a="" args=()
  printf '\n%s%s%s  %s\n' "$W" "$s" "$N" "$(desc "$s")"
  if ! ready "$s"; then note "Tool not installed yet. Install this tool only? apt shows the size first."
    read -rp "Type yes to install, or Enter to go back: " a || true
    [ "$a" = yes ] && bash "$ROOT/scripts/$s.sh" --install; return; fi
  read -rp "Options (Enter = default training target, --help = usage): " -a args || true
  if bash "$ROOT/scripts/$s.sh" ${args[@]+"${args[@]}"}; then
    is_done "$s" || echo "$s" >> "$DONE"
  fi
  read -rp "Press Enter to go back " _ || exit 0
}

pick() {   # title, install groups, names...
  local title=$1 inst=$2 n; shift 2
  while :; do
    printf '\n%s== %s ==%s\n' "$B" "$title" "$N"
    show_items "$@"
    [ "$inst" = - ] || printf '  %sInstall these tools: bash install.sh %s%s\n' "$D" "$inst" "$N"
    read -rp "Script number, or Enter to go back: " n || exit 0
    [ -n "$n" ] || return
    if [[ "$n" =~ ^[0-9]{1,2}$ ]] && [ $((10#$n)) -ge 1 ] && [ $((10#$n)) -le $# ]; then run_item "${!n}" "${inst/#-/all}"
    else note "Choose a number from the list."; fi
  done
}

all_names() { local t; for t in "${TOPICS[@]}"; do printf '%s\n' ${t##*|}; done; }

case "${1:-}" in
  list) mapfile -t A < <(all_names | sort); show_items "${A[@]}"; exit ;;
  "") ;;
  *) f="$ROOT/scripts/$1.sh"; [ -f "$f" ] || die "Unknown script: $1. See: bash lab.sh list"; shift; bash "$f" "$@"; exit ;;
esac

while :; do
  total=$(all_names | wc -l); finished=$(sort -u "$DONE" | wc -l); filled=$((finished*30/total))
  banner "4-30" "Training menu"
  bar=$(printf '%*s' "$filled" ''); rest=$(printf '%*s' $((30-filled)) '')
  printf '  Progress %s%s%s%s%s  %d of %d\n\n' "$G" "${bar// /#}" "$D" "${rest// /.}" "$N" "$finished" "$total"
  printf '  %s s%s  %sStart here: five scripts for beginners%s\n' "$Y" "$N" "$W" "$N"
  i=0
  for t in "${TOPICS[@]}"; do
    i=$((i+1)); IFS='|' read -r title _ names <<< "$t"; read -ra A <<< "$names"
    printf '  %s%2d%s  %-38s %s%d scripts%s\n' "$Y" "$i" "$N" "$title" "$D" "${#A[@]}" "$N"
  done
  read -rp "Topic number, a word to search (example: wifi), or q to quit: " n || exit 0
  case "$n" in
    q) exit 0 ;;
    "") ;;
    s) read -ra A <<< "$START"; pick "Start here" - "${A[@]}" ;;
    [1-9]) IFS='|' read -r title inst names <<< "${TOPICS[$((n-1))]}"; read -ra A <<< "$names"; pick "$title" "$inst" "${A[@]}" ;;
    *) A=()
       while read -r s; do printf '%s %s\n' "$s" "$(desc "$s")" | tr -d '-' | grep -qiF -- "$(tr -d '-' <<< "$n")" && A+=("$s"); done < <(all_names)
       if [ ${#A[@]} -gt 0 ]; then pick "Search: $n" - "${A[@]}"; else note "Nothing found for: $n"; fi ;;
  esac
done
