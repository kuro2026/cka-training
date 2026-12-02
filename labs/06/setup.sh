#!/bin/bash
set -euo pipefail
kubectl run client -n cka-lab --image=busybox:1.36 --restart=Never --overrides='{"spec":{"dnsPolicy":"None","dnsConfig":{"nameservers":["192.0.2.1"]}}}' -- sleep 3600
