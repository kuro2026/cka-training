#!/usr/bin/env bash
set -euo pipefail
rm -f /tmp/cka-lab-ready /tmp/cka-lab-failed
trap 'echo "Scenario initialization failed near line $LINENO" > /tmp/cka-lab-failed' ERR
for i in $(seq 1 60); do
  if kubectl get nodes >/dev/null 2>&1; then break; fi
  sleep 2
done
kubectl get nodes >/dev/null
command -v git >/dev/null
if ! command -v helm >/dev/null; then curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash; fi
if [ ! -d /root/cka-training/.git ]; then
  git clone --depth 1 --branch main https://github.com/kuro2026/cka-training.git /root/cka-training
fi
if [ -f /etc/kubernetes/admin.conf ]; then cp /etc/kubernetes/admin.conf /root/cka-validation-admin.conf; fi
cd /root/cka-training
bash lab start 13
touch /tmp/cka-lab-ready
