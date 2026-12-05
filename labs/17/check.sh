#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Scheduler manifest no longer references missing kubeconfig" 'test -f /etc/kubernetes/manifests/kube-scheduler.yaml && ! grep -q scheduler-broken.conf /etc/kubernetes/manifests/kube-scheduler.yaml'
check "Scheduler static Pod ready" 'kubectl get pods -n kube-system -l component=kube-scheduler -o json | python3 -c "import json,sys; a=json.load(sys.stdin)[\"items\"]; assert a and any(any(c.get(\"ready\") for c in p.get(\"status\",{}).get(\"containerStatuses\",[])) for p in a)"'
check "Scheduling resumed" 'test "$(kubectl get deploy scheduling-proof -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 1'
check "Workload image preserved" 'test "$(kubectl get deploy scheduling-proof -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
echo "Score: $score/$total"
test "$score" -eq "$total"
