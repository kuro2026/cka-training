#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Original kube-dns Service preserved" 'test "$(kubectl get svc kube-dns -n kube-system -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-18-dns-uid)"'
check "kube-dns selector restored" 'test "$(kubectl get svc kube-dns -n kube-system -o json | python3 -c "import json,sys;print(json.dumps(json.load(sys.stdin)[\"spec\"][\"selector\"],sort_keys=True))")" = "$(cat /root/.cka-18-dns-selector)"'
check "Client identity and image retained" 'test "$(kubectl get pod client -n cka-lab -o jsonpath="{.spec.containers[0].image}")" = busybox:1.36'
check "Client uses cluster-first DNS" 'test "$(kubectl get pod client -n cka-lab -o jsonpath="{.spec.dnsPolicy}")" = ClusterFirst'
check "No custom broken nameserver" 'kubectl get pod client -n cka-lab -o json | python3 -c "import json,sys; p=json.load(sys.stdin)[\"spec\"]; assert \"192.0.2.1\" not in p.get(\"dnsConfig\",{}).get(\"nameservers\",[])"'
check "Cluster DNS resolves inside client" 'timeout 15 kubectl exec -n cka-lab client -- nslookup kubernetes.default.svc.cluster.local'
echo "Score: $score/$total"
test "$score" -eq "$total"
