#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Student kubeconfig reaches API" 'timeout 10 kubectl --kubeconfig=/root/.kube/config get --raw=/readyz | grep -q ok'
check "Scheduler manifest points to a real kubeconfig" '! grep -q scheduler-unusable.conf /etc/kubernetes/manifests/kube-scheduler.yaml'
check "Scheduler static Pod recovered" 'python3 labs/23/scheduler_check.py'
check "Deployment and Service identities preserved" 'test "$(kubectl get deploy gate -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-23-deploy-uid)" && test "$(kubectl get svc gate -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-23-svc-uid)"'
check "Two available replicas" 'test "$(kubectl get deploy gate -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 2'
check "Image preserved" 'test "$(kubectl get deploy gate -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
check "Service selector and ports restored" 'test "$(kubectl get svc gate -n cka-lab -o jsonpath="{.spec.selector.app}")" = gate && test "$(kubectl get svc gate -n cka-lab -o jsonpath="{.spec.ports[0].port}")" = 8080 && test "$(kubectl get svc gate -n cka-lab -o jsonpath="{.spec.ports[0].targetPort}")" = 80'
check "End-to-end Service HTTP works" 'timeout 15 kubectl exec -n cka-lab deploy/gate -- wget -qO- -T 5 http://gate:8080/ | grep -qi nginx'
echo "Score: $score/$total"
test "$score" -eq "$total"
