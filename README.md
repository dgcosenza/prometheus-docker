# Prometheus for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/prometheus-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/prometheus-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/prometheus-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/prometheus-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/prometheus-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/prometheus-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/prometheus-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/prometheus-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/prometheus-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/prometheus-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/prometheus-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/prometheus-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18827/badge)](https://www.bestpractices.dev/projects/18827)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fprometheus%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fprometheus%2Fsupply-chain.json)](https://github.com/dgcosenza/prometheus-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fprometheus%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/prometheus-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/prometheus-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/prometheus-docker?label=version&logo=github)](https://github.com/dgcosenza/prometheus-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/prometheus-docker?label=released&logo=github)](https://github.com/dgcosenza/prometheus-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/prometheus-docker?logo=github)](https://github.com/dgcosenza/prometheus-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/prometheus?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/prometheus)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/prometheus/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/prometheus)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/pkgs/container/prometheus)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/prometheus-docker/blob/main/LICENSE)
[![Upstream License: Apache-2.0](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/prometheus/prometheus/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/prometheus-docker?logo=github)](https://github.com/dgcosenza/prometheus-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Observability & Alerts):** Cloud-native metrics collection server and time-series database (TSDB) that scrapes exporters, evaluates PromQL queries, and fires alerting rules.

A hardened, source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Prometheus](https://prometheus.io/), the open-source systems monitoring and time-series database (TSDB) with embedded Web UI and `promtool` CLI. Compiled natively as static Go binaries (`CGO_ENABLED=0`) from official `prometheus/prometheus` source with verified Web UI assets embedded and copied into a minimal flattened runtime stage. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/prometheus`](https://hub.docker.com/r/dgcosenza/prometheus)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/prometheus`](https://github.com/dgcosenza/prometheus-docker/pkgs/container/prometheus) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/prometheus`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Packaging Repository:** [`dgcosenza/prometheus-docker`](https://github.com/dgcosenza/prometheus-docker)
- **Upstream Application:** [`prometheus/prometheus`](https://github.com/prometheus/prometheus) (`Apache-2.0`)

---

## Overview

`dgcosenza/prometheus` compiles official releases of `prometheus/prometheus` from verified Go source commits on `linux/amd64` and `linux/arm64`:

- **Full Prometheus server + `promtool` + embedded Web UI:** Ships `/usr/local/bin/prometheus` (built with `builtinassets` using the SHA-256 verified official `prometheus-web-ui` bundle) and `/usr/local/bin/promtool` for configuration, rule, alert, TSDB, and live health validation.
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`prometheus`) with `WORKDIR /prometheus` and `VOLUME ["/prometheus"]`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true` and a writable `/prometheus` mount.
- **Lean flattened runtime:** The Go toolchain and build cache are excluded from the final image; the runtime keeps only updated Debian 13 `ca-certificates`, `tzdata`, default `/etc/prometheus/prometheus.yml`, `/etc/prometheus/consoles`, `/etc/prometheus/console_libraries`, Apache-2.0 `LICENSE` + `NOTICE`, and static `prometheus` + `promtool` binaries (`100%` Dive efficiency).
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Prometheus | `3.17.0` |
| Prometheus Commit | `09044a3c117f` |
| Go | `1.27.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 93.8 MB, arm64: 88.0 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/prometheus@sha256:8b5010324246aae880a1d60f88f92573dbadaee598ae46714ee323164a881108` |
| GHCR mirror | `ghcr.io/dgcosenza/prometheus@sha256:8b5010324246aae880a1d60f88f92573dbadaee598ae46714ee323164a881108` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/prometheus@sha256:8b5010324246aae880a1d60f88f92573dbadaee598ae46714ee323164a881108` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/prometheus`), **GHCR** (`ghcr.io/dgcosenza/prometheus`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/prometheus`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/prometheus-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `3.17.0-20261227`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `3.17.0`) | Moving | Latest Debian 13 rebuild of that Prometheus release. |
| `<major>` (e.g. `3`) | Moving | Latest verified release in the major track. |
| `latest` | Moving | Latest verified Prometheus build. |

