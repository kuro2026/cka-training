import json, subprocess
p=json.loads(subprocess.check_output(["kubectl","get","pods","-n","kube-system","-l","component=kube-scheduler","-o","json"]))["items"]
assert p and any(c.get("ready") for pod in p for c in pod.get("status",{}).get("containerStatuses",[]))
