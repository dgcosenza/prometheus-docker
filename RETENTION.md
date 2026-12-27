# Container Image Retention & Cleanup Policy

Maintained by **Daniel G. Cosenza from FNX Labs**.

`dgcosenza/prometheus` follows the [FNX Labs Container Image Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy). Machine-readable rules are shipped in [`retention-policy.json`](retention-policy.json) and published centrally at <https://dgcosenza.github.io/retention-policy.json>.

## Retention Windows

| Artifact / Tag Class | Examples | Retention Window | Minimum Floor |
| --- | --- | --- | --- |
| **Floating & major tags** | `latest`, `3` | **Indefinite** (updated daily) | Always kept |
| **Upstream version tags** | `3.17.0` | **Current + 2 previous versions** (at least 30 days) | **3 versions** |
| **Daily dated snapshots** | `3.17.0-20261227` | **30 days** | **14 snapshots** |
| **Commit SHA staging tags** | `sha-abc1234` | **14 days** | **7 tags** |
| **Untagged layers & orphaned referrers** | Superseded child manifests & unreferenced `sha256-*` artifacts | **14 days** after parent expiry | Live children & signatures protected |
| **GitHub Releases, SBOMs & SLSA bundles** | Signed `checksums.txt`, `.sigstore.json`, `.intoto.jsonl`, SPDX & CycloneDX SBOMs | **Indefinite** | Permanent audit trail |

## Schedule & Enforcement

Automated weekly retention runs every Sunday via [`.github/workflows/retention.yml`](.github/workflows/retention.yml) across GHCR and Docker Hub, complemented by GitLab's native weekly Container Registry cleanup policy and garbage collection.

## License

Licensed under the [MIT License](LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
