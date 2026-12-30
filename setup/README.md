# Ubuntu workshop

[Home](../README.md) · [Version decisions](../SOURCES.md) · [Coverage](../COVERAGE.md) · [Checks](../VALIDATION.md)

Use Ubuntu 24.04 LTS on x86-64 as the baseline. The numbers below are planning estimates for one track at a time. Allow extra space for image caches and snapshots. A Linux container shares the host kernel. Use a separate Ubuntu VM for experiments that can affect the host. Use private networking with outbound package access and no public listeners.

| Track | Where you work | Suggested budget | Lessons |
|---|---|---|---|
| L | Local Bash shell, no cluster | 1 CPU, 1 GB spare RAM | 05, 23, 24 and selected checks |
| K | Local kind cluster `cks-core`, 1 control plane and 1 worker | 4 CPUs, 6 GB spare RAM, 15 GB disk | 02, 03, 06–08, 14–16, 20, 25, 26 |
| N | Separate kind cluster `cks-net`, 1 control plane and 2 workers | 4 CPUs, 8 GB spare RAM, 20 GB disk | 01, 04, 17 |
| D | Dedicated Docker build environment | 2 CPUs, 4 GB RAM, 12 GB disk | 18, 19, 21 |
| U | Fresh VM with console and sudo | 2 CPUs, 4 GB RAM, 20 GB disk | 10–13, 22 |
| V | Two kubeadm VMs on an isolated network | 2 CPUs, 4 GB RAM and 24 GB disk each | 09 |

## 1. Set up the working directory

Open a **new** Bash terminal. Use an ordinary user. Read scripts before running them. Keep the Git directory free of kubeconfigs, environment files, private keys, captures and generated reports.

```bash
sudo apt-get update
sudo apt-get install -y git ca-certificates curl jq openssl python3 python3-yaml iproute2 util-linux
git clone https://github.com/Suffyan-Ali/certified-kubernetes-security-specialist-guide.git
cd certified-kubernetes-security-specialist-guide
bash --version | head -1
python3 --version
jq --version
openssl version
python3 setup/verify.py
bash setup/offline.sh
```

The checks use Bash 5, Python 3.10+, PyYAML 6, jq 1.6+, OpenSSL 3, curl 8 and GNU coreutils. Local tests use loopback sockets. See [test limits](../VALIDATION.md). Start [here without a cluster](../01-cluster-setup/05-lab.md).

## 2. Install the tools for your track

Use the signed packages or verified release instructions linked below. Check the architecture with `uname -m`. Record exact patch versions when you practice. Do not run remote installation scripts from an unfamiliar source. Release and scanner database downloads need internet access.

