#!/usr/bin/env bash
# Local tests. No network other than IPv4 loopback. No Kubernetes access.
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
t=$(mktemp -d)
server=""
clean() {
  if [[ -n "$server" ]]; then
    kill "$server" 2>/dev/null || true
    wait "$server" 2>/dev/null || true
  fi
  rm -rf -- "$t"
}
trap clean EXIT
export TMPDIR="$t"
openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj '/CN=shop.cks.test' \
  -addext 'subjectAltName=DNS:shop.cks.test' -keyout "$t/key" -out "$t/cert" 2>"$t/keygen.log"
port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1])')
openssl s_server -accept "127.0.0.1:$port" -cert "$t/cert" -key "$t/key" -www -quiet >"$t/server.log" 2>&1 &
server=$!
get_page() {
  curl --noproxy '*' --connect-timeout 2 --max-time 5 -fsS --cacert "$t/cert" \
    --resolve "$1:$port:127.0.0.1" "https://$1:$port/" -o /dev/null
}
for attempt in {1..30}; do
  if get_page shop.cks.test 2>/dev/null; then break; fi
  sleep 0.1
done
kill -0 "$server"
get_page shop.cks.test
rc=0
get_page other.cks.test 2>"$t/mismatch" || rc=$?
test "$rc" = 60
echo '03 PASS local TLS hostname accepted, mismatched name rejected'
(
  cd "$t"
  printf 'training build 1\n' > tool
  sha256sum tool > expected
  sha256sum -c expected
  printf 'changed\n' >> tool
  if sha256sum -c expected >bad 2>&1; then exit 1; fi
  printf 'training build 1\n' > tool
  sha256sum -c expected
)
echo '05 PASS original, altered and restored file'
plan=02-cluster-hardening/upgrade-plan.py
if python3 "$plan" 35 37 37 --backup-verified --capacity-checked 2>"$t/jump"; then exit 1; fi
grep -q 'one minor' "$t/jump"
if python3 "$plan" 36 37 37 2>"$t/guard"; then exit 1; fi
grep -q 'capacity' "$t/guard"
python3 "$plan" 36 37 37 --backup-verified --capacity-checked
echo '09 PASS planning guards'
bash 03-system-hardening/local-probe.sh
echo '12 PASS local binding and response'
d=05-supply-chain
python3 "$d/inventory.py" "$d/sample.json" example-format | grep -Fx 'example-format 2.4'
if python3 "$d/inventory.py" "$d/sample.json" absent >"$t/absent" 2>&1; then exit 1; fi
grep -q 'No exact match' "$t/absent"
printf '%s\n' '{"spdxVersion":"SPDX-2.3","packages":[{"name":"test","versionInfo":"1"}]}' >"$t/one.json"
python3 "$d/inventory.py" "$t/one.json" test | grep -Fx 'test 1'
echo '19 PASS inventory match, miss and second format'
bash "$d/sign-local.sh" >"$t/signature" 2>"$t/signature-errors"
grep -Fq 'Signature Verified Successfully' "$t/signature"
grep -q 'changed document did not verify' "$t/signature"
echo '20 PASS local signature accepted, changed file rejected'
d=06-runtime
python3 "$d/timeline.py" --source runtime | grep 'demo-71 echo'
echo '22 PASS synthetic marker only'
python3 "$d/timeline.py" >"$t/timeline"
test "$(wc -l <"$t/timeline")" -eq 12
for source in application host audit flow; do
  python3 "$d/timeline.py" --source "$source" | grep -q " $source "
done
jq -sr 'group_by(.source)[] | [.[0].source,length] | @tsv' "$d/records.jsonl"
jq -r 'select(.podUID=="demo-71") | [.time,.source,.workload] | @tsv' "$d/records.jsonl"
jq -se '(group_by(.source)|map(length))==[2,5,2,1,1] and ([.[]|select(.podUID=="demo-71")]|length)==2' "$d/records.jsonl" >/dev/null
echo '23 PASS five source groups and two shared UID records'
case_dir=$(bash "$d/evidence.sh")
cat "$case_dir/custody.txt" >/dev/null
python3 "$d/timeline.py" --file "$case_dir/working.jsonl" --source audit >"$t/audit"
jq -r 'select(.source=="audit") | [.time,.id,.principal,.verb,.object,.status] | @tsv' "$case_dir/working.jsonl" >"$case_dir/review.tsv"
test "$(wc -l <"$case_dir/review.tsv")" = 5
(cd "$case_dir" && sha256sum -c SHA256SUMS)
jq -se '[.[]|select(.object=="secrets/receipt")|.status]==[403,200,403]' "$case_dir/working.jsonl" >/dev/null
echo '24 PASS working copy, checksum and access sequence'
jq -r -f "$d/filter.jq" "$d/audit-sample.jsonl" | cut -f1,4,7 >"$t/filtered"
printf 'demo-a\tcreate\t201\ndemo-b\tget\t403\n' | diff -u - "$t/filtered"
echo '26 PASS audit stage, namespace and outcome filter'
