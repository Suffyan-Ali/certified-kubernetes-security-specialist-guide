# 16 · Separate tenants and sandbox workloads

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/15-secrets.md) · [Next](../04-microservices/17-encryption.md)

**Minimize Microservice Vulnerabilities** · [Lab 16](16-lab.md) · [Verification](16-lab.md#verification)

## What you will learn

Separate teams using namespaces, quotas, policy and optional sandbox runtimes. Explain which risks each boundary leaves open.

## Start with a problem

A batch team fills a node with Jobs. The billing team also shares the cluster. A namespace separates names but does not reserve compute or provide a separate kernel. Decide which kind of isolation the two teams need.

## Key terms

- A **tenant** is a group sharing infrastructure.
- A **request** is a scheduling input. A **limit** controls runtime resource use.
- A **RuntimeClass** selects a runtime handler. A sandbox can intercept system calls or use a small virtual machine.

## How it works

Start with separate namespaces and RBAC. Add network restrictions, Pod security, quotas and separate credentials. ResourceQuota checks total admitted use within a namespace. LimitRange can supply defaults and constrain individual requests. A quota refusal happens at admission. A Pod admitted with unsatisfied requests may remain Pending. Memory use above a limit can cause an OOM kill. A CPU limit can cause throttling.

A sandbox such as gVisor uses a userspace kernel to reduce direct interaction with the host kernel. Kata uses virtual machines. RuntimeClass maps a Kubernetes name to a handler installed on each eligible node. The scheduler must choose a compatible node. An object alone cannot install the implementation. Sandboxes can affect startup time, syscall compatibility, device support and memory use.

A taint repels Pods without an appropriate toleration. Toleration alone does not guarantee placement. Use appropriate affinity and protected labels for dedicated pools. Untrusted tenants may need separate clusters and cloud accounts. Namespaces do not isolate cluster-scoped resources or the entire control plane.

## Read the configuration

- [quota.yaml](quota.yaml) allows one non-terminal Pod. The CPU and memory budgets are aggregate limits.
- LimitRange defaults apply at admission to missing fields. Check the stored Pod to see actual values.
- [sandbox.yaml](sandbox.yaml) selects a preinstalled runsc handler on a labelled node. Its example label is for scheduling in a lab only.

## Practice the control

[Run the lab and inspect the commands](16-lab.md#procedure). Prove a quota limit and inspect runtime selection. [Check the expected result](16-lab.md#verification) and [resolve common failures](16-lab.md#troubleshooting).

## Production considerations

Protect the right to change quotas and labels. Account for sidecars, sandbox overhead and rollout surge. A one-Pod quota is intentionally too tight for many rolling updates.

## CKS practice tip

Read the event reason. Exceeded quota, FailedScheduling and FailedCreatePodSandBox are different stages and require different corrections.

[Two exercises](../practice/exercises.md#unit-16) · [Solutions](../practice/answers.md#unit-16)

## Official references

- [Multi-tenancy](https://kubernetes.io/docs/concepts/security/multi-tenancy/)
- [Resource Quotas](https://kubernetes.io/docs/concepts/policy/resource-quotas/)
- [Runtime Class](https://kubernetes.io/docs/concepts/containers/runtime-class/)
- [Containerd Quick Start - gVisor](https://gvisor.dev/docs/user_guide/containerd/quick_start/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/15-secrets.md) · [Next](../04-microservices/17-encryption.md)
