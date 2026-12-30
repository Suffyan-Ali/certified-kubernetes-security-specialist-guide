# Additional lab environments

[Workshop](README.md) · [Matrix](../COVERAGE.md)

Each exercise is independent. These extend the main labs. Install optional components only in disposable environments. The example names below assume a clean cluster and an empty `workshop` namespace. A missing driver, CRD or runtime is an unmet prerequisite. Record the installed versions. Compatibility of all optional combinations has not been verified.

## Sandbox runtime

Use a dedicated kubeadm test cluster with a worker named `cks-worker`, containerd 2.x and configuration version 3. Take a VM snapshot. Use the [gVisor installation guide](https://gvisor.dev/docs/user_guide/install/) and [containerd integration](https://gvisor.dev/docs/user_guide/containerd/quick_start/) on the empty worker. Use the matching runsc binary and shim. Keep runc as the default.

1. In the worker console confirm `runsc --version`, `command -v containerd-shim-runsc-v1` and `containerd --version`. Save the current configuration outside the repository. With a fresh unoccupied worker, merge the following table once into `/etc/containerd/config.toml`. Preserve the other runtime tables.

```toml
[plugins."io.containerd.cri.v1.runtime".containerd.runtimes.runsc]
  runtime_type = "io.containerd.runsc.v1"
```

2. On the worker inspect `sudo containerd config dump` locally. Restart with `sudo systemctl restart containerd`. Check `sudo systemctl is-active containerd` and `sudo crictl info`. Stop if the runtime is unhealthy. Restore the snapshot if needed.
3. From the VM cluster administrator shell, verify the context belongs to the disposable pair. Use a clean namespace. Stop if the class or label is already in use.

```bash
kubectl config current-context
kubectl get nodes --show-labels
kubectl get runtimeclass
kubectl create namespace workshop
kubectl label node cks-worker cks-runtime=runsc
kubectl apply -f 04-microservices/sandbox.yaml
kubectl patch --local -f 04-microservices/safe.yaml --type merge \
  -p '{"spec":{"runtimeClassName":"cks-sandbox"}}' -o yaml | kubectl apply -f -
kubectl -n workshop wait --for=condition=Ready pod/ledger --timeout=2m
kubectl -n workshop get pod ledger -o custom-columns='HANDLER_CLASS:.spec.runtimeClassName,NODE:.spec.nodeName'
kubectl -n workshop exec ledger -- cat /scratch/state
```

4. Expect `cks-sandbox`, `cks-worker` and `ready`. On the worker compare `sudo crictl pods --name ledger` with `sudo crictl inspectp` using that sandbox ID. Look for the actual runtime handler and a runsc shim in `ps -eo comm,args | grep '[c]ontainerd-shim-runsc'`. A requested class alone proves only intent. If the Pod is Pending inspect the node label. For a failed sandbox inspect shim availability in the daemon's PATH and the runtime journal.
5. Delete only the new objects. Restore the worker snapshot to undo runtime installation. Recheck node health.

```bash
kubectl -n workshop delete pod ledger
kubectl delete -f 04-microservices/sandbox.yaml
kubectl label node cks-worker cks-runtime-
kubectl delete namespace workshop
```

## Mesh check

Use a separate disposable cluster with a supported [Istio sidecar installation](https://istio.io/latest/docs/setup/getting-started/), default injection webhook, automatic mTLS, permissive inbound traffic and no other authentication or traffic policies. Match `istioctl` to the control plane. Budget 4 CPUs and 8 GB RAM. Do not reuse the sandbox namespace. This example tests workload identity across proxies. It complements the Cilium tunnel in [Lab 17](../04-microservices/17-lab.md).

1. Confirm your lab context and create an injected server and two clients. The second client explicitly skips injection.

```bash
kubectl config current-context
istioctl version
kubectl get peerauthentication -A
kubectl create namespace workshop
kubectl label namespace workshop istio-injection=enabled
meshctl() { kubectl -n workshop "$@"; }
meshctl apply -f 01-cluster-setup/web.yaml
meshctl run member --image=busybox:1.37.0 --command -- sleep 1800
meshctl run plain --labels='sidecar.istio.io/inject=false' --image=busybox:1.37.0 --command -- sleep 1800
meshctl wait --for=condition=Ready pod/shop pod/member pod/plain --timeout=3m
meshctl get pods -o custom-columns='POD:.metadata.name,CONTAINERS:.spec.containers[*].name,INIT:.spec.initContainers[*].name'
istioctl proxy-status
```

2. Confirm `istio-proxy` on shop and member only. The proxy can be a native sidecar. Both clients must reach the server before tightening access. Apply [STRICT](https://istio.io/latest/docs/reference/config/security/peer_authentication/) for the server only.

```bash
meshctl exec member -c member -- wget -T 4 -qO- http://shop/
meshctl exec plain -c plain -- wget -T 4 -qO- http://shop/
meshctl apply -f 04-microservices/strict.yaml
istioctl proxy-status
```

3. After synchronization, repeat the two `wget` commands. Member must get `shop-ready`. Plain must fail on a new connection. If both fail, check labels, sidecar status and conflicting DestinationRules. If both pass, check whether plain was injected and whether the server was selected. Inspect peer identities in mesh telemetry before drawing a broader conclusion.
4. Remove the policy and recheck plain after synchronization. Remove the temporary namespace.

```bash
meshctl delete -f 04-microservices/strict.yaml
meshctl exec plain -c plain -- wget -T 4 -qO- http://shop/
kubectl delete namespace workshop
unset -f meshctl
```

## Falco

Use a fresh Ubuntu 24.04 VM with its own kernel. Snapshot it. Choose a maintained Falco release supporting the [documented flags](https://falco.org/docs/reference/daemon/cli-arguments/). Follow the [official signed Debian package procedure](https://falco.org/docs/setup/packages/) through repository setup. For a foreground-only exercise choose no automatic service installation. Check kernel support before running.

```bash
uname -r
test -r /sys/kernel/btf/vmlinux && echo 'Kernel type information present'
apt-cache policy falco
sudo env FALCO_DRIVER_CHOICE=none apt-get install falco
systemctl list-units --type=service 'falco*'
falco --version
falco --help | grep -E 'validate|rulesfile'
```

Confirm `engine.kind` uses `modern_ebpf` in the lab configuration. If a sensor is already running, choose another fresh VM. Execute [Lab 22](../06-runtime/22-lab.md) in two terminals. A valid rule alone does not show the sensor can see events. Restore the snapshot after the marker test.

## Containment rehearsal

Use a fresh N cluster. Do this separately from Lab 01. Scope is one temporary client Pod in `workshop`. Check `k get networkpolicy` is empty before proceeding. Also account for any Cilium-specific policy. A second policy that permits traffic can defeat isolation.

1. Establish positive controls.

```bash
source setup/select.sh net
k get networkpolicy
k apply -f 01-cluster-setup/traffic.yaml -f 01-cluster-setup/web.yaml
k wait --for=condition=Ready pod/client pod/guest pod/shop --timeout=2m
ip=$(k get pod shop -o jsonpath='{.status.podIP}')
for p in client guest; do k exec "$p" -- wget -T 3 -qO- "http://$ip:8080/"; done
```

2. Both must print `shop-ready`. Apply the hold. Start new connections after enforcement converges.

```bash
k label pod client case=training-hold
k apply -f 06-runtime/quarantine.yaml
k exec client -- wget -T 3 -qO- "http://$ip:8080/"
k exec guest -- wget -T 3 -qO- "http://$ip:8080/"
```

3. Only client should fail. A failure for guest means you have lost the control case. This test checks one outbound path. It cannot guarantee all connections closed. In a real incident preserve evidence, control replacement replicas and revoke exposed credentials as well.
4. Remove the hold, confirm recovery, then delete the fixtures.

```bash
k delete -f 06-runtime/quarantine.yaml
k label pod client case-
k exec client -- wget -T 3 -qO- "http://$ip:8080/"
k delete -f 01-cluster-setup/traffic.yaml -f 01-cluster-setup/web.yaml
```
