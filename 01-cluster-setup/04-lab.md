# Lab 04 · Protect instance metadata and node endpoints

[Theory and field guide](04-metadata.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track N** · Network cluster · Kubernetes 1.36.4 · kind 0.33.0 · Cilium 1.20.6 · kubectl 1.36.x

Network cluster. Use a fresh workshop with no other policies. The decoy simply serves a fixed word.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Create a simulated node-only destination and two permitted clients

```bash
source setup/select.sh net
d=01-cluster-setup
k apply -f "$d/traffic.yaml" -f "$d/web.yaml"
k run decoy --image=busybox:1.37.0 --restart=Never --command -- sh -c 'mkdir /data; echo synthetic >/data/index.html; exec httpd -f -p 8080 -h /data'
k wait --for=condition=Ready pod/decoy pod/shop pod/client pod/guest --timeout=120s
ip=$(k get pod decoy -o jsonpath='{.status.podIP}')
k exec client -- wget -T 3 -qO- "http://$ip:8080/"
```

### 2. Restrict just the reader

```bash
k apply -f "$d/metadata-guard.yaml"
k describe netpol checkout-egress
```

## Verification

```bash
k exec client -- wget -T 3 -qO- http://shop/
k exec guest -- wget -T 3 -qO- "http://$ip:8080/"
k exec client -- wget -T 3 -O- "http://$ip:8080/"
```

**Read the result.** The reader should still get the page. The guest can still get `synthetic`. The final reader request should fail. This proves a Pod-to-Pod restriction in this lab. A separate provider review is required to confirm real metadata isolation.

## Troubleshooting

A decoy without a listener invalidates the test. Confirm the positive guest case. Check labels and policies if both can reach it after convergence.

## Cleanup and rollback

```bash
k delete -f "$d/metadata-guard.yaml" --ignore-not-found
k exec client -- wget -T 3 -qO- "http://$ip:8080/"
k delete pod decoy --ignore-not-found
k delete -f "$d/traffic.yaml" -f "$d/web.yaml" --ignore-not-found
```

[Two exercises](../practice/exercises.md#unit-04) · [Solutions](../practice/answers.md#unit-04) · [Sources](04-metadata.md#official-references)
