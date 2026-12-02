#!/usr/bin/env bash
set -euo pipefail
READY=/tmp/cka-lab-ready
FAILED=/tmp/cka-lab-failed
rm -f "$READY" "$FAILED"
trap 'printf "Setup failed at line %s\n" "$LINENO" > "$FAILED"' ERR
for i in $(seq 1 60); do
  if kubectl get nodes >/dev/null 2>&1; then break; fi
  sleep 2
done
kubectl get nodes >/dev/null
command -v git >/dev/null
if ! [ -d /root/cka-training/.git ]; then
  git clone --depth 1 --branch main https://github.com/kuro2026/cka-training.git /root/cka-training
fi
if [ -f /etc/kubernetes/admin.conf ]; then cp /etc/kubernetes/admin.conf /root/cka-validation-admin.conf; fi
kubectl get crd httproutes.gateway.networking.k8s.io >/dev/null || { echo "Gateway API v1 CRDs are missing"; exit 1; }
cd /root/cka-training
bash lab start 08
touch "$READY"
