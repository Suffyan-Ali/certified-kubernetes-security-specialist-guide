# Where Kubernetes makes a security decision

[Home](README.md) · [Glossary](practice/glossary.md) · [Start lesson 01](01-cluster-setup/01-network-policy.md)

Imagine a billing service. A developer can update it. The service needs to write temporary files, call one database and receive HTTPS traffic. It has no reason to list Kubernetes Secrets. Start with those four facts. They tell you what to permit and what evidence to collect.

A **trust boundary** is a point where one component must decide how much it trusts another. A password, a role, a network route and a filesystem permission answer different questions. Good designs check the right question at each boundary.

## Follow one change

A user submits a Deployment. The API server handles the request. A controller later creates a ReplicaSet, and another controller creates Pods. Those later requests have their own identities. The scheduler chooses a node. Its kubelet asks a runtime to start containers. A networking plugin connects the Pod. Each boundary creates another chance to detect a mistake.

```mermaid
flowchart TD
  A["Client and kubeconfig"] --> B["TLS and API authentication"]
  B --> C{"Authorized for this action?"}
  C -->|No| D["Refusal and audit evidence"]
  C -->|Yes| E{"Admission accepts the change?"}
  E -->|No| D
  E -->|Yes| F["API writes desired state to etcd"]
  F --> G["Controllers watch through the API"]
  G --> H["Pod request and scheduling"]
  H --> I["Kubelet and runtime"]
  I --> J["Process and kernel controls"]
  I --> K["Pod network controls"]
```

This is a simplified write path. Controllers, scheduler and kubelets use the API. They do not need direct etcd access. A read still requires an identity and authorization. Ordinary reads do not pass through write admission. Audit policy decides which stages are recorded, including successful actions.

## Four questions for a failed change

1. **Can I securely reach the API?** The client checks the server certificate and trusted authority. A wrong name or an expired certificate can stop the connection before a request arrives.
2. **Who does it see?** Authentication checks a client certificate, bearer token or another configured identity method. Invalid credentials can yield 401. Anonymous access, when enabled, has its own identity.
3. **Can this identity perform the verb here?** Authorization checks attributes such as namespace, API group, resource and subresource. Reading a Pod and reading its logs are separate actions. A denial often returns 403.
4. **Is this particular change acceptable?** Admission can default fields, validate the resulting object, enforce a namespace policy or enforce a quota. A 403 can come from admission too. Read the reason. An authorized create can still fail.

For example, a Role may allow a developer to create Pods. A restricted namespace may reject a Pod configured to run as root. The correct repair is to change the Pod. Giving the developer more permissions could increase exposure while leaving the original problem in place.

## What to protect

| Boundary | Prevent | Detect and investigate | Recover |
|---|---|---|---|
| Developer to API | Private endpoint, trusted TLS, short-lived identity and narrow RBAC | Audit user, impersonated identity, verb, target and result | Withdraw excessive grant and revoke exposed login at its issuer |
| API to etcd | Limit network clients, require client certificates, encrypt selected data | Check client settings, health and protected backup records | Restore a tested snapshot with the required keys and configuration |
| Control plane to node | Node identities, Node authorizer, NodeRestriction and secured kubelet | Compare node names, certificate identity, events and service logs | Replace a compromised node from a trusted image |
| Registry to runtime | Review builds, verify signer, pin digest, enforce admission | Compare build evidence with pulled image ID and runtime activity | Roll out a known-good artifact with a new trusted release record |
| Pod to kernel | Non-root identity, minimal capabilities, seccomp and AppArmor | Inspect process state and relevant denial logs | Replace the affected workload after fixing the template |
| Pod to service | Limit directions and peers, verify TLS identities | Compare DNS, endpoints, flows and peer certificates | Restore only necessary connections and rotate affected identities |

## Keep the administrator boundary small

A kubeconfig may refer to certificate files, contain credential data or start a helper program. Use only trusted files. Keep personal and lab credentials separate. Restrict the containing directory and user file. Never post `kubectl config view --raw`, token output, Secret YAML, unfiltered audit logs or admin.conf. A copied client certificate can remain valid after a local copy is deleted. Follow the actual issuer's revocation and renewal process.

On the core lab, after [setup](setup/README.md), inspect only these non-secret facts.

```bash
source setup/select.sh core
kubectl config current-context
stat -c '%a %U %n' "$KUBECONFIG"
k auth whoami
k auth can-i create pods
k auth can-i get pods --subresource=log --as=system:serviceaccount:workshop:default
k get --raw=/readyz
```

Check the lab context and file owner. The kubeconfig must be private. The administrator should be able to create Pods. The default application identity should lack Pod log access in a fresh lab. An unexpected yes needs investigation. `readyz` reports API readiness. It cannot certify the security of the cluster.

## Extra production perspective

In a managed cluster identify who patches each component, controls the endpoint, owns keys, configures workload access and retains audit data. The provider may run the control plane while the customer still owns RBAC and application settings. In a self-managed cluster protect administrator workstations, the certificate authority, etcd backups and node provisioning as carefully as the running API.

Before a change, write down what must still work. Keep a working recovery session. Preview the smallest change, test a permitted action, test a forbidden one, inspect evidence, then record how to reverse it. This is the method used throughout the guide.

[Security checklist](https://kubernetes.io/docs/concepts/security/security-checklist/) · [Authorization](https://kubernetes.io/docs/reference/access-authn-authz/authorization/) · [Admission](https://kubernetes.io/docs/reference/access-authn-authz/admission-controllers/) · [Node authorization](https://kubernetes.io/docs/reference/access-authn-authz/node/) · [Ports](https://kubernetes.io/docs/reference/networking/ports-and-protocols/)
