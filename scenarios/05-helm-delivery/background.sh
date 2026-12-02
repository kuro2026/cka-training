#!/usr/bin/env bash
set -euo pipefail
READY=/tmp/cka-lab-ready
FAILED=/tmp/cka-lab-failed
rm -f "$READY" "$FAILED"
trap 'echo "Scenario setup failed near line $LINENO" > "$FAILED"' ERR
for i in $(seq 1 60); do
  if kubectl get nodes >/dev/null 2>&1; then break; fi
  sleep 2
done
kubectl get nodes >/dev/null
command -v git >/dev/null
if ! command -v helm >/dev/null 2>&1; then
  curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 -o /tmp/get-helm-3.sh
  bash /tmp/get-helm-3.sh
fi
helm version --short
if ! [ -d /root/cka-training/.git ]; then
  git clone --depth 1 --branch main https://github.com/kuro2026/cka-training.git /root/cka-training
fi
if [ -f /etc/kubernetes/admin.conf ]; then cp /etc/kubernetes/admin.conf /root/cka-validation-admin.conf; fi
cd /root/cka-training
bash lab start 05
touch "$READY"
