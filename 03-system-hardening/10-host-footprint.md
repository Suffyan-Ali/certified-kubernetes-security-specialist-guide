# 10 · Reduce unnecessary software and services

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/09-upgrades.md) · [Next](../03-system-hardening/11-linux-identity.md)

**System Hardening** · [Lab 10](10-lab.md) · [Verification](10-lab.md#verification)

## What you will learn

Inventory installed software, enabled services and running processes. Remove an unnecessary service without touching the machine's real dependencies.

## Start with a problem

A temporary troubleshooting service survives a reboot. Nobody owns it. Even harmless software can become a maintenance problem when it listens for requests, reads host data or runs with broad rights.

## Key terms

- A **package** is installed software. A **unit** is a job that systemd manages.
- **Active** describes current state. **Enabled** describes startup links.
- **Attack surface** means the functions and interfaces exposed to possible misuse.

## How it works

List packages to see what needs patching. List active services to see what runs. List sockets to see what accepts connections. These lists answer different questions. A stopped service can start through a socket, timer, dependency or manual command. An enabled service can be stopped now yet return at boot.

Before removing anything identify the owner, package, configuration, exposed port, data and dependencies. Inspect reverse dependencies and simulate package removal. If a proposed removal takes the runtime, SSH or a network component with it, stop. A minimal image still needs patching, time synchronization, logging, a working runtime and a way to recover.

The [demo unit](cks-demo.service) uses a disposable identity, a closed capability set and a read-only system view. It serves only a test directory. First observe its active and enabled states. Then remove the startup link and stop it. Finally verify both states. This separates reducing a process's privileges from removing an unneeded function.

## Read the configuration

- `DynamicUser=yes` creates a transient service identity. `NoNewPrivileges=yes` limits gaining rights through executing another program.
- `ProtectSystem=strict` makes most of the filesystem read-only to the service. `PrivateTmp` gives it a private temporary view.
- Disabling removes startup links. A stop changes runtime state. Masking goes further and can break dependencies.

## Practice the control

[Run the lab and inspect the commands](10-lab.md#procedure). Remove and restore a disposable service. [Check the expected result](10-lab.md#verification) and [resolve common failures](10-lab.md#troubleshooting).

## Production considerations

Keep a tested base image and rebuild it with fewer packages. Review changes against monitoring and recovery needs. Never automatically remove packages based only on a scanner suggestion.

## CKS practice tip

Compare enabled and active states separately. Check for socket activation if a service comes back.

[Two exercises](../practice/exercises.md#unit-10) · [Solutions](../practice/answers.md#unit-10)

## Official references

- [Install and manage packages - Ubuntu Server documentation](https://documentation.ubuntu.com/server/how-to/software/package-management/)
- [AppArmor - Ubuntu Server documentation](https://documentation.ubuntu.com/server/how-to/security/apparmor/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../02-cluster-hardening/09-upgrades.md) · [Next](../03-system-hardening/11-linux-identity.md)
