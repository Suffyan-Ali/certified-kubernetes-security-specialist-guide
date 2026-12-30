# 07 · Control Pod identities and token mounts

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/06-rbac.md) · [Next](../02-cluster-hardening/08-api-access.md)

**Cluster Hardening** · [Lab 07](07-lab.md) · [Verification](07-lab.md#verification)

## What you will learn

Choose an identity per workload, remove unnecessary credentials and project a short-lived token only where needed.

## Start with a problem

A batch worker never talks to the API. A different worker sends an identity token to an internal invoice service. Mounting the default API credentials into both workers creates unnecessary exposure.

## Key terms

- A **ServiceAccount** is a namespaced identity for software.
- A **bearer token** is a credential accepted from its holder.
- An **audience** is the service meant to accept it. A **projected volume** lets Kubernetes supply changing data to a Pod.

## How it works

The ServiceAccount admission controller normally assigns the namespace's default account when the Pod does not specify one. A modern cluster usually mounts short-lived, bound tokens through a projected volume. The kubelet requests and refreshes the token. Applications must reopen the file to notice rotation.

The Pod's automount setting takes precedence over its account's default. Turning off automatic injection does not prevent a deliberate projection. The [two Pods](identity.yaml) use the same identity so the difference is easy to see. Only partner receives the custom audience token. The receiver must validate the issuer, time, audience and binding with a supported library or TokenReview strategy.

Token presence is different from authorization. A correctly authenticated ServiceAccount may have no right to list Secrets. Disabling automatic mounts cannot undo a broad RoleBinding. Deleting the default ServiceAccount is also a poor fix because Kubernetes normally recreates it.

## Read the configuration

- `serviceAccountName` chooses invoice. `automountServiceAccountToken: false` removes the automatic mount.
- `expirationSeconds: 900` requests a short life. The issuer determines the actual lifetime.
- `readOnly` prevents writes through the volume. It does not prevent an application reading or disclosing the token.

## Practice the control

[Run the lab and inspect the commands](07-lab.md#procedure). Check automatic and projected mounts. [Check the expected result](07-lab.md#verification) and [resolve common failures](07-lab.md#troubleshooting).

## Production considerations

Keep audiences narrow. Avoid manually created long-lived token Secrets. During rotation remove excess rights first, replace affected workloads, review bindings and verify the old access is gone. Do not put tokens in command histories, reports or logs.

## CKS practice tip

Inspect volume names, paths and file presence. Never print a token just to prove it exists.

[Two exercises](../practice/exercises.md#unit-07) · [Solutions](../practice/answers.md#unit-07)

## Official references

- [Service Accounts](https://kubernetes.io/docs/concepts/security/service-accounts/)
- [Role Based Access Control Good Practices](https://kubernetes.io/docs/concepts/security/rbac-good-practices/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/06-rbac.md) · [Next](../02-cluster-hardening/08-api-access.md)
