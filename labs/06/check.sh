#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check 'Pod Ready' 'kubectl -n cka-lab wait --for=condition=Ready pod/client --timeout=15s'
check 'DNS works' 'timeout 15 kubectl -n cka-lab exec client -- nslookup kubernetes.default.svc.cluster.local'
echo "Score: $score/2 ($((score*100/2))%)"
