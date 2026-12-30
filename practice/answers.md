# Worked solutions

[Home](../README.md) · [Problems](exercises.md)

The linked lab contains the complete starting files and commands. Each answer describes what to change, why, and the observation to keep. Restore the lab after each task.

## Unit 01

**[Allow only the right traffic](../01-cluster-setup/01-lab.md)** · [Questions](exercises.md#unit-01)

**A.** Put both selectors under one item as in the DNS rule. Inspect `k get netpol dns -o yaml`. Confirm both clients still resolve shop.

**B.** Permissions combine. Find the broad allow with `k get netpol -o yaml`, narrow that specific rule and retest the guest and the reader on fresh connections.

[Verify and reset](../01-cluster-setup/01-lab.md#verification)

## Unit 02

**[Check control plane and node settings against CIS](../01-cluster-setup/02-lab.md)** · [Questions](exercises.md#unit-02)

**A.** Check the node role with `k get nodes`. Select the worker profile and rerun its node checks. Do not mark a missing control plane on a worker as a confirmed defect.

**B.** Check which configuration file the process loads and its command-line overrides using `sudo systemctl cat kubelet` on the VM. Compare the active values. Reassess with the same profile.

[Verify and reset](../01-cluster-setup/02-lab.md#verification)

## Unit 03

**[Serve an Ingress with a trusted hostname](../01-cluster-setup/03-lab.md)** · [Questions](exercises.md#unit-03)

**A.** Use Service port 80 in the route. Reapply the supplied file, confirm the slice still points at 8080 and repeat the correct-host curl test.

**B.** Run `openssl x509 -in "$certdir/cert" -noout -dates -ext subjectAltName`. Then connect using the verified hostname to show the proxy serves a trusted certificate too.

[Verify and reset](../01-cluster-setup/03-lab.md#verification)

## Unit 04

**[Protect instance metadata and node endpoints](../01-cluster-setup/04-lab.md)** · [Questions](exercises.md#unit-04)

**A.** Compare direct port 8080 with `nslookup shop`. Match the actual resolver path and both DNS transports. Retest the permitted and denied requests.

**B.** No. Pod tests do not cover the host namespace. Restrict host access through admission, review provider options and confirm the effective controls with a separate approved test.

[Verify and reset](../01-cluster-setup/04-lab.md#verification)

## Unit 05

**[Verify platform downloads before use](../01-cluster-setup/05-lab.md)** · [Questions](exercises.md#unit-05)

**A.** Verify the release's signature using the expected upstream issuer and identity, as in the script. Require exit status zero before use.

**B.** Select linux/arm64, obtain its own checksum, signature and certificate and verify all again. Compare `uname -m` with the script's architecture mapping.

[Verify and reset](../01-cluster-setup/05-lab.md#verification)

## Unit 06

**[Give an operator only the access they need](../02-cluster-hardening/06-lab.md)** · [Questions](exercises.md#unit-06)

**A.** Add a rule for the empty API group, `pods/log` and `get`. Check `k auth can-i get pods --subresource=log --as="$who"` and verify `create pods/exec` remains denied.

**B.** Create a RoleBinding referring to the ClusterRole inside workshop. Test there and in default. A ClusterRoleBinding would extend the grant beyond the intended boundary.

[Verify and reset](../02-cluster-hardening/06-lab.md#verification)

## Unit 07

**[Control Pod identities and token mounts](../02-cluster-hardening/07-lab.md)** · [Questions](exercises.md#unit-07)

**A.** Inspect the original value first. In a disposable namespace use `k patch sa default -p '{"automountServiceAccountToken":false}'`. Recreate one test Pod, inspect the live volume list, and restore the prior field. Existing Pod specs keep their mounts.

**B.** Only a receiver accepting the audience and other claims should use it. Check the requested audience in the volume and use the intended receiver's validation result. Never copy the token between applications.

[Verify and reset](../02-cluster-hardening/07-lab.md#verification)

## Unit 08

**[Limit Kubernetes API access and admission](../02-cluster-hardening/08-lab.md)** · [Questions](exercises.md#unit-08)

**A.** In a copy set `validationActions: [Warn]`. Apply to the lab and send the same server dry run. Look for a warning and an allowed result. Restore Deny and test again.

**B.** Use Node authorization and NodeRestriction. Verify the protected label prefix and effective admission configuration. A plain custom label is insufficient evidence.

[Verify and reset](../02-cluster-hardening/08-lab.md#verification)

## Unit 09

**[Plan and perform a safe cluster upgrade](../02-cluster-hardening/09-lab.md)** · [Questions](exercises.md#unit-09)

**A.** Check `kubectl describe pdb -A`, ready replicas and capacity. Add a healthy replica if the controller and budget permit it. Confirm allowed disruptions increases before trying again.

**B.** Advance the control plane first. Verify its ready endpoint and server version. Update the worker second and compare the final kubelet versions in `kubectl get nodes`.

[Verify and reset](../02-cluster-hardening/09-lab.md#verification)

## Unit 10

**[Reduce unnecessary software and services](../03-system-hardening/10-lab.md)** · [Questions](exercises.md#unit-10)

**A.** Stop only the disposable unit with `sudo systemctl stop cks-demo`. Verify both the active state and the listener.

**B.** Use `apt-get -s remove telnet` and inspect all proposed removals. Compare installed reverse dependencies. No packages should change.

[Verify and reset](../03-system-hardening/10-lab.md#verification)

## Unit 11

**[Limit Linux identities and privileges](../03-system-hardening/11-lab.md)** · [Questions](exercises.md#unit-11)

**A.** Set the lab parent group to cksreports and mode to 0750. Use namei and repeat both tests.

**B.** No. A daemon socket can provide broad host control. Grant only the report group. Verify the reader has no write access.

[Verify and reset](../03-system-hardening/11-lab.md#verification)

## Unit 12

**[Limit listening services and host access](../03-system-hardening/12-lab.md)** · [Questions](exercises.md#unit-12)

**A.** No. Inspect IPv6 and dual-stack behavior. Set an explicit local bind where appropriate and verify with an approved local connection.

**B.** A Service can be programmed by netfilter or eBPF without a process listening on that port. Compare the actual data plane with an application test.

[Verify and reset](../03-system-hardening/12-lab.md#verification)

## Unit 13

**[Use seccomp and AppArmor to limit a process](../03-system-hardening/13-lab.md)** · [Questions](exercises.md#unit-13)

**A.** Use a narrowly tested AppArmor profile and ordinary file permissions. Reproduce an allowed and a denied read with the same binary.

**B.** No. Review the requested Localhost path, node deployment, runtime and observed behavior. Filter mode establishes a filter exists, not its contents.

[Verify and reset](../03-system-hardening/13-lab.md#verification)

## Unit 14

**[Apply Pod Security Standards and security contexts](../04-microservices/14-lab.md)** · [Questions](exercises.md#unit-14)

**A.** Inspect `k get rs` and `k describe rs`. Correct the Pod template, including every init container, then verify a new Pod becomes Ready.

**B.** No. Add `readOnlyRootFilesystem: true` per container, mount one required writable directory and repeat lesson 25's two write checks.

[Verify and reset](../04-microservices/14-lab.md#verification)

## Unit 15

**[Protect Secrets from creation to rotation](../04-microservices/15-lab.md)** · [Questions](exercises.md#unit-15)

**A.** Create or update the Secret, roll the owning Deployment and verify new Pods with a safe functional check. Keep the old version until the new workload succeeds.

**B.** Existing data and backups may require the old reader. Confirm all API servers can read both, verify new writes and restored backups before retiring old material.

[Verify and reset](../04-microservices/15-lab.md#verification)

## Unit 16

**[Separate tenants and sandbox workloads](../04-microservices/16-lab.md)** · [Questions](exercises.md#unit-16)

**A.** No. Describe the admitted Pod. Check resource requests, taints and affinity before changing quota.

**B.** An unknown class can cause admission failure. Check `k get runtimeclass`. A missing handler on the selected node can fail sandbox creation. Inspect Pod events and the runtime configuration.

[Verify and reset](../04-microservices/16-lab.md#verification)

## Unit 17

**[Protect traffic between Pods](../04-microservices/17-lab.md)** · [Questions](exercises.md#unit-17)

**A.** A local or inner capture can show plaintext by design. Compare two workers and the outer capture with the agent's peer state.

**B.** Verify the upstream identity, destination policy and method in proxy logs. Authentication can succeed while authorization rejects the request.

[Verify and reset](../04-microservices/17-lab.md#verification)

## Unit 18

**[Build a smaller runtime image](../05-supply-chain/18-lab.md)** · [Questions](exercises.md#unit-18)

**A.** Include an approved CA certificate bundle or a minimal base that provides one. Test a known trusted endpoint and a wrong name in staging. Do not disable certificate verification.

**B.** Prevent the token from entering the context, use a builder secret mount and rotate any exposed credential. Rebuild from a clean context and inspect layer history and authorized scanner results.

[Verify and reset](../05-supply-chain/18-lab.md#verification)

## Unit 19

**[Trace components from source to release](../05-supply-chain/19-lab.md)** · [Questions](exercises.md#unit-19)

**A.** Compare recorded and deployed immutable digests and platforms. Generate a fresh inventory if they differ. The time alone proves no link.

**B.** Verify signed provenance against the approved builder identity, source, revision and output digest. Compare the identity and inputs with the release policy rather than trusting a label.

[Verify and reset](../05-supply-chain/19-lab.md#verification)

## Unit 20

**[Control registries and verify signed artifacts](../05-supply-chain/20-lab.md)** · [Questions](exercises.md#unit-20)

**A.** The images variable also includes initContainers. Test a copy with an init image via server dry run. Expect the policy message even when the main image matches.

**B.** No. Require an approved issuer and signer or trusted verification key. Check the subject digest too. Record a failed policy decision without weakening verification.

[Verify and reset](../05-supply-chain/20-lab.md#verification)

## Unit 21

**[Check workloads and image dependencies before release](../05-supply-chain/21-lab.md)** · [Questions](exercises.md#unit-21)

**A.** Confirm the package, platform and fixed version. Rebuild using the fix and rescan the new content. If necessary document a time-bound reviewed exception with a compensating control.

**B.** Require successful scanner exit, fresh database metadata and a valid report for the approved digest. Test the pipeline with a missing required tool in an isolated job. The publication stage must not run.

[Verify and reset](../05-supply-chain/21-lab.md#verification)

## Unit 22

**[Detect unexpected behavior with Falco](../06-runtime/22-lab.md)** · [Questions](exercises.md#unit-22)

**A.** A built-in may never issue a new exec. Repeat with /usr/bin/echo and the expected argument. Verify the event source.

**B.** Compare the workload identity, approved time and exact executable. Narrow the exception and repeat both control cases. Track alert volume and lost events.

[Verify and reset](../06-runtime/22-lab.md#verification)

## Unit 23

**[Correlate signs of trouble across infrastructure](../06-runtime/23-lab.md)** · [Questions](exercises.md#unit-23)

**A.** Request approved facility or cloud management audit records and match the node, time and maintenance ticket. The supplied host event alone is insufficient.

**B.** No. Compare the call, principal, target and time. An API 403 is an application-layer response. Here the guest flow involves a different workload.

[Verify and reset](../06-runtime/23-lab.md#verification)

## Unit 24

**[Investigate, contain and recover from an incident](../06-runtime/24-lab.md)** · [Questions](exercises.md#unit-24)

**A.** Event a2 names lab-admin. Correlate upstream sign-in, session, approvals and object contents before attributing to a person or claiming motive.

**B.** No. Check credential rotation and revocation at the issuer, review other access paths, test the normal report workflow and watch for repeat reads. Keep the evidence.

[Verify and reset](../06-runtime/24-lab.md#verification)

## Unit 25

**[Keep application files unchanged at runtime](../06-runtime/25-lab.md)** · [Questions](exercises.md#unit-25)

**A.** Mount a size-limited emptyDir specifically at /tmp, keep the root read-only and verify both the app write and the root mount flags.

**B.** Only the lifetime of the original Pod is guaranteed. Use a suitable persistent volume if the data must survive Pod replacement and verify it with a separate replacement test.

[Verify and reset](../06-runtime/25-lab.md#verification)

## Unit 26

**[Record and interpret Kubernetes API activity](../06-runtime/26-lab.md)** · [Questions](exercises.md#unit-26)

**A.** It shadows all later rules. Put the narrow rules first and the catch-all last. Verify with a known authorized and refused action on a disposable cluster.

**B.** Keep both and the audit ID. The requester invoked impersonation, while authorization for the object can reflect the represented subject. Confirm the response and permission history.

[Verify and reset](../06-runtime/26-lab.md#verification)
