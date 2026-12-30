# Lab 11 · Limit Linux identities and privileges

[Theory and field guide](11-linux-identity.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track U** · Disposable Ubuntu 24.04 VM with sudo and console access

Fresh Ubuntu VM with sudo, useradd, runuser and namei. Check that neither account, group nor directory exists before proceeding. Create only locked system accounts.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Create a reader and an unrelated account

```bash
sudo groupadd --system cksreports
sudo useradd --system -M -g cksreports -s /usr/sbin/nologin cksreader
sudo useradd --system -M -g nogroup -s /usr/sbin/nologin cksother
sudo install -d -o root -g cksreports -m 750 /srv/cks-report
```

### 2. Install synthetic data

```bash
sudo install -m 640 -o root -g cksreports /dev/null /srv/cks-report/count
printf "daily count 10\n" | sudo tee /srv/cks-report/count >/dev/null
sudo namei -l /srv/cks-report/count
```

## Verification

```bash
sudo runuser -u cksreader -- id
sudo runuser -u cksreader -- cat /srv/cks-report/count
sudo runuser -u cksreader -- test ! -w /srv/cks-report/count
sudo runuser -u cksreader -- test ! -w /srv/cks-report
sudo runuser -u cksother -- cat /srv/cks-report/count
```

**Read the result.** The reader sees the count and cannot write. The unrelated account gets permission denied. A root shell reading the file would be a poor negative control.

## Troubleshooting

Inspect `id cksreader` and group ownership. Use `getfacl` if installed. A new group membership may require a new login. Undo an unintended group grant instead of adding global read.

## Cleanup and rollback

```bash
sudo rm -- /srv/cks-report/count
sudo rmdir /srv/cks-report
sudo userdel cksreader
sudo userdel cksother
sudo groupdel cksreports
```

[Two exercises](../practice/exercises.md#unit-11) · [Solutions](../practice/answers.md#unit-11) · [Sources](11-linux-identity.md#official-references)
