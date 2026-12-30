# 05 · Verify platform downloads before use

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/04-metadata.md) · [Next](../02-cluster-hardening/06-rbac.md)

**Cluster Setup** · [Lab 05](05-lab.md) · [Verification](05-lab.md#verification)

## What you will learn

Check that a binary matches a known release and came from an approved publisher. Stop before execution if either check fails.

## Start with a problem

You download kubectl for the wrong processor. The download can be intact and genuinely signed but still unusable. Identify the intended operating system, CPU and release before testing the file.

## Key terms

- A **digest** is a fixed-size summary of bytes. A **checksum** lets you compare against an expected value.
- A **signature** can be verified against trusted signing information.
- An **issuer** vouches for an identity. A trusted issuer alone does not identify the expected publisher.

## How it works

First pin the release. Use the official distribution endpoint and authenticated transport. A checksum mismatch means you do not have the expected bytes. Matching a checksum stored next to the binary is useful for transfer errors. If both items came from the same compromised source, you need another source of trust.

Kubernetes also publishes signature and certificate material for supported artifacts. An established verification tool can check the signature, certificate chain and expected release identity. Obtain that identity from upstream release documentation, never from the file being tested. Record the tool version, release, CPU, expected identity and outcome. Recheck the bytes when moving an approved binary through a mirror.

A good signature says someone authorized signed a particular artifact. It does not prove that this release has no security bugs. Check support status, advisories and compatibility separately.

## Read the configuration

- `sha256sum -c` reads a manifest of expected values and paths. Run it in the correct directory.
- [verify-release.sh](verify-release.sh) fetches one pinned Linux release and verifies it with Cosign using the upstream release subject and issuer.
- Its exit-on-error setting stops on missing files, invalid checks or network errors. Temporary files are removed on exit.

## Practice the control

[Run the lab and inspect the commands](05-lab.md#procedure). Accept a good file and reject a changed copy. [Check the expected result](05-lab.md#verification) and [resolve common failures](05-lab.md#troubleshooting).

## Production considerations

Bootstrap verification tools from a trusted system package or separately verified release. Check the publisher's current guidance when identities or bundle formats change. Keep the last approved version available until health tests pass.

## CKS practice tip

A failed check calls for a verified replacement. Never replace the expected value with the result from the suspect download.

[Two exercises](../practice/exercises.md#unit-05) · [Solutions](../practice/answers.md#unit-05)

## Official references

- [Install and Set Up kubectl on Linux](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/)
- [Verify Signed Kubernetes Artifacts](https://kubernetes.io/docs/tasks/administer-cluster/verify-signed-artifacts/)
- [Verifying Signatures - Sigstore](https://docs.sigstore.dev/cosign/verifying/verify/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/04-metadata.md) · [Next](../02-cluster-hardening/06-rbac.md)
