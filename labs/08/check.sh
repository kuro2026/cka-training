#!/bin/bash
score=0
check(){ if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi; }
check Parent 'test "$(kubectl -n cka-lab get httproute edge -o jsonpath='"'"'{.spec.parentRefs[0].name}'"'"')" = edge'
check Hostname 'test "$(kubectl -n cka-lab get httproute edge -o jsonpath='"'"'{.spec.hostnames[0]}'"'"')" = app.example.test'
check Rules 'kubectl -n cka-lab get httproute edge -o json | python3 -c '"'"'import json,sys; r=json.load(sys.stdin)["spec"]["rules"]; assert all(any(any(m.get("path",{}).get("value")==p and m.get("path",{}).get("type","PathPrefix")=="PathPrefix" for m in x.get("matches",[])) and any(b["name"]==n and b.get("port")==80 for b in x.get("backendRefs",[])) for x in r) for p,n in [("/api","api"),("/","web")])'"'"' '
echo "Score: $score/3 ($((score*100/3))%)"
