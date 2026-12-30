# Validation record

[Home](README.md) · [Matrix with per-lab status](COVERAGE.md) · [Ubuntu setup](setup/README.md)

**Review date · 30 December 2026**. The writing covers 26 public objectives. This is a review of the guide and selected local tests. Live Kubernetes, VM and Docker lab acceptance is pending.

## Documentation review

Compared the six domains, weights and 26 competency bullets with the [official sources](SOURCES.md). Checked lesson and lab pairing, track assumptions, context isolation, positive and negative cases, version notes, fixture names, selectors, cleanup and rollback paths. Reviewed potential credential exposure and kept the examples synthetic. External references were used for research. The automated link check covers local links and anchors only. It makes no claim about future availability of external sites.

## Test environment

Debian GNU/Linux 13, x86-64, Linux 6.18.64, Bash 5.2.37, Python 3.12.16, PyYAML 6.0.3, jq 1.7, curl 8.14.1, OpenSSL 3.5.10, systemd 257 command-line tools. The host allowed local IPv4 loopback. It did not provide a Kubernetes API, kubectl, kind, Docker daemon, Helm, dedicated Ubuntu VM or runtime sensor. No real cluster credentials were used.

## Reproduce the checks

Use a clean checkout and run these commands from the root. The offline suite creates and removes its own temporary directory. The systemd check inspects a definition without starting a host service.

```bash
python3 setup/verify.py
bash setup/offline.sh
systemd-analyze verify 03-system-hardening/cks-demo.service
git diff --check
```

### Recorded static results

| Command | Result |
|---|---|
| `python3 setup/verify.py` | Passed on 116 files. Checked 70 Markdown pages and 1,205 internal link occurrences. All 26 rows link to lessons, labs and verification. |
| Syntax portion of the same command | Passed 23 YAML files containing 35 documents, nested configuration, 16 JSON objects, nine shell files, 143 Bash examples and four Python files. |
| `bash setup/offline.sh` | Passed the ten local test groups listed below. Two cover the full offline data labs. The other eight cover specific parts of larger labs. |
| `git diff --cached --check` | Passed the staged whitespace check before publication. |

### What the checks cover

- [Static checker](setup/verify.py) parses YAML with duplicate-key detection, nested configuration, JSON and JSON Lines. It checks selected bindings, selectors, ports, identity and policy fields. It parses shell scripts and Bash examples with `bash -n` and compiles Python source without running it. It checks the matrix, lesson sections, local links, two exercise books, mock points and a limited list of sensitive patterns. A clean pattern check cannot guarantee absence of every secret.
- [Offline tests](setup/offline.sh) give fail-fast assertions for ten lab numbers. Detailed commands are in that file. All use the environment above.
- `systemd-analyze verify 03-system-hardening/cks-demo.service` passed with exit 0. Unit syntax is distinct from starting, stopping or checking the service on Ubuntu.

| Lab | Executed in the offline suite | Outcome and remaining test |
|---|---|---|
| 03 | Temporary local OpenSSL server and curl trust checks | Accepted shop.cks.test and rejected another host with code 60. Traefik and the Ingress remain untested. |
| 05 | GNU SHA-256 check on original, edited and restored sample | Passed, rejected, passed. No remote binary or Cosign release check ran. |
| 09 | Run upgrade-plan.py with a jump, missing guard flags and an allowed step | Both invalid plans failed. 36 to 37 with guards passed. No packages or nodes changed. |
| 12 | Run local-probe.sh and check the response and Linux IPv4 socket state | Only the matching loopback listener passed the test. UFW remains untested. |
| 19 | Query the sample inventory and an extra local SPDX-format fixture | Found example-format 2.4, rejected the absent name and found the second format. Image inventory generation remains untested. |
| 20 | Run sign-local.sh with temporary training keys | The original passed and the changed file failed. Admission policy and registry verification remain untested. |
| 22 | Filter the synthetic runtime marker using timeline.py | Matched demo-71 and echo. The live Falco rule and driver remain untested. |
| 23 | Run the timeline by source and group the synthetic records with jq | Passed the offline lab. Eleven records, five groups and two entries sharing demo-71. |
| 24 | Run evidence.sh, recheck the checksum and analyze a working copy | Passed the offline lab. Five audit entries and the expected 403, 200, 403 read sequence. Optional live containment remains untested. |
| 26 | Apply filter.jq to audit-sample.jsonl | Only demo-a create 201 and demo-b get 403 remained. No live audit backend ran. |

## Limits and live acceptance plan

YAML parsing is not Kubernetes schema validation. This run did not evaluate CEL, CRDs, actual Pod admission, scheduling, CNI enforcement, application image builds, real image scanning, runtime profiles or kubeadm operations. The Go program, Dockerfile and optional add-ons have not been built or installed. Mock assessments have written scoring criteria and have not been performance-tested by a candidate.

1. On Ubuntu run the above checks. Build K using the pinned image. Confirm readiness. Use server dry runs for supported resources in the correct namespace. Test the negative fixture only by dry run. Record admission reasons.
2. Execute K labs in isolation. Inspect audit records and etcd storage only on the disposable labs specified. Record cleanup and verify access is restored.
3. Build N. Confirm both allowed and denied traffic after convergence, check DNS and inspect the cross-node encryption mechanism. Repeat on a clean namespace.
4. Use D for builds and scanners. Record image digest, scanner versions and database date. Use U for host controls, kernel evidence and the real Falco marker. Use V for a recoverable upgrade. Complete each extension only on its stated environment.
5. For each lab record date, OS, component versions, context, commands, expected and actual results, recovery, reviewer and any open issue. Change the matrix status only after verifying those observations. Keep sensitive operational records outside the public repository.
