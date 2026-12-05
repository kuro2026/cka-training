#!/usr/bin/env bash
set -euo pipefail
MANIFEST=/etc/kubernetes/manifests/kube-scheduler.yaml
test -f "$MANIFEST" || { echo 'This environment requires kubeadm static Pods'; exit 1; }
grep -q -- '--kubeconfig=/etc/kubernetes/scheduler.conf' "$MANIFEST" || { echo 'Unexpected scheduler manifest layout'; exit 1; }
cp -p "$MANIFEST" /root/cka-scheduler-original.yaml
python3 - <<'PY'
from pathlib import Path
p=Path('/etc/kubernetes/manifests/kube-scheduler.yaml')
t=p.read_text()
assert '--kubeconfig=/etc/kubernetes/scheduler.conf' in t
p.write_text(t.replace('--kubeconfig=/etc/kubernetes/scheduler.conf','--kubeconfig=/etc/kubernetes/scheduler-broken.conf',1))
PY
sleep 20
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: scheduling-proof
spec:
  replicas: 1
  selector:
    matchLabels: {app: scheduling-proof}
  template:
    metadata:
      labels: {app: scheduling-proof}
    spec:
      containers:
      - name: nginx
        image: nginx:alpine
EOF
