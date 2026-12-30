# Lab 25 · Keep application files unchanged at runtime

[Theory and field guide](25-immutable.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core workshop. Finish lessons 14 and 16 cleanup first. Use [the shared safe Pod](../04-microservices/safe.yaml).
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Start the application and inspect live settings

```bash
source setup/select.sh core
k apply -f 04-microservices/safe.yaml
k wait --for=condition=Ready pod/ledger --timeout=120s
k get pod ledger -o jsonpath='{.spec.containers[0].securityContext}{"\n"}'
```

### 2. Compare the two filesystems

```bash
k exec ledger -- sh -c 'grep " / " /proc/mounts | head -1'
k exec ledger -- sh -c 'echo allowed >/scratch/check'
k exec ledger -- sh -c 'echo refused >/tmp/cks-check'
```

## Verification

```bash
k exec ledger -- cat /scratch/check
k exec ledger -- cat /scratch/state
k exec ledger -- sh -c 'test ! -f /tmp/cks-check && echo protected'
```

**Read the result.** Expect root mounted ro, a refused /tmp write, allowed at /scratch and the original ready file. The final test should report protected. Distinguish a missing directory from a read-only filesystem.

## Troubleshooting

If a needed cache fails, mount only its exact path and set appropriate ownership. Inspect image defaults and init containers. If /tmp is itself mounted, choose another normally writable image path and inspect the mount status.

## Cleanup and rollback

```bash
k delete -f 04-microservices/safe.yaml --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-25) · [Solutions](../practice/answers.md#unit-25) · [Sources](25-immutable.md#official-references)
