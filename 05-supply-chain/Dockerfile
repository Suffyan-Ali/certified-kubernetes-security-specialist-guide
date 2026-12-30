FROM docker.io/library/golang:1.26-alpine AS build
WORKDIR /build
COPY main.go .
RUN CGO_ENABLED=0 go build -trimpath -o /out/receipt main.go

FROM scratch
COPY --from=build /out/receipt /receipt
USER 10001:10001
ENTRYPOINT ["/receipt"]
