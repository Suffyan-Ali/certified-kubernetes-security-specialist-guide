# 19 · Trace components from source to release

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/18-small-images.md) · [Next](../05-supply-chain/20-trust.md)

**Supply Chain Security** · [Lab 19](19-lab.md) · [Verification](19-lab.md#verification)

## What you will learn

Trace a release from source to registry. Generate a software inventory and separate its claims from those of provenance and a vulnerability scan.

## Start with a problem

An advisory names a dependency. Your incident lead needs to know which releases contain it. A list of image tags will rarely answer that. An inventory tied to a specific build can.

## Key terms

- **SBOM** means software bill of materials. It lists discovered software and versions.
- **SPDX** and **CycloneDX** are inventory formats. **Provenance** describes how and where something was built.
- A **registry** stores image manifests and blobs. A **digest** names content. A tag can move.

## How it works

Start with a reviewed source commit. A build worker consumes source, build instructions, base images and dependency repositories. It produces an image and metadata. The registry can hold a multi-platform index. Its digest can differ from the Linux manifest digest and from the local image ID. Record the platform and the exact reference used by the deployment.

An SBOM answers what was discovered. A scanner compares identified versions to advisories. Provenance connects an output to inputs and a build process. A verified attestation ties a statement to a trusted identity and subject. Each has a separate job. A truthful inventory can describe a vulnerable build. A signed inventory tied to a different image cannot answer this incident.

```mermaid
flowchart TD
 A["Reviewed source and inputs"] --> B["Isolated build"]
 B --> C["Image and digest"]
 B --> D["Build provenance"]
 C --> E["Inventory and findings"]
 C --> F["Release decision"]
 D --> F
 E --> F
 F -->|Approved digest| G["Deployment and runtime evidence"]
```

The release decision should link all the records to the same content. Keep original inventories so you can reassess past releases when new advisories appear.

## Read the configuration

- [inventory.py](inventory.py) reads SPDX 2 JSON or top-level CycloneDX components. A missing match has limited meaning.
- `syft docker:...` makes the local image source explicit. `bom generate -i` can produce an SPDX inventory for a public example.
- Buildx `--provenance=mode=min` requests basic build metadata. Check exporter support before relying on retained attestations.

## Practice the control

[Run the lab and inspect the commands](19-lab.md#procedure). Generate and query a bill of materials. [Check the expected result](19-lab.md#verification) and [resolve common failures](19-lab.md#troubleshooting).

## Production considerations

Restrict who can promote, delete or retag releases. Separate untrusted pull requests from publication credentials. Keep short-lived identity, reviewed dependencies, protected logs and a retention policy for SBOMs, provenance and signatures.

## CKS practice tip

Inspect the actual SBOM format and version first. Keep the requested output path exact.

[Two exercises](../practice/exercises.md#unit-19) · [Solutions](../practice/answers.md#unit-19)

## Official references

- [anchore/syft](https://github.com/anchore/syft)
- [bom generate](https://kubernetes-sigs.github.io/bom/cli-reference/bom_generate/)
- [Provenance attestations | Docker Docs](https://docs.docker.com/build/metadata/attestations/slsa-provenance/)
- [Secure use reference - GitHub Docs](https://docs.github.com/en/actions/security-for-github-actions/security-guides/security-hardening-for-github-actions)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../05-supply-chain/18-small-images.md) · [Next](../05-supply-chain/20-trust.md)
