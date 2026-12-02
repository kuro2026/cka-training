#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check 'Chart exists' 'test -f /root/delivery-chart/Chart.yaml'
check Release 'helm status delivery -n cka-lab'
check Replicas 'test "$(kubectl -n cka-lab get deploy delivery -o jsonpath='"'"'{.spec.replicas}'"'"')" = 2'
check Service 'test "$(kubectl -n cka-lab get svc delivery -o jsonpath='"'"'{.spec.ports[0].port}'"'"')" = 80'
check Package 'compgen -G "/root/delivery-chart-*.tgz"'
echo "Score: $score/5 ($((score*100/5))%)"
