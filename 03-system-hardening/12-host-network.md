# 12 · Limit listening services and host access

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/11-linux-identity.md) · [Next](../03-system-hardening/13-kernel.md)

**System Hardening** · [Lab 12](12-lab.md) · [Verification](12-lab.md#verification)

## What you will learn

Reduce the network paths into a host. Test a local listener and a narrowly scoped host firewall rule without changing remote administration.

## Start with a problem

A health service is needed by an agent on the same machine. Listening on all interfaces exposes it to other machines for no reason. Start with the bind address before adding firewall complexity.

## Key terms

- A **listener** is a socket waiting for traffic. **Loopback** means this machine's own network namespace.
- A **firewall** filters packets. **UFW** is an Ubuntu interface for managing firewall rules.
- A **security group** is a cloud network control outside the guest operating system.

## How it works

A firewall rule and a listener solve different problems. A process bound to 127.0.0.1 accepts IPv4 traffic on the local loopback interface. A wildcard address can accept traffic on multiple interfaces. Check IPv6 separately. A container's loopback is normally different from the host's.

Document each required source, destination, protocol and port. Typical Kubernetes paths include node and admin clients reaching the API on TCP 6443, authorized control traffic to kubelets on 10250 and etcd clients and peers on 2379 and 2380. These are defaults, not a list of public exceptions to add. Plugin tunnel ports depend on the implementation.

Docker forwarding and Service translation can take different paths through the kernel. An ordinary host INPUT rule may not filter forwarded traffic. An empty socket list does not prove a NodePort is unreachable. Test the application from an approved client and an intentionally excluded lab client.

## Read the configuration

- `ss -lntp` requests listening numeric TCP sockets and process details when permitted.
- [local-probe.sh](local-probe.sh) selects an unused port and checks the Linux IPv4 listener table as well as HTTP.
- `ufw --dry-run` previews a change without activating it. Rule order matters when earlier matches are broader.

## Practice the control

[Run the lab and inspect the commands](12-lab.md#procedure). Prove a listener stays on loopback. [Check the expected result](12-lab.md#verification) and [resolve common failures](12-lab.md#troubleshooting).

## Production considerations

Keep console access. Record current firewall rules before changes. Apply one scoped rule at a time. Keep established administration paths available and verify a second session. Do not enable or reset UFW blindly on Kubernetes nodes.

## CKS practice tip

If a server works locally but not from elsewhere, check address family, binding, host firewall, cloud controls and return path in order.

[Two exercises](../practice/exercises.md#unit-12) · [Solutions](../practice/answers.md#unit-12)

## Official references

- [Firewall - Ubuntu Server documentation](https://documentation.ubuntu.com/server/how-to/security/firewalls/)
- [Ports and Protocols](https://kubernetes.io/docs/reference/networking/ports-and-protocols/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/11-linux-identity.md) · [Next](../03-system-hardening/13-kernel.md)
