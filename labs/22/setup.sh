#!/usr/bin/env bash
set -euo pipefail
mkdir -p /opt/cka-extreme-ledger
printf 'KEEP-LEDGER-DATA\n' > /opt/cka-extreme-ledger/ledger-record.txt
kubectl apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolume
metadata:
  name: ledger-pv
spec:
  capacity: {storage: 1Gi}
  storageClassName: manual
  accessModes: [ReadWriteOnce]
  persistentVolumeReclaimPolicy: Retain
  hostPath:
    path: /opt/cka-extreme-ledger
    type: Directory
EOF
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: ledger-pvc
spec:
  accessModes: [ReadWriteOnce]
  storageClassName: manual
  resources:
    requests: {storage: 2Gi}
---
apiVersion: v1
kind: Service
metadata:
  name: ledger-headless
spec:
  clusterIP: None
  selector: {app: wrong}
  ports:
  - name: http
    port: 80
    targetPort: 80
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: ledger
spec:
  serviceName: ledger-headless
  replicas: 1
  selector:
    matchLabels: {app: ledger}
  template:
    metadata:
      labels: {app: ledger}
    spec:
      containers:
      - name: ledger
        image: busybox:1.36
        command: [sh, -c, "sleep 3600"]
        volumeMounts:
        - name: data
          mountPath: /data
        readinessProbe:
          exec:
            command: [sh, -c, "test -f /data/missing-record.txt"]
          periodSeconds: 3
      volumes:
      - name: data
        persistentVolumeClaim:
          claimName: ledger-pvc
EOF
kubectl get pv ledger-pv -o jsonpath='{.metadata.uid}' > /root/.cka-22-pv-uid
kubectl get statefulset ledger -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-22-sts-uid
kubectl get svc ledger-headless -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-22-svc-uid
