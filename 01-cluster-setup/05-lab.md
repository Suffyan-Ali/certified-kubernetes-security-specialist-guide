# Lab 05 · Verify platform downloads before use

[Theory and field guide](05-binaries.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track L** · Local Ubuntu shell · Bash 5 · Python 3.10+ · no cluster required for the main exercise

Ubuntu with coreutils, curl 8 and Bash. The optional real release check needs a trusted Cosign 2.x CLI with legacy certificate support, Linux amd64 or arm64 and internet access. No installation occurs.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Make a harmless local release and a trusted checksum

```bash
tmp=$(mktemp -d)
printf 'training build 1\n' > "$tmp/tool"
(cd "$tmp" && sha256sum tool > expected && sha256sum -c expected)
```

### 2. Change the copy and observe an expected failure

```bash
printf 'changed\n' >> "$tmp/tool"
(cd "$tmp" && sha256sum -c expected)
```

### 3. Optional real release verification. Stop if any check fails

```bash
cosign version
bash 01-cluster-setup/verify-release.sh
```

## Verification

```bash
printf 'training build 1\n' > "$tmp/tool"
(cd "$tmp" && sha256sum -c expected)
```

**Read the result.** The original and restored files say OK. The changed file fails and returns a nonzero status. The optional check should report both checks passed. The local exercise alone tests only integrity.

## Troubleshooting

An incorrect working directory produces a missing file. A wrong architecture can produce a valid checksum for the wrong release. Verify the URL and `uname -m`. If verification services are unavailable, leave the download unapproved.

## Cleanup and rollback

```bash
rm -- "$tmp/tool" "$tmp/expected"
rmdir "$tmp"
```

[Two exercises](../practice/exercises.md#unit-05) · [Solutions](../practice/answers.md#unit-05) · [Sources](05-binaries.md#official-references)
