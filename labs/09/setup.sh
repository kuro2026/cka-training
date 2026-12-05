#!/usr/bin/env bash
set -euo pipefail
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: receipt
spec:
  replicas: 3
  selector:
    matchLabels: {app: receipt}
  template:
    metadata:
      labels: {app: receipt}
    spec:
      containers:
      - name: nginx
        image: nginx:alpine
        ports:
        - name: http
          containerPort: 80
        readinessProbe:
          httpGet:
            path: /never-ready
            port: 81
          periodSeconds: 3
---
apiVersion: v1
kind: Service
metadata:
  name: receipt
spec:
  type: ClusterIP
  selector: {app: obsolete}
  ports:
  - name: http
    port: 8080
    targetPort: 81
EOF
