# Lab 13 · Use seccomp and AppArmor to limit a process

[Theory and field guide](13-kernel.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track U** · Disposable Ubuntu 24.04 VM with sudo and console access

Ubuntu VM with AppArmor enabled, apparmor-utils, Docker and a Linux kernel. Use a dedicated VM with /tmp/cks-aa unused. For the Kubernetes extension use a separate AppArmor-capable cluster with namespace workshop.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Confirm support and create readable dummy files

```bash
sudo aa-status
mkdir /tmp/cks-aa
echo visible >/tmp/cks-aa/visible
echo training >/tmp/cks-aa/private
cat /tmp/cks-aa/private
```

### 2. Load only the training profile and compare

```bash
sudo apparmor_parser -a 03-system-hardening/cks-read
sudo aa-exec -p cks-read -- /usr/bin/cat /tmp/cks-aa/visible
sudo aa-exec -p cks-read -- /usr/bin/cat /tmp/cks-aa/private
```

### 3. Observe the runtime's normal syscall filter

```bash
docker run --rm --cap-drop=ALL --security-opt no-new-privileges busybox:1.37.0 grep -E 'Seccomp:|NoNewPrivs:' /proc/self/status
```

## Verification

```bash
sudo aa-status | grep cks-read
sudo journalctl -k --since '10 minutes ago' | grep cks-read | tail
```

**Read the result.** Expect visible to work, private to be denied and the Docker process normally to show Seccomp 2 and NoNewPrivs 1. On the prepared Kubernetes lab apply `kubectl -n workshop apply -f 03-system-hardening/profiles.yaml`. Inspect `kubectl -n workshop exec profile-check -- cat /proc/1/status` and /proc/1/attr/current. Look for the same restrictions.

## Troubleshooting

If both files fail, inspect the cat path, loaded name and kernel log. If the VM has no AppArmor use an enabled Ubuntu VM. For Kubernetes inspect Pod events and node support before changing security fields.

## Cleanup and rollback

```bash
sudo apparmor_parser -R 03-system-hardening/cks-read
rm -- /tmp/cks-aa/visible /tmp/cks-aa/private
rmdir /tmp/cks-aa
# Only in the optional cluster used above:
# kubectl -n workshop delete -f 03-system-hardening/profiles.yaml
```

[Two exercises](../practice/exercises.md#unit-13) · [Solutions](../practice/answers.md#unit-13) · [Sources](13-kernel.md#official-references)
