# Lab 12 · Limit listening services and host access

[Theory and field guide](12-host-network.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track U** · Disposable Ubuntu 24.04 VM with sudo and console access

Ubuntu VM with Python, curl, iproute2 and UFW. The first test can run on a normal Linux laptop. The firewall exercise is preview-only and uses a documentation address.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Check the loopback server

```bash
bash 03-system-hardening/local-probe.sh
```

### 2. Inspect current listeners and preview a single-source rule

```bash
sudo ss -lntup
sudo ufw status numbered
sudo ufw --dry-run allow proto tcp from 192.0.2.18 to any port 18991
```

## Verification

```bash
sudo ufw status numbered
ss -lnt 'sport = :18991'
```

**Read the result.** Expect a successful local page and one loopback listener during the script. The script removes it. The preview should not change UFW state. A preview does not prove firewall enforcement.

## Troubleshooting

If curl uses a proxy, check the explicit local bypass. If the script cannot read /proc/net/tcp, repeat inside a regular Ubuntu VM. Inspect IPv6 listeners with `ss -lnt6`.

## Cleanup and rollback

The probe stops its child process and removes its temporary directory. No firewall rollback is needed. In a separate live change restore the recorded rule order from the console before reconnecting.

[Two exercises](../practice/exercises.md#unit-12) · [Solutions](../practice/answers.md#unit-12) · [Sources](12-host-network.md#official-references)
