# Lab 02 · Check control plane and node settings against CIS

[Theory and field guide](02-benchmark.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core lab with local Docker access. This is a manual, read-only assessment. Optional automated comparison needs kube-bench on a separate compatible kubeadm VM. The latest profile is not assumed to cover v1.37.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Locate the component files and record modes

```bash
source setup/select.sh core
docker exec cks-core-control-plane stat -c '%a %U:%G %n' /etc/kubernetes/manifests/kube-apiserver.yaml /etc/kubernetes/manifests/etcd.yaml
docker exec cks-core-control-plane grep -E -- 'authorization-|admission-plugins|audit-policy' /etc/kubernetes/manifests/kube-apiserver.yaml
```

### 2. Check database and node controls

```bash
docker exec cks-core-control-plane grep -E -- 'cert-auth|trusted-ca-file' /etc/kubernetes/manifests/etcd.yaml
docker exec cks-core-worker grep -A 12 '^authentication:' /var/lib/kubelet/config.yaml
docker exec cks-core-worker grep -A 3 '^authorization:' /var/lib/kubelet/config.yaml
```

### 3. Compare DNS configuration with the workload

```bash
kubectl --context "$CKS_CONTEXT" -n kube-system get deploy coredns -o jsonpath='{.spec.template.spec.serviceAccountName}{"\n"}'
kubectl --context "$CKS_CONTEXT" -n kube-system get cm coredns -o jsonpath='{.data.Corefile}'
k get clusterrole system:coredns -o yaml
```

## Verification

```bash
k get --raw=/readyz
k get nodes
docker exec cks-core-control-plane grep 'audit-policy-file' /etc/kubernetes/manifests/kube-apiserver.yaml
```

**Read the result.** Look for `ok`, Ready nodes and the mounted audit path. Record anonymous authentication disabled, kubelet Webhook authorization and the two etcd certificate checks if present. Otherwise mark the item for review. On a matching VM use `sudo kube-bench run --targets node` and compare one reported node check with its active file.

## Troubleshooting

A missing DNS role may have a different name. Trace the binding for the actual account. Empty grep output needs investigation. A scanner inside an ordinary Pod cannot see the host paths. Use the supported deployment model.

## Cleanup and rollback

No cluster changes were made. Delete temporary local reports after the exercise. If practicing remediation on a VM, take a snapshot first and restore it if health fails.

[Two exercises](../practice/exercises.md#unit-02) · [Solutions](../practice/answers.md#unit-02) · [Sources](02-benchmark.md#official-references)
