#!/usr/bin/env bash
set -euo pipefail
kubectl -n cka-lab apply -f - <<'EOF'
apiVersion: batch/v1
kind: CronJob
metadata:
  name: snapshot
spec:
  schedule: "0 * * * *"
  suspend: true
  concurrencyPolicy: Forbid
  jobTemplate:
    spec:
      template:
        spec:
          restartPolicy: Never
          containers:
          - name: snapshot
            image: busybox:1.36
            command: [sh, -c, "echo FAILED; exit 7"]
EOF
