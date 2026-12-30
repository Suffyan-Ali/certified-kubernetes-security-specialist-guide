#!/usr/bin/env bash
# Local training keys only. Never publishes a signature or uses a real key.
set -euo pipefail
umask 077
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
cd "$temp"
printf 'artifact=receipt\nversion=1\n' > release.txt
openssl genpkey -algorithm ED25519 -out training.key
openssl pkey -in training.key -pubout -out training.pub
openssl pkeyutl -sign -rawin -inkey training.key -in release.txt -out release.sig
check() {
  openssl pkeyutl -verify -rawin -pubin -inkey training.pub -in release.txt -sigfile release.sig
}
check
printf 'change\n' >> release.txt
if check; then echo "Unexpected acceptance"; exit 1; fi
echo "PASS: the changed document did not verify."
