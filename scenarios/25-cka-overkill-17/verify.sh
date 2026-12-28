#!/usr/bin/env bash
set -euo pipefail
if [[ "$(cat /tmp/cka-overkill-state 2>/dev/null || true)" != READY ]]; then
  echo 'El escenario no terminó de prepararse.'
  [ -f /tmp/cka-overkill-setup.log ] && tail -25 /tmp/cka-overkill-setup.log
  exit 1
fi
python3 /root/cka-overkill-17/check.py | tee /tmp/cka-overkill-result.txt
grep -q '^RESULTADO LOCAL: 100/100 puntos' /tmp/cka-overkill-result.txt && exit 0
echo 'Quedan tareas sin cumplir. Revisá el puntaje.'
exit 1
