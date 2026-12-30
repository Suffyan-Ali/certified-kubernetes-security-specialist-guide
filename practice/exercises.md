# Focused exercises

[Home](../README.md) · [Answer book](answers.md)

Try each A task in six minutes. Allow eight for B. Use the corresponding lab environment. For a design question, write the next safe check and the result you expect. Rebuild the starting state before repeating a change.

## Unit 01

**[Allow only the right traffic](../01-cluster-setup/01-network-policy.md)** · [Lab](../01-cluster-setup/01-lab.md)

**A.** A DNS policy has two separate peer entries for the namespace and the label. Narrow it.

**B.** Why does adding a second deny-all leave an accidental allow in effect?

[Check answers](answers.md#unit-01)

## Unit 02

**[Check control plane and node settings against CIS](../01-cluster-setup/02-benchmark.md)** · [Lab](../01-cluster-setup/02-lab.md)

**A.** A worker reports missing control plane files. Classify the result.

**B.** The kubelet flag is absent but the file disables anonymous authentication. What else should you inspect?

[Check answers](answers.md#unit-02)

## Unit 03

**[Serve an Ingress with a trusted hostname](../01-cluster-setup/03-ingress-tls.md)** · [Lab](../01-cluster-setup/03-lab.md)

**A.** A team sets the backend port to 8080 and gets no page. Fix it.

**B.** Verify the certificate's name and validity without showing its key.

[Check answers](answers.md#unit-03)

## Unit 04

**[Protect instance metadata and node endpoints](../01-cluster-setup/04-metadata.md)** · [Lab](../01-cluster-setup/04-lab.md)

**A.** The reader is blocked from shop only when using the name. What should you repair?

**B.** Can the same evidence justify allowing hostNetwork Pods in an untrusted namespace?

[Check answers](answers.md#unit-04)

## Unit 05

**[Verify platform downloads before use](../01-cluster-setup/05-binaries.md)** · [Lab](../01-cluster-setup/05-lab.md)

**A.** A download and checksum are on the same mirror. Explain what you still need.

**B.** A colleague downloaded an amd64 binary on ARM. What must be repeated?

[Check answers](answers.md#unit-05)

## Unit 06

**[Give an operator only the access they need](../02-cluster-hardening/06-rbac.md)** · [Lab](../02-cluster-hardening/06-lab.md)

**A.** Allow the reader to see Pod logs without running commands.

**B.** Reuse a read-only ClusterRole in just one namespace.

[Check answers](answers.md#unit-06)

## Unit 07

**[Control Pod identities and token mounts](../02-cluster-hardening/07-service-accounts.md)** · [Lab](../02-cluster-hardening/07-lab.md)

**A.** Turn off default mounts for future Pods in workshop. How do existing Pods change?

**B.** Can the partner token replace an API token?

[Check answers](answers.md#unit-07)

## Unit 08

**[Limit Kubernetes API access and admission](../02-cluster-hardening/08-api-access.md)** · [Lab](../02-cluster-hardening/08-lab.md)

**A.** Roll out this rule as a warning.

**B.** A node is meant for regulated workloads. Which component stops the node setting its own trusted label?

[Check answers](answers.md#unit-08)

## Unit 09

**[Plan and perform a safe cluster upgrade](../02-cluster-hardening/09-upgrades.md)** · [Lab](../02-cluster-hardening/09-lab.md)

**A.** Would you continue if the budget allows zero disruptions?

**B.** A 1.37 worker is planned before the only 1.36 API server. Correct the order.

[Check answers](answers.md#unit-09)

## Unit 10

**[Reduce unnecessary software and services](../03-system-hardening/10-host-footprint.md)** · [Lab](../03-system-hardening/10-lab.md)

**A.** A unit remains active after disable. Which step is missing?

**B.** Estimate the impact of removing a package without removing it.

[Check answers](answers.md#unit-10)

## Unit 11

**[Limit Linux identities and privileges](../03-system-hardening/11-linux-identity.md)** · [Lab](../03-system-hardening/11-lab.md)

**A.** A 0640 file is correct but the parent is 0700. Repair only the lab parent.

**B.** Should a developer have Docker group access just to read one report?

[Check answers](answers.md#unit-11)

## Unit 12

**[Limit listening services and host access](../03-system-hardening/12-host-network.md)** · [Lab](../03-system-hardening/12-lab.md)

**A.** A listener shows [::] instead of 127.0.0.1. Is that automatically private?

**B.** Why can a missing ss entry coexist with a reachable Service?

[Check answers](answers.md#unit-12)

## Unit 13

**[Use seccomp and AppArmor to limit a process](../03-system-hardening/13-kernel.md)** · [Lab](../03-system-hardening/13-lab.md)

**A.** An app needs to read only a particular path. Which control fits?

**B.** Does filter mode prove your exact custom syscall profile loaded?

[Check answers](answers.md#unit-13)

## Unit 14

**[Apply Pod Security Standards and security contexts](../04-microservices/14-pod-standards.md)** · [Lab](../04-microservices/14-lab.md)

**A.** A Deployment exists but has zero available replicas under Restricted. Where do you look?

**B.** Does Restricted prevent writing to the image's root layer?

[Check answers](answers.md#unit-14)

## Unit 15

**[Protect Secrets from creation to rotation](../04-microservices/15-secrets.md)** · [Lab](../04-microservices/15-lab.md)

**A.** A rotated environment variable remains stale. Fix the rollout.

**B.** Why keep both old and new provider keys during rotation?

[Check answers](answers.md#unit-15)

## Unit 16

**[Separate tenants and sandbox workloads](../04-microservices/16-isolation.md)** · [Lab](../04-microservices/16-lab.md)

**A.** A Pod is Pending after successful creation. Did the object-count quota reject it?

**B.** How do you distinguish an unknown RuntimeClass from a missing runtime handler?

[Check answers](answers.md#unit-16)

## Unit 17

**[Protect traffic between Pods](../04-microservices/17-encryption.md)** · [Lab](../04-microservices/17-lab.md)

**A.** A local Pod-to-Pod capture shows HTTP. Is WireGuard broken?

**B.** A mesh client establishes TLS but receives HTTP 403. Which check follows?

[Check answers](answers.md#unit-17)

## Unit 18

**[Build a smaller runtime image](../05-supply-chain/18-small-images.md)** · [Lab](../05-supply-chain/18-lab.md)

**A.** The final application needs trusted HTTPS. What should change?

**B.** A developer copies the project directory and then removes a token. How should the build change?

[Check answers](answers.md#unit-18)

## Unit 19

**[Trace components from source to release](../05-supply-chain/19-inventory.md)** · [Lab](../05-supply-chain/19-lab.md)

**A.** An SBOM was generated for a mutable tag last week. Can it clear today's release?

**B.** How do you learn who controlled the build?

[Check answers](answers.md#unit-19)

## Unit 20

**[Control registries and verify signed artifacts](../05-supply-chain/20-trust.md)** · [Lab](../05-supply-chain/20-lab.md)

**A.** What happens when an init container uses an unapproved registry?

**B.** A verifiable signature belongs to an unrelated identity. Should it pass?

[Check answers](answers.md#unit-20)

## Unit 21

**[Check workloads and image dependencies before release](../05-supply-chain/21-scanning.md)** · [Lab](../05-supply-chain/21-lab.md)

**A.** A team adds a blanket ignore after a critical result. Design a better decision.

**B.** How would you stop a pipeline from passing when the scanner cannot fetch its database?

[Check answers](answers.md#unit-21)

## Unit 22

**[Detect unexpected behavior with Falco](../06-runtime/22-behavior.md)** · [Lab](../06-runtime/22-lab.md)

**A.** Why might a shell built-in fail to trigger a process rule?

**B.** A benign scheduled task triggers an alert. How would you tune it?

[Check answers](answers.md#unit-22)

## Unit 23

**[Correlate signs of trouble across infrastructure](../06-runtime/23-signals.md)** · [Lab](../06-runtime/23-lab.md)

**A.** Which evidence would help determine whether someone accessed hardware independently of the Kubernetes API?

**B.** Does a flow drop explain a 403 from the API?

[Check answers](answers.md#unit-23)

## Unit 24

**[Investigate, contain and recover from an incident](../06-runtime/24-incident.md)** · [Lab](../06-runtime/24-lab.md)

**A.** Who created the temporary binding, and what attribution remains uncertain?

**B.** Does the final refusal finish recovery?

[Check answers](answers.md#unit-24)

## Unit 25

**[Keep application files unchanged at runtime](../06-runtime/25-immutable.md)** · [Lab](../06-runtime/25-lab.md)

**A.** The app needs /tmp. How do you preserve immutability?

**B.** Will emptyDir survive a rollout?

[Check answers](answers.md#unit-25)

## Unit 26

**[Record and interpret Kubernetes API activity](../06-runtime/26-audit.md)** · [Lab](../06-runtime/26-lab.md)

**A.** Why is a catch-all None rule first a problem?

**B.** A record reports the administrator as user and another account as impersonatedUser. Which do you keep?

[Check answers](answers.md#unit-26)
