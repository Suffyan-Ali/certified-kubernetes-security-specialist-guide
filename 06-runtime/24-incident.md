# 24 · Investigate, contain and recover from an incident

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/23-signals.md) · [Next](../06-runtime/25-immutable.md)

**Monitoring, Logging and Runtime Security** · [Lab 24](24-lab.md) · [Verification](24-lab.md#verification)

## What you will learn

Preserve the original evidence, reconstruct a permission change and design a recovery that restores legitimate use without reopening the unwanted grant.

## Start with a problem

The reports identity normally cannot read credentials. During a short change window a read succeeds. An engineer removes a binding. Is the incident over? A credential may remain usable after access to the Secret is closed.

## Key terms

- **Triage** decides scope and urgency. **Containment** limits ongoing harm.
- **Chain of custody** records who collected, handled and transferred evidence.
- **Recovery** restores a trusted service and checks that the unsafe condition is gone.

## How it works

Build a timeline from observed actions, not assumed intent. The first refusal establishes a boundary at that time. The next record shows a binding creation under an admin identity. A later GET returned 200. The deletion and final refusal are consistent with temporary access. Without the binding contents and other authorization history, causation is still a hypothesis. An account name alone does not prove a person's identity.

```mermaid
flowchart TD
 A["Triage signal and establish scope"] --> B["Preserve logs and object metadata"]
 A --> C{"Ongoing harm?"}
 C -->|Yes| D["Apply narrow containment"]
 C -->|No| E["Compare evidence and change history"]
 B --> E
 D --> E
 E --> F["Remove cause and rotate affected access"]
 F --> G["Recover and verify allowed and denied paths"]
```

Evidence preservation and urgent containment can proceed together. Collect only what is authorized. Record UTC times, source, collector, object UIDs, digests and access to the copies. Keep the original protected and analyze a second copy. A checksum can detect changes relative to a trusted record. It does not prove who produced the original.

For containment remove the smallest excessive grant, restrict new traffic and preserve the affected workload's evidence before replacement where safe. Review controllers that could recreate the problem. Rotate the exposed downstream credential at its issuer. Update consumers, test the replacement and confirm old access is revoked. Check for other credentials, sessions, permissions or workloads created during the window.

## Read the configuration

- [evidence.sh](evidence.sh) makes a restricted temporary directory, original, working copy, metadata and checksum. Local file mode alone is not immutable storage.
- [quarantine.yaml](quarantine.yaml) isolates both directions for a training label. Other matching allows still combine.
- A successful API GET is evidence of access. It cannot tell how those bytes were later used.

## Practice the control

[Run the lab and inspect the commands](24-lab.md#procedure). Build a timeline and preserve evidence. [Check the expected result](24-lab.md#verification) and [resolve common failures](24-lab.md#troubleshooting).

## Production considerations

Follow incident authority and escalation rules. Preserve high-value evidence off the affected host. Restore from known-good configuration and signed images. Watch for recurrence. Document remaining unknowns, gaps and owners.

## CKS practice tip

Identify the exact object and principal. Explain both the shortest containment action and the verification that would justify recovery.

[Two exercises](../practice/exercises.md#unit-24) · [Solutions](../practice/answers.md#unit-24)

## Official references

- [NIST SP 800-61 Rev. 3 · Incident response](https://csrc.nist.gov/pubs/sp/800/61/r3/final)
- [Auditing](https://kubernetes.io/docs/tasks/debug/debug-cluster/audit/)
- [Role Based Access Control Good Practices](https://kubernetes.io/docs/concepts/security/rbac-good-practices/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/23-signals.md) · [Next](../06-runtime/25-immutable.md)
