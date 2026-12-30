# 14 · Apply Pod Security Standards and security contexts

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/13-kernel.md) · [Next](../04-microservices/15-secrets.md)

**Minimize Microservice Vulnerabilities** · [Lab 14](14-lab.md) · [Verification](14-lab.md#verification)

## What you will learn

Choose a Pod Security Standard and enforce it with namespace labels. Compare admission checks with what a process actually does.

## Start with a problem

A team runs its first container as root because an image expects to write to the installation directory. You can often remove that need by giving the process a non-root ID and one writable work directory.

## Key terms

- **Pod Security Standards** or PSS are predefined sets of restrictions.
- **Pod Security Admission** or PSA applies those standards at the API.
- A **security context** tells the kubelet and runtime how to run a Pod or container.

## How it works

Privileged places no PSS restrictions. Baseline blocks many high-risk choices such as privileged mode and host namespaces. Restricted builds on Baseline with stronger Linux requirements such as non-root execution, no privilege escalation, dropping all capabilities and an approved seccomp profile. Read the version-specific list. Restricted does not itself require a read-only root filesystem.

Configure three independent modes. Warn gives the caller feedback. Audit records policy violations in audit annotations when logging is enabled. Enforce rejects violating Pods. Existing Pods are not automatically evicted by adding labels. A Deployment can be stored while its controller later fails to create Pods. Inspect ReplicaSet events.

Kubernetes lets you set common Pod defaults and more specific container settings. Container settings take precedence where both exist. Inspect init containers, sidecars and ephemeral containers too. A privileged process, host PID or host network access, hostPath volumes and a runtime socket can remove important isolation. Avoid them in application namespaces.

## Read the configuration

- [safe.yaml](safe.yaml) uses numeric UID and GID 10001. `fsGroup` lets a supported volume work with the non-root process.
- The container drops all capabilities, uses RuntimeDefault seccomp and disables escalation. A capability should return only if the workload and selected standard permit it.
- The `emptyDir` is temporary. Size and resource limits reduce impact but disk accounting can lag.

## Practice the control

[Run the lab and inspect the commands](14-lab.md#procedure). Deny an unsafe Pod and admit a safe one. [Check the expected result](14-lab.md#verification) and [resolve common failures](14-lab.md#troubleshooting).

## Production considerations

Start with audit and warn. Repair image ownership, ports and volume permissions before enforcement. Pin the policy minor while preparing for a version change. Keep system exceptions narrow and monitored.

## CKS practice tip

Use a Pod in a server dry run to see the actual admission decision. Do not assume a successful Deployment apply proves that its Pods can start.

[Two exercises](../practice/exercises.md#unit-14) · [Solutions](../practice/answers.md#unit-14)

## Official references

- [Pod Security Standards](https://kubernetes.io/docs/concepts/security/pod-security-standards/)
- [Pod Security Admission](https://kubernetes.io/docs/concepts/security/pod-security-admission/)
- [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/13-kernel.md) · [Next](../04-microservices/15-secrets.md)
