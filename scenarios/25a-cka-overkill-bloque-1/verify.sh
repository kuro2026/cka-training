#!/usr/bin/env bash
set -euo pipefail
if [[ "$(cat /tmp/cka-overkill-state 2>/dev/null || true)" != READY ]]; then
  echo 'El escenario no terminó de prepararse.'
  [ -f /tmp/cka-overkill-setup.log ] && tail -25 /tmp/cka-overkill-setup.log
  exit 1
fi
python3 /root/cka-overkill-17/check.py | tee /tmp/cka-overkill-result.txt
status=0
for q in 01 02 03 04 05; do
  if grep -qE "^${q}\. OK \[" /tmp/cka-overkill-result.txt; then
    echo "PASS ${q}"
  else
    echo "PENDIENTE ${q}"
    status=1
  fi
done
exit "$status"
