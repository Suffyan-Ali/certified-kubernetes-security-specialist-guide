#!/usr/bin/env bash
set -euo pipefail
umask 077
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cd "$tmp"
case "$(uname -m)" in x86_64) arch=amd64;; aarch64) arch=arm64;; *) exit 2;; esac
base="https://dl.k8s.io/release/v1.37.0/bin/linux/$arch"
for file in kubectl kubectl.sha256 kubectl.sig kubectl.cert; do
  curl --proto '=https' --proto-redir '=https' -fsSL "$base/$file" -o "$file"
done
printf '%s  kubectl\n' "$(cat kubectl.sha256)" | sha256sum -c -
cosign verify-blob kubectl --signature kubectl.sig --certificate kubectl.cert \
  --certificate-identity krel-staging@k8s-releng-prod.iam.gserviceaccount.com \
  --certificate-oidc-issuer https://accounts.google.com
echo 'Both controls passed. No binary was run or installed.'
