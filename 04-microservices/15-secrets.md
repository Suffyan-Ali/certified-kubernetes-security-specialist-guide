# 15 · Protect Secrets from creation to rotation

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/14-pod-standards.md) · [Next](../04-microservices/16-isolation.md)

**Minimize Microservice Vulnerabilities** · [Lab 15](15-lab.md) · [Verification](15-lab.md#verification)

## What you will learn

Deliver one Secret key to a non-root process, rotate it safely and separate API permissions from storage encryption.

## Start with a problem

A team moves a password from an image to a Secret, then prints all Secret values in a support ticket. Delivery improved, but disclosure still occurred. Design for the full path from creation to deletion.

## Key terms

- A **Secret** holds sensitive values. Base64 is a representation of bytes, not confidentiality.
- **Encryption at rest** protects stored data. **KMS** means a key management service.
- A **volume projection** exposes selected data as files. A **subPath** mount selects one path and can prevent automatic refresh.

## How it works

The API server authorizes a Secret request. A client allowed to get a Secret can recover its contents regardless of storage encryption. The API returns the data values as base64 strings in JSON. List and watch can also expose content. Someone allowed to create a Pod can sometimes arrange a mount without direct read permission. Review deployment rights, exec rights and admission alongside Secret RBAC.

The kubelet obtains referenced data and mounts selected keys. A normal Secret volume updates eventually. The process must reopen the file. An environment variable stays fixed for a running container. An immutable Secret requires a new object and a workload update. Use overlap during rotation, confirm the new version works, revoke old access and remove unused copies.

For storage encryption, the API server writes with the **first** configured provider and can read with configured providers in turn. An identity fallback permits reading old plaintext. Adding a provider alone does not rewrite existing records. During migration protect backups, prepare every API server to read both formats, change the writer, rewrite existing records under controlled conditions and verify before retiring old keys. Retain recovery material for old backups. A KMS v2 provider can keep key protection outside the control plane. Never discard the only working key.

[The optional storage lab](storage-lab.sh) creates an isolated kind control plane with a temporary local key and the established aescbc provider. It checks only a synthetic record's provider prefix. An authorized API read should continue to work.

## Read the configuration

- `items` exposes one key as sample. Mode 288 decimal means 0440 octal. A group-readable volume works with the specified fsGroup.
- `readOnly: true` protects the mount from writes. Only the application container needs the volume.
- `automountServiceAccountToken: false` avoids an unrelated credential. It does not block a declared Secret mount.

## Practice the control

[Run the lab and inspect the commands](15-lab.md#procedure). Verify access without printing any value. [Check the expected result](15-lab.md#verification) and [resolve common failures](15-lab.md#troubleshooting).

## Production considerations

Local keys on the API host are a limited protection against full host compromise. Use a tested external provider where appropriate. Protect backups, logs, audit levels and support channels. A Secret in Git history can remain exposed after deletion.

## CKS practice tip

Verify a file with test or a comparison against dummy data. Keep real values out of terminal output, command arguments and annotations.

[Two exercises](../practice/exercises.md#unit-15) · [Solutions](../practice/answers.md#unit-15)

## Official references

- [Secrets](https://kubernetes.io/docs/concepts/configuration/secret/)
- [Good practices for Kubernetes Secrets](https://kubernetes.io/docs/concepts/security/secrets-good-practices/)
- [Encrypting Confidential Data at Rest](https://kubernetes.io/docs/tasks/administer-cluster/encrypt-data/)
- [Using a KMS provider for data encryption](https://kubernetes.io/docs/tasks/administer-cluster/kms-provider/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/14-pod-standards.md) · [Next](../04-microservices/16-isolation.md)
