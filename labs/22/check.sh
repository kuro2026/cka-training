#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Original PV still exists" 'test "$(kubectl get pv ledger-pv -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-22-pv-uid)"'
check "Original StatefulSet still exists" 'test "$(kubectl get statefulset ledger -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-22-sts-uid)"'
check "Original headless Service retained" 'test "$(kubectl get svc ledger-headless -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-22-svc-uid)"'
check "PVC bound to original PV" 'test "$(kubectl get pvc ledger-pvc -n cka-lab -o jsonpath="{.status.phase}")" = Bound && test "$(kubectl get pvc ledger-pvc -n cka-lab -o jsonpath="{.spec.volumeName}")" = ledger-pv'
check "StatefulSet available" 'test "$(kubectl get statefulset ledger -n cka-lab -o jsonpath="{.status.readyReplicas}")" = 1'
check "Headless Service selects ledger" 'test "$(kubectl get svc ledger-headless -n cka-lab -o jsonpath="{.spec.clusterIP}")" = None && test "$(kubectl get svc ledger-headless -n cka-lab -o jsonpath="{.spec.selector.app}")" = ledger'
check "Data preserved" 'test "$(timeout 12 kubectl exec -n cka-lab ledger-0 -- cat /data/ledger-record.txt)" = KEEP-LEDGER-DATA'
check "Pod stable DNS works" 'timeout 15 kubectl exec -n cka-lab ledger-0 -- nslookup ledger-0.ledger-headless.cka-lab.svc.cluster.local'
echo "Score: $score/$total"
test "$score" -eq "$total"
