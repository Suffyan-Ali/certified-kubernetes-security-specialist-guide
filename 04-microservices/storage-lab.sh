#!/usr/bin/env bash
# Fresh standalone kind cluster with a disposable encryption key, outside Git.
set -euo pipefail
umask 077
name=cks-storage
existing=$(kind get clusters)
if grep -Fxq "$name" <<<"$existing"; then echo 'Lab name in use'; exit 1; fi
work=$(mktemp -d)
export KUBECONFIG="$work/config"
finish() {
  if kind delete cluster --name "$name" --kubeconfig "$KUBECONFIG"; then
    rm -rf -- "$work"
  else
    echo "Cluster deletion failed. Retain the private lab directory at $work until the lab is removed." >&2
  fi
}
trap finish EXIT
mkdir "$work/provider"
cat > "$work/provider/enc.yaml" <<YAML
apiVersion: apiserver.config.k8s.io/v1
kind: EncryptionConfiguration
resources:
- resources: [secrets]
  providers:
  - aescbc:
      keys:
      - name: lab
        secret: $(openssl rand -base64 32)
  - identity: {}
YAML
cat > "$work/kind.yaml" <<YAML
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
- role: control-plane
  extraMounts:
  - hostPath: "$work/provider"
    containerPath: /etc/cks-encryption
    readOnly: true
  kubeadmConfigPatches:
  - |
    apiVersion: kubeadm.k8s.io/v1beta4
    kind: ClusterConfiguration
    apiServer:
      extraArgs:
      - name: encryption-provider-config
        value: /etc/cks-encryption/enc.yaml
      extraVolumes:
      - name: provider
        hostPath: /etc/cks-encryption
        mountPath: /etc/cks-encryption
        pathType: Directory
        readOnly: true
YAML
kind create cluster --name "$name" --kubeconfig "$KUBECONFIG" --config "$work/kind.yaml" \
  --image kindest/node:v1.37.0@sha256:a1ed56cfb0e7b93589bdf97c8cd566405a265939e3620fc4f5de89adff580ae5
api() { kubectl --context kind-cks-storage "$@"; }
api -n default create secret generic storage-demo --from-literal=sample=synthetic
api -n default get secret storage-demo -o name
api -n kube-system exec etcd-cks-storage-control-plane -- etcdctl \
  --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/healthcheck-client.crt --key=/etc/kubernetes/pki/etcd/healthcheck-client.key \
  get /registry/secrets/default/storage-demo --print-value-only |
  python3 -c 'import sys; data=sys.stdin.buffer.read(); sys.exit(0 if data.startswith(b"k8s:enc:aescbc:v1:lab:") else 1)'
echo 'PASS: the one synthetic record has the expected provider prefix.'
