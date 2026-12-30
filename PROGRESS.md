# Progress tracker

[Home](README.md) · [Coverage](COVERAGE.md) · [Test status](VALIDATION.md)

Repository work and personal progress are separate. The research, curriculum map, 26 lesson and lab pairs, answer books and timed papers are written. Local checks are recorded in the test report. Full Ubuntu VM and live cluster acceptance is pending.

Copy this page to your own private notes. Change each empty box to a tick when you can reproduce the skill. For **proof** record the tested version, a successful action, a rejected action or boundary case, and evidence that you cleaned up. Do not paste tokens or full logs into your progress record.

| Unit | Theory | Lab | Proof | A | B | Repeated unaided |
|---|---|---|---|---|---|---|
| [01 · Allow only the right traffic](01-cluster-setup/01-lab.md) | □ | □ | □ | □ | □ | □ |
| [02 · Check control plane and node settings against CIS](01-cluster-setup/02-lab.md) | □ | □ | □ | □ | □ | □ |
| [03 · Serve an Ingress with a trusted hostname](01-cluster-setup/03-lab.md) | □ | □ | □ | □ | □ | □ |
| [04 · Protect instance metadata and node endpoints](01-cluster-setup/04-lab.md) | □ | □ | □ | □ | □ | □ |
| [05 · Verify platform downloads before use](01-cluster-setup/05-lab.md) | □ | □ | □ | □ | □ | □ |
| [06 · Give an operator only the access they need](02-cluster-hardening/06-lab.md) | □ | □ | □ | □ | □ | □ |
| [07 · Control Pod identities and token mounts](02-cluster-hardening/07-lab.md) | □ | □ | □ | □ | □ | □ |
| [08 · Limit Kubernetes API access and admission](02-cluster-hardening/08-lab.md) | □ | □ | □ | □ | □ | □ |
| [09 · Plan and perform a safe cluster upgrade](02-cluster-hardening/09-lab.md) | □ | □ | □ | □ | □ | □ |
| [10 · Reduce unnecessary software and services](03-system-hardening/10-lab.md) | □ | □ | □ | □ | □ | □ |
| [11 · Limit Linux identities and privileges](03-system-hardening/11-lab.md) | □ | □ | □ | □ | □ | □ |
| [12 · Limit listening services and host access](03-system-hardening/12-lab.md) | □ | □ | □ | □ | □ | □ |
| [13 · Use seccomp and AppArmor to limit a process](03-system-hardening/13-lab.md) | □ | □ | □ | □ | □ | □ |
| [14 · Apply Pod Security Standards and security contexts](04-microservices/14-lab.md) | □ | □ | □ | □ | □ | □ |
| [15 · Protect Secrets from creation to rotation](04-microservices/15-lab.md) | □ | □ | □ | □ | □ | □ |
| [16 · Separate tenants and sandbox workloads](04-microservices/16-lab.md) | □ | □ | □ | □ | □ | □ |
| [17 · Protect traffic between Pods](04-microservices/17-lab.md) | □ | □ | □ | □ | □ | □ |
| [18 · Build a smaller runtime image](05-supply-chain/18-lab.md) | □ | □ | □ | □ | □ | □ |
| [19 · Trace components from source to release](05-supply-chain/19-lab.md) | □ | □ | □ | □ | □ | □ |
| [20 · Control registries and verify signed artifacts](05-supply-chain/20-lab.md) | □ | □ | □ | □ | □ | □ |
| [21 · Check workloads and image dependencies before release](05-supply-chain/21-lab.md) | □ | □ | □ | □ | □ | □ |
| [22 · Detect unexpected behavior with Falco](06-runtime/22-lab.md) | □ | □ | □ | □ | □ | □ |
| [23 · Correlate signs of trouble across infrastructure](06-runtime/23-lab.md) | □ | □ | □ | □ | □ | □ |
| [24 · Investigate, contain and recover from an incident](06-runtime/24-lab.md) | □ | □ | □ | □ | □ | □ |
| [25 · Keep application files unchanged at runtime](06-runtime/25-lab.md) | □ | □ | □ | □ | □ | □ |
| [26 · Record and interpret Kubernetes API activity](06-runtime/26-lab.md) | □ | □ | □ | □ | □ | □ |

## Timed work

- [ ] Attempt [Mock A](practice/mock-a.md) with a 120-minute timer. Record score, time and unavailable tasks.
- [ ] Repeat missed controls on a fresh lab and explain the original mistake.
- [ ] Attempt [Mock B](practice/mock-b.md) independently. Record new evidence.
- [ ] Recheck the [current exam instructions](SOURCES.md) and complete the [revision list](practice/revision.md).

## Private practice record

For each attempt record the date, topic, intended boundary, target environment, expected outcome, actual evidence, reset status and one next action. Example for Lab 06 — watcher could list Pods in workshop, could not read Secrets and lost access after the RoleBinding was removed. Only mark a live exercise complete after reproducing it.
