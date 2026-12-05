#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Original Deployment retained" 'test "$(kubectl get deploy catalog -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-21-deploy-uid)"'
check "Original Service retained" 'test "$(kubectl get svc catalog -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-21-service-uid)"'
check "Three available backend replicas" 'test "$(kubectl get deploy catalog -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 3'
check "Original image retained" 'test "$(kubectl get deploy catalog -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
check "Service selector and ports" 'test "$(kubectl get svc catalog -n cka-lab -o jsonpath="{.spec.selector.app}")" = catalog && test "$(kubectl get svc catalog -n cka-lab -o jsonpath="{.spec.ports[0].port}")" = 8080 && test "$(kubectl get svc catalog -n cka-lab -o jsonpath="{.spec.ports[0].targetPort}")" = 80'
check "Readiness probe restored" 'test "$(kubectl get deploy catalog -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].readinessProbe.httpGet.path}")" = / && test "$(kubectl get deploy catalog -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].readinessProbe.httpGet.port}")" = 80'
check "NetworkPolicy follows least privilege" 'python3 labs/21/policy_check.py'
check "Frontend can use backend Service" 'timeout 15 kubectl exec -n cka-lab frontend -- wget -qO- -T 5 http://catalog:8080/ | grep -qi nginx'
echo "Score: $score/$total"
test "$score" -eq "$total"
