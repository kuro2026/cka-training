#!/usr/bin/env bash
set -euo pipefail
if [ -f /tmp/cka-lab-failed ]; then cat /tmp/cka-lab-failed; exit 1; fi
if [ ! -f /tmp/cka-lab-ready ]; then echo "Scenario setup is still in progress. Try again shortly."; exit 1; fi
cd /root/cka-training
if [ -f /root/cka-validation-admin.conf ]; then export KUBECONFIG=/root/cka-validation-admin.conf; fi
bash labs/07/check.sh | tee /tmp/cka-last-result
! grep -q '^FAIL:' /tmp/cka-last-result
