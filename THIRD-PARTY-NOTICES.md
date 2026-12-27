# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following open-source software under their respective licenses:

## Upstream Application

- **Prometheus** (`prometheus/prometheus`)
  - Repository: https://github.com/prometheus/prometheus
  - Website: https://prometheus.io/
  - License: `Apache-2.0` (https://github.com/prometheus/prometheus/blob/main/LICENSE)
  - Notice: https://github.com/prometheus/prometheus/blob/main/NOTICE
  - In-image copies: `/usr/share/doc/prometheus-notices/LICENSE` and `/usr/share/doc/prometheus-notices/NOTICE`
  - Embedded Web UI third-party licenses: bundled inside the compiled `prometheus` binary and served by the Web UI at `/assets/third-party-licenses.txt`.

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, and core system runtime) and statically linked Go modules (including `github.com/prometheus/common`, `github.com/prometheus/client_golang`, `golang.org/x/net`, `k8s.io/client-go`, cloud service-discovery SDKs, and transitive dependencies): Various open-source licenses (Apache-2.0, MIT, BSD-3-Clause, ISC, GPL, LGPL). Complete package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
