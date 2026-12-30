# 17 · Protect traffic between Pods

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/16-isolation.md) · [Next](../05-supply-chain/18-small-images.md)

**Minimize Microservice Vulnerabilities** · [Lab 17](17-lab.md) · [Verification](17-lab.md#verification)

## What you will learn

Verify which Pod traffic crosses an encrypted link. Distinguish node tunnel protection from mutual authentication between workloads.

## Start with a problem

A customer's browser uses HTTPS. After the proxy decrypts the request it sends ordinary HTTP to another node. A browser lock tells us nothing about that second connection.

## Key terms

- **WireGuard** is an encrypted tunnel between peers. **IPsec** protects selected IP traffic.
- **mTLS** means both ends present and verify credentials.
- A **trust domain** tells a workload which identity authority to accept.

## How it works

In the network lab Cilium agents exchange public peer information and protect eligible traffic between nodes. The original application still speaks HTTP. On the outer network you should see the tunnel. On a workload interface the application bytes can be visible. Same-node traffic normally avoids that WireGuard tunnel. Host-to-host encryption is a separate option.

A service mesh can use workload certificates. With Istio sidecars, the client proxy presents a workload identity and verifies the destination. The receiving proxy in STRICT mode requires mTLS. Authentication alone does not grant permission to every URL. Add authorization for the specific principal and operation. A plaintext client outside the mesh is a useful negative test. In permissive mode both encrypted and ordinary clients may connect.

One application response cannot prove the link was protected. Pair a controlled request with node placement, correct peer configuration and observed transfer evidence. Compare a local flow and a remote flow. Separate the tunnel from any application-layer protection.

## Read the configuration

- [Network setup](../setup/create.sh) enables WireGuard during Cilium installation. Its usual inter-node UDP port is 51871.
- [strict.yaml](strict.yaml) selects the shop workload. It requires an Istio control plane and data plane.
- The lab places the server and reader on different workers and the guest on the server's worker.

## Practice the control

[Run the lab and inspect the commands](17-lab.md#procedure). Compare cross-node encryption and peer identity. [Check the expected result](17-lab.md#verification) and [resolve common failures](17-lab.md#troubleshooting).

## Production considerations

Plan tunnel overhead, path MTU, key rotation and rollout order. Measure the protected hop. If workloads on the same host must authenticate each other, use application or mesh identity and verify authorization separately.

## CKS practice tip

Check when and where decryption occurs. Test a fresh connection after changing policy.

[Two exercises](../practice/exercises.md#unit-17) · [Solutions](../practice/answers.md#unit-17)

## Official references

- [WireGuard Transparent Encryption](https://docs.cilium.io/en/stable/security/network/encryption-wireguard/)
- [Istio / PeerAuthentication](https://istio.io/latest/docs/reference/config/security/peer_authentication/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/16-isolation.md) · [Next](../05-supply-chain/18-small-images.md)
