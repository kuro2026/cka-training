#!/usr/bin/env bash
set -euo pipefail
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: catalog
spec:
  replicas: 3
  selector:
    matchLabels: {app: catalog}
  template:
    metadata:
      labels: {app: catalog}
    spec:
      containers:
      - name: nginx
        image: nginx:alpine
        ports:
        - containerPort: 80
          name: http
        readinessProbe:
          httpGet:
            path: /dead-end
            port: 81
          periodSeconds: 3
---
apiVersion: v1
kind: Service
metadata:
  name: catalog
spec:
  type: ClusterIP
  selector: {app: stale}
  ports:
  - port: 8080
    targetPort: 81
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: catalog-ingress
spec:
  podSelector:
    matchLabels: {app: catalog}
  policyTypes: [Ingress]
  ingress:
  - from:
    - podSelector:
        matchLabels: {app: outsider}
    ports:
    - port: 80
      protocol: TCP
EOF
kubectl -n cka-lab run frontend --image=busybox:1.36 --restart=Never --labels=app=frontend -- sleep 3600
kubectl -n cka-lab run outsider --image=busybox:1.36 --restart=Never --labels=app=outsider -- sleep 3600
kubectl get deploy catalog -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-21-deploy-uid
kubectl get svc catalog -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-21-service-uid
