---
trigger: glob
globs: "*.go, go.mod"
---
# Go Conventions
- Handle every error explicitly; wrap with `fmt.Errorf("context: %w", err)`.
- Pass `context.Context` first on I/O boundaries; avoid package-level mutable state.
- Write table-driven tests and verify with `go vet ./... && go test -race ./...`.
