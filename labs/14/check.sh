#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Gateway kept intact" 'test "$(kubectl get gateway edge -n cka-lab -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-14-gateway-uid)" && test "$(kubectl get gateway edge -n cka-lab -o jsonpath="{.spec.gatewayClassName}")" = lab-class'
check "Parent and hostname correct" 'kubectl get httproute edge -n cka-lab -o json | python3 -c "import json,sys; s=json.load(sys.stdin)[\"spec\"]; assert s[\"hostnames\"]==[\"app.example.test\"]; assert any(x[\"name\"]==\"edge\" for x in s[\"parentRefs\"])"'
check "Three distinct route matches and backends" 'kubectl get httproute edge -n cka-lab -o json | python3 -c "import json,sys; r=json.load(sys.stdin)[\"spec\"][\"rules\"]; ok=set(); [ok.add((m[\"path\"][\"value\"], b[\"name\"], b[\"port\"])) for rule in r for m in rule.get(\"matches\",[]) for b in rule.get(\"backendRefs\",[]) if m.get(\"path\",{}).get(\"type\")==\"PathPrefix\"]; assert {(\"/api/admin\",\"admin\",9090),(\"/api\",\"api\",80),(\"/\",\"web\",80)} <= ok"'
check "Admin route requires header match" 'kubectl get httproute edge -n cka-lab -o json | python3 -c "import json,sys; r=json.load(sys.stdin)[\"spec\"][\"rules\"]; assert any(any(m.get(\"path\",{}).get(\"value\")==\"/api/admin\" and any(h.get(\"name\",\"\").lower()==\"x-team\" and h.get(\"value\")==\"platform\" for h in m.get(\"headers\",[])) for m in rule.get(\"matches\",[])) and any(b.get(\"name\")==\"admin\" and b.get(\"port\")==9090 for b in rule.get(\"backendRefs\",[])) for rule in r)"'
echo "Score: $score/$total"
test "$score" -eq "$total"
