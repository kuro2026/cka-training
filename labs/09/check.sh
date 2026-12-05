#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Deployment has three available replicas" 'test "$(kubectl get deploy receipt -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 3'
check "Image preserved" 'test "$(kubectl get deploy receipt -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
check "Service selects the workload" 'test "$(kubectl get svc receipt -n cka-lab -o jsonpath="{.spec.selector.app}")" = receipt'
check "Service port 8080 targets port 80" 'test "$(kubectl get svc receipt -n cka-lab -o jsonpath="{.spec.ports[0].port}")" = 8080 && test "$(kubectl get svc receipt -n cka-lab -o jsonpath="{.spec.ports[0].targetPort}")" = 80'
check "HTTP readiness is healthy" 'kubectl get deploy receipt -n cka-lab -o json | python3 -c "import json,sys; x=json.load(sys.stdin)[\"spec\"][\"template\"][\"spec\"][\"containers\"][0][\"readinessProbe\"][\"httpGet\"]; assert x[\"path\"]==\"/\" and x[\"port\"] in (80,\"http\")"'
check "Traffic reaches nginx through the Service" 'timeout 12 kubectl exec -n cka-lab deploy/receipt -- wget -qO- -T 4 http://receipt:8080/ | grep -qi nginx'
echo "Score: $score/$total"
test "$score" -eq "$total"
