# Lab 18 · Build a smaller runtime image

[Theory and field guide](18-small-images.md) · [Setup](../setup/README.md) · [Course](../README.md)

**Track D** · Ubuntu build lab · Docker Engine 27+ with BuildKit and Buildx 0.14+ · isolated build context

Build track. Go 1.26 compiler image and optional local Go 1.21+. Reserve about 3 GB for images. The training tags must be unused. No registry push is needed.

## Procedure

Run from the repository root in Bash. Use only the disposable environment described above.

### 1. Check the program and build both stages

```bash
cat 05-supply-chain/main.go
docker build --target build -t cks-builder:lab 05-supply-chain
docker build -t cks-receipt:lab 05-supply-chain
```

### 2. Inspect configuration and size

```bash
docker image inspect cks-builder:lab cks-receipt:lab --format '{{.Id}} {{.Size}} {{.Config.User}}'
docker history cks-receipt:lab
```

## Verification

```bash
docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges cks-receipt:lab
docker image inspect cks-receipt:lab --format '{{.Config.User}} {{json .Config.Entrypoint}}'
```

**Read the result.** Expect receipt ready, UID and GID 10001 and entrypoint /receipt. The final image should be much smaller. A missing shell is expected. For an offline source test run `go run 05-supply-chain/main.go`.

## Troubleshooting

Check the context directory if COPY fails. A missing executable can mean the wrong CPU or dynamic loader. Verify the build platform, CGO setting and destination before adding packages.

## Cleanup and rollback

```bash
docker image rm cks-builder:lab cks-receipt:lab
# Leave the receipt tag until after labs 19 and 21 if continuing.
```

[Two exercises](../practice/exercises.md#unit-18) · [Solutions](../practice/answers.md#unit-18) · [Sources](18-small-images.md#official-references)
