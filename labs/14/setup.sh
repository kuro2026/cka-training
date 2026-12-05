#!/usr/bin/env bash
set -euo pipefail
kubectl get crd httproutes.gateway.networking.k8s.io >/dev/null
kubectl -n cka-lab create service clusterip api --tcp=80:80
kubectl -n cka-lab create service clusterip web --tcp=80:80
kubectl -n cka-lab create service clusterip admin --tcp=9090:9090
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
---
apiVersion: gateway.networking.k8s.io/v1
kind: HTTPRoute
metadata:
  name: edge
  namespace: cka-lab
spec:
  parentRefs:
  - name: edge
  hostnames:
  - wrong.example.test
  rules:
  - matches:
    - path:
        type: PathPrefix
        value: /api
    backendRefs:
    - name: web
      port: 80
EOF
kubectl get gateway edge -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-14-gateway-uid
