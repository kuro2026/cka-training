#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Release deployed in cka-lab" 'helm status operations -n cka-lab | grep -q "STATUS: deployed"'
check "Release upgraded (not reinstalled)" 'test "$(helm list -n cka-lab -o json | python3 -c "import json,sys; a=json.load(sys.stdin); print(next(x[\"revision\"] for x in a if x[\"name\"]==\"operations\"))")" -ge 2'
check "Three available Pods" 'test "$(kubectl get deploy operations -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 3'
check "Correct image" 'test "$(kubectl get deploy operations -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
check "Correct Service ports" 'test "$(kubectl get svc operations -n cka-lab -o jsonpath="{.spec.ports[0].port}")" = 8080 && test "$(kubectl get svc operations -n cka-lab -o jsonpath="{.spec.ports[0].targetPort}")" = 80'
check "Chart package is current" 'p=/root/ops-chart-0.1.0.tgz; test -f "$p" && cmp -s /root/ops-chart/values.yaml <(tar -xOzf "$p" ops-chart/values.yaml) && cmp -s /root/ops-chart/templates/service.yaml <(tar -xOzf "$p" ops-chart/templates/service.yaml)'
check "Service actually serves HTTP" 'timeout 12 kubectl exec -n cka-lab deploy/operations -- wget -qO- -T 4 http://operations:8080/ | grep -qi nginx'
echo "Score: $score/$total"
test "$score" -eq "$total"
