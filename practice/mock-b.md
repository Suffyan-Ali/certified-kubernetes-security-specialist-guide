# Mock B · Review a release and respond to an alert

[Home](../README.md) · [Environment guide](../setup/README.md) · [Solutions](mock-solutions.md#paper-b)

**120 minutes** · 15 original tasks · 100 points. Allow one minute per point and keep 20 minutes for review. These are independent practice scenarios. No real exam content or scoring method is implied.

Build the K and N labs first. Prepare the Ubuntu VM, prefetch training images, check the required tools and use a fresh shell for each track. Pause the clock for downloads, provisioning and cleanup. Each task starts from its linked lab's clean state. Use only the listed fixtures. Run the cleanup before switching tasks. For a closed-book attempt read only the prerequisites and fixture files.

For each answer write the context, action, expected result, observed result and rollback. Award full credit for the requested change or analysis and all stated evidence. Award half for a correct safe implementation with incomplete proof. Give zero for the wrong target, unsafe disclosure, or a control that fails. Missing infrastructure counts as untested and earns no execution points. Repeat weak tasks after a day.

## Cluster Setup

### B01 · An audit finding without proof

**7 points · 7 min** · [Track K and files](../01-cluster-setup/02-lab.md)

The report says all node access is anonymous. Assess kubelet authentication and authorization, etcd client verification, API access modes and the DNS principal from live settings. Record unknowns.

### B02 · The forbidden destination

**8 points · 8 min** · [Track N and files](../01-cluster-setup/04-lab.md)

The reader still needs shop but should lose access to the decoy. Keep the other caller unchanged. Provide three fresh tests and state one cloud follow-up.

## Cluster Hardening

### B03 · An offline worker

**7 points · 7 min** · [Track K and files](../02-cluster-hardening/07-lab.md)

Remove automatic token mounts. Give only partner a short-lived explicit token for the invoice audience. Verify without exposing any bytes.

### B04 · A bad maintenance plan

**8 points · 8 min** · [Track V and files](../02-cluster-hardening/09-lab.md)

A proposal jumps from 1.35 to 1.37 and drains the only replica despite a zero-disruption budget. Reject it and prepare a staged alternative. Perform only the offline planning checks.

## System Hardening

### B05 · An unused listener

**5 points · 5 min** · [Track U and files](../03-system-hardening/10-lab.md)

Start only the supplied temporary unit, establish its purpose, remove it from service and show that the listener is gone. Preserve a recovery route.

### B06 · Too much exposure

**5 points · 5 min** · [Track U and files](../03-system-hardening/12-lab.md)

A test page should be reachable only on this host. Demonstrate the binding and preview a restricted firewall rule without applying a policy.

## Minimize Microservice Vulnerabilities

### B07 · Hidden by local routing

**6 points · 6 min** · [Track N and files](../04-microservices/17-lab.md)

A claim of node-to-node protection rests on a same-node test. Place the endpoints on separate workers and produce evidence of tunnel activity.

### B08 · A repair with too much privilege

**7 points · 7 min** · [Track K and files](../04-microservices/14-lab.md)

A developer wants root to write state. Use the hardened ledger instead. Keep a writable state path and prove the corrected Pod satisfies restricted checks.

### B09 · The stale credential

**7 points · 7 min** · [Track K and files](../04-microservices/15-lab.md)

A team expects an environment variable to update when its Secret changes. Demonstrate a volume-based rotation and explain what still needs reloading.

## Supply Chain Security

### B10 · Build passes despite a failed check

**6 points · 6 min** · [Track D and files](../05-supply-chain/21-lab.md)

A CI job ignores its last command status. Compare a defective manifest with the repaired one and evaluate the image separately. Explain whether to promote.

### B11 · An untrusted tool in CI

**7 points · 7 min** · [Track L and files](../01-cluster-setup/05-lab.md) · Cross-domain check

Produce a trusted sample checksum and test a changed copy. Restore the intended content and explain the next trust check before installing a real binary. Explain what your CI runner should do before using a new build tool.

### B12 · The missing release trail

**7 points · 7 min** · [Track D and files](../05-supply-chain/19-lab.md)

Produce two inventory formats, name the image and show how to bind a later published release to source and builder. State a limit of this evidence.

## Monitoring, Logging and Runtime Security

### B13 · An alert for every command

**6 points · 6 min** · [Track U and files](../06-runtime/22-lab.md)

Load a rule that matches the lab marker only. Test ordinary and marker events. Separate rule validation from runtime evidence.

### B14 · A runtime patch request

**7 points · 7 min** · [Track K and files](../06-runtime/25-lab.md)

An operator wants to edit application files in a running container. Show a working alternative for temporary data and prove root storage remains protected.

### B15 · A false attribution

**7 points · 7 min** · [Track L and files](../06-runtime/24-lab.md)

Correlate the incident evidence with the approved maintenance and marker. Identify the principal that changed access and prove what you still cannot attribute. Rehearse isolation of one training client.
