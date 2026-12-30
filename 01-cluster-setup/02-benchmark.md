# 02 · Check control plane and node settings against CIS

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/01-network-policy.md) · [Next](../01-cluster-setup/03-ingress-tls.md)

**Cluster Setup** · [Lab 02](02-lab.md) · [Verification](02-lab.md#verification)

## What you will learn

Use a benchmark as a list of questions. Find the setting that a component actually uses and explain why some checks need human review.

## Start with a problem

A report says a control plane file is too open. Changing every file to the same mode could break the cluster. First identify which file is active, who owns it and what permission the service needs.

## Key terms

- **CIS** publishes security benchmarks. A **profile** is a set of checks for one kind of installation.
- **kube-bench** tests many benchmark items. **Manual** checks require evidence beyond a script.
- A **static Pod** starts from a local file watched by the kubelet. Its copy in the API is not the configuration source.

## How it works

Start with the distribution, Kubernetes release and node role. The report for a managed service may give some checks to the provider. A local kubeadm cluster exposes different evidence. Match the exact benchmark revision and tool mapping. Never invent a benchmark number when a release is newer than the scanner.

Review the API server's authenticated access, authorization modes, admission and audit. For etcd check client and peer trust separately. Client certificate verification protects database access. Peer verification protects replication. A publicly reachable etcd can bypass the API's normal controls. For the kubelet check its secure listener, client trust and authorization. For DNS identify the real implementation. CoreDNS often backs the Service named kube-dns. Inspect its ServiceAccount, allowed API reads, forwarding destinations and config access.

A missing command-line flag may mean a component is using its default or a structured configuration file. Check both. Record the source, observed value, expected value, owner, exception, action and date. A passing scan cannot establish that every workload is safe.

## Read the configuration

- `--authorization-mode` or a structured authorization file describes the authorizers. Look for Node and RBAC in kubeadm.
- The kubelet's `authentication.anonymous.enabled` and `authorization.mode` govern different decisions.
- `--client-cert-auth` and `--peer-client-cert-auth` on etcd cover different connections. Review trusted CA file paths without displaying key material.

## Practice the control

[Run the lab and inspect the commands](02-lab.md#procedure). Match a finding to live configuration. [Check the expected result](02-lab.md#verification) and [resolve common failures](02-lab.md#troubleshooting).

## Production considerations

For a real host use a release of kube-bench whose supported profile matches your distribution. Inspect a privileged scanner job before installation. A read-only host mount can still expose confidential data. Keep reports private. Remediate one control per change window.

## CKS practice tip

Read the benchmark's audit procedure before applying its recommendation. Recheck the running process and cluster health afterwards.

[Two exercises](../practice/exercises.md#unit-02) · [Solutions](../practice/answers.md#unit-02)

## Official references

- [aquasecurity/kube-bench](https://github.com/aquasecurity/kube-bench)
- [CIS Kubernetes Benchmarks](https://www.cisecurity.org/benchmark/kubernetes)
- [Kubelet authentication/authorization](https://kubernetes.io/docs/reference/access-authn-authz/kubelet-authn-authz/)
- [Security Checklist](https://kubernetes.io/docs/concepts/security/security-checklist/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/01-network-policy.md) · [Next](../01-cluster-setup/03-ingress-tls.md)
