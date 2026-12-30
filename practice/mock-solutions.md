# Mock assessments · solutions and evidence

[Paper A](mock-a.md) · [Paper B](mock-b.md) · [Home](../README.md)

Use the implementation links for full commands and cleanup. Score only evidence you obtained. Record missing lab access as untested.

## Paper A

### A01 · Checkout callers

Run the traffic and web fixtures. Apply deny then allow. Put both DNS selectors in one peer and grant the reader outgoing TCP 8080 plus matching shop ingress. Both lookups must work. New HTTP calls succeed only from client. Test by Pod IP too.

[Implementation](../01-cluster-setup/01-lab.md#procedure) · [Verification](../01-cluster-setup/01-lab.md#verification) · [Reset](../01-cluster-setup/01-lab.md#cleanup-and-rollback)

### A02 · A valid but wrong certificate

Use one SAN for the shop, a Secret in workshop and matching Ingress rules and TLS hosts. After starting the controller, forward its HTTPS Service and use curl with the supplied CA and resolve flags. Require shop-ready and failure for the other name. Check the served certificate if the first request fails.

[Implementation](../01-cluster-setup/03-lab.md#procedure) · [Verification](../01-cluster-setup/03-lab.md#verification) · [Reset](../01-cluster-setup/03-lab.md#cleanup-and-rollback)

### A03 · The night operator

Bind workload-reader to the watcher ServiceAccount using watch-here. It grants get, list and watch on core Pods. Use the impersonated list and three can-i negatives. If any unexpectedly succeed, inspect other grants before changing this Role.

[Implementation](../02-cluster-hardening/06-lab.md#procedure) · [Verification](../02-cluster-hardening/06-lab.md#verification) · [Reset](../02-cluster-hardening/06-lab.md#cleanup-and-rollback)

### A04 · The missing label

Bind owner.cks.test with Deny and the workshop namespace selector. Test the absent label by server dry run. Repeat with an empty owner label, then supply a nonempty one. Check the saved labels and can-i. Authorization precedes this content check.

[Implementation](../02-cluster-hardening/08-lab.md#procedure) · [Verification](../02-cluster-hardening/08-lab.md#verification) · [Reset](../02-cluster-hardening/08-lab.md#cleanup-and-rollback)

### A05 · A daily report

Set the directory to root and cksreports mode 0750. Keep the file root and cksreports 0640. Check namei, both identities and file reads. Test that cksreader cannot write the parent or file. A writable parent would allow replacement.

[Implementation](../03-system-hardening/11-lab.md#procedure) · [Verification](../03-system-hardening/11-lab.md#verification) · [Reset](../03-system-hardening/11-lab.md#cleanup-and-rollback)

### A06 · A restricted process

First confirm ordinary read permission. Load cks-read in enforce mode. Compare the two aa-exec calls with the kernel denial. In the separate Docker example read Seccomp 2 and NoNewPrivs 1. Those numbers do not identify the AppArmor profile.

[Implementation](../03-system-hardening/13-lab.md#procedure) · [Verification](../03-system-hardening/13-lab.md#verification) · [Reset](../03-system-hardening/13-lab.md#cleanup-and-rollback)

### A07 · Warning without protection

Set enforce and enforce-version after testing warn. Use the negative fixture only with server dry run. Require a restricted refusal. Apply safe.yaml, check UID 10001, CapEff zero, NoNewPrivs 1 and ready data. Remove the namespace labels afterwards.

[Implementation](../04-microservices/14-lab.md#procedure) · [Verification](../04-microservices/14-lab.md#verification) · [Reset](../04-microservices/14-lab.md#cleanup-and-rollback)

### A08 · Change without disclosure

Use the items allowlist and read-only mount in secret-client.yaml. Patch the synthetic key, poll the exact match silently and check the unused path is missing. Use can-i with the default identity. Reading a file does not require the workload to hold API get.

[Implementation](../04-microservices/15-lab.md#procedure) · [Verification](../04-microservices/15-lab.md#verification) · [Reset](../04-microservices/15-lab.md#cleanup-and-rollback)

### A09 · A noisy neighbour

Apply quota.yaml and inspect the admitted resources on one. Request two and keep the exceeded quota reason. Delete one, wait for usage to drop, create two again and verify it starts. A Pending Pod is a different problem.

[Implementation](../04-microservices/16-lab.md#procedure) · [Verification](../04-microservices/16-lab.md#verification) · [Reset](../04-microservices/16-lab.md#cleanup-and-rollback)

### A10 · An oversized release

Use the static builder stage and scratch final stage. Copy only the binary and set numeric USER. Inspect Config.User and run the hardened Docker command. Require receipt ready and a zero status. Size alone cannot prove the compiler is absent.

[Implementation](../05-supply-chain/18-lab.md#procedure) · [Verification](../05-supply-chain/18-lab.md#verification) · [Reset](../05-supply-chain/18-lab.md#cleanup-and-rollback)

### A11 · A library advisory

Run inventory.py on sample.json for both names. Expect 2.4 and an explicit miss. Build the local image, save its ID and generate SPDX with Syft. Inspect packages with jq. Do not transfer sample findings to the real build.

[Implementation](../05-supply-chain/19-lab.md#procedure) · [Verification](../05-supply-chain/19-lab.md#verification) · [Reset](../05-supply-chain/19-lab.md#cleanup-and-rollback)

### A12 · A tag slipped through

Apply the policy and binding. Use only server dry runs with the three lab inputs. Check the specific denial and that no Pod exists. Run sign-local.sh to verify a file, then its changed copy. The all-zero digest is only a format fixture.

[Implementation](../05-supply-chain/20-lab.md#procedure) · [Verification](../05-supply-chain/20-lab.md#verification) · [Reset](../05-supply-chain/20-lab.md#cleanup-and-rollback)

### A13 · Two dropped connections

Filter flow then runtime. The guest call targets shop. The report flow targets external.cks.test on 443 and shares demo-71 with the marker. Both were dropped. Neither record proves transfer. Seek corroborating connection and destination logs.

[Implementation](../06-runtime/23-lab.md#procedure) · [Verification](../06-runtime/23-lab.md#verification) · [Reset](../06-runtime/23-lab.md#cleanup-and-rollback)

### A14 · A temporary permission

Use evidence.sh, analyse working.jsonl and check the original checksum. Events a2 and a4 span 57 seconds. The GET a3 succeeded 19 seconds after creation. Review the actual binding and subject. Confirm removal, rotate the affected credential and test revocation. Keep originals.

[Implementation](../06-runtime/24-lab.md#procedure) · [Verification](../06-runtime/24-lab.md#verification) · [Reset](../06-runtime/24-lab.md#cleanup-and-rollback)

### A15 · A quiet API

Use Metadata for workshop and generate the two calls. Inspect ResponseComplete in events.log. Compare user.username with impersonatedUser.username on the 403. Match the created name and 201 to its own audit ID. The fixture is useful for testing the filter only.

[Implementation](../06-runtime/26-lab.md#procedure) · [Verification](../06-runtime/26-lab.md#verification) · [Reset](../06-runtime/26-lab.md#cleanup-and-rollback)

## Paper B

### B01 · An audit finding without proof

Read the active worker file, API and etcd static Pod flags and CoreDNS ServiceAccount and role. Check anonymous.enabled, authorization.mode, client certificate checks and trusted CA paths. Record the exact node and benchmark version. A missing explicit flag needs a default and override check.

[Implementation](../01-cluster-setup/02-lab.md#procedure) · [Verification](../01-cluster-setup/02-lab.md#verification) · [Reset](../01-cluster-setup/02-lab.md#cleanup-and-rollback)

### B02 · The forbidden destination

Apply checkout-egress after a successful baseline. Check client to shop works, guest to decoy works and client to decoy fails. This is a positive egress list. On a real platform separately review node metadata configuration and workload identity with the provider.

[Implementation](../01-cluster-setup/04-lab.md#procedure) · [Verification](../01-cluster-setup/04-lab.md#verification) · [Reset](../01-cluster-setup/04-lab.md#cleanup-and-rollback)

### B03 · An offline worker

Use the invoice ServiceAccount and Pod settings in identity.yaml. Project the 900-second request to the partner volume only. Test absence on offline and the default path on partner. Check the intended file is nonempty and Secret access denied.

[Implementation](../02-cluster-hardening/07-lab.md#procedure) · [Verification](../02-cluster-hardening/07-lab.md#verification) · [Reset](../02-cluster-hardening/07-lab.md#cleanup-and-rollback)

### B04 · A bad maintenance plan

Run the planning helper for the invalid jump and then a 36 to 37 step with both recorded assumptions. Schedule 35 to 36 first. Rehearse recovery and provide another ready replica and capacity where the budget permits it. Inspect allowed disruptions before drain. Upgrade control plane first.

[Implementation](../02-cluster-hardening/09-lab.md#procedure) · [Verification](../02-cluster-hardening/09-lab.md#verification) · [Reset](../02-cluster-hardening/09-lab.md#cleanup-and-rollback)

### B05 · An unused listener

Identify the process by unit and port 18991. Compare curl and ss before and after stopping the unit. Check inactive state and no listener, then start once to demonstrate reversal. Remove the lab unit and reload systemd. Do not change SSH.

[Implementation](../03-system-hardening/10-lab.md#procedure) · [Verification](../03-system-hardening/10-lab.md#verification) · [Reset](../03-system-hardening/10-lab.md#cleanup-and-rollback)

### B06 · Too much exposure

Run local-probe.sh and verify both the body and the loopback listener assertion. Check the dry-run UFW command and source range. A successful local request alone cannot exclude a wildcard listener. Confirm no rules changed.

[Implementation](../03-system-hardening/12-lab.md#procedure) · [Verification](../03-system-hardening/12-lab.md#verification) · [Reset](../03-system-hardening/12-lab.md#cleanup-and-rollback)

### B07 · Hidden by local routing

Use the pinned server and client and compare node names. Inspect encryption and peers on both Cilium agents. Correlate traffic on UDP 51871 with fresh successful requests and compare same-node guest traffic. Empty or unrelated captures are inconclusive.

[Implementation](../04-microservices/17-lab.md#procedure) · [Verification](../04-microservices/17-lab.md#verification) · [Reset](../04-microservices/17-lab.md#cleanup-and-rollback)

### B08 · A repair with too much privilege

Use fsGroup 10001 with a bounded emptyDir at scratch, numeric non-root identity, dropped capabilities, no escalation and RuntimeDefault. Run the restricted preview and live Pod. Check id and the state file. Clean up enforcement labels.

[Implementation](../04-microservices/14-lab.md#procedure) · [Verification](../04-microservices/14-lab.md#verification) · [Reset](../04-microservices/14-lab.md#cleanup-and-rollback)

### B09 · The stale credential

Use the receipt fixture with a directory mount and update the sample. Poll via grep without printing the file. A process that caches its value must reopen it or restart. Environment consumers need replacement Pods. Verify direct API reads are still denied.

[Implementation](../04-microservices/15-lab.md#procedure) · [Verification](../04-microservices/15-lab.md#verification) · [Reset](../04-microservices/15-lab.md#cleanup-and-rollback)

### B10 · Build passes despite a failed check

Run KubeLinter on both. Inspect the changed privilege and resource fields. Run Trivy for the local image and inspect database age and exit status. Run gate.sh and record its status immediately. Stop on a finding or tool error. A clean report still requires provenance review.

[Implementation](../05-supply-chain/21-lab.md#procedure) · [Verification](../05-supply-chain/21-lab.md#verification) · [Reset](../05-supply-chain/21-lab.md#cleanup-and-rollback)

### B11 · An untrusted tool in CI

Run sha256sum verification before the edit, after it and after restoration. Expect OK, failure, OK. Verify the real publisher identity against an independent release policy and check the selected platform. Do not execute an unverified file.

[Implementation](../01-cluster-setup/05-lab.md#procedure) · [Verification](../01-cluster-setup/05-lab.md#verification) · [Reset](../01-cluster-setup/05-lab.md#cleanup-and-rollback)

### B12 · The missing release trail

Generate SPDX and CycloneDX using Syft. Record the local ID and checksums. For a published build record registry digest, source commit, trusted builder identity and verified signed provenance subject. Inventory alone cannot establish those facts.

[Implementation](../05-supply-chain/19-lab.md#procedure) · [Verification](../05-supply-chain/19-lab.md#verification) · [Reset](../05-supply-chain/19-lab.md#cleanup-and-rollback)

### B13 · An alert for every command

Validate marker.yaml and run the bounded foreground sensor in the isolated VM. Use external echo for both strings. Expect only the marker notice. Verify the source, executable and arguments before tuning. A fixture replay cannot satisfy this live task.

[Implementation](../06-runtime/22-lab.md#procedure) · [Verification](../06-runtime/22-lab.md#verification) · [Reset](../06-runtime/22-lab.md#cleanup-and-rollback)

### B14 · A runtime patch request

Run ledger. Inspect root mount flags. Write to scratch and attempt the separate tmp path. Require success, a read-only error and the original state. Build and promote a corrected image for permanent changes. Replace Pods through the controller.

[Implementation](../06-runtime/25-lab.md#procedure) · [Verification](../06-runtime/25-lab.md#verification) · [Reset](../06-runtime/25-lab.md#cleanup-and-rollback)

### B15 · A false attribution

Preserve and checksum the sample. lab-admin created and deleted report-extra. A username alone cannot identify the person. Check identity provider and change records. The approved marker does not justify the binding. Run the containment rehearsal with a guest control and prove recovery after removing the hold. [Rehearsal](../setup/extensions.md#containment-rehearsal).

[Implementation](../06-runtime/24-lab.md#procedure) · [Verification](../06-runtime/24-lab.md#verification) · [Reset](../06-runtime/24-lab.md#cleanup-and-rollback)
