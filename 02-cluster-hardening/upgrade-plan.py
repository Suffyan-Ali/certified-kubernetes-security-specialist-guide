"""Conservative practice checks for a single minor kubeadm step. No cluster access."""
import argparse
p = argparse.ArgumentParser()
p.add_argument("current", type=int)
p.add_argument("target", type=int)
p.add_argument("kubelet_after", type=int)
p.add_argument("--backup-verified", action="store_true")
p.add_argument("--capacity-checked", action="store_true")
a = p.parse_args()
if a.target != a.current + 1:
    p.error("Plan exactly one minor step for this exercise.")
if a.kubelet_after != a.target:
    p.error("This lab finishes with matching kubelet and API server minors.")
if not (a.backup_verified and a.capacity_checked):
    p.error("Rehearse recovery and check capacity before proceeding.")
print("Planning checks passed. Still inspect PDBs, skew, add-ons and kubeadm upgrade plan.")
