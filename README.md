# Certified Kubernetes Security Specialist (CKS)

**Suffyan Ali** · [GitHub profile](https://github.com/Suffyan-Ali) · Independent study guide · Researched 30 December 2026

A Pod can start, pass its health check and still have permission to read every Secret in a namespace. How would you find the grant, reduce it and prove the application still works?

Use this guide to answer questions like that with a small experiment. It is written for Linux, Docker, DevOps and Kubernetes practitioners. You should already be comfortable reading YAML, using a shell and troubleshooting basic Pods and Services.

**6 domains · 26 lessons · 26 paired labs · 52 focused exercises · 2 timed mock assessments**

[Start with trust boundaries](FOUNDATIONS.md) · [Set up Ubuntu](setup/README.md) · [Curriculum matrix](COVERAGE.md) · [Progress tracker](PROGRESS.md) · [Validation results](VALIDATION.md)

## How to use the guide

1. Read the [exam rules and source notes](SOURCES.md). The curriculum and exam version checked were v1.37. The core lab targets Kubernetes 1.37.0. The separate Cilium lab targets 1.36.4.
2. Start with [Lab 05](01-cluster-setup/05-lab.md) to practice verification without a cluster. Then try [Lab 06](02-cluster-hardening/06-lab.md) on the core cluster. Follow the numbered lessons in order for a full pass.
3. For each lesson, draw the boundary, predict the result and run the linked commands. Record a successful action and a refusal where appropriate. Check *why* a test failed. Reset the lab.
4. Try both [focused exercises](practice/exercises.md) before reading the [worked answers](practice/answers.md). Mark your own copy of the tracker. Finish with the two timed papers.

**Lab status** · All objectives have written material. Local tests cover selected controls and synthetic evidence. Cluster, VM and Docker execution remains unverified. Read the test report before running any commands. Never point these exercises at a shared or production cluster.

## Study plan

| Week | Work | Show that you can |
|---|---|---|
| 1 | Foundations and Cluster Setup | Distinguish DNS, reachability, TLS trust and binary integrity |
| 2 | Cluster Hardening | Prove least privilege and plan safe maintenance |
| 3 | System Hardening | Trace an operation to the host identity and kernel |
| 4 | Minimize Microservice Vulnerabilities | Enforce a workload baseline while keeping the app healthy |
| 5 | Supply Chain Security | Trace an image to its build and explain why it should be accepted or stopped |
| 6 | Monitoring, Logging and Runtime Security | Reconstruct a change, contain its effects and demonstrate recovery |
| 7 | Mock assessments and retests | Solve mixed problems under time pressure and explain the evidence |

## Contents

The numbers follow the [CNCF competency list](https://github.com/cncf/curriculum/blob/main/cks/README.md). The percentages are exam domain weights. The [matrix](COVERAGE.md) maps notes, lab, verification, questions, references and test status for each objective.

**Lab key** · L local shell · K core cluster · N network cluster · U disposable Ubuntu VM · V kubeadm VM pair · D Docker build lab

### Cluster Setup · 15%

| Lesson | Practice environment | Check |
|---|---|---|
| [01 · Allow only the right traffic](01-cluster-setup/01-network-policy.md) | [N · Lab 01](01-cluster-setup/01-lab.md) | [Test both clients and both directions](01-cluster-setup/01-lab.md#verification) |
| [02 · Check control plane and node settings against CIS](01-cluster-setup/02-benchmark.md) | [K · Lab 02](01-cluster-setup/02-lab.md) | [Match a finding to live configuration](01-cluster-setup/02-lab.md#verification) |
| [03 · Serve an Ingress with a trusted hostname](01-cluster-setup/03-ingress-tls.md) | [K · Lab 03](01-cluster-setup/03-lab.md) | [Check the certificate and the HTTP backend](01-cluster-setup/03-lab.md#verification) |
| [04 · Protect instance metadata and node endpoints](01-cluster-setup/04-metadata.md) | [N · Lab 04](01-cluster-setup/04-lab.md) | [Isolate a simulated endpoint](01-cluster-setup/04-lab.md#verification) |
| [05 · Verify platform downloads before use](01-cluster-setup/05-binaries.md) | [L · Lab 05](01-cluster-setup/05-lab.md) | [Accept a good file and reject a changed copy](01-cluster-setup/05-lab.md#verification) |

### Cluster Hardening · 15%

| Lesson | Practice environment | Check |
|---|---|---|
| [06 · Give an operator only the access they need](02-cluster-hardening/06-rbac.md) | [K · Lab 06](02-cluster-hardening/06-lab.md) | [Compare permitted and forbidden actions](02-cluster-hardening/06-lab.md#verification) |
| [07 · Control Pod identities and token mounts](02-cluster-hardening/07-service-accounts.md) | [K · Lab 07](02-cluster-hardening/07-lab.md) | [Check automatic and projected mounts](02-cluster-hardening/07-lab.md#verification) |
| [08 · Limit Kubernetes API access and admission](02-cluster-hardening/08-api-access.md) | [K · Lab 08](02-cluster-hardening/08-lab.md) | [Separate identity, permission and admission](02-cluster-hardening/08-lab.md#verification) |
| [09 · Plan and perform a safe cluster upgrade](02-cluster-hardening/09-upgrades.md) | [V · Lab 09](02-cluster-hardening/09-lab.md) | [Check supported versions and service health](02-cluster-hardening/09-lab.md#verification) |

### System Hardening · 10%

| Lesson | Practice environment | Check |
|---|---|---|
| [10 · Reduce unnecessary software and services](03-system-hardening/10-host-footprint.md) | [U · Lab 10](03-system-hardening/10-lab.md) | [Remove and restore a disposable service](03-system-hardening/10-lab.md#verification) |
| [11 · Limit Linux identities and privileges](03-system-hardening/11-linux-identity.md) | [U · Lab 11](03-system-hardening/11-lab.md) | [Compare two local users](03-system-hardening/11-lab.md#verification) |
| [12 · Limit listening services and host access](03-system-hardening/12-host-network.md) | [U · Lab 12](03-system-hardening/12-lab.md) | [Prove a listener stays on loopback](03-system-hardening/12-lab.md#verification) |
| [13 · Use seccomp and AppArmor to limit a process](03-system-hardening/13-kernel.md) | [U · Lab 13](03-system-hardening/13-lab.md) | [Check enforcement and a denied file read](03-system-hardening/13-lab.md#verification) |

### Minimize Microservice Vulnerabilities · 20%

| Lesson | Practice environment | Check |
|---|---|---|
| [14 · Apply Pod Security Standards and security contexts](04-microservices/14-pod-standards.md) | [K · Lab 14](04-microservices/14-lab.md) | [Deny an unsafe Pod and admit a safe one](04-microservices/14-lab.md#verification) |
| [15 · Protect Secrets from creation to rotation](04-microservices/15-secrets.md) | [K · Lab 15](04-microservices/15-lab.md) | [Verify access without printing any value](04-microservices/15-lab.md#verification) |
| [16 · Separate tenants and sandbox workloads](04-microservices/16-isolation.md) | [K · Lab 16](04-microservices/16-lab.md) | [Prove a quota limit and inspect runtime selection](04-microservices/16-lab.md#verification) |
| [17 · Protect traffic between Pods](04-microservices/17-encryption.md) | [N · Lab 17](04-microservices/17-lab.md) | [Compare cross-node encryption and peer identity](04-microservices/17-lab.md#verification) |

### Supply Chain Security · 20%

| Lesson | Practice environment | Check |
|---|---|---|
| [18 · Build a smaller runtime image](05-supply-chain/18-small-images.md) | [D · Lab 18](05-supply-chain/18-lab.md) | [Check contents, identity and working output](05-supply-chain/18-lab.md#verification) |
| [19 · Trace components from source to release](05-supply-chain/19-inventory.md) | [D · Lab 19](05-supply-chain/19-lab.md) | [Generate and query a bill of materials](05-supply-chain/19-lab.md#verification) |
| [20 · Control registries and verify signed artifacts](05-supply-chain/20-trust.md) | [K · Lab 20](05-supply-chain/20-lab.md) | [Test an image admission policy and signature](05-supply-chain/20-lab.md#verification) |
| [21 · Check workloads and image dependencies before release](05-supply-chain/21-scanning.md) | [D · Lab 21](05-supply-chain/21-lab.md) | [Separate manifest and package findings](05-supply-chain/21-lab.md#verification) |

### Monitoring, Logging and Runtime Security · 20%

| Lesson | Practice environment | Check |
|---|---|---|
| [22 · Detect unexpected behavior with Falco](06-runtime/22-behavior.md) | [U · Lab 22](06-runtime/22-lab.md) | [Validate a rule and match a benign event](06-runtime/22-lab.md#verification) |
| [23 · Correlate signs of trouble across infrastructure](06-runtime/23-signals.md) | [L · Lab 23](06-runtime/23-lab.md) | [Distinguish a dropped flow from denied API access](06-runtime/23-lab.md#verification) |
| [24 · Investigate, contain and recover from an incident](06-runtime/24-incident.md) | [L · Lab 24](06-runtime/24-lab.md) | [Build a timeline and preserve evidence](06-runtime/24-lab.md#verification) |
| [25 · Keep application files unchanged at runtime](06-runtime/25-immutable.md) | [K · Lab 25](06-runtime/25-lab.md) | [Prove which paths are writable](06-runtime/25-lab.md#verification) |
| [26 · Record and interpret Kubernetes API activity](06-runtime/26-audit.md) | [K · Lab 26](06-runtime/26-lab.md) | [Trace successful and refused requests](06-runtime/26-lab.md#verification) |

## Practice and field references

| Use | Resources |
|---|---|
| Before the first lab | [Architecture](FOUNDATIONS.md) · [Ubuntu setup](setup/README.md) · [Glossary](practice/glossary.md) |
| During a change | [Command sheet](practice/commands.md) · [Troubleshooting](practice/troubleshooting.md) · [VM upgrade](setup/upgrade.md) |
| Extra practical work | [gVisor, Istio, Falco and containment](setup/extensions.md) · [Local checks](setup/offline.sh) |
| After each domain | [Exercises](practice/exercises.md) · [Answers](practice/answers.md) · [Revision checklists](practice/revision.md) |
| Exam practice | [Mock A](practice/mock-a.md) · [Mock B](practice/mock-b.md) · [Scoring and solutions](practice/mock-solutions.md) |
| Review and reporting | [Sources and versions](SOURCES.md) · [Coverage](COVERAGE.md) · [Progress](PROGRESS.md) · [Validation](VALIDATION.md) |

Manifests, scripts and synthetic logs live next to the lessons that use them. Each lab contains its own ordered procedure, expected evidence, troubleshooting and cleanup. Use the setup guide for prerequisites shared across lessons.

## About this project

Written by [Suffyan Ali](https://github.com/Suffyan-Ali) for independent study. This project has no affiliation with or endorsement from CNCF or the Linux Foundation. The explanations and practice scenarios are original. No exam questions, private course materials or real credentials are included. Production notes extend the public objectives. Check the current official rules before your exam.
