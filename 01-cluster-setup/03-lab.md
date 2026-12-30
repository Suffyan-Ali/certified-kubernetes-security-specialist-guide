# Lab 03 · Serve an Ingress with a trusted hostname

[Theory and field guide](03-ingress-tls.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track K** · Core cluster · Kubernetes 1.37.0 · kind 0.33.0 · kubectl 1.37.x

Core cluster, Helm 3.15+ or 4, OpenSSL 3 and curl 8. Use a fresh cluster without an Ingress owner. This adds a cluster-wide controller. Pick the published Traefik chart from the configured official index and record its exact version. Use a dedicated Bash terminal.
The guard selects only the named lab and defines `k` as kubectl in that context and the `workshop` namespace. Use the same terminal throughout. Stop on unexpected errors. A line marked as an expected refusal is a test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Install a controller and start the app

```bash
source setup/select.sh core
helm repo add cks-traefik https://traefik.github.io/charts
helm repo update cks-traefik
chart=$(helm search repo cks-traefik/traefik --versions -o json | jq -er '[.[]|select(.name=="cks-traefik/traefik")][0].version')
echo "$chart"
helm install edge cks-traefik/traefik --version "$chart" --namespace edge --create-namespace --kube-context "$CKS_CONTEXT" --set service.type=ClusterIP --set fullnameOverride=edge --wait
k get ingressclass
k apply -f 01-cluster-setup/web.yaml
k wait --for=condition=Ready pod/shop --timeout=2m
```

### 2. Create a temporary lab certificate outside Git

```bash
umask 077
certdir=$(mktemp -d)
openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj '/CN=shop.cks.test' \
  -addext 'subjectAltName=DNS:shop.cks.test' -keyout "$certdir/key" -out "$certdir/cert"
k create secret tls shop-tls --key="$certdir/key" --cert="$certdir/cert"
k apply -f 01-cluster-setup/route.yaml
```

### 3. Forward only on localhost and wait for the forwarding message

```bash
kubectl --context "$CKS_CONTEXT" -n edge port-forward svc/edge 18443:443 &
forward=$!
```

## Verification

```bash
k describe ingress shop
curl --noproxy '*' --cacert "$certdir/cert" --resolve shop.cks.test:18443:127.0.0.1 https://shop.cks.test:18443/
curl --noproxy '*' --cacert "$certdir/cert" --resolve other.cks.test:18443:127.0.0.1 https://other.cks.test:18443/
```

**Read the result.** The first call should return `shop-ready`. The second must fail certificate verification. This test does not prove the public DNS name or load balancer works.

## Troubleshooting

If the controller serves its default certificate check the class, Secret, entrypoint and controller events. Inspect Service endpoints with `k get endpointslice`. If the chart uses another Service name inspect `kubectl -n edge get svc`.

## Cleanup and rollback

```bash
kill "$forward"
k delete -f 01-cluster-setup/route.yaml -f 01-cluster-setup/web.yaml --ignore-not-found
k delete secret shop-tls --ignore-not-found
helm uninstall edge -n edge --kube-context "$CKS_CONTEXT"
rm -- "$certdir/key" "$certdir/cert"
rmdir "$certdir"
# Recreate the disposable cluster to remove any remaining controller CRDs.
```

[Two exercises](../practice/exercises.md#unit-03) · [Solutions](../practice/answers.md#unit-03) · [Sources](03-ingress-tls.md#official-references)
