#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check 'List pods' 'kubectl auth can-i list pods -n cka-lab --as=auditor | grep -qx yes'
check 'Get pods' 'kubectl auth can-i get pods -n cka-lab --as=auditor | grep -qx yes'
check 'No secrets' 'kubectl auth can-i get secrets -n cka-lab --as=auditor | grep -qx no'
check 'No deletion' 'kubectl auth can-i delete pods -n cka-lab --as=auditor | grep -qx no'
check 'No other namespace' 'kubectl auth can-i list pods -n default --as=auditor | grep -qx no'
echo "Score: $score/5 ($((score*100/5))%)"
