import json, subprocess
h=json.loads(subprocess.check_output(["kubectl","get","resourcequota","guard-budget","-n","cka-lab","-o","json"]))["spec"]["hard"]
assert h.get("pods")=="3" and h.get("requests.cpu")=="600m" and h.get("requests.memory")=="512Mi"
