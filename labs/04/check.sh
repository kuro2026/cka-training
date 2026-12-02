#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check Replicas 'test "$(kubectl -n cka-lab get deploy api -o jsonpath='"'"'{.spec.replicas}'"'"')" = 2'
check Available 'test "$(kubectl -n cka-lab get deploy api -o jsonpath='"'"'{.status.availableReplicas}'"'"')" = 2'
check 'Probe port' 'test "$(kubectl -n cka-lab get deploy api -o jsonpath='"'"'{.spec.template.spec.containers[0].readinessProbe.httpGet.port}'"'"')" = 80'
echo "Score: $score/3 ($((score*100/3))%)"
