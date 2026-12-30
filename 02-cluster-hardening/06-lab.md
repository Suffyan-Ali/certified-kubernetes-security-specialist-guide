# Lab 06 · Give an operator only the access they need

[Theory and field guide](06-rbac.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core lab administrator with permission to impersonate lab identities. No real login material is required.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Inspect before granting

```bash
source setup/select.sh core
who=system:serviceaccount:workshop:watcher
k auth can-i list pods --as="$who"
```

### 2. Apply the reader and inspect the binding

```bash
k apply -f 02-cluster-hardening/reader.yaml
k describe rolebinding watch-here
```

## Verification

```bash
k auth can-i list pods --as="$who"
k get pods --as="$who"
k auth can-i delete pods --as="$who"
k auth can-i get secrets --as="$who"
kubectl --context "$CKS_CONTEXT" -n default auth can-i list pods --as="$who"
```

**Read the result.** Before the grant expect no. Afterwards expect yes, a permitted list which may be empty, then three no answers. A deny from `can-i` can return exit 1. A real list request also exercises the API path.

## Troubleshooting

If impersonation itself fails, use the lab administrator. If the grant is wider than expected check ClusterRoleBindings and group membership. For identity group grants include the actual groups when testing impersonation.

## Cleanup and rollback

```bash
k delete -f 02-cluster-hardening/reader.yaml --ignore-not-found
k auth can-i list pods --as="$who"
```

[Two exercises](../practice/exercises.md#unit-06) · [Solutions](../practice/answers.md#unit-06) · [Sources](06-rbac.md#official-references)
