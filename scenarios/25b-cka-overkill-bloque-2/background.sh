#!/usr/bin/env bash
set -Eeuo pipefail
STATE=/tmp/cka-overkill-state
LOG=/tmp/cka-overkill-setup.log
printf '%s\n' STARTING > "$STATE"
trap 'printf "%s\n" FAILED > "$STATE"' ERR
for i in $(seq 1 90); do
  if kubectl get nodes >/dev/null 2>&1; then break; fi
  sleep 2
done
kubectl get nodes >/dev/null
command -v curl >/dev/null
command -v python3 >/dev/null
command -v base64 >/dev/null
if ! command -v helm >/dev/null 2>&1; then
  curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash > /tmp/cka-overkill-helm-install.log 2>&1
fi
[ -s /root/runtime.tar.gz.b64 ]
base64 -d /root/runtime.tar.gz.b64 | tar -xz -C /root
# Keep the on-node exam brief in English and consistent with Killercoda tasks.
# This download is optional: setup still works without GitHub connectivity.
curl -fsSL --connect-timeout 5 --max-time 20 'https://raw.githubusercontent.com/kuro2026/cka-training/main/scenarios/25-cka-overkill-17/task.md' -o /tmp/cka-overkill-exam.en.md && mv /tmp/cka-overkill-exam.en.md /root/cka-overkill-17/EXAMEN.md || true
if ! kubectl get crd httproutes.gateway.networking.k8s.io >/dev/null 2>&1; then
  kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.4.0/standard-install.yaml >/tmp/cka-overkill-gateway-crds.log 2>&1 || true
fi
cd /root/cka-overkill-17
bash setup.sh > "$LOG" 2>&1
printf '%s\n' READY > "$STATE"
