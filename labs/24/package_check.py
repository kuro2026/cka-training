from pathlib import Path
import tarfile

chart = Path("/root/guard-chart")
fields = {}
for line in (chart / "Chart.yaml").read_text().splitlines():
    if ":" in line and not line.lstrip().startswith("#") and not line.startswith(" "):
        key, value = line.split(":", 1)
        fields[key.strip()] = value.strip().strip('"').strip("'")

name, version = fields["name"], fields["version"]
package = Path("/root") / f"{name}-{version}.tgz"
assert package.is_file()
with tarfile.open(package, "r:gz") as archive:
    for part in ("Chart.yaml", "values.yaml", "templates/deployment.yaml", "templates/service.yaml"):
        stored = archive.extractfile(f"{name}/{part}").read()
        assert stored == (chart / part).read_bytes()
