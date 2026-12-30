# 25 · Keep application files unchanged at runtime

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/24-incident.md) · [Next](../06-runtime/26-audit.md)

**Monitoring, Logging and Runtime Security** · [Lab 25](25-lab.md) · [Verification](25-lab.md#verification)

## What you will learn

Make application files read-only while preserving one necessary work path. Verify process privileges and file behavior independently.

## Start with a problem

A receipt processor needs a tiny temporary file. A fully writable image layer allows unintended changes to many other paths. Making everything read-only immediately can break temp files, caches or a PID file.

## Key terms

- An **image layer** provides packaged files. The **writable layer** normally receives changes in one container.
- A **mount** supplies a separate filesystem at a path.
- **Immutability** here means the application cannot change its packaged filesystem at runtime.

## How it works

Start with the application's complete write list. Send logs to stdout or stderr. Move scratch files into an emptyDir with a size limit. Give persistent data an explicitly managed volume. Remove unneeded host mounts. Use a non-root UID, no unnecessary capabilities and a read-only root.

The [ledger Pod](../04-microservices/safe.yaml) writes to /scratch. This mount is separate from its root. The file can survive a container restart inside the same Pod. Deleting the Pod removes the emptyDir. Replacing the Pod from reviewed configuration helps recover a trusted runtime. It does not repair affected persistent data automatically.

A failed write alone is ambiguous. A normal non-root user cannot write many directories even with a writable root. Check the root mount flags and use a normally writable directory such as /tmp. Then demonstrate a permitted write. A read-only root does not prevent executing installed programs, reading authorized Secrets, sending traffic or modifying writable mounts. Monitor these separately.

## Read the configuration

- `readOnlyRootFilesystem` is a container-level choice. Check every application, sidecar and init container.
- `emptyDir.sizeLimit` sets an intended scratch ceiling. Node accounting and eviction are still relevant.
- `allowPrivilegeEscalation: false` and dropped capabilities limit other ways a process could gain rights. A fixed digest protects the image selection at deployment.

## Practice the control

[Run the lab and inspect the commands](25-lab.md#procedure). Prove which paths are writable. [Check the expected result](25-lab.md#verification) and [resolve common failures](25-lab.md#troubleshooting).

## Production considerations

Test startup, rotation, recovery and shutdown. Keep the writable surface small and make it non-persistent when possible. Replace changed containers through their controller. Preserve evidence first in an incident.

## CKS practice tip

Verify functionality as well as restriction. A read-only application that cannot start is not a successful fix.

[Two exercises](../practice/exercises.md#unit-25) · [Solutions](../practice/answers.md#unit-25)

## Official references

- [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/)
- [Images](https://kubernetes.io/docs/concepts/containers/images/)
- [Linux kernel security constraints for Pods and containers](https://kubernetes.io/docs/concepts/security/linux-kernel-security-constraints/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../06-runtime/24-incident.md) · [Next](../06-runtime/26-audit.md)