- K, N and D use [Docker Engine for Ubuntu](https://docs.docker.com/engine/install/ubuntu/) 27+ with the Buildx plugin 0.14+. Check that `docker info` works as the intended lab user. Docker daemon access can control the host. Use a dedicated VM if this is inappropriate for your laptop.
- K and N use [kind v0.33.0](https://github.com/kubernetes-sigs/kind/releases/tag/v0.33.0), [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/) and [Helm](https://helm.sh/docs/intro/install/) 3.15+ or 4. Use kubectl 1.37.x for K and 1.36.x for N. One 1.37 client is also within one minor for both clusters. Prefer matching versions. The app image is BusyBox 1.37.0. Its version is unrelated to the Kubernetes release.
- N needs a native Linux kernel that supports BPF and WireGuard. Check the [Cilium requirements](https://docs.cilium.io/en/stable/operations/system_requirements/) first. For the optional short packet test install `tcpdump` inside the isolated Linux environment. Use a rootful lab Docker daemon for the namespace test.
- D uses [Syft 1.x](https://github.com/anchore/syft), [KubeLinter 0.7+](https://github.com/stackrox/kube-linter) and [Trivy 0.60+](https://trivy.dev/latest/docs/target/container_image/). Use a maintained, independently verified patch release with the flags shown in each lesson. Use [Cosign](https://docs.sigstore.dev/cosign/verifying/verify/) for optional release validation. Where a legacy CLI example requires 2.x, check your release help. Never relax signer checks to work around version differences.
- U needs systemd, sudo, coreutils and the common packages above. Install `apparmor-utils` and `ufw` in the disposable VM as needed. Use the [extension notes](extensions.md) for Falco, a sandbox runtime, mesh or containment. For V follow the [upgrade runbook](upgrade.md).

```bash
docker version
docker buildx version
kind version
kubectl version --client
helm version
kind get clusters
```

Names `cks-core`, `cks-net` and `cks-storage` are reserved for this workshop. Stop if one belongs to someone else. Use an isolated Docker context. If you already use a shell alias named `k`, open `bash --norc` before sourcing the helper.

## 3. Build one cluster

For K, use the following commands from the repository root.

```bash
bash setup/create.sh core
source setup/select.sh core
kubectl config current-context
k get nodes -o wide
k get pod,networkpolicy,resourcequota
```

Expect `kind-cks-core`, two Ready nodes and an empty `workshop`. [core.yaml](core.yaml) mounts the audit policy at startup. The default network here is unsuitable for proving the policy exercises.

For N use a separate shell. [net.yaml](net.yaml) disables the built-in CNI. [create.sh](create.sh) installs Cilium 1.20.6 with Kubernetes IP assignment and WireGuard. Nodes may be NotReady until the agent starts.

```bash
bash setup/create.sh net
source setup/select.sh net
kubectl config current-context
k get nodes -o wide
kubectl -n kube-system get pods -l k8s-app=cilium
kubectl -n kube-system get pods -l k8s-app=kube-dns --show-labels
```

Expect `kind-cks-net`, three Ready nodes, an agent on each and ready DNS Pods. A running agent is only a starting check. Prove traffic behavior in [Lab 01](../01-cluster-setup/01-lab.md). If your routes overlap the Pod or Service ranges, use a separate private VM network.

## 4. Know the scope before applying anything

Each new terminal must run the matching `source setup/select.sh core` or `source setup/select.sh net`. Stop on errors. The helper sets a private `KUBECONFIG` for the current shell and defines `k` with an explicit context and namespace. Bare `kubectl` uses the lab kubeconfig but defaults to the namespace in that file. Cluster-scoped objects affect the whole lab. Inspect selectors carefully.

```bash
type k
printf '%s\n' "$CKS_CONTEXT" "$KUBECONFIG"
kubectl config current-context
k auth can-i create pods
k apply --dry-run=server -f 04-microservices/safe.yaml
k get events --sort-by=.metadata.creationTimestamp
```

A server preview exercises validation and admission. Scheduling, pulling, kernel controls and network enforcement need actual runs. Use one lab at a time. Read its cleanup before starting. Some negative tests must fail. Check the exact rejection reason. An unrelated failure earns no credit.

## 5. Troubleshoot and remove only your lab

For a failed launch check `docker ps -a`, `kind get clusters`, available storage and the image pull error. If the API is unavailable read the kubelet journal with `docker exec cks-core-control-plane journalctl -u kubelet --no-pager -n 50`. For N check `helm status cilium -n kube-system` and Cilium logs in the selected lab. Keep logs private. See the [decision guide](../practice/troubleshooting.md).

Finish the lesson cleanup. To discard a whole lab, verify its name and run **only the matching line**. This destroys its data and audit logs. Preserve any private evidence you need first.

```bash
kind get clusters
kind delete cluster --name cks-core --kubeconfig "$HOME/.local/state/cks-workshop/cks-core.kubeconfig"
```

```bash
kind delete cluster --name cks-net --kubeconfig "$HOME/.local/state/cks-workshop/cks-net.kubeconfig"
```

Confirm absence with `kind get clusters`. If a stale lab file remains, check its context list with `kubectl --kubeconfig FILE config get-contexts` using the exact path above. Remove only the retired lab file after confirming the cluster is gone. Close the terminal to restore your normal shell environment. A new build is the preferred rollback for this small workshop.
