# 04 · Protect instance metadata and node endpoints

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/03-ingress-tls.md) · [Next](../01-cluster-setup/05-binaries.md)

**Cluster Setup** · [Lab 04](04-lab.md) · [Verification](04-lab.md#verification)

## What you will learn

Separate an application's network access from the identity of its host. Test a default-deny egress design without contacting a real cloud metadata service.

## Start with a problem

An order Pod needs DNS and its shop backend. The node has a cloud identity for infrastructure work. If ordinary workloads can reach the node's identity service, a workload may inherit more access than intended. Give the application its own narrow identity and reduce access to the node.

## Key terms

- **Instance metadata** is information offered by a cloud platform to a machine.
- **IMDSv2** is the token-based EC2 metadata protocol.
- A **link-local address** has local network scope. A normal internet gateway is not required to reach it.

## How it works

There are three boundaries. The cloud controls whether the service exists and which protocol it accepts. The network controls which paths are reachable. Identity policy limits what each identity is allowed to do. Apply all three where possible.

On EC2, review the launch template and existing instance options. Disable the endpoint where it is unnecessary. Where it is needed require IMDSv2. A response hop limit of one can prevent many bridged container paths from working. Evaluate the actual topology first. Some legitimate agents require a different setting. Account for any enabled IPv6 endpoint. Pods using the host network can have different access.

For the kubelet use authenticated clients, Webhook authorization and approved source networks. Keep etcd, scheduler, controller manager, dashboards, debug interfaces and runtime sockets private. A network rule alone cannot make an anonymous privileged interface safe.

## Read the configuration

- [The guard](metadata-guard.yaml) selects only `role: reader` and allows DNS plus one backend. All other destinations lack a grant in this lab.
- An alternative external range might exclude `169.254.169.254/32` from a broader CIDR. Another allow rule could reopen it.
- The decoy below is a normal Pod. No real instance data or credentials are used.

## Practice the control

[Run the lab and inspect the commands](04-lab.md#procedure). Isolate a simulated endpoint. [Check the expected result](04-lab.md#verification) and [resolve common failures](04-lab.md#troubleshooting).

## Production considerations

On EKS prefer per-workload identity and a minimal node role. Verify provider controls, host-network behavior, IPv6 and application function with the platform team. Keep a tested previous launch template for rollback.

## CKS practice tip

Check for existing broad egress allows before adding a restrictive policy. Inspect the implementation's host traffic exceptions.

[Two exercises](../practice/exercises.md#unit-04) · [Solutions](../practice/answers.md#unit-04)

## Official references

- [Configure instance metadata options on EC2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-options.html)
- [Identity and access management - Amazon EKS](https://docs.aws.amazon.com/eks/latest/best-practices/identity-and-access-management.html)
- [Kubelet authentication/authorization](https://kubernetes.io/docs/reference/access-authn-authz/kubelet-authn-authz/)
- [Ports and Protocols](https://kubernetes.io/docs/reference/networking/ports-and-protocols/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../01-cluster-setup/03-ingress-tls.md) · [Next](../01-cluster-setup/05-binaries.md)
