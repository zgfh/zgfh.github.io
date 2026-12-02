#!/usr/bin/env bash
set -Eeuo pipefail

REMOTE_HOST=${REMOTE_HOST:-root@192.168.1.205}
REMOTE_SCRIPT=${REMOTE_SCRIPT:-/usr/local/libexec/monitor_blog_publish.sh}

usage() {
  echo "usage: $0 <commit-ref> <article-url> <sitemap-path>" >&2
  exit 2
}

[[ $# -eq 3 ]] || usage
COMMIT_SHA=$(git rev-parse "$1^{commit}")
ARTICLE_URL=$2
SITEMAP_PATH=$3

[[ "$COMMIT_SHA" =~ ^[0-9a-f]{40}$ ]] || usage
[[ "$ARTICLE_URL" == https://www.daozzg.com/* ]] || usage
[[ "$SITEMAP_PATH" == /docs/*/ ]] || usage

SHORT_SHA=${COMMIT_SHA:0:7}
UNIT="blog-publish-${SHORT_SHA}"
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

scp "$SCRIPT_DIR/monitor_blog_publish.sh" "${REMOTE_HOST}:/tmp/monitor_blog_publish.sh"
ssh "$REMOTE_HOST" \
  install -m 0755 /tmp/monitor_blog_publish.sh "$REMOTE_SCRIPT"
ssh "$REMOTE_HOST" \
  systemd-run \
    --unit="$UNIT" \
    --on-active=30s \
    --collect \
    --property=Type=oneshot \
    "$REMOTE_SCRIPT" "$COMMIT_SHA" "$ARTICLE_URL" "$SITEMAP_PATH"

echo "scheduled=${UNIT}.timer commit=${COMMIT_SHA}"
echo "status: ssh ${REMOTE_HOST} systemctl status ${UNIT}.service"
echo "logs:   ssh ${REMOTE_HOST} journalctl -u ${UNIT}.service -f"
