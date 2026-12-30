# Kubernetes security glossary

[Home](../README.md) · [Command sheet](commands.md)

## Identity and policy

| Term | Plain meaning |
|---|---|
| Authentication | Establish who made a request. |
| Authorization | Decide whether the identity may perform a particular operation. |
| Admission | Evaluate an allowed write before storing it. Some admission steps also change defaults. |
| Principal | A user or workload identity that can take an action. |
| RBAC | Role-based access control. Rules grant verbs on resources to subjects through bindings. |
| RoleBinding | Grants a Role or ClusterRole's applicable permissions inside one namespace. |
| ClusterRoleBinding | Grants a ClusterRole across the cluster, including applicable namespaced permissions. |
| ServiceAccount | A namespaced identity used by applications. |
| Audience | The intended recipient of a token. A verifier checks whether the token was issued for it. |
| CEL | Common Expression Language. Kubernetes can use it to check object fields in an admission policy. |
| NodeRestriction | Admission plugin that restricts changes made by recognized kubelet identities. |
| Kubeconfig | Client file describing clusters, identities and contexts. Treat it as sensitive. |

## Workloads and hosts

| Term | Plain meaning |
|---|---|
| Namespace | A scope for names and policies. It shares underlying infrastructure. |
| UID | In Linux, a numeric user ID. In Kubernetes metadata, a value that distinguishes an individual object from a replacement. |
| CRI | Container Runtime Interface used by the kubelet to ask a runtime to manage containers. |
| Capability | A specific Linux privilege that a process can hold independently of others. |
| Seccomp | A kernel filter for system calls. |
| AppArmor | A Linux security mechanism that enforces profiles for programs, including file access rules. |
| SELinux | Mandatory access control using security labels and policy. |
| Sandbox | A runtime boundary that can reduce direct contact with the host kernel. |
| PSS and PSA | Pod Security Standards define profiles. Pod Security Admission applies them to namespace workloads. |
| Request and limit | A resource request influences placement. A limit constrains consumption through the relevant mechanism. |
| PDB | A PodDisruptionBudget constrains voluntary evictions. It cannot prevent every outage. |
| CIS benchmark | Versioned recommendations for reviewing a system's security configuration. |

## Network and storage

| Term | Plain meaning |
|---|---|
| CNI | Container Network Interface. Plugins connect workloads to networks. Policy support depends on the implementation. |
| Ingress and egress | Incoming and outgoing connections relative to the selected workload. An Ingress object separately describes HTTP routing. |
| EndpointSlice | A set of endpoint addresses, ports and conditions associated with a Service. |
| TLS and mTLS | TLS protects a connection and normally authenticates the server. Mutual TLS authenticates both ends. |
| SAN | Subject alternative name. A certificate field used to check the intended host. |
| IMDS | Instance metadata service. Cloud hosts may use it to obtain configuration or temporary credentials. |
| etcd | The key-value store used by Kubernetes for cluster state. |
| KMS | Key management service. Kubernetes can use it to protect data encryption keys. |
| Base64 | A reversible text representation of bytes. Anyone with the encoded data can decode it. |

## Release and evidence

| Term | Plain meaning |
|---|---|
| Digest | A content identifier. Changing the referenced bytes changes the expected digest. |
| Signature | Evidence checked against an expected key or identity to verify an artifact. |
| SBOM | Software bill of materials. A list of components identified in an artifact. |
| Provenance | A record describing how, where and from which inputs an artifact was built. |
| CVE | A public identifier for a reported vulnerability. It alone does not describe risk in your deployment. |
| Audit ID | Identifier used to connect stages of one Kubernetes API request. |
| eBPF | Linux technology that lets verified programs run at defined kernel hooks, including for observability. |
| False positive | A detection that flags activity that turns out to be acceptable. |
| Containment | A measure that limits current harm while investigation continues. |
| Chain of custody | A record of who obtained, stored, copied or transferred evidence and when. |
