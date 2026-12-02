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
if ! kubectl get crd httproutes.gateway.networking.k8s.io >/dev/null 2>&1; then
  kubectl apply --server-side -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.6.3/standard-install.yaml
  kubectl wait --for=condition=Established crd/httproutes.gateway.networking.k8s.io --timeout=90s
  kubectl wait --for=condition=Established crd/gateways.gateway.networking.k8s.io --timeout=90s
fi
if ! [ -d /root/cka-training/.git ]; then
  git clone --depth 1 --branch main https://github.com/kuro2026/cka-training.git /root/cka-training
fi
if [ -f /etc/kubernetes/admin.conf ]; then cp /etc/kubernetes/admin.conf /root/cka-validation-admin.conf; fi
cd /root/cka-training
bash lab start 08
touch "$READY"
