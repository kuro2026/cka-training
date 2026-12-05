#!/usr/bin/env bash
set -u
score=0
total=0
check() {
  total=$((total+1))
  if bash -c "$2" >/dev/null 2>&1; then echo "PASS: $1"; score=$((score+1)); else echo "FAIL: $1"; fi
}

check "Original node preserved" 'test "$(kubectl get node "$(cat /root/.cka-16-node-name)" -o jsonpath="{.metadata.uid}")" = "$(cat /root/.cka-16-node-uid)"'
check "Node labels preserved" 'test "$(kubectl get node "$(cat /root/.cka-16-node-name)" -o jsonpath="{.metadata.labels.training\\.ckalab\\.io/pool}")" = blue && test "$(kubectl get node "$(cat /root/.cka-16-node-name)" -o jsonpath="{.metadata.labels.training\\.ckalab\\.io/zone}")" = west'
check "Node taints unchanged" 'test "$(kubectl get node "$(cat /root/.cka-16-node-name)" -o json | python3 -c "import json,sys; print(json.dumps(json.load(sys.stdin)[\"spec\"].get(\"taints\",[]),sort_keys=True))")" = "$(cat /root/.cka-16-taints)"'
check "Two replicas available" 'test "$(kubectl get deploy dispatcher -n cka-lab -o jsonpath="{.status.availableReplicas}")" = 2'
check "Correct nodeSelector and affinity" 'kubectl get deploy dispatcher -n cka-lab -o json | python3 -c "import json,sys; p=json.load(sys.stdin)[\"spec\"][\"template\"][\"spec\"]; assert p.get(\"nodeSelector\",{}).get(\"training.ckalab.io/pool\")==\"blue\"; a=p.get(\"affinity\",{}).get(\"nodeAffinity\",{}).get(\"requiredDuringSchedulingIgnoredDuringExecution\",{}).get(\"nodeSelectorTerms\",[]); assert any(any(e.get(\"key\")==\"training.ckalab.io/zone\" and \"west\" in e.get(\"values\",[]) for e in t.get(\"matchExpressions\",[])) for t in a)"'
check "Original container image" 'test "$(kubectl get deploy dispatcher -n cka-lab -o jsonpath="{.spec.template.spec.containers[0].image}")" = nginx:alpine'
echo "Score: $score/$total"
test "$score" -eq "$total"
