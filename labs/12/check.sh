#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Original quota preserved" 'test "$(kubectl get resourcequota workload-budget -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-12-quota-uid)"'
check "Quota limits unchanged" 'test "$(kubectl get resourcequota workload-budget -n cka-lab -o jsonpath="{.spec.hard.requests\\.cpu}")" = 400m && test "$(kubectl get resourcequota workload-budget -n cka-lab -o jsonpath="{.spec.hard.pods}")" = 2'
check "Two available replicas" 'test "$(kubectl get deploy frontend -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 2'
check "Image preserved" 'test "$(kubectl get deploy frontend -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
check "Requests corrected" 'kubectl get deployment frontend -n cka-lab -o json | python3 -c "import json,sys; r=json.load(sys.stdin)[\"spec\"][\"template\"][\"spec\"][\"containers\"][0][\"resources\"][\"requests\"]; assert r[\"cpu\"]==\"150m\" and r[\"memory\"]==\"128Mi\""'
echo "Score: $score/$total"
test "$score" -eq "$total"
