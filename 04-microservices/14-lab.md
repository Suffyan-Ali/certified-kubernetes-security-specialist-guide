# Lab 14 · Apply Pod Security Standards and security contexts

[Theory and field guide](14-pod-standards.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Fresh core workshop. Verify it has no existing PSA labels. Never create the [negative fixture](negative.yaml) as a running Pod.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Inspect and enable warnings

```bash
source setup/select.sh core
k get ns workshop --show-labels
k label ns workshop pod-security.kubernetes.io/warn=restricted pod-security.kubernetes.io/warn-version=v1.37
k create --dry-run=server -f 04-microservices/negative.yaml
```

### 2. Enforce, audit and repeat the refusal test

```bash
k label ns workshop pod-security.kubernetes.io/enforce=restricted pod-security.kubernetes.io/enforce-version=v1.37 pod-security.kubernetes.io/audit=restricted pod-security.kubernetes.io/audit-version=v1.37
k create --dry-run=server -f 04-microservices/negative.yaml
```

### 3. Run the corrected Pod

```bash
k apply -f 04-microservices/safe.yaml
k wait --for=condition=Ready pod/ledger --timeout=2m
```

## Verification

```bash
k exec ledger -- id
k exec ledger -- grep -E 'CapEff|NoNewPrivs|Seccomp' /proc/1/status
k exec ledger -- cat /scratch/state
```

**Read the result.** The first dry run normally warns. The second should be forbidden. The real Pod should show UID 10001, no effective capabilities, no-new-privileges set, filter mode and a readable ready file.

## Troubleshooting

If rejected, check the exact field named in the error. If admitted but stuck, use `k describe pod ledger`. A failure after startup is often a writable directory or image UID problem.

## Cleanup and rollback

```bash
k delete -f 04-microservices/safe.yaml --ignore-not-found
for mode in warn audit enforce; do
  k label ns workshop "pod-security.kubernetes.io/$mode-" "pod-security.kubernetes.io/$mode-version-"
done
```

[Two exercises](../practice/exercises.md#unit-14) · [Solutions](../practice/answers.md#unit-14) · [Sources](14-pod-standards.md#official-references)
