#!/bin/bash
set -euo pipefail
kubectl cordon "$(kubectl get nodes -l node-role.kubernetes.io/control-plane -o jsonpath='{.items[0].metadata.name}')"
