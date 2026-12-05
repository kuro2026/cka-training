#!/usr/bin/env bash
set -euo pipefail
command -v helm >/dev/null
helm create /root/guard-chart >/dev/null
python3 - <<'PY'
from pathlib import Path
p=Path('/root/guard-chart/values.yaml')
s=p.read_text()
assert 'replicaCount: 1' in s
assert 'tag: ""' in s
assert 'resources: {}' in s
s=s.replace('replicaCount: 1','replicaCount: 3',1)
s=s.replace('tag: ""','tag: "1.25"',1)
s=s.replace('  port: 80\n','  port: 8080\n',1)
s=s.replace('resources: {}','resources:\n  requests:\n    cpu: 500m\n    memory: 256Mi',1)
p.write_text(s)
p=Path('/root/guard-chart/templates/service.yaml')
s=p.read_text()
assert 'targetPort: http' in s
p.write_text(s.replace('targetPort: http','targetPort: 81',1))
PY
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: v1
kind: ResourceQuota
metadata:
  name: guard-budget
spec:
  hard:
    pods: "3"
    requests.cpu: "600m"
    requests.memory: 512Mi
EOF
kubectl get resourcequota guard-budget -n cka-lab -o jsonpath='{.metadata.uid}' > /root/.cka-24-quota-uid
helm install guard /root/guard-chart -n cka-lab >/dev/null
