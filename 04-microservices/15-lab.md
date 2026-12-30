# Lab 15 · Protect Secrets from creation to rotation

[Theory and field guide](15-secrets.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core lab, jq and a synthetic value. Optional storage lab needs one extra kind control plane, OpenSSL 3 and Python. Never use actual credentials in these commands.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Mount only one synthetic value

```bash
source setup/select.sh core
k create secret generic receipt-config --from-literal=sample=version-one --from-literal=unused=unused
k apply -f 04-microservices/secret-client.yaml
k wait --for=condition=Ready pod/receipt --timeout=2m
k exec receipt -- sh -ec 'test -s /run/receipt/sample && test ! -e /run/receipt/unused && echo scoped'
```

### 2. Rotate the one dummy value and wait for the volume to refresh

```bash
k patch secret receipt-config --type=merge -p '{"stringData":{"sample":"version-two"}}'
for i in {1..36}; do
  if k exec receipt -- grep -qx version-two /run/receipt/sample; then echo refreshed; break; fi
  sleep 5
done
```

## Verification

```bash
k exec receipt -- grep -qx version-two /run/receipt/sample && echo rotated
k auth can-i get secrets --as=system:serviceaccount:workshop:default
# Optional independent, self-cleaning storage check
bash 04-microservices/storage-lab.sh
```

**Read the result.** Expect scoped, rotated and no direct Secret read for the default identity. The optional test must report the expected provider prefix. A successful API read by itself says nothing about how data is stored.

## Troubleshooting

Check key name, Pod events, group permission and mount type. A subPath mount or process retaining an old file descriptor can stay stale. For a failed storage test check the kind mount and etcd tooling. Never print the provider file or a raw real record.

## Cleanup and rollback

```bash
# Before deletion the dummy value can be restored using the earlier patch with version-one
k delete -f 04-microservices/secret-client.yaml --ignore-not-found
k delete secret receipt-config --ignore-not-found
# The optional script deletes cks-storage when it exits.
```

[Two exercises](../practice/exercises.md#unit-15) · [Solutions](../practice/answers.md#unit-15) · [Sources](15-secrets.md#official-references)
