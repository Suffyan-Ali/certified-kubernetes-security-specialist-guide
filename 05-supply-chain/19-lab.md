# Lab 19 · Trace components from source to release

[Theory and field guide](19-inventory.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track D** · Ubuntu build lab · Docker Engine 27+ with BuildKit and Buildx 0.14+ · isolated build context

Local part requires Python and jq. Image part uses Syft 1.x and the preceding lab image. Optional bom CLI with generate and -i support. Use synthetic inventory only for the first test.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Query the sample, then request an absent package

```bash
python3 05-supply-chain/inventory.py 05-supply-chain/sample.json example-format
python3 05-supply-chain/inventory.py 05-supply-chain/sample.json absent
```

### 2. Rebuild if needed and generate two inventories

```bash
out=$(mktemp -d)
docker build -t cks-receipt:lab 05-supply-chain
syft docker:cks-receipt:lab -o "spdx-json=$out/receipt.spdx.json" -o "cyclonedx-json=$out/receipt.cdx.json"
docker image inspect cks-receipt:lab --format '{{.Id}}' > "$out/local-id"
```

### 3. Optional Kubernetes bom exercise using a public example

```bash
bom generate -i registry.k8s.io/pause:3.10 -o "$out/pause.spdx"
```

## Verification

```bash
jq -e '.spdxVersion and (.packages|type=="array")' "$out/receipt.spdx.json"
jq -r '.bomFormat, (.components // [] | length)' "$out/receipt.cdx.json"
sha256sum "$out/receipt.spdx.json" "$out/receipt.cdx.json"
```

**Read the result.** The sample match returns version 2.4. The absent package test exits nonzero. The generated reports should parse. A small static program may have few entries. These file checksums identify reports, not the image manifest.

## Troubleshooting

If an inventory is empty, confirm the input, supported formats and compiled dependency metadata. A local image ID is not a registry signature subject. If bom is unavailable, keep the Syft results and record that limitation.

## Cleanup and rollback

```bash
rm -f -- "$out/receipt.spdx.json" "$out/receipt.cdx.json" "$out/local-id" "$out/pause.spdx"
rmdir "$out"
docker image rm cks-receipt:lab
```

[Two exercises](../practice/exercises.md#unit-19) · [Solutions](../practice/answers.md#unit-19) · [Sources](19-inventory.md#official-references)
