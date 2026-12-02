#!/bin/bash
set -euo pipefail
kubectl get crd httproutes.gateway.networking.k8s.io >/dev/null || { echo "Gateway API CRDs required"; exit 1; }
kubectl get gatewayclass >/dev/null
kubectl -n cka-lab create service clusterip api --tcp=80:80
kubectl -n cka-lab create service clusterip web --tcp=80:80
kubectl apply -f - <<'EOF'
apiVersion: gateway.networking.k8s.io/v1
kind: Gateway
metadata:
  name: edge
  namespace: cka-lab
spec:
  gatewayClassName: lab-class
  listeners:
  - name: http
    protocol: HTTP
    port: 80
EOF
