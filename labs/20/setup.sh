#!/usr/bin/env bash
set -euo pipefail
mkdir -p /root/cka-overlays/base /root/cka-overlays/prod
cat > /root/cka-overlays/base/kustomization.yaml <<'EOF'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
- deployment.yaml
- service.yaml
EOF
cat > /root/cka-overlays/base/deployment.yaml <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web
spec:
  replicas: 1
  selector:
    matchLabels: {app: web}
  template:
    metadata:
      labels: {app: web}
    spec:
      containers:
      - name: nginx
        image: nginx:1.25
        ports:
        - containerPort: 80
EOF
cat > /root/cka-overlays/base/service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: web
spec:
  type: ClusterIP
  selector: {app: web}
  ports:
  - port: 80
    targetPort: 80
EOF
cat > /root/cka-overlays/prod/kustomization.yaml <<'EOF'
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
- ../base
namespace: default
namePrefix: dev-
replicas:
- name: web
  count: 1
images:
- name: nginx
  newTag: latest
EOF
(cd /root/cka-overlays/base && sha256sum kustomization.yaml deployment.yaml service.yaml) > /root/.cka-20-base-shas
