# Lab 16 · Separate tenants and sandbox workloads

[Theory and field guide](16-isolation.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Empty core workshop. Optional sandbox exercise requires a separate prepared Linux node. Use the [sandbox extension](../setup/extensions.md#sandbox-runtime).
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Install namespace limits and admit one Pod

```bash
source setup/select.sh core
k get pods
k apply -f 04-microservices/quota.yaml
k run one --image=busybox:1.37.0 --restart=Never -- sleep 3600
k wait --for=condition=Ready pod/one --timeout=2m
k describe quota ceiling
```

### 2. Attempt to admit a second Pod

```bash
k run two --image=busybox:1.37.0 --restart=Never -- sleep 3600
```

## Verification

```bash
k get pod one -o jsonpath='{.spec.containers[0].resources}{"\n"}'
k delete pod one --wait=true
k describe quota ceiling
# After the usage counter drops, repeat the previously refused request
k run two --image=busybox:1.37.0 --restart=Never -- sleep 3600
k get pods
```

**Read the result.** Expect defaults on one, a quota refusal for two and successful admission once the first Pod is removed. Run the extension to check sandbox placement separately.

## Troubleshooting

If usage has not fallen yet allow reconciliation time. If pre-existing Pods consume the budget use a fresh workshop. A missing runtime handler requires runtime configuration on the chosen node.

## Cleanup and rollback

```bash
k delete pods one two --ignore-not-found
k delete -f 04-microservices/quota.yaml --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-16) · [Solutions](../practice/answers.md#unit-16) · [Sources](16-isolation.md#official-references)
