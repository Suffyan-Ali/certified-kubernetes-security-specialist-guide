# 21 · Check workloads and image dependencies before release

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/20-trust.md) · [Next](../06-runtime/22-behavior.md)

**Supply Chain Security** · [Lab 21](21-lab.md) · [Verification](21-lab.md#verification)

## What you will learn

Review a manifest before admission and check an image before release. Make the build stop when the evidence is incomplete.

## Start with a problem

A deployment points to a small image with a clean package report but runs as root. A separate Pod has good permissions but an old dependency. Each passes one check and fails another.

## Key terms

- **Static analysis** examines files or artifacts without running the proposed application.
- A **CVE** is a public vulnerability identifier. **Severity** describes likely impact under stated assumptions.
- A **gate** is a condition that must pass before the pipeline continues.

## How it works

A manifest linter can see missing limits, risky settings and problematic references. It cannot guarantee what a mutating controller will add. Server dry run exercises more of the live admission path. Runtime checks confirm the result after startup. Use these together.

An image scanner identifies packages and compares versions against advisory databases. Results depend on package metadata, operating system support, architecture, distribution fixes and database age. Check the correct platform. A small static application may contain embedded libraries. No reported issues could mean the scanner identified little about the program.

A pipeline should establish identity, build in isolation, test the application, lint, generate inventory, scan, verify provenance and sign a single approved digest. Separate publication from deployment. The [local gate](gate.sh) deliberately ends before publication. A failed command stops it. A finding needs review of affected version, actual use, fixed version and available mitigation. Record narrowly scoped exceptions with owners and expiry.

## Read the configuration

- `kube-linter lint` uses the installed check set. Results vary across versions.
- `--scanners vuln` selects vulnerability analysis. `--exit-code 1` requests failure for matching results.
- The local script keeps reports in a temporary directory. Missing tools, a stale or unavailable database and scanner crashes must not be mistaken for a clean report.

## Practice the control

[Run the lab and inspect the commands](21-lab.md#procedure). Separate manifest and package findings. [Check the expected result](21-lab.md#verification) and [resolve common failures](21-lab.md#troubleshooting).

## Production considerations

Use protected CI workspaces and least-privilege runners. Pin actions by reviewed commit, restrict credentials on untrusted builds, keep reports access-controlled and rescan released digests over time. Block publication when mandatory evidence is absent.

## CKS practice tip

Inspect the command's exit status and output format. Save the exact report requested. Never execute an unsafe manifest to prove a lint finding.

[Two exercises](../practice/exercises.md#unit-21) · [Solutions](../practice/answers.md#unit-21)

## Official references

- [stackrox/kube-linter](https://github.com/stackrox/kube-linter)
- [Container Image - Trivy](https://trivy.dev/latest/docs/target/container_image/)
- [Filtering - Trivy](https://trivy.dev/latest/docs/configuration/filtering/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/20-trust.md) · [Next](../06-runtime/22-behavior.md)
