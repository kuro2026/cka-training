#!/bin/bash
set -euo pipefail
command -v helm >/dev/null || { echo "Helm required in environment"; exit 1; }
