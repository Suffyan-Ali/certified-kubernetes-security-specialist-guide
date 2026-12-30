# Upgrade one minor on disposable VMs

[Lab 09](../02-cluster-hardening/09-lab.md) · [Setup](README.md) · [Official upgrade order](https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/kubeadm-upgrade/) · [Package repository changes](https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/change-package-repository/)

The exercise starts with an existing working Kubernetes 1.36.x **kubeadm** pair. Use Ubuntu 24.04, systemd, a working CRI runtime, matching kubelet, kubectl and kubeadm packages on both machines, and a CNI verified for both your current and target versions. Pin the latest available patch of 1.36 before starting. Use the same CPU architecture and signed apt source on both. A single worker means a short planned outage during drain. Run only disposable data and tolerate that outage. Never run this on your laptop host, a managed cluster, production, or kind.

If you are creating the pair, follow [node prerequisites](https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/install-kubeadm/), [container runtime setup](https://kubernetes.io/docs/setup/production-environment/container-runtimes/) and [cluster creation](https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/create-cluster-kubeadm/). Choose v1.36 package instructions. Set distinct hostnames `cks-control` and `cks-worker` before init. Use a private NIC, a non-overlapping Pod range suited to your CNI and systemd cgroups. Install only one CNI. Use the generated join command privately on the worker. Check that CoreDNS works. The Cilium pin from the N lab is not a verified choice for this upgrade.

## 1. Check and protect the starting state

Open two VM consoles. **Control** is the administrator shell on cks-control with a private lab kubeconfig. **Worker** is a local sudo shell on cks-worker. Recheck `hostname` every time you switch. Do not copy the administrator file to the worker. On Control run the following.

```bash
hostname
kubectl config current-context
kubectl version
kubectl get nodes -o wide
kubectl get pods -A -o wide
kubectl get pdb -A
kubectl get --raw='/readyz?verbose'
kubectl create ns upgrade-check
kubectl -n upgrade-check create deployment pulse --image=busybox:1.37.0 -- sleep 7200
kubectl -n upgrade-check rollout status deploy/pulse --timeout=3m
kubectl -n upgrade-check exec deploy/pulse -- nslookup kubernetes.default.svc.cluster.local
```

Confirm both nodes Ready, a working lookup and no eviction or storage blockers. Verify backup and restoration in isolation. For this exercise shut both VMs down, save a coordinated pair of offline snapshots with their disks, boot Control then Worker, and repeat the health checks. Confirm you can restore the pair on a detached network. Include CA material and any data encryption provider in the recovery plan. Follow the [etcd recovery guide](https://etcd.io/docs/v3.6/op-guide/recovery/) for the matching etcd version if rehearsing separate database recovery.

## 2. Prepare the package source on Control

The commands assume the existing [official signed source](https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/change-package-repository/) is `/etc/apt/sources.list.d/kubernetes.list` with one v1.36 line and a valid signing key. Check its path and contents first. Use the same block later on Worker. Stop on a signature error, a missing package, or different target versions. Keep each terminal open so the function and `pkg` stay available.

```bash
hostname
dpkg-query -W kubeadm kubelet kubectl
cat /etc/apt/sources.list.d/kubernetes.list
prepare_cks_packages() {
  local list=/etc/apt/sources.list.d/kubernetes.list item
  grep -Fq 'pkgs.k8s.io/core:/stable:/v1.36/deb/' "$list" || return 1
  sudo cp -n "$list" /root/cks-original-kubernetes.list || return 1
  sudo sed -i 's|/v1\.36/deb/|/v1.37/deb/|g' "$list" || return 1
  sudo apt-get update || return 1
  apt-cache madison kubeadm
  pkg=$(apt-cache madison kubeadm | awk '$3 ~ /^1[.]37[.][0-9]+-/ {print $3; exit}')
  test -n "$pkg" || return 1
  for item in kubeadm kubelet kubectl; do
    apt-cache madison "$item" | awk '{print $3}' | grep -Fx "$pkg" || return 1
  done
  printf 'Review this build on both VMs: %s\n' "$pkg"
}
install_cks_packages() {
  local item rc=0
  local -a pins=()
  [[ "$pkg" =~ ^1\.37\.[0-9]+- ]] || return 1
  for item in "$@"; do pins+=("$item=$pkg"); done
  sudo apt-mark unhold "$@" || return 1
  sudo apt-get install -y "${pins[@]}" || rc=$?
  sudo apt-mark hold "$@" || return 1
  return "$rc"
}
prepare_cks_packages
```

Record the exact package string and verify the patch release notes. Check API removals, runtime support and add-on compatibility. Stop if you cannot verify them.

## 3. Upgrade Control

On Control, update the tool before the cluster. Inspect the plan and target. Do not proceed if the plan rejects the change.

```bash
install_cks_packages kubeadm
kubeadm version
sudo kubeadm upgrade plan
printf 'Proposed target v%s\n' "${pkg%%-*}"
```

With a healthy plan, confirm the following operation interactively. Allow the API to restart. Follow the CNI provider's upgrade order if an add-on update is required. This exercise assumes the existing CNI supports both minors without changes.

```bash
sudo kubeadm upgrade apply "v${pkg%%-*}"
kubectl get --raw=/readyz
kubectl drain cks-control --ignore-daemonsets --timeout=5m
install_cks_packages kubelet kubectl
sudo systemctl daemon-reload
sudo systemctl restart kubelet
sudo systemctl is-active kubelet
kubectl wait --for=condition=Ready node/cks-control --timeout=4m
kubectl get nodes -o wide
kubectl uncordon cks-control
kubectl get --raw=/readyz
```

Check API and Control kubelet are both on the chosen patch. A cordoned Ready node can still need maintenance. Inspect `journalctl -u kubelet` if it fails to return.

## 4. Upgrade Worker

In Worker repeat the entire block from step 2. Compare `pkg` with Control. Then on Worker run the next three lines.

```bash
install_cks_packages kubeadm
kubeadm version
sudo kubeadm upgrade node
```

On Control drain the worker. Stop on failure. Do not override an eviction refusal or discard local data. With one worker, application Pods may be Pending until uncordon.

```bash
kubectl drain cks-worker --ignore-daemonsets --timeout=5m
```

Back on Worker update the node software.

```bash
install_cks_packages kubelet kubectl
sudo systemctl daemon-reload
sudo systemctl restart kubelet
sudo systemctl is-active kubelet
kubelet --version
apt-mark showhold
```

## 5. Verify service and close the change

On Control confirm the Worker version and readiness before allowing scheduling.

```bash
kubectl wait --for=condition=Ready node/cks-worker --timeout=4m
kubectl get nodes -o wide
kubectl uncordon cks-worker
kubectl -n kube-system rollout status deployment/coredns --timeout=4m
kubectl -n upgrade-check rollout status deploy/pulse --timeout=4m
kubectl -n upgrade-check exec deploy/pulse -- nslookup kubernetes.default.svc.cluster.local
kubectl get --raw='/readyz?verbose'
kubectl version
kubectl get pods -A
apt-mark showhold
kubectl delete ns upgrade-check
```

Expect the new patch on both nodes, API health, package holds, healthy system Pods and the same Service lookup. Keep a record of any outage. Power down and discard disposable VMs when done.

## Recovery

If only the source changed and no packages changed, restore it with `sudo cp /root/cks-original-kubernetes.list /etc/apt/sources.list.d/kubernetes.list` and run `sudo apt-get update` on the affected VM. If a drain was cancelled, check capacity, health and version before uncordoning that node. If components were changed and the cluster is unhealthy, stop. Preserve private diagnostics. Power off both lab VMs and restore **both** matching snapshots. Never connect a restored duplicate to the live lab. Verify the original versions, DNS, health and workload again. Package downgrades alone cannot rewind etcd or the static Pod manifests.
