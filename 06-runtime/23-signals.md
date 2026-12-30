# 23 · Correlate signs of trouble across infrastructure

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/22-behavior.md) · [Next](../06-runtime/24-incident.md)

**Monitoring, Logging and Runtime Security** · [Lab 23](23-lab.md) · [Verification](23-lab.md#verification)

## What you will learn

Correlate signals from hosts, workloads, users, applications, networks and data access. Identify what the evidence can and cannot establish.

## Start with a problem

A visitor cannot reach the shop. A separate application identity reads a Secret. Both happen during node maintenance. Treating them as one event can lead you to disable a working restriction.

## Key terms

- A **flow** records a network observation such as a destination and verdict.
- A **principal** is the identity identified by the system.
- **Correlation** links events using more than just the time. A **UID** distinguishes one Pod from a replacement with the same name.

## How it works

Start at the infrastructure layer. Compare approved maintenance with host events, boot logs, kernel messages, hardware health and, where available, provider or physical access history. A maintenance record says a change was scheduled. It does not prove who was at a console.

At the application layer look for status, request ID and duration. For a network event identify both peers, protocol, port, observation point and outcome. At the data layer look for an API read or database audit event. Compare the human or workload account and its authorization history. At runtime connect the process with the Pod UID, node and image version.

In our synthetic records the shop requests succeeded. A guest saw a policy drop. The report ServiceAccount also had a successful Secret read. An account can be shared, so find stronger evidence before attributing that read to one Pod. The report workload's flow and process event share a Pod UID. Browse the data before deciding which matter. A forwarded network event cannot establish an HTTP success. A blocked connection does not demonstrate that information left through it.

## Read the configuration

- [records.jsonl](records.jsonl) has one synthetic object per line with UTC timestamps. The host, flow and audit formats are normalized for study.
- `status` is an HTTP response code here. `verdict` is a network decision.
- `--source` filters the printed timeline. The footer always counts the entire input. Compare observed coverage with expected sources.

## Practice the control

[Run the lab and inspect the commands](23-lab.md#procedure). Distinguish a dropped flow from denied API access. [Check the expected result](23-lab.md#verification) and [resolve common failures](23-lab.md#troubleshooting).

## Production considerations

In a live incident compare clock drift, retention, sampling, sensor health and blind spots. Restrict access to logs. If Cilium Hubble Relay is enabled, a scoped `hubble observe --from-pod workshop/client --last 10` can help test a specific lab flow.

## CKS practice tip

Ask which record proves the claim. Name the actor, resource, operation and outcome in your answer.

[Two exercises](../practice/exercises.md#unit-23) · [Solutions](../practice/answers.md#unit-23)

## Official references

- [Logging Architecture](https://kubernetes.io/docs/concepts/cluster-administration/logging/)
- [Setting up Hubble Observability](https://docs.cilium.io/en/stable/observability/hubble/setup/)
- [NIST SP 800-61 Rev. 3 · Incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/22-behavior.md) · [Next](../06-runtime/24-incident.md)
