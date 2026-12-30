#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$0")"
dest=$(mktemp -d)
cp -- records.jsonl "$dest/original.jsonl"
(
  cd "$dest"
  sha256sum original.jsonl > SHA256SUMS
  chmod 400 original.jsonl
  cp -- original.jsonl working.jsonl
  chmod 600 working.jsonl
  printf 'Collected UTC %s\nSource synthetic CKS exercise\nCollector UID %s\n' \
    "$(date -u +%FT%TZ)" "$(id -u)" > custody.txt
  sha256sum -c SHA256SUMS >&2
)
printf '%s\n' "$dest"
