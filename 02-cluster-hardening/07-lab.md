# Lab 07 · Control Pod identities and token mounts

[Theory and field guide](07-service-accounts.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core lab. The invoice audience is a lab name. No external service receives a credential.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Create and compare two Pod specs

```bash
source setup/select.sh core
k apply -f 02-cluster-hardening/identity.yaml
k wait --for=condition=Ready pod/offline pod/partner --timeout=2m
k get pod partner -o jsonpath='{.spec.serviceAccountName}{"\n"}{.spec.volumes[*].name}{"\n"}'
```

### 2. Check the automatic path and explicit path

```bash
k exec offline -- sh -ec 'test ! -e /var/run/secrets/kubernetes.io/serviceaccount/token && echo absent'
k exec partner -- sh -ec 'test -s /var/run/invoice/token && echo projected'
```

## Verification

```bash
k exec partner -- sh -ec 'test ! -e /var/run/secrets/kubernetes.io/serviceaccount/token && echo no-default'
k auth can-i get secrets --as=system:serviceaccount:workshop:invoice
```

**Read the result.** Expect absent, projected, no-default and a denied Secret read. A file check verifies delivery only. It cannot prove that an invoice service would accept the token.

## Troubleshooting

A token at the default path may come from an explicit volume or admission mutation. Read the live Pod. Check kubelet events, account spelling and projection lifetime if the Pod cannot start.

## Cleanup and rollback

```bash
k delete -f 02-cluster-hardening/identity.yaml --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-07) · [Solutions](../practice/answers.md#unit-07) · [Sources](07-service-accounts.md#official-references)
