# 20 · Control registries and verify signed artifacts

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/19-inventory.md) · [Next](../05-supply-chain/21-scanning.md)

**Supply Chain Security** · [Lab 20](20-lab.md) · [Verification](20-lab.md#verification)

## What you will learn

Enforce a narrow registry and digest rule. Verify an artifact signature separately and explain what each test proves.

## Start with a problem

A release policy accepts any name beginning with the letters of a trusted host. It misses the boundary between the host and repository path. A second problem remains even after fixing that test. An approved registry can still store an unapproved image.

## Key terms

- An **immutable reference** names exact content with a digest.
- **Signing** links a statement or artifact to a signer. **Verification** checks the link against an expected trust policy.
- An **attestation** records a claim about an artifact, such as its build or inventory.

## How it works

A good release gate checks the source registry, the exact digest, the approved signing identity and the claims required for this workload. The API server can validate the submitted string with a CEL expression. Native validation alone does not contact a registry or verify a signature. An external verification controller or deployment pipeline must supply those checks.

The [policy](registry.yaml) deliberately accepts only one exact host, a restricted repository spelling and a digest with no tag. It examines regular, init and ephemeral container images. A matching string can still name content that does not exist. Use server dry runs to test this boundary without attempting a pull.

The [local signer](sign-local.sh) uses OpenSSL to sign a fake release note with a short-lived practice key. The public key verifies the unmodified note. The modified note must fail. Separately, Cosign can verify an upstream Kubernetes image with its documented release identity and issuer. Bind the result to the returned digest. Do not deploy a moving tag after checking it.

## Read the configuration

- `failurePolicy: Fail` covers evaluation errors. `Deny` enforces validation failures. The binding selects only workshop.
- `variables.images` gathers all three container lists. The regular expression anchors both ends and includes the slash after the approved host.
- A `sha256:` reference has 64 hexadecimal digits. The example made of zeros is a shape test, never a deployable artifact.

## Practice the control

[Run the lab and inspect the commands](20-lab.md#procedure). Test an image admission policy and signature. [Check the expected result](20-lab.md#verification) and [resolve common failures](20-lab.md#troubleshooting).

## Production considerations

Check reachability, cache freshness, timeouts and recovery before requiring registry verification at admission. Scope exceptions, give them an expiry and audit them. On a protected release runner, `cosign sign --key "$SIGNING_KEY_URI" "$APPROVED_DIGEST_REF"` is a publication operation. Use only an authorized registry, key service and approved immutable reference. This lab does not push artifacts.

## CKS practice tip

Test both the allowed and refused shapes. Distinguish a policy rejection from an image pull failure.

[Two exercises](../practice/exercises.md#unit-20) · [Solutions](../practice/answers.md#unit-20)

## Official references

- [Validating Admission Policy](https://kubernetes.io/docs/reference/access-authn-authz/validating-admission-policy/)
- [Verifying Signatures - Sigstore](https://docs.sigstore.dev/cosign/verifying/verify/)
- [Signing Containers - Sigstore](https://docs.sigstore.dev/cosign/signing/signing_with_containers/)
- [Signing Blobs - Sigstore](https://docs.sigstore.dev/cosign/signing/signing_with_blobs/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/19-inventory.md) · [Next](../05-supply-chain/21-scanning.md)
