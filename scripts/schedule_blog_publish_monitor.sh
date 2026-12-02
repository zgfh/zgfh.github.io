#!/usr/bin/env bash
set -Eeuo pipefail

CC_CONNECT_BIN=${CC_CONNECT_BIN:-/usr/local/bin/cc-connect}
CC_PROJECT=${CC_PROJECT:-codex-feishu}
CC_SESSION_KEY=${CC_SESSION_KEY:-}

usage() {
  echo "usage: $0 <commit-ref> <article-url> <sitemap-path> --session-key <cc-connect-session-key>" >&2
  exit 2
}

[[ $# -ge 3 ]] || usage
COMMIT_SHA=$(git rev-parse "$1^{commit}")
ARTICLE_URL=$2
SITEMAP_PATH=$3
shift 3
while [[ $# -gt 0 ]]; do
  case "$1" in
    --session-key)
      [[ $# -ge 2 ]] || usage
      CC_SESSION_KEY=$2
      shift 2
      ;;
    --project)
      [[ $# -ge 2 ]] || usage
      CC_PROJECT=$2
      shift 2
      ;;
    *) usage ;;
  esac
done

[[ "$COMMIT_SHA" =~ ^[0-9a-f]{40}$ ]] || usage
[[ "$ARTICLE_URL" == https://www.daozzg.com/* ]] || usage
[[ "$SITEMAP_PATH" == /docs/*/ ]] || usage
[[ -n "$CC_SESSION_KEY" ]] || usage

SHORT_SHA=${COMMIT_SHA:0:7}
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
MONITOR_SCRIPT="$SCRIPT_DIR/monitor_blog_publish.sh"
PROMPT="运行 ${MONITOR_SCRIPT} ${COMMIT_SHA} ${ARTICLE_URL} ${SITEMAP_PATH}，安静等待脚本完成。只向用户回报最终结果：成功时给出正式 URL、commit 和已验证项目；失败时给出失败阶段与恢复建议。不要重复轮询过程，也不要修改任何文件。"

"$CC_CONNECT_BIN" timer add \
  --delay 1m \
  --project "$CC_PROJECT" \
  --session-key "$CC_SESSION_KEY" \
  --prompt "$PROMPT" \
  --desc "Follow blog publish ${SHORT_SHA}" \
  --mute \
  --timeout-mins 35

echo "scheduled=cc-connect-timer commit=${COMMIT_SHA}"