**Retention policy:** Floating tags (`latest`, `<major>`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays. See [`RETENTION.md`](https://github.com/dgcosenza/prometheus-docker/blob/main/RETENTION.md) and the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/prometheus:3.17.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/prometheus:3.17.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/prometheus:3.17.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `prometheus --version`, `promtool --version`, `promtool check config`, live `/-/ready`, `/-/healthy`, `/graph` Web UI, and `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `prometheus --version`, `promtool --version`, `promtool check config`, live `/-/ready`, `/-/healthy`, `/graph` Web UI, and `HEALTHCHECK` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Run with Read-Only Root Filesystem

Start Prometheus with a persistent TSDB volume and your read-only `prometheus.yml`:

```bash
docker run -d \
  --name prometheus \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -p 127.0.0.1:9090:9090 \
  -v "$(pwd)/prometheus.yml:/etc/prometheus/prometheus.yml:ro" \
  -v prometheus_data:/prometheus \
  dgcosenza/prometheus:latest
```

### Validate Configuration with `promtool`

```bash
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -v "$(pwd)/prometheus.yml:/etc/prometheus/prometheus.yml:ro" \
  --entrypoint /usr/local/bin/promtool \
  dgcosenza/prometheus:latest \
  check config /etc/prometheus/prometheus.yml
```

### Hardened Docker Compose

See [`docker-compose.yml`](https://github.com/dgcosenza/prometheus-docker/blob/main/docker-compose.yml) for a complete hardened setup:

```bash
docker compose up -d
```

---

## Configuration

### Paths, Ports & Defaults

| Resource | Default | Purpose |
| --- | --- | --- |
| `/prometheus` | `WORKDIR`, `VOLUME`, owner `prometheus:prometheus` (`10001:10001`) | TSDB storage path (`--storage.tsdb.path=/prometheus`) |
| `/etc/prometheus/prometheus.yml` | Default upstream example config, owner `10001:10001` | Primary configuration file (`--config.file=/etc/prometheus/prometheus.yml`) |
| `/etc/prometheus/consoles` | Directory, owner `10001:10001` | Mount point for custom console templates |
| `/etc/prometheus/console_libraries` | Directory, owner `10001:10001` | Mount point for custom console libraries |
| `/usr/share/doc/prometheus-notices/` | `LICENSE`, `NOTICE` | Upstream Apache-2.0 license and attribution notices |
| `9090/tcp` | Exposed HTTP port | Web UI (`/graph`, `/query`), PromQL API (`/api/v1`), and health probes (`/-/healthy`, `/-/ready`) |
| `TZ` | `Etc/UTC` | Container timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/promtool", "check", "healthy"]
```

In Kubernetes, pair the container with HTTP probes against `GET /-/healthy` (liveness) and `GET /-/ready` (readiness) on port `9090`.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/prometheus-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/prometheus:latest

gh attestation verify oci://ghcr.io/dgcosenza/prometheus:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/prometheus-docker/blob/main/SECURITY.md) for vulnerability reporting and [`docs/TROUBLESHOOTING.md`](https://github.com/dgcosenza/prometheus-docker/blob/main/docs/TROUBLESHOOTING.md) for operational guidance.

---

## Build Locally

See [`docs/BUILD.md`](https://github.com/dgcosenza/prometheus-docker/blob/main/docs/BUILD.md) for all build arguments and multi-stage details:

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

---

## Support

See [`SUPPORT.md`](https://github.com/dgcosenza/prometheus-docker/blob/main/SUPPORT.md) for community support channels and voluntary maintenance donations.

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/prometheus-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Prometheus (`Apache-2.0`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/prometheus-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Prometheus upstream license](https://github.com/prometheus/prometheus/blob/main/LICENSE).
