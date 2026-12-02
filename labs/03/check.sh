#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check Selector 'test "$(kubectl -n cka-lab get svc web -o jsonpath='"'"'{.spec.selector.app}'"'"')" = web'
check 'Target port' 'test "$(kubectl -n cka-lab get svc web -o jsonpath='"'"'{.spec.ports[0].targetPort}'"'"')" = 80'
check 'Ready endpoint' 'test -n "$(kubectl -n cka-lab get endpoints web -o jsonpath='"'"'{.subsets[0].addresses[0].ip}'"'"')"'
echo "Score: $score/3 ($((score*100/3))%)"
