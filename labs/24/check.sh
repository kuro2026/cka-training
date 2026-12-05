#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Existing Helm release upgraded" 'helm status guard -n cka-lab | grep -q "STATUS: deployed" && test "$(helm list -n cka-lab -o json | python3 -c "import json,sys; print(next(x[\"revision\"] for x in json.load(sys.stdin) if x[\"name\"]==\"guard\"))")" -ge 2'
check "Quota unchanged" 'test "$(kubectl get resourcequota guard-budget -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-24-quota-uid)" && python3 labs/24/quota_check.py'
check "Three available Pods" 'test "$(kubectl get deploy guard -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 3'
check "Correct workload image" 'test "$(kubectl get deploy guard -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
check "Requests exactly as specified" 'python3 labs/24/requests_check.py'
check "Service name and port mapping" 'test "$(kubectl get svc guard -n cka-lab -o jsonpath="{.spec.type}")" = ClusterIP && test "$(kubectl get svc guard -n cka-lab -o jsonpath="{.spec.ports[0].port}")" = 8080 && test "$(kubectl get svc guard -n cka-lab -o jsonpath="{.spec.ports[0].targetPort}")" = 80'
check "HTTP works through Service" 'timeout 15 kubectl exec -n cka-lab deploy/guard -- wget -qO- -T 5 http://guard:8080/ | grep -qi nginx'
check "Package contains corrected Chart" 'python3 labs/24/package_check.py'
echo "Score: $score/$total"
test "$score" -eq "$total"
