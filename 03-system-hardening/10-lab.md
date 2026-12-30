# Lab 10 · Reduce unnecessary software and services

[Theory and field guide](10-host-footprint.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track U** · Disposable Ubuntu 24.04 VM with sudo and console access

Ubuntu VM with systemd, Python 3 and curl. Use the console. Confirm /srv/cks-demo and the demo unit do not already exist. All changes below belong to the exercise.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Inspect existing services and simulate a package change

```bash
systemctl list-unit-files --type=service --state=enabled | head
systemctl list-sockets --all | head
apt-cache rdepends --installed telnet
apt-get -s remove telnet
```

### 2. Install a harmless local service on this fresh VM

```bash
sudo mkdir -m 755 /srv/cks-demo
echo lab-only | sudo tee /srv/cks-demo/index.html
sudo chmod 644 /srv/cks-demo/index.html
sudo install -m 644 03-system-hardening/cks-demo.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now cks-demo
systemctl is-active cks-demo
curl --retry 4 --retry-connrefused --noproxy '*' -fsS http://127.0.0.1:18991/
```

### 3. Retire the service

```bash
sudo systemctl disable --now cks-demo
```

## Verification

```bash
systemctl is-active cks-demo
systemctl is-enabled cks-demo
ss -lnt 'sport = :18991'
```

**Read the result.** Before retirement expect active and lab-only. Afterwards expect inactive, disabled and no listening row. The state checks intentionally exit nonzero. The apt simulation can report that telnet is absent.

## Troubleshooting

A failed start can mean a port conflict or unreadable demo data. Inspect `journalctl -u cks-demo -n 20`. A socket owned by another service requires its own investigation.

## Cleanup and rollback

```bash
# Before removal you can restore service with sudo systemctl enable --now cks-demo
sudo systemctl disable --now cks-demo
sudo rm -- /etc/systemd/system/cks-demo.service /srv/cks-demo/index.html
sudo rmdir /srv/cks-demo
sudo systemctl daemon-reload
```

[Two exercises](../practice/exercises.md#unit-10) · [Solutions](../practice/answers.md#unit-10) · [Sources](10-host-footprint.md#official-references)
