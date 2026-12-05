#!/bin/sh
# Local verification: run main.ts twice and require byte-identical output,
# then check the gate (UTF-8 text, 1-180 characters, not only whitespace).
set -e
cd "$(dirname "$0")"
node main.ts /tmp/roast-a.txt
node main.ts /tmp/roast-b.txt
cmp /tmp/roast-a.txt /tmp/roast-b.txt && echo "deterministic: identical"
LEN=$(wc -m < /tmp/roast-a.txt)
echo "chars (incl. trailing newline if any): $LEN"
[ "$LEN" -ge 1 ] && [ "$LEN" -le 180 ] || { echo "FAIL: entry length out of gate"; exit 1; }
[ -n "$(tr -d '[:space:]' < /tmp/roast-a.txt)" ] || { echo "FAIL: entry is only whitespace"; exit 1; }
cat /tmp/roast-a.txt
echo "verify OK"
