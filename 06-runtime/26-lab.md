# Lab 26 · Record and interpret Kubernetes API activity

[Theory and field guide](26-audit.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core cluster created by [create.sh](../setup/create.sh), Docker access and jq 1.6+. The offline filter works on Linux without a cluster. The audit setup is installed at cluster creation to avoid editing a running control plane.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Filter the synthetic example then generate two live requests

```bash
source setup/select.sh core
jq -r -f 06-runtime/filter.jq 06-runtime/audit-sample.jsonl
k create configmap evidence --from-literal=mode=demo
k get cm evidence --as=system:serviceaccount:workshop:default
```

### 2. Inspect the active flags and the bounded local audit output

```bash
docker exec cks-core-control-plane grep -E -- 'audit-log|audit-policy' /etc/kubernetes/manifests/kube-apiserver.yaml
docker exec cks-core-control-plane tail -n 300 /var/log/cks/events.log | jq -r -f 06-runtime/filter.jq | grep evidence
```

## Verification

```bash
jq -r -f 06-runtime/filter.jq 06-runtime/audit-sample.jsonl | cut -f1,4,7
k get cm evidence -o name
```

**Read the result.** The fixture produces only demo-a create 201 and demo-b get 403. In the live lab expect an administrator create and a denied impersonated read. Inspect both identity fields. The lab administrator can still read the object.

## Troubleshooting

If there is no file check the kubeadm patch, actual paths, file permissions and node name. A missing record can mean earlier rules omitted it, buffering, log rotation or an overly short tail. Inspect the appropriate rotated file without sharing raw logs.

## Cleanup and rollback

```bash
k delete cm evidence --ignore-not-found
# Keep audit enabled for future core work. Destroy the core cluster only after all labs.
```

[Two exercises](../practice/exercises.md#unit-26) · [Solutions](../practice/answers.md#unit-26) · [Sources](26-audit.md#official-references)
