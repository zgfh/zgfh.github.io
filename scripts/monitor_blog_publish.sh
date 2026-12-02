#!/usr/bin/env bash
set -Eeuo pipefail

REPOSITORY=${REPOSITORY:-zgfh/zgfh.github.io}
TIMEOUT_SECONDS=${TIMEOUT_SECONDS:-1800}
POLL_SECONDS=${POLL_SECONDS:-20}

usage() {
  echo "usage: $0 <commit-sha> <article-url> <sitemap-path>" >&2
  exit 2
}

[[ $# -eq 3 ]] || usage
COMMIT_SHA=$1
ARTICLE_URL=$2
SITEMAP_PATH=$3

[[ "$COMMIT_SHA" =~ ^[0-9a-f]{40}$ ]] || usage
[[ "$ARTICLE_URL" == https://www.daozzg.com/* ]] || usage
[[ "$SITEMAP_PATH" == /docs/*/ ]] || usage

SHORT_SHA=${COMMIT_SHA:0:7}
TAG="sha-${SHORT_SHA}"
EXPECTED_HOME_IMAGE="ghcr.nju.edu.cn/zgfh/zgfh.github.io:${TAG}"
EXPECTED_HANGUO_IMAGE="ghcr.io/zgfh/zgfh.github.io:${TAG}"
STARTED_AT=$(date +%s)
LAST_STATUS=""
FINISHED=false

require_command() {
  command -v "$1" >/dev/null || {
    echo "missing required command: $1" >&2
    exit 1
  }
}

for command_name in curl jq kubectl base64; do
  require_command "$command_name"
done

notify() {
  local status=$1
  local detail=$2
  local webhook=""
  local template="red"
  [[ "$status" == "SUCCESS" ]] && template="green"

  webhook=$(kubectl -n home get secret jenkins-feishu \
    -o jsonpath='{.data.FEISHU_WEBHOOK_URL}' 2>/dev/null | base64 -d || true)
  if [[ -z "$webhook" ]]; then
    echo "notification skipped: jenkins-feishu webhook is unavailable" >&2
    return 0
  fi

  jq -n \
    --arg title "Blog Publish ${status}" \
    --arg template "$template" \
    --arg content "**Status:** ${status}\n**Commit:** ${COMMIT_SHA}\n**URL:** ${ARTICLE_URL}\n${detail}" \
    '{msg_type:"interactive",card:{header:{title:{tag:"plain_text",content:$title},template:$template},elements:[{tag:"markdown",content:$content}]}}' \
    | curl -fsS -X POST "$webhook" -H 'Content-Type: application/json' -d @- >/dev/null
}

on_exit() {
  local exit_code=$?
  if [[ "$FINISHED" != true ]]; then
    local duration=$(( $(date +%s) - STARTED_AT ))
    notify "FAILURE" "**Stage:** ${LAST_STATUS:-startup}\n**Duration:** ${duration}s\n**Exit:** ${exit_code}" || true
  fi
}
trap on_exit EXIT

deadline=$((STARTED_AT + TIMEOUT_SECONDS))

timed_out() {
  (( $(date +%s) >= deadline ))
}

wait_workflow() {
  local workflow=$1
  local label=$2
  local response status conclusion url

  LAST_STATUS="waiting for ${label} workflow"
  while ! timed_out; do
    response=$(curl -fsS \
      -H 'Accept: application/vnd.github+json' \
      "https://api.github.com/repos/${REPOSITORY}/actions/workflows/${workflow}/runs?head_sha=${COMMIT_SHA}&per_page=1")
    status=$(jq -r '.workflow_runs[0].status // ""' <<<"$response")
    conclusion=$(jq -r '.workflow_runs[0].conclusion // ""' <<<"$response")
    url=$(jq -r '.workflow_runs[0].html_url // ""' <<<"$response")

    if [[ "$status" == "completed" ]]; then
      if [[ "$conclusion" != "success" ]]; then
        echo "${label} failed: ${url}" >&2
        return 1
      fi
      echo "${label}=success ${url}"
      return 0
    fi
    sleep "$POLL_SECONDS"
  done
  echo "timeout waiting for ${label}" >&2
  return 1
}

wait_image() {
  local registry=$1
  local repository=$2
  local image_tag=$3
  local service=$4
  local token code

  LAST_STATUS="waiting for ${registry}/${repository}:${image_tag}"
  while ! timed_out; do
    token=$(curl -fsS "https://${registry}/token?scope=repository:${repository}:pull&service=${service}" \
      | jq -r '.token // empty' || true)
    code=$(curl -sS -o /dev/null -w '%{http_code}' \
      -H "Authorization: Bearer ${token}" \
      -H 'Accept: application/vnd.oci.image.index.v1+json, application/vnd.docker.distribution.manifest.v2+json' \
      "https://${registry}/v2/${repository}/manifests/${image_tag}" || true)
    if [[ "$code" == "200" ]]; then
      echo "image=ready ${registry}/${repository}:${image_tag}"
      return 0
    fi
    sleep "$POLL_SECONDS"
  done
  echo "timeout waiting for image on ${registry}" >&2
  return 1
}

wait_deployments() {
  local remote_kubeconfig
  local home_image hanguo_image
  remote_kubeconfig=$(mktemp)

  if ! kubectl -n home get secret hanguo-kubeconfig -o jsonpath='{.data.hanguo}' \
    | base64 -d >"$remote_kubeconfig"; then
    rm -f "$remote_kubeconfig"
    return 1
  fi

  LAST_STATUS="waiting for both Kubernetes deployments"
  while ! timed_out; do
    home_image=$(kubectl -n cloud get deployment blog \
      -o jsonpath='{.spec.template.spec.containers[?(@.name=="blog")].image}' 2>/dev/null || true)
    hanguo_image=$(kubectl --kubeconfig="$remote_kubeconfig" -n cloud get deployment blog \
      -o jsonpath='{.spec.template.spec.containers[?(@.name=="blog")].image}' 2>/dev/null || true)

    if [[ "$home_image" == "$EXPECTED_HOME_IMAGE" && "$hanguo_image" == "$EXPECTED_HANGUO_IMAGE" ]]; then
      kubectl -n cloud rollout status deployment/blog --timeout=120s
      kubectl --kubeconfig="$remote_kubeconfig" -n cloud rollout status deployment/blog --timeout=120s
      echo "deployments=ready home=${home_image} hanguo=${hanguo_image}"
      rm -f "$remote_kubeconfig"
      return 0
    fi
    sleep "$POLL_SECONDS"
  done
  echo "timeout waiting for deployments: home=${home_image:-unknown} hanguo=${hanguo_image:-unknown}" >&2
  rm -f "$remote_kubeconfig"
  return 1
}

wait_content() {
  local code sitemap
  LAST_STATUS="waiting for article and sitemap"
  while ! timed_out; do
    code=$(curl -L -sS -o /dev/null -w '%{http_code}' \
      --connect-timeout 10 --max-time 30 "$ARTICLE_URL" || true)
    sitemap=$(curl -fsS --connect-timeout 10 --max-time 30 \
      'https://www.daozzg.com/sitemap.xml' || true)
    if [[ "$code" == "200" && "$sitemap" == *"$SITEMAP_PATH"* ]]; then
      echo "content=published url=${ARTICLE_URL} sitemap=${SITEMAP_PATH}"
      return 0
    fi
    sleep "$POLL_SECONDS"
  done
  echo "timeout waiting for article or sitemap" >&2
  return 1
}

wait_workflow pages.yaml "GitHub Pages"
wait_workflow docker-image.yml "GHCR multi-arch image"
wait_workflow image.yaml "Aliyun image"
wait_image ghcr.io zgfh/zgfh.github.io "$TAG" ghcr.io
wait_image ghcr.nju.edu.cn zgfh/zgfh.github.io "$TAG" ghcr.nju.edu.cn
wait_deployments
wait_content

duration=$(( $(date +%s) - STARTED_AT ))
notify "SUCCESS" "**Duration:** ${duration}s\n**Home:** ${EXPECTED_HOME_IMAGE}\n**Hanguo:** ${EXPECTED_HANGUO_IMAGE}"
FINISHED=true
echo "publish=success commit=${COMMIT_SHA} url=${ARTICLE_URL} duration=${duration}s"
