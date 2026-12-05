#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Only app=store selected" 'kubectl get networkpolicy store-ingress -n cka-lab -o json | python3 -c "import json,sys; p=json.load(sys.stdin)[\"spec\"]; assert p[\"podSelector\"][\"matchLabels\"]=={\"app\":\"store\"}"'
check "Only frontend allowed on TCP 80" 'kubectl get networkpolicy store-ingress -n cka-lab -o json | python3 -c "import json,sys; p=json.load(sys.stdin)[\"spec\"]; assert \"Ingress\" in p[\"policyTypes\"]; rules=p[\"ingress\"]; assert len(rules)==1; r=rules[0]; assert len(r[\"from\"])==1 and r[\"from\"][0][\"podSelector\"][\"matchLabels\"]=={\"app\":\"frontend\"} and \"namespaceSelector\" not in r[\"from\"][0]; assert len(r[\"ports\"])==1 and r[\"ports\"][0][\"port\"]==80 and r[\"ports\"][0].get(\"protocol\",\"TCP\")==\"TCP\""'
check "Store Service and Deployment preserved" 'kubectl get svc store -n cka-lab >/dev/null && test "$(kubectl get deploy store -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
echo "Score: $score/$total"
test "$score" -eq "$total"
