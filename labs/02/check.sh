#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check 'Control plane schedulable' 'test "$(kubectl get nodes -l node-role.kubernetes.io/control-plane -o jsonpath='"'"'{.items[0].spec.unschedulable}'"'"')" != true'
echo "Score: $score/1 ($((score*100/1))%)"
