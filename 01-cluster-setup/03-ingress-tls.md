# 03 · Serve an Ingress with a trusted hostname

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/02-benchmark.md) · [Next](../01-cluster-setup/04-metadata.md)

**Cluster Setup** · [Lab 03](03-lab.md) · [Verification](03-lab.md#verification)

## What you will learn

Configure HTTPS at an Ingress. Confirm that the client trusts the certificate for the right name and that the application really answers.

## Start with a problem

A page works when you skip certificate verification. A normal client refuses it. A reachable port is only the first step. The client also needs the right identity and a trusted issuer.

## Key terms

- **TLS** protects data in transit. A **certificate authority** or CA signs identities.
- **SAN** lists the names a certificate covers. **SNI** tells the proxy which hostname the TLS client wants.
- An **Ingress controller** turns rules into a working proxy. The Ingress object alone does not start one.

## How it works

The client resolves a name and connects. It normally sends SNI before any HTTP headers. The controller presents a certificate and proves control of its key. The client checks trust, dates and host name. After the handshake, the proxy can inspect HTTP host and path and choose a Service.

The [route](route.yaml) sends the request to the shop Service on port 80. The Service finds a Pod on 8080. The client-to-proxy connection is encrypted. This example leaves the proxy-to-Pod leg as HTTP. Lesson 17 considers that second connection. The local port-forward tests the proxy without requiring a cloud load balancer.

A server can have a valid certificate but no matching path. A 404 after successful verification points toward HTTP routing or the application. A 503 can indicate missing healthy backends. Read the controller logs before assigning a cause.

## Read the configuration

- `ingressClassName` selects Traefik here. The entrypoint annotations are implementation specific.
- `tls.hosts` and `rules.host` must agree with the certificate. The referenced TLS Secret belongs in the Ingress namespace.
- `pathType: Prefix` matches path elements. `backend.service.port.number` is the Service port.

## Practice the control

[Run the lab and inspect the commands](03-lab.md#procedure). Check the certificate and the HTTP backend. [Check the expected result](03-lab.md#verification) and [resolve common failures](03-lab.md#troubleshooting).

## Production considerations

Use managed issuance, test renewal before expiry and limit Secret reads. Check the serial number served after rotation. For a new design consider Gateway API support. A private lab certificate must never become a general trust anchor.

## CKS practice tip

Test hostname and trust in one request with curl's `--resolve` and `--cacert`. A Host header alone cannot repair an earlier TLS error.

[Two exercises](../practice/exercises.md#unit-03) · [Solutions](../practice/answers.md#unit-03)

## Official references

- [Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/)
- [Kubernetes and Traefik Quick Start - Traefik](https://doc.traefik.io/traefik/getting-started/kubernetes/)
- [openssl-req - OpenSSL Documentation](https://docs.openssl.org/3.0/man1/openssl-req/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/02-benchmark.md) · [Next](../01-cluster-setup/04-metadata.md)
