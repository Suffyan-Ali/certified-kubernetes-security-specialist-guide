# 11 · Limit Linux identities and privileges

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/10-host-footprint.md) · [Next](../03-system-hardening/12-host-network.md)

**System Hardening** · [Lab 11](11-lab.md) · [Verification](11-lab.md#verification)

## What you will learn

Set useful file permissions, understand identity inside a container and separate privileged maintenance from daily work.

## Start with a problem

A report is readable by every user because someone made a whole directory world-readable. The application only needs one reader group. Give that group read permission and verify an unrelated account cannot read the file.

## Key terms

- **UID** and **GID** are numeric user and group IDs.
- A **capability** is a specific kernel privilege split from traditional root powers.
- **DAC** means normal file access checks based on owner, groups and permissions. An ACL can add more entries.

## How it works

On a regular file, read permits viewing bytes, write permits changing them and execute permits running a program. On a directory execute means traversal. Directory write and execute can allow replacing entries even when a file itself is read-only. Inspect every directory on the path.

The first matching owner, group or other class matters. Mode 0640 gives the owner read and write, the group read, and everyone else nothing. A parent at 0750 allows the group to traverse. A restrictive umask prevents broad permissions at creation. Check ACLs when the mode alone does not explain a result.

Containers still run as processes with kernel-visible identities. Numeric IDs matter on a shared volume. A nonzero UID and dropping capabilities reduce different risks. For example, CAP_NET_BIND_SERVICE can permit binding certain low ports. Prefer a high port and let the Service expose 80. A privileged container can defeat several runtime boundaries. Treat membership in powerful runtime groups much like host administrator access.

## Read the configuration

- `install -m 640` sets permissions during installation. `-g` chooses the group.
- `runuser` runs a test using another local identity without creating a password.
- `runAsUser` and `runAsGroup` set primary IDs. `fsGroup` can grant group access to supported volumes. Confirm actual ownership because volume drivers differ.

## Practice the control

[Run the lab and inspect the commands](11-lab.md#procedure). Compare two local users. [Check the expected result](11-lab.md#verification) and [resolve common failures](11-lab.md#troubleshooting).

## Production considerations

Use named admin accounts, tightly scoped sudo policy and central revocation. Validate sudoers edits with visudo and maintain a console session. Remove dormant access only after ownership review. Never copy a personal kubeconfig into a Pod.

## CKS practice tip

Look at both the user and all groups with `id`. Check directory traversal before widening file access.

[Two exercises](../practice/exercises.md#unit-11) · [Solutions](../practice/answers.md#unit-11)

## Official references

- [User management - Ubuntu Server documentation](https://documentation.ubuntu.com/server/how-to/security/user-management/)
- [capabilities(7) - Linux manual page](https://man7.org/linux/man-pages/man7/capabilities.7.html)
- [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../03-system-hardening/10-host-footprint.md) · [Next](../03-system-hardening/12-host-network.md)
