#!/usr/bin/env bash
set -euo pipefail
mkdir -p /opt/cka-lab-archive
printf 'ckalab-keep-me\n' > /opt/cka-lab-archive/record.txt
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolume
metadata:
  name: archive-manual-pv
spec:
  capacity:
    storage: 1Gi
  accessModes:
  - ReadWriteOnce
  persistentVolumeReclaimPolicy: Retain
  storageClassName: manual
  hostPath:
    path: /opt/cka-lab-archive
    type: Directory
EOF
kubectl get pv archive-manual-pv -o jsonpath='{.metadata.uid}' > /root/.cka-10-pv-uid
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: archive-claim
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: manual
  resources:
    requests:
      storage: 2Gi
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: archive
spec:
  replicas: 1
  selector:
    matchLabels: {app: archive}
  template:
    metadata:
      labels: {app: archive}
    spec:
      containers:
      - name: archive
        image: busybox:1.36
        command: [sh, -c, "sleep 3600"]
        volumeMounts:
        - name: data
          mountPath: /backup
      volumes:
      - name: data
        persistentVolumeClaim:
          claimName: archive-claim
EOF
