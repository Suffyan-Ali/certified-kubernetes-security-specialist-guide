# Lab 21 · Check workloads and image dependencies before release

[Theory and field guide](21-scanning.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track D** · Ubuntu build lab · Docker Engine 27+ with BuildKit and Buildx 0.14+ · isolated build context

Docker build track. Use KubeLinter 0.7+ with the lint command, Syft 1.x, Trivy 0.60+ and database access. Confirm flags against your installed release. The negative fixture is input data only.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Compare manifests without deploying either file

```bash
kube-linter version
trivy --version
syft version
kube-linter lint 04-microservices/negative.yaml
kube-linter lint 04-microservices/safe.yaml
```

### 2. Build and scan the sample

```bash
docker build -t cks-receipt:lab 05-supply-chain
trivy image --image-src docker --scanners vuln --severity HIGH,CRITICAL --exit-code 1 cks-receipt:lab
```

### 3. Run the integrated local pipeline

```bash
bash 05-supply-chain/gate.sh
printf 'Pipeline exit code %s\n' "$?"
```

## Verification

```bash
docker image inspect cks-receipt:lab --format '{{.Id}}'
trivy image --image-src docker --scanners vuln --format table cks-receipt:lab
```

**Read the result.** The negative fixture should trigger findings with common defaults. Compare which fields changed. The pipeline must stop on any nonzero required check. No fixed CVE count or scan pass is promised. Inspect scanner coverage and database freshness.

## Troubleshooting

If Trivy tries a remote registry, confirm Docker context and local tag. Identify unsupported databases or flags separately. If the linter stops the pipeline, read lint.txt and resolve the finding before rerunning.

## Cleanup and rollback

```bash
docker image rm cks-receipt:lab
# Inspect the specific private report directory printed by gate.sh.
# Remove just those generated reports after review or retain them under your evidence policy.
```

[Two exercises](../practice/exercises.md#unit-21) · [Solutions](../practice/answers.md#unit-21) · [Sources](21-scanning.md#official-references)
