#!/usr/bin/env bash
set -euo pipefail
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: store
spec:
  replicas: 1
  selector:
    matchLabels: {app: store}
  template:
    metadata:
      labels: {app: store}
    spec:
      containers:
      - name: nginx
        image: nginx:alpine
        ports:
        - containerPort: 80
---
apiVersion: v1
kind: Service
metadata:
  name: store
spec:
  selector: {app: store}
  ports:
  - port: 80
    targetPort: 80
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: store-ingress
spec:
  podSelector:
    matchLabels: {app: obsolete}
  policyTypes: [Ingress]
  ingress:
  - from:
    - podSelector:
        matchLabels: {app: intruder}
    ports:
    - protocol: TCP
      port: 81
EOF
kubectl -n cka-lab run frontend --image=busybox:1.36 --restart=Never --labels=app=frontend -- sleep 3600
kubectl -n cka-lab run intruder --image=busybox:1.36 --restart=Never --labels=app=intruder -- sleep 3600
