# CKS curriculum coverage

[Course home](README.md) · [Official CNCF competencies](https://github.com/cncf/curriculum/blob/main/cks/README.md) · [Versions and sources](SOURCES.md) · [Validation](VALIDATION.md)

Each row restates one competency, in the order published by CNCF. The objective numbers are local study IDs. Lab letters refer to the [environment guide](setup/README.md). Each exercise link includes two tasks. Worked answers are in a [separate book](practice/answers.md). The status distinguishes written coverage from execution. An offline pass covers the named evidence exercise only.

## Cluster Setup · 15%

| Objective and notes | Lab | Verification | Practice | Official sources | Status |
|---|---|---|---|---|---|
| [01 · Allow only the right traffic](01-cluster-setup/01-network-policy.md) | [N · run](01-cluster-setup/01-lab.md) | [Test both clients and both directions](01-cluster-setup/01-lab.md#verification) | [Tasks](practice/exercises.md#unit-01) | [Docs](01-cluster-setup/01-network-policy.md#official-references) | Written · lab unrun |
| [02 · Check control plane and node settings against CIS](01-cluster-setup/02-benchmark.md) | [K · run](01-cluster-setup/02-lab.md) | [Match a finding to live configuration](01-cluster-setup/02-lab.md#verification) | [Tasks](practice/exercises.md#unit-02) | [Docs](01-cluster-setup/02-benchmark.md#official-references) | Written · lab unrun |
| [03 · Serve an Ingress with a trusted hostname](01-cluster-setup/03-ingress-tls.md) | [K · run](01-cluster-setup/03-lab.md) | [Check the certificate and the HTTP backend](01-cluster-setup/03-lab.md#verification) | [Tasks](practice/exercises.md#unit-03) | [Docs](01-cluster-setup/03-ingress-tls.md#official-references) | Written · partial test |
| [04 · Protect instance metadata and node endpoints](01-cluster-setup/04-metadata.md) | [N · run](01-cluster-setup/04-lab.md) | [Isolate a simulated endpoint](01-cluster-setup/04-lab.md#verification) | [Tasks](practice/exercises.md#unit-04) | [Docs](01-cluster-setup/04-metadata.md#official-references) | Written · lab unrun |
| [05 · Verify platform downloads before use](01-cluster-setup/05-binaries.md) | [L · run](01-cluster-setup/05-lab.md) | [Accept a good file and reject a changed copy](01-cluster-setup/05-lab.md#verification) | [Tasks](practice/exercises.md#unit-05) | [Docs](01-cluster-setup/05-binaries.md#official-references) | Written · partial test |

## Cluster Hardening · 15%

| Objective and notes | Lab | Verification | Practice | Official sources | Status |
|---|---|---|---|---|---|
| [06 · Give an operator only the access they need](02-cluster-hardening/06-rbac.md) | [K · run](02-cluster-hardening/06-lab.md) | [Compare permitted and forbidden actions](02-cluster-hardening/06-lab.md#verification) | [Tasks](practice/exercises.md#unit-06) | [Docs](02-cluster-hardening/06-rbac.md#official-references) | Written · lab unrun |
| [07 · Control Pod identities and token mounts](02-cluster-hardening/07-service-accounts.md) | [K · run](02-cluster-hardening/07-lab.md) | [Check automatic and projected mounts](02-cluster-hardening/07-lab.md#verification) | [Tasks](practice/exercises.md#unit-07) | [Docs](02-cluster-hardening/07-service-accounts.md#official-references) | Written · lab unrun |
| [08 · Limit Kubernetes API access and admission](02-cluster-hardening/08-api-access.md) | [K · run](02-cluster-hardening/08-lab.md) | [Separate identity, permission and admission](02-cluster-hardening/08-lab.md#verification) | [Tasks](practice/exercises.md#unit-08) | [Docs](02-cluster-hardening/08-api-access.md#official-references) | Written · lab unrun |
| [09 · Plan and perform a safe cluster upgrade](02-cluster-hardening/09-upgrades.md) | [V · run](02-cluster-hardening/09-lab.md) | [Check supported versions and service health](02-cluster-hardening/09-lab.md#verification) | [Tasks](practice/exercises.md#unit-09) | [Docs](02-cluster-hardening/09-upgrades.md#official-references) | Written · partial test |

## System Hardening · 10%

| Objective and notes | Lab | Verification | Practice | Official sources | Status |
|---|---|---|---|---|---|
| [10 · Reduce unnecessary software and services](03-system-hardening/10-host-footprint.md) | [U · run](03-system-hardening/10-lab.md) | [Remove and restore a disposable service](03-system-hardening/10-lab.md#verification) | [Tasks](practice/exercises.md#unit-10) | [Docs](03-system-hardening/10-host-footprint.md#official-references) | Written · lab unrun |
| [11 · Limit Linux identities and privileges](03-system-hardening/11-linux-identity.md) | [U · run](03-system-hardening/11-lab.md) | [Compare two local users](03-system-hardening/11-lab.md#verification) | [Tasks](practice/exercises.md#unit-11) | [Docs](03-system-hardening/11-linux-identity.md#official-references) | Written · lab unrun |
| [12 · Limit listening services and host access](03-system-hardening/12-host-network.md) | [U · run](03-system-hardening/12-lab.md) | [Prove a listener stays on loopback](03-system-hardening/12-lab.md#verification) | [Tasks](practice/exercises.md#unit-12) | [Docs](03-system-hardening/12-host-network.md#official-references) | Written · partial test |
| [13 · Use seccomp and AppArmor to limit a process](03-system-hardening/13-kernel.md) | [U · run](03-system-hardening/13-lab.md) | [Check enforcement and a denied file read](03-system-hardening/13-lab.md#verification) | [Tasks](practice/exercises.md#unit-13) | [Docs](03-system-hardening/13-kernel.md#official-references) | Written · lab unrun |

## Minimize Microservice Vulnerabilities · 20%

| Objective and notes | Lab | Verification | Practice | Official sources | Status |
|---|---|---|---|---|---|
| [14 · Apply Pod Security Standards and security contexts](04-microservices/14-pod-standards.md) | [K · run](04-microservices/14-lab.md) | [Deny an unsafe Pod and admit a safe one](04-microservices/14-lab.md#verification) | [Tasks](practice/exercises.md#unit-14) | [Docs](04-microservices/14-pod-standards.md#official-references) | Written · lab unrun |
| [15 · Protect Secrets from creation to rotation](04-microservices/15-secrets.md) | [K · run](04-microservices/15-lab.md) | [Verify access without printing any value](04-microservices/15-lab.md#verification) | [Tasks](practice/exercises.md#unit-15) | [Docs](04-microservices/15-secrets.md#official-references) | Written · lab unrun |
| [16 · Separate tenants and sandbox workloads](04-microservices/16-isolation.md) | [K · run](04-microservices/16-lab.md) | [Prove a quota limit and inspect runtime selection](04-microservices/16-lab.md#verification) | [Tasks](practice/exercises.md#unit-16) | [Docs](04-microservices/16-isolation.md#official-references) | Written · lab unrun |
| [17 · Protect traffic between Pods](04-microservices/17-encryption.md) | [N · run](04-microservices/17-lab.md) | [Compare cross-node encryption and peer identity](04-microservices/17-lab.md#verification) | [Tasks](practice/exercises.md#unit-17) | [Docs](04-microservices/17-encryption.md#official-references) | Written · lab unrun |

## Supply Chain Security · 20%

| Objective and notes | Lab | Verification | Practice | Official sources | Status |
|---|---|---|---|---|---|
| [18 · Build a smaller runtime image](05-supply-chain/18-small-images.md) | [D · run](05-supply-chain/18-lab.md) | [Check contents, identity and working output](05-supply-chain/18-lab.md#verification) | [Tasks](practice/exercises.md#unit-18) | [Docs](05-supply-chain/18-small-images.md#official-references) | Written · lab unrun |
| [19 · Trace components from source to release](05-supply-chain/19-inventory.md) | [D · run](05-supply-chain/19-lab.md) | [Generate and query a bill of materials](05-supply-chain/19-lab.md#verification) | [Tasks](practice/exercises.md#unit-19) | [Docs](05-supply-chain/19-inventory.md#official-references) | Written · partial test |
| [20 · Control registries and verify signed artifacts](05-supply-chain/20-trust.md) | [K · run](05-supply-chain/20-lab.md) | [Test an image admission policy and signature](05-supply-chain/20-lab.md#verification) | [Tasks](practice/exercises.md#unit-20) | [Docs](05-supply-chain/20-trust.md#official-references) | Written · partial test |
| [21 · Check workloads and image dependencies before release](05-supply-chain/21-scanning.md) | [D · run](05-supply-chain/21-lab.md) | [Separate manifest and package findings](05-supply-chain/21-lab.md#verification) | [Tasks](practice/exercises.md#unit-21) | [Docs](05-supply-chain/21-scanning.md#official-references) | Written · lab unrun |

## Monitoring, Logging and Runtime Security · 20%

| Objective and notes | Lab | Verification | Practice | Official sources | Status |
|---|---|---|---|---|---|
| [22 · Detect unexpected behavior with Falco](06-runtime/22-behavior.md) | [U · run](06-runtime/22-lab.md) | [Validate a rule and match a benign event](06-runtime/22-lab.md#verification) | [Tasks](practice/exercises.md#unit-22) | [Docs](06-runtime/22-behavior.md#official-references) | Written · partial test |
| [23 · Correlate signs of trouble across infrastructure](06-runtime/23-signals.md) | [L · run](06-runtime/23-lab.md) | [Distinguish a dropped flow from denied API access](06-runtime/23-lab.md#verification) | [Tasks](practice/exercises.md#unit-23) | [Docs](06-runtime/23-signals.md#official-references) | Written · offline pass |
| [24 · Investigate, contain and recover from an incident](06-runtime/24-incident.md) | [L · run](06-runtime/24-lab.md) | [Build a timeline and preserve evidence](06-runtime/24-lab.md#verification) | [Tasks](practice/exercises.md#unit-24) | [Docs](06-runtime/24-incident.md#official-references) | Written · offline pass |
| [25 · Keep application files unchanged at runtime](06-runtime/25-immutable.md) | [K · run](06-runtime/25-lab.md) | [Prove which paths are writable](06-runtime/25-lab.md#verification) | [Tasks](practice/exercises.md#unit-25) | [Docs](06-runtime/25-immutable.md#official-references) | Written · lab unrun |
| [26 · Record and interpret Kubernetes API activity](06-runtime/26-audit.md) | [K · run](06-runtime/26-lab.md) | [Trace successful and refused requests](06-runtime/26-lab.md#verification) | [Tasks](practice/exercises.md#unit-26) | [Docs](06-runtime/26-audit.md#official-references) | Written · partial test |
