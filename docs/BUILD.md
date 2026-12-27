# Building from source

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/prometheus-docker#readme).

```bash
git clone https://github.com/dgcosenza/prometheus-docker.git
cd prometheus-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/prometheus:local \
  .

./tests/smoke.sh dgcosenza/prometheus:local
```

| Build Arg | Default | Purpose |
| --- | --- | --- |
| `GO_BASE` | `golang:1.27.5-trixie@sha256:<digest>` (pinned in `Dockerfile`) | Official Go builder base on Debian 13. |
| `DEBIAN_BASE` | `debian:trixie-slim@sha256:<digest>` (pinned in `Dockerfile`) | Official Debian 13 slim runtime base. |
| `PROMETHEUS_VERSION` | `3.17.0` | Upstream `prometheus/prometheus` release version (tag `v${PROMETHEUS_VERSION}`). |
| `PROMETHEUS_COMMIT` | `09044a3c117f4690a75518ae0ef591a9c7181939` | Pinned upstream commit SHA verified after shallow tag clone. |
| `PROMETHEUS_WEB_UI_SHA256` | `7ccce00ce1179e1b9efb28c82b63b6bed11b6503be9a371cb364f6be9cb84d01` | SHA-256 checksum of official `prometheus-web-ui-${PROMETHEUS_VERSION}.tar.gz` release archive. |
| `IMAGE_CREATED` | `""` | RFC 3339 UTC build timestamp. |
| `IMAGE_REVISION` | `""` | Packaging repository Git SHA. |
| `IMAGE_SOURCE` | `https://github.com/dgcosenza/prometheus-docker` | Source URL for OCI labels. |

**Multi-stage build:** (1) `builder` clones `https://github.com/prometheus/prometheus.git` at `v${PROMETHEUS_VERSION}`, verifies `PROMETHEUS_COMMIT`, downloads and SHA-256 verifies `prometheus-web-ui-${PROMETHEUS_VERSION}.tar.gz`, generates gzipped embedded UI assets (`scripts/compress_assets.sh`), patches vulnerable Go modules as required to preserve 0 fixable CVEs, compiles static `prometheus` (`-tags "netgo,builtinassets"`) and `promtool` (`-tags "netgo"`) binaries (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`), and stages default `/etc/prometheus/prometheus.yml`, `consoles`, `console_libraries`, `LICENSE`, and `NOTICE`; (2) `os-base` upgrades Debian 13 (`apt-get upgrade`), installs `ca-certificates` and `tzdata`, strips apt lists and man/info pages (preserving Debian copyright notices), creates rootless user `prometheus` (`10001:10001`), copies binaries, config, and notices, and verifies `prometheus --version`, `promtool --version`, and `promtool check config /etc/prometheus/prometheus.yml`; (3) final `FROM scratch` stage flattens the rootfs for 100% Dive efficiency (`0 B` waste) and runs as `USER 10001:10001`.
