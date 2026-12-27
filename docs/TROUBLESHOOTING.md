# Troubleshooting

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/prometheus-docker#readme).

- **Permission denied opening TSDB directory (`/prometheus`):** The container runs as UID/GID `10001:10001` (`prometheus`). Ensure the host bind mount or persistent volume mounted at `/prometheus` is owned by `10001:10001` (or set `fsGroup: 10001` in Kubernetes `securityContext`).
- **Read-only filesystem error on startup:** When running with `--read-only`, `/prometheus` must be mounted as a writable volume or `--tmpfs /prometheus:rw,uid=10001,gid=10001` so TSDB WAL and lock files can be created.
- **Configuration syntax errors on reload or startup:** Validate your configuration before deploying with `docker run --rm -v "$(pwd)/prometheus.yml:/etc/prometheus/prometheus.yml:ro" --entrypoint /usr/local/bin/promtool dgcosenza/prometheus:latest check config /etc/prometheus/prometheus.yml`.
- **Healthcheck fails when binding a custom `--web.listen-address` or `--web.route-prefix`:** The default `HEALTHCHECK` runs `/usr/local/bin/promtool check healthy` against `http://localhost:9090/-/healthy`. If you change the listen address, port, TLS settings, or route prefix, override the container healthcheck to pass `--url` (and `--http.config.file` when TLS or basic auth is enabled).
- **Custom console templates not found:** Mount your console templates into `/etc/prometheus/consoles` and libraries into `/etc/prometheus/console_libraries`, then pass `--web.console.templates=/etc/prometheus/consoles` and `--web.console.libraries=/etc/prometheus/console_libraries`.
- **Out-of-memory kills during high-cardinality queries:** Set container memory limits alongside `--storage.tsdb.retention.size` and `--query.max-samples` to bound TSDB and PromQL memory consumption.
