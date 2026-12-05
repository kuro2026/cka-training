#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Schedule corrected" 'test "$(kubectl get cronjob snapshot -n cka-lab -o jsonpath="{.spec.schedule}")" = "*/5 * * * *"'
check "CronJob enabled" 'test "$(kubectl get cronjob snapshot -n cka-lab -o jsonpath="{.spec.suspend}")" = false'
check "Concurrency remains Forbid" 'test "$(kubectl get cronjob snapshot -n cka-lab -o jsonpath="{.spec.concurrencyPolicy}")" = Forbid'
check "Image preserved" 'test "$(kubectl get cronjob snapshot -n cka-lab -o jsonpath="{.spec.jobTemplate.spec.template.spec.containers[0].image}")" = busybox:1.36'
check "An immediate Job succeeds and prints marker" 'kubectl delete job cka-15-validation -n cka-lab --ignore-not-found --wait=true >/dev/null && kubectl create job cka-15-validation --from=cronjob/snapshot -n cka-lab >/dev/null && kubectl wait -n cka-lab --for=condition=complete job/cka-15-validation --timeout=60s >/dev/null && test "$(kubectl logs -n cka-lab job/cka-15-validation | tr -d "\r")" = SNAPSHOT_OK'
echo "Score: $score/$total"
test "$score" -eq "$total"
