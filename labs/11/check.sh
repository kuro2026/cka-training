#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Get Pods in cka-lab" 'test "$(kubectl auth can-i get pods -n cka-lab --as=analyst)" = yes'
check "List Pods in cka-lab" 'test "$(kubectl auth can-i list pods -n cka-lab --as=analyst)" = yes'
check "Get ConfigMaps in cka-audit" 'test "$(kubectl auth can-i get configmaps -n cka-audit --as=analyst)" = yes'
check "List ConfigMaps in cka-audit" 'test "$(kubectl auth can-i list configmaps -n cka-audit --as=analyst)" = yes'
check "Secrets forbidden" 'test "$(kubectl auth can-i get secrets -n cka-lab --as=analyst)" = no'
check "Pod deletion forbidden" 'test "$(kubectl auth can-i delete pods -n cka-lab --as=analyst)" = no'
check "No Pod list access in cka-audit" 'test "$(kubectl auth can-i list pods -n cka-audit --as=analyst)" = no'
check "No ConfigMap list access in default" 'test "$(kubectl auth can-i list configmaps -n default --as=analyst)" = no'
echo "Score: $score/$total"
test "$score" -eq "$total"
