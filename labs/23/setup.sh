#!/usr/bin/env bash
set -euo pipefail
test -f /etc/kubernetes/admin.conf
MANIFEST=/etc/kubernetes/manifests/kube-scheduler.yaml
test -f "$MANIFEST"
grep -q -- '--kubeconfig=/etc/kubernetes/scheduler.conf' "$MANIFEST"
cp -p "$MANIFEST" /root/cka-23-scheduler-backup.yaml
cp /etc/kubernetes/admin.conf /root/cka-23-admin-backup.conf
mkdir -p /root/.kube
cp /etc/kubernetes/admin.conf /root/.kube/config
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gate
spec:
  replicas: 0
  selector:
    matchLabels: {app: gate}
  template:
    metadata:
      labels: {app: gate}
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
  name: gate
spec:
  type: ClusterIP
  selector: {app: obsolete}
  ports:
  - port: 8080
    targetPort: 81
EOF
kubectl get deploy gate -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-23-deploy-uid
kubectl get svc gate -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-23-svc-uid
python3 - <<'PY'
from pathlib import Path
p=Path('/etc/kubernetes/manifests/kube-scheduler.yaml')
s=p.read_text()
assert '--kubeconfig=/etc/kubernetes/scheduler.conf' in s
p.write_text(s.replace('--kubeconfig=/etc/kubernetes/scheduler.conf','--kubeconfig=/etc/kubernetes/scheduler-unusable.conf',1))
PY
sleep 30
kubectl --kubeconfig=/etc/kubernetes/admin.conf -n cka-lab scale deploy/gate --replicas=2
KUBECONFIG=/root/.kube/config kubectl config set-cluster "$(KUBECONFIG=/root/.kube/config kubectl config view --minify -o jsonpath='{.clusters[0].name}')" --server=https://127.0.0.1:16443 >/dev/null
