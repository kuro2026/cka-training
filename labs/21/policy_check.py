import json, subprocess
p=json.loads(subprocess.check_output(["kubectl","-n","cka-lab","get","networkpolicy","catalog-ingress","-o","json"]))["spec"]
assert p["podSelector"].get("matchLabels")=={"app":"catalog"}
assert "Ingress" in p.get("policyTypes",[])
assert len(p.get("ingress",[]))==1
rule=p["ingress"][0]
assert len(rule.get("from",[]))==1
peer=rule["from"][0]
assert peer.get("podSelector",{}).get("matchLabels")=={"app":"frontend"}
assert "namespaceSelector" not in peer and "ipBlock" not in peer
assert len(rule.get("ports",[]))==1
port=rule["ports"][0]
assert port.get("port")==80 and port.get("protocol","TCP")=="TCP"
