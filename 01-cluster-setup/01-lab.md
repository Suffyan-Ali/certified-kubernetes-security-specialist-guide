# Lab 01 · Allow only the right traffic

[Theory and field guide](01-network-policy.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track N** · Network cluster · Kubernetes 1.36.4 · kind 0.33.0 · Cilium 1.20.6 · kubectl 1.36.x

Use an empty workshop on the network cluster. Files are in [this directory](.). No other policy experiment should be running.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Establish both positive controls

```bash
source setup/select.sh net
d=01-cluster-setup
k apply -f "$d/traffic.yaml" -f "$d/web.yaml"
k wait --for=condition=Ready pod/client pod/guest pod/shop --timeout=120s
k get networkpolicy
dst=$(k get pod shop -o jsonpath='{.status.podIP}')
for p in client guest; do k exec "$p" -- wget -T 3 -qO- http://shop/; done
```

### 2. Isolate the namespace. The direct call should now fail

```bash
k apply -f "$d/deny.yaml"
k exec client -- wget -T 3 -O- "http://$dst:8080/"
```

### 3. Restore only the expected paths

```bash
kubectl --context "$CKS_CONTEXT" -n kube-system get pod -l k8s-app=kube-dns
k apply -f "$d/allow.yaml"
k describe networkpolicy shop-in
```

## Verification

```bash
k exec guest -- nslookup shop.workshop.svc.cluster.local
k exec client -- wget -T 3 -qO- http://shop/
k exec guest -- wget -T 3 -O- "http://$dst:8080/"
```

**Read the result.** Both clients should first get `shop-ready`. After isolation wait for convergence. At the end the guest resolves the name but its direct request fails. The reader still gets the page. An exec permission error is not evidence of a network denial.

## Troubleshooting

If both succeed, inspect all policies and the Cilium agents. If both fail, inspect the endpoint port and `k exec client -- cat /etc/resolv.conf`. Remove only the test deny to diagnose an overbroad restriction, then reset the other rules.

## Cleanup and rollback

```bash
k delete -f "$d/allow.yaml" -f "$d/deny.yaml" --ignore-not-found
k exec guest -- wget -T 3 -qO- http://shop/
k delete -f "$d/web.yaml" -f "$d/traffic.yaml" --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-01) · [Solutions](../practice/answers.md#unit-01) · [Sources](01-network-policy.md#official-references)
