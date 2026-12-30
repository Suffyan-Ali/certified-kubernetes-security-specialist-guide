# 06 · Give an operator only the access they need

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/05-binaries.md) · [Next](../02-cluster-hardening/07-service-accounts.md)

**Cluster Hardening** · [Lab 06](06-lab.md) · [Verification](06-lab.md#verification)

## What you will learn

Turn a job description into a small set of API permissions. Prove both the intended permission and the boundary.

## Start with a problem

A dashboard needs to show which Pods are running in workshop. A cluster-wide administrator binding would also let it modify workloads and read unrelated data. Write down the operations the dashboard actually performs before deciding what to grant.

## Key terms

- **RBAC** is role-based access control. A **subject** is a user, group or ServiceAccount.
- A **verb** describes the operation. A **resource** names the object type.
- A **binding** connects a subject to a set of rules.

## How it works

A Role describes permissions in a namespace. A ClusterRole is reusable throughout the cluster and can describe cluster-scoped resources. A RoleBinding can reference either kind but grants only applicable permissions inside its own namespace. A ClusterRoleBinding grants its referenced ClusterRole across the cluster.

Kubernetes RBAC combines grants. There is no overriding deny rule. Removing one binding may leave another route to the same permission. Check the caller's groups and all applicable bindings. A user who can create Pods may indirectly use credentials mounted by those Pods. Permissions to modify bindings, impersonate identities or approve certificates need special review.

The [reader](reader.yaml) needs to read existing Pods and follow updates. It does not need logs, remote commands or Secret data. Logs use a separate `pods/log` subresource. Interactive access uses another one. A UI that silently queries every namespace can appear broken even with the correct narrow permission. Correct its requested scope first.

## Read the configuration

- `apiGroups: [""]` means the core API. Deployments use `apps`. Use plural resource names.
- `get` reads one known object. `list` retrieves a collection. `watch` follows changes. Each is a separate grant.
- `roleRef` is immutable. Recreate a binding carefully to point it at another role. The ServiceAccount namespace in `subjects` identifies the caller.

## Practice the control

[Run the lab and inspect the commands](06-lab.md#procedure). Compare permitted and forbidden actions. [Check the expected result](06-lab.md#verification) and [resolve common failures](06-lab.md#troubleshooting).

## Production considerations

Use group-based access for people and purpose-specific identities for automation. Review broad rights including wildcard verbs, `bind`, `escalate` and `impersonate`. Time-limit emergency access and audit its use.

## CKS practice tip

Check a positive and a negative verb in the same namespace, then repeat the positive verb in another namespace.

[Two exercises](../practice/exercises.md#unit-06) · [Solutions](../practice/answers.md#unit-06)

## Official references

- [Using RBAC Authorization](https://kubernetes.io/docs/reference/access-authn-authz/rbac/)
- [Role Based Access Control Good Practices](https://kubernetes.io/docs/concepts/security/rbac-good-practices/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/05-binaries.md) · [Next](../02-cluster-hardening/07-service-accounts.md)
