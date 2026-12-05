#!/usr/bin/env bash
set -euo pipefail
NODE="$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')"
test -n "$NODE"
printf '%s\n' "$NODE" > /root/.cka-16-node-name
kubectl label node "$NODE" training.ckalab.io/pool=blue training.ckalab.io/zone=west --overwrite
kubectl get node "$NODE" -o jsonpath='{.metadata.uid}' > /root/.cka-16-node-uid
kubectl get node "$NODE" -o json | python3 -c 'import json,sys; print(json.dumps(json.load(sys.stdin)["spec"].get("taints",[]),sort_keys=True))' > /root/.cka-16-taints
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: dispatcher
spec:
  replicas: 2
  selector:
    matchLabels: {app: dispatcher}
  template:
    metadata:
      labels: {app: dispatcher}
    spec:
      nodeSelector:
        training.ckalab.io/pool: red
      affinity:
        nodeAffinity:
          requiredDuringSchedulingIgnoredDuringExecution:
            nodeSelectorTerms:
            - matchExpressions:
              - key: training.ckalab.io/zone
                operator: In
                values: [east]
      containers:
      - name: nginx
        image: nginx:alpine
EOF
