#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$0")/.."
case "${1:-}" in
  core) node='kindest/node:v1.37.0@sha256:a1ed56cfb0e7b93589bdf97c8cd566405a265939e3620fc4f5de89adff580ae5';;
  net) node='kindest/node:v1.36.4@sha256:099e049362a1526b2db71494e1947aae99bd16290d7c895f2b7ea312e3cbfaed';;
  *) echo 'Usage: bash setup/create.sh core|net' >&2; exit 2;;
esac
for cmd in kubectl kind docker; do command -v "$cmd" >/dev/null; done
if [[ "$1" == net ]]; then command -v helm >/dev/null; fi
docker info >/dev/null
name="cks-$1"
dir="$HOME/.local/state/cks-workshop"
mkdir -p "$dir"
export KUBECONFIG="$dir/$name.kubeconfig"
existing=$(kind get clusters)
if [[ -e "$KUBECONFIG" ]] || grep -Fxq "$name" <<<"$existing"; then
  echo 'Name or lab kubeconfig already exists. Inspect it before continuing.' >&2
  exit 1
fi
kind create cluster --name "$name" --config "setup/$1.yaml" --image "$node" --kubeconfig "$KUBECONFIG"
ctx="kind-$name"
test "$(kubectl config current-context)" = "$ctx"
if [[ "$1" == net ]]; then
  helm install cilium oci://quay.io/cilium/charts/cilium --version 1.20.6 \
    --kube-context "$ctx" --namespace kube-system --set ipam.mode=kubernetes \
    --set encryption.enabled=true --set encryption.type=wireguard
  kubectl --context "$ctx" -n kube-system rollout status ds/cilium --timeout=6m
fi
kubectl --context "$ctx" wait --for=condition=Ready nodes --all --timeout=6m
kubectl --context "$ctx" -n kube-system rollout status deploy/coredns --timeout=3m
kubectl --context "$ctx" create namespace workshop
kubectl --context "$ctx" get nodes -o wide
echo "In your shell run: source setup/select.sh $1"
