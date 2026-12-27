# Author: Dena Abu Laila - github.com/denaabulaila
import re, sys
from collections import Counter

PATTERN = re.compile(r"LOGIN (SUCCESS|FAILED) user=(\S+) ip=(\S+)")
THRESHOLD = 3

def analyze(path):
    failed, alerts = Counter(), []
    with open(path, encoding="utf-8") as log:
        for number, line in enumerate(log, 1):
            match = PATTERN.search(line)
            if not match:
                continue
            result, user, ip = match.groups()
            if result == "FAILED":
                failed[ip] += 1
            elif failed[ip] >= THRESHOLD:
                alerts.append(f"line {number}: {user} logged in from {ip} "
                              f"after {failed[ip]} failures")
    return failed, alerts

if __name__ == "__main__":
    try:
        failed, alerts = analyze(sys.argv[1] if len(sys.argv) > 1 else "auth.log")
    except FileNotFoundError:
        sys.exit("Log file not found")
    for ip, count in failed.most_common():
        level = "HIGH" if count >= THRESHOLD else "normal"
        print(f"{ip:<16} failed={count}  risk={level}")
    for alert in alerts:
        print("ALERT:", alert)