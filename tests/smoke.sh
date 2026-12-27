#!/usr/bin/env bash
# Smoke test for dgcosenza/prometheus.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Non-root UID/GID 10001, WORKDIR /prometheus, prometheus --version and
#      promtool --version matching EXPECTED_VERSION, promtool check config on
#      /etc/prometheus/prometheus.yml, default consoles/console_libraries dirs,
#      and bundled Apache-2.0 LICENSE and NOTICE in /usr/share/doc/prometheus-notices/.
#   2. Full Prometheus server startup under --read-only --cap-drop ALL
#      --security-opt no-new-privileges:true with --tmpfs /prometheus:rw,uid=10001,gid=10001:
#      verifies /-/ready, /-/healthy, /graph (Web UI HTML + static asset),
#      /api/v1/status/buildinfo, promtool check healthy/ready, and built-in
#      Docker HEALTHCHECK transitioning to healthy.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/prometheus:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-prometheus-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify UID/GID 10001, WORKDIR, binaries, config, and license notices =="
UID_OUT="$(docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 --entrypoint id "$IMAGE" -u)"
GID_OUT="$(docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 --entrypoint id "$IMAGE" -g)"
PWD_OUT="$(docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 --entrypoint pwd "$IMAGE")"
echo "uid=${UID_OUT} gid=${GID_OUT} workdir=${PWD_OUT}"
test "$UID_OUT" = "10001"
test "$GID_OUT" = "10001"
test "$PWD_OUT" = "/prometheus"

PROM_VER="$(docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 "$IMAGE" --version 2>&1)"
echo "$PROM_VER"
grep -q "prometheus, version" <<< "$PROM_VER"

TOOL_VER="$(docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 --entrypoint /usr/local/bin/promtool "$IMAGE" --version 2>&1)"
echo "$TOOL_VER"
grep -q "promtool, version" <<< "$TOOL_VER"

if [ -n "$EXPECTED_VERSION" ]; then
  grep -qF "$EXPECTED_VERSION" <<< "$PROM_VER"
  grep -qF "$EXPECTED_VERSION" <<< "$TOOL_VER"
fi

docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 \
  --entrypoint /usr/local/bin/promtool "$IMAGE" check config /etc/prometheus/prometheus.yml

docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true --tmpfs /prometheus:rw,uid=10001,gid=10001 \
  --entrypoint /bin/sh "$IMAGE" -c '
    test -s /etc/prometheus/prometheus.yml &&
    test -d /etc/prometheus/consoles &&
    test -d /etc/prometheus/console_libraries &&
    test -s /usr/share/doc/prometheus-notices/LICENSE &&
    test -s /usr/share/doc/prometheus-notices/NOTICE
  '

echo "== 2. Start Prometheus under read-only + cap_drop ALL + tmpfs /prometheus =="
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /prometheus:rw,uid=10001,gid=10001 \
  -p 127.0.0.1::9090 \
  --health-interval=5s \
  --health-start-period=2s \
  --health-timeout=5s \
  --health-retries=3 \
  "$IMAGE" >/dev/null

PORT_LINE="$(docker port "$NAME" 9090/tcp | head -n 1)"
HOST_PORT="${PORT_LINE##*:}"
test -n "$HOST_PORT"
BASE_URL="http://127.0.0.1:${HOST_PORT}"
echo "Mapped Prometheus HTTP endpoint: ${BASE_URL}"

echo "== 3. Wait for /-/ready and verify /-/healthy, /graph Web UI, and buildinfo =="
READY_OK=false
for _ in $(seq 1 30); do
  if curl -fsS "${BASE_URL}/-/ready" >/dev/null 2>&1; then
    READY_OK=true
    break
  fi
  sleep 1
done
if [ "$READY_OK" != "true" ]; then
  docker logs "$NAME" >&2 || true
  exit 1
fi

READY_BODY="$(curl -fsS "${BASE_URL}/-/ready")"
HEALTHY_BODY="$(curl -fsS "${BASE_URL}/-/healthy")"
echo "Ready: ${READY_BODY}"
echo "Healthy: ${HEALTHY_BODY}"
grep -qi "Ready" <<< "$READY_BODY"
grep -qi "Healthy" <<< "$HEALTHY_BODY"

UI_HTML="$(curl -fsSL "${BASE_URL}/graph")"
grep -qi "Prometheus" <<< "$UI_HTML"
ASSET_PATH="$(grep -oE '(src|href)="[^"]+\.(js|css)"' <<< "$UI_HTML" | head -n 1 | sed -E 's/^(src|href)="([^"]+)"/\2/')"
test -n "$ASSET_PATH"
ASSET_PATH="${ASSET_PATH#./}"
case "$ASSET_PATH" in
  /*) ASSET_URL="${BASE_URL}${ASSET_PATH}" ;;
  *) ASSET_URL="${BASE_URL}/${ASSET_PATH}" ;;
esac
echo "Verifying embedded Web UI asset: ${ASSET_URL}"
ASSET_INFO="$(curl -fsSL -o /dev/null -w 'HTTP %{http_code} (%{size_download} bytes)' "$ASSET_URL")"
echo "Asset fetch: ${ASSET_INFO}"
grep -q '^HTTP 200 ' <<< "$ASSET_INFO"

BUILDINFO="$(curl -fsS "${BASE_URL}/api/v1/status/buildinfo")"
echo "Buildinfo: ${BUILDINFO}"
grep -q '"status":"success"' <<< "$BUILDINFO"
if [ -n "$EXPECTED_VERSION" ]; then
  grep -qF "\"version\":\"${EXPECTED_VERSION}\"" <<< "$BUILDINFO"
fi

echo "== 4. Verify in-container promtool checks and Docker HEALTHCHECK =="
docker exec "$NAME" /usr/local/bin/promtool check ready
docker exec "$NAME" /usr/local/bin/promtool check healthy

for _ in $(seq 1 20); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker inspect -f '{{json .State.Health}}' "$NAME" >&2 || true; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker inspect -f '{{.State.Running}}' "$NAME")" = "true"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"
echo "Smoke test passed."
