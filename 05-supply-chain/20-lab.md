# Lab 20 · Control registries and verify signed artifacts

[Theory and field guide](20-trust.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core cluster, OpenSSL 3 and optional Cosign 2.x with internet access. Confirm policy names are unused. The real image example performs verification only.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Verify a local release and install the namespace-scoped effect

```bash
source setup/select.sh core
bash 05-supply-chain/sign-local.sh
k apply -f 05-supply-chain/registry.yaml
k get validatingadmissionpolicy image-source.cks.test -o yaml
# Inspect status.typeChecking for expression warnings and allow time for the binding to take effect.
```

### 2. Compare tag-only and well-shaped requests without creating Pods

```bash
digest=$(printf '%064d' 0)
k run tag-only --image=registry.k8s.io/pause:3.10 --restart=Never --dry-run=server
k run allowed --image="registry.k8s.io/pause@sha256:$digest" --restart=Never --dry-run=server
```

### 3. Optional upstream signature check

```bash
cosign verify registry.k8s.io/kube-apiserver-amd64:v1.37.0 \
  --certificate-identity krel-trust@k8s-releng-prod.iam.gserviceaccount.com \
  --certificate-oidc-issuer https://accounts.google.com
```

## Verification

```bash
k run wrong-source --image="example.invalid/pause@sha256:$digest" --restart=Never --dry-run=server
k get pods
```

**Read the result.** Only the allowed shape should pass admission. No test Pod should persist. The local signature fails on changed bytes by design. For Cosign require successful verification and record the returned digest. A missing signature is not an approval.

## Troubleshooting

If all dry runs pass, confirm the binding, namespace label and propagation. If all fail check type warnings, policy messages and other admission rules. A registry error during real verification must be resolved independently.

## Cleanup and rollback

```bash
k delete validatingadmissionpolicybinding image-source.cks.test --ignore-not-found
k delete validatingadmissionpolicy image-source.cks.test --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-20) · [Solutions](../practice/answers.md#unit-20) · [Sources](20-trust.md#official-references)
