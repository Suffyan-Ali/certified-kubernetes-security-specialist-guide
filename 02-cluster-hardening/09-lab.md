# Lab 09 · Plan and perform a safe cluster upgrade

[Theory and field guide](09-upgrades.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track V** · Upgrade VM pair · kubeadm on Ubuntu 24.04 · Kubernetes 1.36 to 1.37

Local planning uses Python 3.10+. The live part requires the two disposable VMs in [the upgrade runbook](../setup/upgrade.md), snapshots and console access. Only the first two commands are offline.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Try a bad jump and then a supported planning example

```bash
python3 02-cluster-hardening/upgrade-plan.py 35 37 37
python3 02-cluster-hardening/upgrade-plan.py 36 37 37 --backup-verified --capacity-checked
```

### 2. On the lab control VM check the starting state

```bash
kubectl config current-context
kubectl get nodes -o wide
kubectl get pdb -A
kubectl get --raw='/readyz?verbose'
```

### 3. Perform the guarded minor update

Follow [steps 1–5 of the VM runbook](../setup/upgrade.md) in order. Use its terminal labels. Stop if a check fails. Record package versions before and after each node.

## Verification

```bash
kubectl version
kubectl get nodes -o wide
kubectl get pods -A
kubectl get --raw=/readyz
kubectl get nodes -o custom-columns='NODE:.metadata.name,CORDONED:.spec.unschedulable'
```

**Read the result.** The first planning attempt should fail. The second passes only the planning assumptions. For the live upgrade require 1.37 components, Ready nodes, no accidental cordon and the same working application test as before.

## Troubleshooting

If apt offers no target, check the signed minor-specific repository. If a drain stalls, inspect PDB status, unmanaged Pods and storage. If API health fails, stop before touching a worker.

## Cleanup and rollback

Use the [VM recovery steps](../setup/upgrade.md#recovery). Uncordon a healthy node if maintenance was cancelled safely. For an incomplete control-plane change restore the coordinated lab snapshots instead of forcing package downgrades.

[Two exercises](../practice/exercises.md#unit-09) · [Solutions](../practice/answers.md#unit-09) · [Sources](09-upgrades.md#official-references)
