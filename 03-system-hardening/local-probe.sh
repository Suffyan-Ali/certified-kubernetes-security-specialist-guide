#!/usr/bin/env bash
set -euo pipefail
umask 077
tmp=$(mktemp -d)
pid=''
cleanup() {
  if [[ -n "$pid" ]]; then kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; fi
  rm -f -- "$tmp/index.html" "$tmp/http.log"
  rmdir -- "$tmp"
}
trap cleanup EXIT
printf 'lab-only\n' > "$tmp/index.html"
python3 -u -m http.server 0 --bind 127.0.0.1 --directory "$tmp" >"$tmp/http.log" 2>&1 &
pid=$!
for attempt in {1..50}; do
  if grep -q 'Serving HTTP' "$tmp/http.log"; then break; fi
  sleep 0.1
done
port=$(sed -nE 's/.* port ([0-9]+) .*/\1/p' "$tmp/http.log" | head -1)
[[ "$port" =~ ^[0-9]+$ ]]
curl --noproxy '*' -fsS "http://127.0.0.1:$port/" | grep -Fx lab-only
# Verify binding using Linux kernel socket state.
python3 - "$port" <<'PY'
import sys
n = int(sys.argv[1])
with open('/proc/net/tcp') as handle:
    rows = [x.split() for x in list(handle)[1:]]
listeners = [r[1].split(':')[0] for r in rows if r[3] == '0A' and int(r[1].split(':')[1],16) == n]
if listeners != ['0100007F']:
    raise SystemExit('Unexpected listener state: '+str(listeners))
print('PASS: one IPv4 loopback listener')
PY
