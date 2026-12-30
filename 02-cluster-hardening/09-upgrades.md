# 09 · Plan and perform a safe cluster upgrade

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/08-api-access.md) · [Next](../03-system-hardening/10-host-footprint.md)

**Cluster Hardening** · [Lab 09](09-lab.md) · [Verification](09-lab.md#verification)

## What you will learn

Plan a supported update, protect availability during maintenance and know when to stop or recover.

## Start with a problem

A security advisory affects your patch release. The newest packages are tempting. An incompatible node agent or removed API could turn a routine update into an outage. Check the fixed version and dependencies before changing anything.

## Key terms

- **Version skew** is a supported difference between component versions.
- **Cordon** blocks ordinary new scheduling. **Drain** evicts eligible workloads.
- A **PodDisruptionBudget** or PDB limits voluntary disruptions for selected Pods.

## How it works

A patch updates one minor line. A minor upgrade can change APIs and defaults. For kubeadm, take one minor step at a time. Read the release notes for removed APIs, admission behavior and add-on requirements. Check that the target CNI, CSI and runtime support the destination version.

Upgrade the first control plane with kubeadm's plan and apply process. In a larger cluster update the other control planes one by one, then workers. Keep a kubelet no newer than the API servers it talks to. For modern versions the general policy permits up to three older minors for kubelet with additional constraints in mixed clusters. kubectl is normally supported within one minor of the API server. Tool-specific requirements can be stricter.

Draining respects eviction budgets. A single replica with a zero-disruption budget can stop the drain. Plan extra capacity or a maintenance window. DaemonSets remain. Data in emptyDir is local and can be lost. This lab deliberately omits destructive overrides. If the drain refuses, diagnose before continuing.

A database snapshot alone does not back up workload volumes, certificates or encryption provider configuration. A tested recovery plan must include all of them. A downgrade is not a general rollback procedure.

## Read the configuration

- [The planning tool](upgrade-plan.py) checks a conservative training sequence. Its two switches record assumptions rather than testing the cluster.
- `kubeadm upgrade plan` reads actual state. `apply` upgrades the first control plane. `node` prepares another node.
- `apt-mark hold` limits accidental package drift. Reapply holds even after errors.

## Practice the control

[Run the lab and inspect the commands](09-lab.md#procedure). Check supported versions and service health. [Check the expected result](09-lab.md#verification) and [resolve common failures](09-lab.md#troubleshooting).

## Production considerations

Use a rehearsed backup and isolated restore. Replace or update nodes in small groups. Check service health and policy after each group. For a managed control plane use the provider's procedure.

## CKS practice tip

Check the exact required target and node before choosing a package. Do not upgrade kind's internal kubeadm installation in this lab.

[Two exercises](../practice/exercises.md#unit-09) · [Solutions](../practice/answers.md#unit-09)

## Official references

- [Upgrading kubeadm clusters](https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/kubeadm-upgrade/)
- [Version Skew Policy](https://kubernetes.io/releases/version-skew-policy/)
- [Safely Drain a Node](https://kubernetes.io/docs/tasks/administer-cluster/safely-drain-node/)
- [Disaster recovery | etcd](https://etcd.io/docs/v3.6/op-guide/recovery/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/08-api-access.md) · [Next](../03-system-hardening/10-host-footprint.md)
