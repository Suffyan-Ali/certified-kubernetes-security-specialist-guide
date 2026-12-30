# Research, versions and exam rules

[Home](README.md) · [Objective map](COVERAGE.md) · [Workshop](setup/README.md)

**Research date · 30 December 2026**. This is a dated study plan. Check the links again before booking or upgrading. A moving documentation page can show a different release.

## What defines the exam

| Official source | What it establishes |
|---|---|
| [CNCF curriculum index](https://github.com/cncf/curriculum) | The CKS curriculum is listed as **v1.37**. A separate publication date was not verified. |
| [CNCF CKS competencies](https://github.com/cncf/curriculum/blob/main/cks/README.md) · [Curriculum PDF](https://github.com/cncf/curriculum/blob/main/CKS_Curriculum.pdf) | The public HTML page states it reproduces the current PDF competencies. The mapping uses that page and the Linux Foundation list. The PDF itself could not be independently read in this review. |
| [Linux Foundation certification](https://training.linuxfoundation.org/certification/certified-kubernetes-security-specialist/) | Objectives, domain weights, prerequisite and performance-based format |
| [CNCF certification overview](https://www.cncf.io/training/certification/cks/) | A summary with a weight discrepancy explained below |
| [CKS candidate instructions](https://docs.linuxfoundation.org/tc-docs/certification/important-instructions-cks) · [Candidate FAQ](https://docs.linuxfoundation.org/tc-docs/certification/faq-cka-ckad-cks) | Kubernetes **v1.37**, time, task format and current passing score. The exact exam patch and tool builds were not verified. |

At review time the CNCF marketing overview showed 10% for Cluster Setup and 15% for System Hardening. Both the curriculum competency page and the Linux Foundation exam listing showed **15% for Cluster Setup and 10% for System Hardening**. This guide follows those two agreeing sources. Cluster Hardening is 15%. Each of the remaining three domains is 20%. In order, the six domains have 5, 4, 4, 4, 4 and 5 competency bullets. Numbers 01–26 are study identifiers assigned here.

Curriculum structure and competency ideas are attributed to the Cloud Native Computing Foundation and The Linux Foundation. See the [curriculum repository and its license](https://github.com/cncf/curriculum) for [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) attribution terms. The objective titles here are paraphrased. Explanations, lab scenarios and review questions were developed for this project.

## Before exam day

- You must have taken and passed CKA before attempting CKS. Check the current eligibility text on the certification page. This guide makes no additional active-status assumption.
- The reviewed instructions describe a remotely proctored Linux command-line session with 15–20 tasks in two hours. The FAQ lists **67%** as the CKS pass mark. Practice scores here have no official standing.
- Read the [candidate handbook](https://docs.linuxfoundation.org/tc-docs/certification/lf-handbook2) and [exam-day steps](https://docs.linuxfoundation.org/tc-docs/certification/lf-handbook2/taking-the-exam). Verify your name against the accepted physical ID. Check the supported OS, webcam, microphone, one active monitor, internet and private workspace. Run the provider's compatibility check on the actual machine and network. Your study VMs are for practice only. Do not take the exam from a personal VM.
- Read the [permitted resources](https://docs.linuxfoundation.org/tc-docs/certification/certification-resources-allowed#certified-kubernetes-security-specialist-cks) on exam day. Use the supplied environment and work independently. The reviewed list includes Kubernetes docs and blog, Falco, bom CLI, etcd, the specified NGINX Ingress configuration documentation, Cilium, Istio and task-specific Quick Reference links. Follow the policy for built-in local tools. Do not follow external search results or use this repository, personal notes, chat or outside assistance during the exam.
- Read the target host in each task. From the base terminal use the specified SSH command, check hostname and context and return with `exit`. Nested SSH is unsupported. Do not reboot the base. Use elevated access only where the task requires it. The study helper `k` pins a lab namespace. The exam alias need not do that.
- Treat exam material as confidential. Practice with original scenarios. Recheck version and tool help instead of memorizing output from one workstation.

## Training syllabus and production extensions

The [public LFS260 course outline](https://training.linuxfoundation.org/training/kubernetes-security-essentials-lfs260/) describes nine chapters. It helps sequence learning. No paid lessons or private course labs were used.

| Public syllabus theme | Independent path here |
|---|---|
| Chapters 1–2 introduce the course and cloud security | Foundations, shared responsibility and trust boundaries |
| Chapters 3–4 cover preparation and cluster installation | Ubuntu workshop, installation prerequisites and upgrade VM pair |
| Chapter 5 secures the API server | 02 and 06–09, plus 26 |
| Chapter 6 covers networking | 01, 03, 04 and 17 |
| Chapter 7 covers workloads | 13–21 and 25 |
| Chapter 8 covers issue detection | 22–24 and 26 |
| Chapter 9 revisits domains | Revision lists and two original mocks |

**Extra production learning** includes provider-specific metadata controls, key management and rotation procedures, release promotion records, incident custody, recovery drills and change approvals. Sections headed “Production considerations” discuss operating choices. Treat these as deeper applications. A tool mentioned in this guide is not a promise that it is installed or allowed on the exam.

## Lab versions and sources

- The [kind 0.33.0 release](https://github.com/kubernetes-sigs/kind/releases/tag/v0.33.0) publishes the image digests used in [create.sh](setup/create.sh). Core and the separate storage exercise target 1.37.0. Tests use the matching restricted policy revision where specified.
- Networking uses Kubernetes 1.36.4, Helm and Cilium 1.20.6. The reviewed [compatibility list](https://docs.cilium.io/en/stable/network/kubernetes/compatibility/) went through 1.36. This conservative choice does not establish that 1.37 is incompatible. See [kind installation](https://docs.cilium.io/en/stable/installation/kind/) and [WireGuard](https://docs.cilium.io/en/stable/security/network/encryption-wireguard/).
- The kubeadm exercise moves from 1.36.x to 1.37.x after compatibility checks. The live [upgrade page](https://kubernetes.io/docs/tasks/administer-cluster/kubeadm/kubeadm-upgrade/) may illustrate a later minor. Use the release selector for the target and follow [version skew rules](https://kubernetes.io/releases/version-skew-policy/).
- Ubuntu 24.04 is the intended workstation. [Setup](setup/README.md) lists tool versions and official installation paths. Optional chart and CLI patches are resolved at practice time. Record them. This is a training baseline, not a production recommendation to deploy an older patch.
- Start technical reading with [Kubernetes security](https://kubernetes.io/docs/concepts/security/), the [security checklist](https://kubernetes.io/docs/concepts/security/security-checklist/) and [kernel controls](https://kubernetes.io/docs/concepts/security/linux-kernel-security-constraints/). Every row in the [matrix](COVERAGE.md) links to the lesson's official references. Check [validation](VALIDATION.md) for what was actually run.
