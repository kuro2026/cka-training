from pathlib import Path
import tarfile
import subprocess
import yaml
chart=Path("/root/guard-chart")
meta=yaml.safe_load((chart/"Chart.yaml").read_text())
name=meta["name"]
version=meta["version"]
package=Path("/root")/(f"{name}-{version}.tgz")
assert package.is_file()
with tarfile.open(package,"r:gz") as t:
    for part in ("Chart.yaml","values.yaml","templates/deployment.yaml","templates/service.yaml"):
        stored=t.extractfile(f"{name}/{part}").read()
        assert stored==(chart/part).read_bytes()
