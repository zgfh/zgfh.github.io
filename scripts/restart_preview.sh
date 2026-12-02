#!/usr/bin/env bash
# Restart the shared blog preview through its designated HTTP host and FRPC Pod.
set -euo pipefail

FRPC_HOST=${FRPC_HOST:-192.168.1.205}
LOCK_FILE=/run/lock/zgfh-preview-restart.lock

ssh -o ConnectTimeout=15 -T "root@${FRPC_HOST}" \
  "flock -w 120 '${LOCK_FILE}' /bin/bash -s" <<'REMOTE'
set -euo pipefail

ssh -o ConnectTimeout=15 -T root@192.168.1.202 \
  'systemctl restart zgfh-preview-http.service && \
   systemctl is-active --quiet zgfh-preview-http.service'

KUBECONFIG=/etc/kubernetes/admin.conf \
  kubectl -n home rollout restart deployment/home-frpc-taiwan
KUBECONFIG=/etc/kubernetes/admin.conf \
  kubectl -n home rollout status deployment/home-frpc-taiwan --timeout=120s

echo 'preview_services=active http_host=192.168.1.202 frpc_host=192.168.1.205'
REMOTE
