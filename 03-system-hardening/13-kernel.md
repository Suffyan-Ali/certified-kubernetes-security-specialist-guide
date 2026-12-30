# 13 · Use seccomp and AppArmor to limit a process

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/12-host-network.md) · [Next](../04-microservices/14-pod-standards.md)

**System Hardening** · [Lab 13](13-lab.md) · [Verification](13-lab.md#verification)

## What you will learn

Compare a system call filter with a file access policy. Show that the same Linux identity can read a file normally but be refused under a profile.

## Start with a problem

An application only needs a few files. Running it as a normal user removes many privileges but it can still read any world-readable data visible to it. A confined process can have a smaller view of permitted operations.

## Key terms

- A **system call** requests a kernel operation. **Seccomp** filters these calls.
- **AppArmor** applies a named policy to a process. It can restrict paths and other operations.
- **SELinux** is another mandatory access control system. It uses security labels and policy.

## How it works

RuntimeDefault asks the runtime to supply a profile. The exact syscall list can vary by runtime and release. A custom Localhost profile must be distributed to appropriate nodes before use. Seccomp can filter syscall numbers and certain arguments. It is unsuitable for deciding which filename a program may open. That is where a file-oriented control helps.

AppArmor supports learning through complain mode and blocking through enforce mode. An explicit deny can still apply in complain mode. Look at kernel audit messages and test the actual process. A profile file on disk is not proof it is loaded. A Pod specifying AppArmor RuntimeDefault explicitly requires a supporting node. A missing local profile can prevent startup.

The [sample Pod](profiles.yaml) combines a non-root identity, no added capabilities, no privilege escalation and both runtime profiles. A privileged container can bypass these protections. A Pod shares its node's kernel in the usual runtime. The container runtime daemon and its socket must remain trusted.

## Read the configuration

- `Seccomp: 2` in /proc means filter mode. It does not identify the exact rules.
- [cks-read](cks-read) grants the cat program access to one synthetic path and records an explicit denial for another.
- `allowPrivilegeEscalation: false` requests no new privileges through executable transitions. It does not remove existing capabilities.

## Practice the control

[Run the lab and inspect the commands](13-lab.md#procedure). Check enforcement and a denied file read. [Check the expected result](13-lab.md#verification) and [resolve common failures](13-lab.md#troubleshooting).

## Production considerations

Test real application startup, errors, shutdown and upgrades. Keep profiles versioned. Roll back a newly broken profile to the last tested one. Avoid disabling confinement across a node to cure one application failure.

## CKS practice tip

Use the structured securityContext fields. Check the actual node and the live process's status as well as the YAML.

[Two exercises](../practice/exercises.md#unit-13) · [Solutions](../practice/answers.md#unit-13)

## Official references

- [Restrict a Container's Syscalls with seccomp](https://kubernetes.io/docs/tutorials/security/seccomp/)
- [Restrict a Container's Access to Resources with AppArmor](https://kubernetes.io/docs/tutorials/security/apparmor/)
- [Linux kernel security constraints for Pods and containers](https://kubernetes.io/docs/concepts/security/linux-kernel-security-constraints/)
- [AppArmor - Ubuntu Server documentation](https://documentation.ubuntu.com/server/how-to/security/apparmor/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/12-host-network.md) · [Next](../04-microservices/14-pod-standards.md)
