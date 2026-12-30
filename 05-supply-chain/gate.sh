#!/usr/bin/env bash
# CI entry point. No deployment, registry push or kubeconfig required.
set -euo pipefail
cd "$(dirname "$0")/.."
for cmd in docker syft trivy kube-linter; do command -v "$cmd" >/dev/null; done
umask 077
out=$(mktemp -d)
image="cks-receipt:gate-$$"
echo "Keep these local reports private: $out"
docker build -t "$image" 05-supply-chain
trap 'docker image rm "$image" >/dev/null || true' EXIT
docker image inspect --format '{{.Id}} {{.Config.User}}' "$image" > "$out/local-build.txt"
test "$(docker run --rm --network none --read-only --cap-drop ALL "$image")" = 'receipt ready'
kube-linter lint 04-microservices/safe.yaml > "$out/lint.txt"
syft "docker:$image" -o "spdx-json=$out/inventory.json"
test -s "$out/inventory.json"
trivy image --image-src docker --scanners vuln --severity HIGH,CRITICAL --exit-code 1 \
  --format json --output "$out/findings.json" "$image"
echo 'Local checks passed. Verify publisher, registry digest and provenance before promotion.'
