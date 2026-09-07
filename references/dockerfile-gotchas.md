# Dockerfile gotchas specific to Coolify

- Coolify injects every env var as `ARG` in every stage (the deploy log says "Added N ARG declarations"), and on failure shows only `exit code: 1`. Reproduce locally before guessing: `docker build --platform linux/amd64 --no-cache ./backend`.
- A build that dies in 2 to 6 seconds is not a compile error. Check for gitignored generated code (sqlc, prisma client, codegen output), a stale lockfile, a wrong lockfile name (`bun.lock` vs `bun.lockb`), an unpushed submodule, or a toolchain version in the manifest newer than the base image.
- Go specifically: the `go` directive and the `golang:X-alpine` image must agree. Add `GOTOOLCHAIN=local` and `GOPROXY=off` when vendoring; the build container has restricted egress.
- Multi-stage builds: the runtime stage needs the healthcheck binary (Rule 6) and `ca-certificates` for outbound TLS.
- Coolify only builds the pushed commit. "Same commit sha in the deploy log" means the fix was never pushed.
