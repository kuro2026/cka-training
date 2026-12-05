#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Original PV not recreated" 'test "$(kubectl get pv archive-manual-pv -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-10-pv-uid)"'
check "PVC bound to required PV" 'test "$(kubectl get pvc archive-claim -n cka-lab -o jsonpath="{.spec.volumeName}")" = archive-manual-pv && test "$(kubectl get pvc archive-claim -n cka-lab -o jsonpath="{.status.phase}")" = Bound'
check "Archive Deployment available" 'test "$(kubectl get deploy archive -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 1'
check "Data mounted and readable" 'test "$(timeout 10 kubectl exec -n cka-lab deploy/archive -- cat /backup/record.txt)" = ckalab-keep-me'
echo "Score: $score/$total"
test "$score" -eq "$total"
