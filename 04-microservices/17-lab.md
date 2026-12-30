# Lab 17 · Protect traffic between Pods

[Theory and field guide](17-encryption.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track N** · Network cluster · Kubernetes 1.36.4 · kind 0.33.0 · Cilium 1.20.6 · kubectl 1.36.x

Network cluster on a WireGuard-capable kernel. On Ubuntu install tcpdump and util-linux for the optional private capture. No other workshop policies. See the [Istio alternative](../setup/extensions.md#mesh-check).
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Place the Pods on known nodes

```bash
source setup/select.sh net
d=01-cluster-setup
k apply -f "$d/traffic.yaml"
```

### 2. Pin only the server Pod and create its Service

```bash
k apply -f 04-microservices/cross-node.yaml
k wait --for=condition=Ready pod/client pod/guest pod/shop --timeout=2m
k get pods -o wide
```

### 3. Inspect agent encryption on the client worker

```bash
agent=$(kubectl -n kube-system get pods -l k8s-app=cilium --field-selector spec.nodeName=cks-net-worker -o jsonpath='{.items[0].metadata.name}')
kubectl -n kube-system exec "$agent" -c cilium-agent -- cilium-dbg status
pid=$(docker inspect -f '{{.State.Pid}}' cks-net-worker)
sudo -v
sudo timeout 15 nsenter -t "$pid" -n tcpdump -ni eth0 -c 10 -s 80 'udp port 51871' &
capture=$!
```

## Verification

```bash
ip=$(k get pod shop -o jsonpath='{.status.podIP}')
for i in 1 2 3 4; do k exec client -- wget -T 3 -qO- "http://$ip:8080/"; done
wait "$capture"
k exec guest -- wget -T 3 -qO- "http://$ip:8080/"
```

**Read the result.** Both should get shop-ready. Look for WireGuard enabled, expected peer count and concurrent tunnel packets during the cross-node test. A timeout can simply mean fewer than ten packets. Background traffic is possible. Do not claim per-request encryption based on an unrelated packet.

## Troubleshooting

Confirm the actual Pod node names, kernel support and correct outer interface. Compare agent status on both workers. If large transfers alone fail inspect MTU. An empty capture is inconclusive.

## Cleanup and rollback

```bash
k delete -f 01-cluster-setup/traffic.yaml -f 01-cluster-setup/web.yaml --ignore-not-found
# The network cluster keeps its original encryption settings.
```

[Two exercises](../practice/exercises.md#unit-17) · [Solutions](../practice/answers.md#unit-17) · [Sources](17-encryption.md#official-references)
