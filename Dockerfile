# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50
ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG PROMETHEUS_VERSION=3.17.0
ARG PROMETHEUS_COMMIT=09044a3c117f4690a75518ae0ef591a9c7181939
ARG PROMETHEUS_WEB_UI_SHA256=7ccce00ce1179e1b9efb28c82b63b6bed11b6503be9a371cb364f6be9cb84d01

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/prometheus-docker"

# ---- Stage 1: compile Prometheus + promtool from pinned Go source ----------
FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG PROMETHEUS_VERSION
ARG PROMETHEUS_COMMIT=""
ARG PROMETHEUS_WEB_UI_SHA256=""
ARG IMAGE_CREATED=""
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    git clone --depth 1 --branch "v${PROMETHEUS_VERSION}" https://github.com/prometheus/prometheus.git /src; \
    ACTUAL_COMMIT="$(git -C /src rev-parse HEAD)"; \
    if [ -n "${PROMETHEUS_COMMIT}" ]; then \
        test "${ACTUAL_COMMIT}" = "${PROMETHEUS_COMMIT}"; \
    fi; \
    curl --retry 4 --retry-delay 5 --retry-all-errors --connect-timeout 15 --max-time 180 \
        -fsSLo /tmp/prometheus-web-ui.tar.gz \
        "https://github.com/prometheus/prometheus/releases/download/v${PROMETHEUS_VERSION}/prometheus-web-ui-${PROMETHEUS_VERSION}.tar.gz"; \
    if [ -n "${PROMETHEUS_WEB_UI_SHA256}" ]; then \
        echo "${PROMETHEUS_WEB_UI_SHA256}  /tmp/prometheus-web-ui.tar.gz" | sha256sum -c -; \
    fi; \
    mkdir -p /tmp/prebuilt-ui; \
    tar -xzf /tmp/prometheus-web-ui.tar.gz -C /tmp/prebuilt-ui; \
    rm -f /tmp/prometheus-web-ui.tar.gz; \
    PREBUILT_ASSETS_STATIC_DIR=/tmp/prebuilt-ui/static ./scripts/compress_assets.sh; \
    rm -rf /tmp/prebuilt-ui /src/.git; \
    GOWORK=off GOTOOLCHAIN=local go get \
        golang.org/x/net@v0.65.0 \
        go.opentelemetry.io/otel@v1.48.0 \
        go.opentelemetry.io/otel/log@v1.48.0 \
        go.opentelemetry.io/otel/metric@v1.48.0 \
        go.opentelemetry.io/otel/sdk@v1.48.0 \
        go.opentelemetry.io/otel/sdk/metric@v1.48.0 \
        go.opentelemetry.io/otel/trace@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp@v1.48.0; \
    BUILD_DATE="${IMAGE_CREATED:-$(date -u +%Y%m%d-%H:%M:%S)}"; \
    LDFLAGS="-s -w \
        -X github.com/prometheus/common/version.Version=${PROMETHEUS_VERSION} \
        -X github.com/prometheus/common/version.Revision=${ACTUAL_COMMIT} \
        -X github.com/prometheus/common/version.Branch=HEAD \
        -X github.com/prometheus/common/version.BuildUser=dgcosenza@prometheus-docker \
        -X github.com/prometheus/common/version.BuildDate=${BUILD_DATE}"; \
    install -d /out /opt/prometheus/etc/consoles /opt/prometheus/etc/console_libraries /opt/notices; \
    GOWORK=off GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -buildvcs=false -tags "netgo,builtinassets" \
            -ldflags="${LDFLAGS}" \
            -o /out/prometheus ./cmd/prometheus; \
    GOWORK=off GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -buildvcs=false -tags "netgo" \
            -ldflags="${LDFLAGS}" \
            -o /out/promtool ./cmd/promtool; \
    install -m 0644 /src/documentation/examples/prometheus.yml /opt/prometheus/etc/prometheus.yml; \
    if [ -d /src/consoles ]; then cp -a /src/consoles/. /opt/prometheus/etc/consoles/; fi; \
    if [ -d /src/console_libraries ]; then cp -a /src/console_libraries/. /opt/prometheus/etc/console_libraries/; fi; \
    install -m 0644 /src/LICENSE /opt/notices/LICENSE; \
    install -m 0644 /src/NOTICE /opt/notices/NOTICE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/man/* /usr/share/info/*; \
    groupadd --gid 10001 prometheus; \
    useradd --uid 10001 --gid 10001 --home-dir /prometheus --no-create-home --shell /usr/sbin/nologin prometheus; \
    install -d -m 0755 -o 10001 -g 10001 /prometheus /etc/prometheus /etc/prometheus/consoles /etc/prometheus/console_libraries

COPY --from=builder /out/prometheus /usr/local/bin/prometheus
COPY --from=builder /out/promtool /usr/local/bin/promtool
COPY --from=builder --chown=10001:10001 /opt/prometheus/etc/ /etc/prometheus/
COPY --from=builder /opt/notices/ /usr/share/doc/prometheus-notices/

RUN set -eux; \
    /usr/local/bin/prometheus --version; \
    /usr/local/bin/promtool --version; \
    /usr/local/bin/promtool check config /etc/prometheus/prometheus.yml

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG PROMETHEUS_VERSION
ARG PROMETHEUS_COMMIT=""
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /prometheus
VOLUME ["/prometheus"]
EXPOSE 9090/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/promtool", "check", "healthy"]

ENTRYPOINT ["/usr/local/bin/prometheus"]
CMD ["--config.file=/etc/prometheus/prometheus.yml", "--storage.tsdb.path=/prometheus"]

LABEL org.opencontainers.image.title="Prometheus (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Prometheus monitoring server, TSDB, embedded Web UI, and promtool compiled from Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/prometheus" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${PROMETHEUS_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="Apache-2.0" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.prometheus.upstream_version="${PROMETHEUS_VERSION}" \
      io.github.dgcosenza.prometheus.upstream_commit="${PROMETHEUS_COMMIT}"
