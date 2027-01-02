# Changelog

All notable changes to `dgcosenza/prometheus` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [3.17.0] - 2027-01-02

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:c65363c6cc81de11408b224909e52d2b3305f09f40a1957da5e2a775bc21d1d7` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.17.0] - 2027-01-01

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:8b5010324246aae880a1d60f88f92573dbadaee598ae46714ee323164a881108` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.17.0] - 2026-12-31

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:b69c5128b30582ca8afbf02543243f65b3cfbdc57f3461baa1ba6af0f3adba7b` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.17.0] - 2026-12-30

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:f3ea042fd2dee7331b411e678a4915ac5ec979f3667139e923beb33b51597d0d` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.17.0] - 2026-12-29

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:8e4ea861cc8a4479b56fc359944faa39cd3541cf46acc2330eb64bc5a07d051f` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.17.0] - 2026-12-28

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:ee0882fa9156b5bdbc2527d1a53489e92ec928b54854d45f881ab9a14e779b55` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.17.0] - 2026-12-27

### Automated Daily Build
- Verified components: Prometheus `3.17.0`, Prometheus Commit `09044a3c117f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/prometheus@sha256:a3814aa8f81e38c8fb103542f0d418bb7c6095265501b6af38a06f7f8bb5ceac` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [3.17.0] - 2026-12-27

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Prometheus (`3.17.0`) image on Debian 13 (`trixie-slim`).
- Compiled `prometheus` (with SHA-256 verified embedded Web UI assets) and `promtool` from pinned `prometheus/prometheus` Go source (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`), minimal runtime packages (`ca-certificates`, `tzdata`), native `USER 10001:10001` (`prometheus`), `WORKDIR /prometheus`, `VOLUME ["/prometheus"]`, `EXPOSE 9090/tcp`, `HEALTHCHECK` using `/usr/local/bin/promtool check healthy`, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
