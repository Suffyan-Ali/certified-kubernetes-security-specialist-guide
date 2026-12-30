# 01 · Allow only the right traffic

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../FOUNDATIONS.md) · [Next](../01-cluster-setup/02-benchmark.md)

**Cluster Setup** · [Lab 01](01-lab.md) · [Verification](01-lab.md#verification)

## What you will learn

Build a default deny policy, restore one business flow and show why DNS needs its own rule. Predict what will work before changing anything.

## Start with a problem

The shop has two callers. The order reader needs a page. The visitor should reach the name server but never the page. Both callers can reach it when the namespace is open. A Service name makes the destination easy to find. It does not decide who may use it.

## Key terms

- **Ingress** is a connection arriving at a selected Pod. **Egress** is one leaving it.
- **CNI** is the interface that lets plugins set up Pod networking. Your network implementation must also enforce policy.
- A **selector** matches labels. A **peer** is an allowed source or destination.

## How it works

New Pods normally accept incoming and outgoing connections until a policy isolates that direction. A policy selects Pods in its own namespace. Directions are independent. Once isolated, the permissions from all matching policies for that direction are added together. A later deny-all policy cannot remove access granted by a different rule.

Imagine the reader calling the shop. Its outgoing policy must allow the shop. The shop must also accept the reader. Replies to allowed connections are handled automatically. Apply changes and then use new connections, because enforcement of existing connections can vary.

```mermaid
flowchart TD
 A["Reader resolves shop"] --> B{"DNS allowed?"}
 B -->|No| C["Lookup fails"]
 B -->|Yes| D{"Reader egress permits web?"}
 D -->|No| E["Connection blocked"]
 D -->|Yes| F{"Shop ingress permits reader?"}
 F -->|No| E
 F -->|Yes| G["Try the server on port 8080"]
```

A name can resolve even when the application request is denied. A wrong Service selector, missing endpoint or closed port can also cause failure. A positive control and negative control make the diagnosis stronger.

## Read the configuration

- `podSelector: {}` selects all Pods in this namespace. `ingress: []` adds no allowed sources. An empty rule inside the list would allow all.
- In [allow.yaml](allow.yaml) the namespace and Pod labels share **one** DNS peer. Both must match. Two separate list items mean either one can match.
- The Service accepts 80 and sends to 8080. This lab selects the backing Pod port. DNS needs UDP 53 and a TCP fallback. `ipBlock` can limit external CIDRs. Address translation timing varies by network.

## Practice the control

[Run the lab and inspect the commands](01-lab.md#procedure). Test both clients and both directions. [Check the expected result](01-lab.md#verification) and [resolve common failures](01-lab.md#troubleshooting).

## Production considerations

Start with an inventory of DNS, monitoring, webhooks and application calls. Try changes on one namespace. Check NodeLocal DNS and host network exceptions. Core NetworkPolicy cannot describe an HTTP method or DNS name. Protect the right to create Pods with trusted labels.

## CKS practice tip

Read the top-level selector first. Draw the two arrows. Verify the name and a direct address separately.

[Two exercises](../practice/exercises.md#unit-01) · [Solutions](../practice/answers.md#unit-01)

## Official references

- [Network Policies](https://kubernetes.io/docs/concepts/services-networking/network-policies/)
- [Installation Using Kind](https://docs.cilium.io/en/stable/installation/kind/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../FOUNDATIONS.md) · [Next](../01-cluster-setup/02-benchmark.md)
