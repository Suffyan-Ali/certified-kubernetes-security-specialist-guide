# 18 · Build a smaller runtime image

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/17-encryption.md) · [Next](../05-supply-chain/19-inventory.md)

**Supply Chain Security** · [Lab 18](18-lab.md) · [Verification](18-lab.md#verification)

## What you will learn

Build a small container with a separate build stage. Check the final user, included files and behavior without relying on a shell inside the image.

## Start with a problem

A tiny program prints a receipt. The build needs a compiler and source files. The deployed process needs only the executable. Shipping the compiler with the program adds maintenance and unnecessary tools.

## Key terms

- A **build context** is the set of files sent to the builder.
- A **stage** begins with a FROM instruction. A **layer** records filesystem changes.
- A **static executable** can run without a separate set of shared libraries.

## How it works

The [Dockerfile](Dockerfile) copies only main.go into a compiler image. It builds one Linux executable with C dependencies disabled. The next stage starts from scratch. COPY transfers only the result. This prevents the compiler and source tree from entering the runtime image.

Deleting a credential in a later layer cannot reliably remove earlier copies. Exclude sensitive files from the build context in the first place. Use short-lived build secrets with supported secret mounts for private dependencies. Do not place them in ARG, ENV, caches or logs.

A minimal runtime reduces software requiring updates. It still contains the compiled Go library and may have vulnerable embedded code. Scratch images lack a shell, package manager, CA trust bundle and many convenience files. A real HTTPS client may need a CA bundle. A numeric UID works without account files for this program. More complex applications may need a carefully chosen minimal base.

## Read the configuration

- `.dockerignore` keeps the context small. `COPY --from=build` selects the compiled file only.
- `USER 10001:10001` gives the process a numeric identity. The JSON ENTRYPOINT invokes it directly.
- The compiler tag is a readable lab choice. Lock the reviewed build image to a verified digest for repeatable releases.

## Practice the control

[Run the lab and inspect the commands](18-lab.md#procedure). Check contents, identity and working output. [Check the expected result](18-lab.md#verification) and [resolve common failures](18-lab.md#troubleshooting).

## Production considerations

Rebuild from patched dependencies, including the builder. Do not add permanent debugging tools just to inspect production containers. Compare the final result with a known behavior test and record the artifact digest.

## CKS practice tip

Check the last stage. A non-root USER in an earlier stage does not automatically apply after a new FROM.

[Two exercises](../practice/exercises.md#unit-18) · [Solutions](../practice/answers.md#unit-18)

## Official references

- [Building best practices | Docker Docs](https://docs.docker.com/build/building/best-practices/)
- [Images](https://kubernetes.io/docs/concepts/containers/images/)

[Course](../README.md) · [Coverage](../COVERAGE.md) · [Previous](../04-microservices/17-encryption.md) · [Next](../05-supply-chain/19-inventory.md)
