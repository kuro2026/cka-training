#!/usr/bin/env bash
set -euo pipefail
command -v helm >/dev/null
helm create /root/ops-chart >/dev/null
python3 - <<'PY'
from pathlib import Path
p=Path('/root/ops-chart/values.yaml')
s=p.read_text().replace('tag: ""','tag: "broken-tag"',1)
p.write_text(s)
p=Path('/root/ops-chart/templates/service.yaml')
s=p.read_text().replace('targetPort: http','targetPort: 81',1)
assert 'targetPort: 81' in s
p.write_text(s)
PY
helm install operations /root/ops-chart -n cka-lab >/dev/null
