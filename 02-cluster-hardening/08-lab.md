# Lab 08 · Limit Kubernetes API access and admission

[Theory and field guide](08-api-access.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core administrator. This installs two cluster-scoped objects. The binding affects ConfigMaps only in workshop. Verify the names are free and keep a second lab terminal for recovery.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Check the lab and inspect node safeguards

```bash
source setup/select.sh core
k auth can-i create configmaps
k get validatingadmissionpolicies
docker exec cks-core-control-plane grep -E 'authorization-mode|enable-admission-plugins' /etc/kubernetes/manifests/kube-apiserver.yaml
stat -c '%a %n' "$KUBECONFIG"
```

### 2. Install the policy, read status and test a missing owner

```bash
k apply -f 02-cluster-hardening/admission.yaml
k get validatingadmissionpolicy owner.cks.test -o yaml
k create configmap invoice --from-literal=mode=demo --dry-run=server
```

## Verification

```bash
k create configmap invoice --from-literal=mode=demo --dry-run=client -o yaml |
  kubectl label --local -f - owner=accounts -o yaml | k apply -f -
k get cm invoice --show-labels
k auth can-i create configmaps
```

**Read the result.** Wait for the policy to take effect. The first server dry run should fail with the owner message. The labelled ConfigMap should exist. Authorization remains yes throughout.

## Troubleshooting

Look for expression warnings under status and a matching namespace label. A client dry run alone never asks admission. If the rule is too broad, remove its binding first.

## Cleanup and rollback

```bash
k delete validatingadmissionpolicybinding owner.cks.test --ignore-not-found
k delete validatingadmissionpolicy owner.cks.test --ignore-not-found
k delete cm invoice --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-08) · [Solutions](../practice/answers.md#unit-08) · [Sources](08-api-access.md#official-references)
