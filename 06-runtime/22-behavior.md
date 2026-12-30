# 22 · Detect unexpected behavior with Falco

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/21-scanning.md) · [Next](../06-runtime/23-signals.md)

**Monitoring, Logging and Runtime Security** · [Lab 22](22-lab.md) · [Verification](22-lab.md#verification)

## What you will learn

Turn a normal behavior baseline into a testable detection rule. Check that the sensor receives events before trusting a quiet dashboard.

## Start with a problem

The reports process normally starts one executable and writes to a work directory. A new process appears after a release. Is this an incident or a legitimate change? Detection starts with a comparison and ends with evidence.

## Key terms

- A **baseline** describes normal behavior for a workload and version.
- A **system call event** records a request to the kernel.
- **Falco** checks event fields against rules and emits alerts. A rule's priority is a triage hint.

## How it works

Linux exposes information about process creation and other actions. A compatible Falco driver collects supported events. Falco can enrich them with process and container information. Rules filter the stream and produce records for operators or an alert pipeline. The observation point matters. A host process and a Pod process may share the same executable name.

Establish expected workloads, users, file locations and maintenance windows. Write a small rule for a single observable action. Send an approved test that must match and another that should not. Check node coverage, dropped events, time synchronization and the output destination. A rule that never fires may be wrong, disabled or missing events.

The supplied rule watches a harmless external echo program with a unique argument. It works as a sensor test. A normal shell may implement echo internally, so use the explicit executable. A finding alone does not block anything. For prevention use the relevant runtime or admission control.

## Read the configuration

- `evt.type` selects execution events. `evt.dir = <` selects the exit side.
- `proc.name` and `proc.args` narrow the match to our lab signal. Do not include command arguments in production output without a privacy review.
- `source: syscall` requires the correct event source. The output gives the process, user, PID and container context.

## Practice the control

[Run the lab and inspect the commands](22-lab.md#procedure). Validate a rule and match a benign event. [Check the expected result](22-lab.md#verification) and [resolve common failures](22-lab.md#troubleshooting).

## Production considerations

Run a supported driver on each required host. Monitor rule load errors and lost events. Scope exceptions to the workload, expected actor, time and owner. Review changes when application behavior changes.

## CKS practice tip

Validate the rule first. Then use a positive event, a negative event and an observation window.

[Two exercises](../practice/exercises.md#unit-22) · [Solutions](../practice/answers.md#unit-22)

## Official references

- [Basic Elements of Falco Rules | Falco](https://falco.org/docs/concepts/rules/basic-elements/)
- [Falco Daemon Arguments | Falco](https://falco.org/docs/reference/daemon/cli-arguments/)
- [Install on a host (DEB, RPM) | Falco](https://falco.org/docs/setup/packages/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/21-scanning.md) · [Next](../06-runtime/23-signals.md)
