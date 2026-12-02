#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check 'API accessible' 'kubectl get --raw=/readyz'
check 'Node Ready' 'kubectl wait --for=condition=Ready nodes --all --timeout=10s'
echo "Score: $score/2 ($((score*100/2))%)"
