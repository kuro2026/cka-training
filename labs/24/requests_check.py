import json, subprocess
c=json.loads(subprocess.check_output(["kubectl","get","deployment","guard","-n","cka-lab","-o","json"]))["spec"]["template"]["spec"]["containers"][0]
assert c["resources"]["requests"]=={"cpu":"100m","memory":"128Mi"}
