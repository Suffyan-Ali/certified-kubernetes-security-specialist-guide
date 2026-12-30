# Mock A · Protect a checkout service

[Home](../README.md) · [Environment guide](../setup/README.md) · [Solutions](mock-solutions.md#paper-a)

**120 minutes** · 15 original tasks · 100 points. Allow one minute per point and keep 20 minutes for review. These are independent practice scenarios. No real exam content or scoring method is implied.

Build the K and N labs first. Prepare the Ubuntu VM, prefetch training images, check the required tools and use a fresh shell for each track. Pause the clock for downloads, provisioning and cleanup. Each task starts from its linked lab's clean state. Use only the listed fixtures. Run the cleanup before switching tasks. For a closed-book attempt read only the prerequisites and fixture files.

For each answer write the context, action, expected result, observed result and rollback. Award full credit for the requested change or analysis and all stated evidence. Award half for a correct safe implementation with incomplete proof. Give zero for the wrong target, unsafe disclosure, or a control that fails. Missing infrastructure counts as untested and earns no execution points. Repeat weak tasks after a day.

## Cluster Setup

### A01 · Checkout callers

**7 points · 7 min** · [Track N and files](../01-cluster-setup/01-lab.md)

The shop accepts the visitor as well as its reader. Limit the reader to the shop port and DNS. Both clients still need DNS. Prove one positive and one negative HTTP request.

### A02 · A valid but wrong certificate

**8 points · 8 min** · [Track K and files](../01-cluster-setup/03-lab.md)

A user trusted the certificate but used another host. Configure the route for shop.cks.test. Show the body with trust checks on and a failed hostname test.

## Cluster Hardening

### A03 · The night operator

**7 points · 7 min** · [Track K and files](../02-cluster-hardening/06-lab.md)

Give watcher permission to read and follow Pod changes here. Demonstrate that workload deletion, Secret reads and cross-namespace listing remain forbidden.

### A04 · The missing label

**8 points · 8 min** · [Track K and files](../02-cluster-hardening/08-lab.md)

A ConfigMap create is authorized but the owner label is absent. Reject empty and missing owners only in workshop. Create one valid ConfigMap and explain why the RBAC answer is unchanged.

## System Hardening

### A05 · A daily report

**5 points · 5 min** · [Track U and files](../03-system-hardening/11-lab.md)

Make the synthetic count readable by the reader account only among the two sample accounts. Neither should be able to replace it. Check directory permissions too.

### A06 · A restricted process

**5 points · 5 min** · [Track U and files](../03-system-hardening/13-lab.md)

Run a file reader under the lab profile. Prove one file is visible and one blocked. Separately show the default container syscall filter is active.

## Minimize Microservice Vulnerabilities

### A07 · Warning without protection

**6 points · 6 min** · [Track K and files](../04-microservices/14-lab.md)

An unsafe Pod still passes preview. Enable restricted enforcement for the workshop version. Admit a safe Pod and prove its identity and capability state.

### A08 · Change without disclosure

**7 points · 7 min** · [Track K and files](../04-microservices/15-lab.md)

Mount only sample from a two-key training Secret. Rotate it without dumping the value and prove the app identity cannot fetch Secrets directly.

### A09 · A noisy neighbour

**7 points · 7 min** · [Track K and files](../04-microservices/16-lab.md)

Set default requests and a one-Pod ceiling. Prove the second Pod was refused by admission. Restore service without relaxing the limit.

## Supply Chain Security

### A10 · An oversized release

**6 points · 6 min** · [Track D and files](../05-supply-chain/18-lab.md)

Build the receipt program without shipping its compiler. Run without network, root or a writable root filesystem. Show the expected output.

### A11 · A library advisory

**7 points · 7 min** · [Track D and files](../05-supply-chain/19-lab.md)

Find the version of example-format in the supplied inventory. Show a missing package result, then generate an inventory for a fresh image. Record which build you inspected.

### A12 · A tag slipped through

**7 points · 7 min** · [Track K and files](../05-supply-chain/20-lab.md)

Reject a tag-only reference and an unapproved registry. Permit the syntactically valid digest preview. Give a separate positive and negative signature test.

## Monitoring, Logging and Runtime Security

### A13 · Two dropped connections

**6 points · 6 min** · [Track L and files](../06-runtime/23-lab.md)

In records.jsonl distinguish the two denied flows. Identify which has matching runtime evidence and evaluate the claim that an upload succeeded.

### A14 · A temporary permission

**7 points · 7 min** · [Track L and files](../06-runtime/24-lab.md)

Preserve a copy, locate the successful read, calculate the grant window and propose immediate containment that preserves the investigation.

### A15 · A quiet API

**7 points · 7 min** · [Track K and files](../06-runtime/26-lab.md)

Show the accepted create and the denied read for the evidence ConfigMap. Identify who impersonated whom. Avoid logging full objects.
