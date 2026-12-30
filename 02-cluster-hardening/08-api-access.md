# 08 · Limit Kubernetes API access and admission

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/07-service-accounts.md) · [Next](../02-cluster-hardening/09-upgrades.md)

**Cluster Hardening** · [Lab 08](08-lab.md) · [Verification](08-lab.md#verification)

## What you will learn

Follow a request through the API server. Limit who can reach it, what they can do and what object shapes are acceptable.

## Start with a problem

A developer is allowed to create configuration. Your team still requires an owner label. Removing create permission would block good configurations too. Authorization and admission answer different questions.

## Key terms

- **Authentication** establishes the caller. **Authorization** checks the requested action.
- **Admission** can change or reject an allowable write before it is stored.
- **CEL** is the Common Expression Language, used in a native validation policy.

## How it works

A client first reaches the endpoint and verifies the server certificate. The API server can recognize a client certificate, a trusted identity provider's token or a ServiceAccount credential. Authentication failure often returns 401. An authenticated identity without permission usually gets 403. Anonymous requests may also receive 403. Read the message.

```mermaid
flowchart TD
 A["TLS and identity"] --> B{"Authorized action?"}
 B -->|No| C["Return a refusal"]
 B -->|Write allowed| D["Mutation and object checks"]
 D --> E{"Validation passes?"}
 E -->|No| C
 E -->|Yes| F["Persist the object"]
 B -->|Read allowed| G["Return permitted data"]
```

Ordinary reads bypass admission. A mutating webhook can add defaults. A validating webhook can check external information. The native policy in this lab runs inside the API server. The policy contains the test. Its binding activates the decision for matching objects.

The Node authorizer recognizes kubelets under `system:node:<node-name>` in `system:nodes`. It ties many reads to Pods assigned to that node. NodeRestriction limits which Node and Pod fields a kubelet can modify. For isolation labels use a protected prefix such as `example.com.node-restriction.kubernetes.io/isolated` with both controls in place. Limit who may schedule into that pool too.

## Read the configuration

- `matchConstraints` limits the rule to core ConfigMap writes. `has` and membership checks guard missing labels.
- `failurePolicy: Fail` controls evaluation errors. `validationActions: [Deny]` rejects a failed validation.
- The namespace selector in [the binding](admission.yaml) contains the effect. It does not authorize API access.

## Practice the control

[Run the lab and inspect the commands](08-lab.md#procedure). Separate identity, permission and admission. [Check the expected result](08-lab.md#verification) and [resolve common failures](08-lab.md#troubleshooting).

## Production considerations

Limit 6443 to approved clients and node paths. Use strong human sign-in and short-lived credentials. Treat kubeconfig as executable, sensitive input because it can invoke credential plugins. Use owner-only permissions on private files, separate admin contexts and protected recovery access. Start new policy in Warn or Audit mode and measure failures.

## CKS practice tip

Distinguish a missing permission from a refused object. An affirmative `can-i` can coexist with a denial at admission.

[Two exercises](../practice/exercises.md#unit-08) · [Solutions](../practice/answers.md#unit-08)

## Official references

- [Authenticating](https://kubernetes.io/docs/reference/access-authn-authz/authentication/)
- [Authorization](https://kubernetes.io/docs/reference/access-authn-authz/authorization/)
- [Using Node Authorization](https://kubernetes.io/docs/reference/access-authn-authz/node/)
- [Admission Control in Kubernetes](https://kubernetes.io/docs/reference/access-authn-authz/admission-controllers/)
- [Validating Admission Policy](https://kubernetes.io/docs/reference/access-authn-authz/validating-admission-policy/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/07-service-accounts.md) · [Next](../02-cluster-hardening/09-upgrades.md)
