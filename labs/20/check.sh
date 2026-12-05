#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Base untouched" '(cd /root/cka-overlays/base && sha256sum -c /root/.cka-20-base-shas)'
check "Kustomize overlay builds" 'kubectl kustomize /root/cka-overlays/prod >/dev/null'
check "Overlay renders exact intended resources" 'kubectl kustomize /root/cka-overlays/prod | python3 -c "import sys; t=sys.stdin.read(); assert \"namespace: cka-lab\" in t and \"name: prod-web\" in t and \"replicas: 3\" in t and \"nginx:alpine\" in t and \"port: 8080\" in t"'
check "Three available replicas in correct namespace" 'test "$(kubectl get deploy prod-web -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 3'
check "Correct image and Service ports" 'test "$(kubectl get deploy prod-web -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine && test "$(kubectl get svc prod-web -n cka-lab -o jsonpath="{.spec.ports[0].port}")" = 8080 && test "$(kubectl get svc prod-web -n cka-lab -o jsonpath="{.spec.ports[0].targetPort}")" = 80'
echo "Score: $score/$total"
test "$score" -eq "$total"
