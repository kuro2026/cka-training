#!/usr/bin/env bash
set -euo pipefail
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: v1
kind: ResourceQuota
metadata:
  name: workload-budget
spec:
  hard:
    requests.cpu: "400m"
    requests.memory: 384Mi
    pods: "2"
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: frontend
spec:
  replicas: 2
  selector:
    matchLabels: {app: frontend}
  template:
    metadata:
      labels: {app: frontend}
    spec:
      containers:
      - name: nginx
        image: nginx:alpine
        resources:
          requests:
            cpu: 300m
            memory: 256Mi
EOF
kubectl get resourcequota workload-budget -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-12-quota-uid
