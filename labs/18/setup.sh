#!/usr/bin/env bash
set -euo pipefail
kubectl -n kube-system get svc kube-dns >/dev/null
kubectl -n kube-system get svc kube-dns -o json | python3 -c 'import json,sys; print(json.dumps(json.load(sys.stdin)["spec"]["selector"],sort_keys=True))' > /root/.cka-18-dns-selector
kubectl -n kube-system get svc kube-dns -o jsonpath='{.metadata.uid}' > /root/.cka-18-dns-uid
kubectl -n kube-system patch svc kube-dns --type=json -p='[{"op":"replace","path":"/spec/selector","value":{"training.ckalab.io/dns":"broken"}}]'
kubectl run client -n cka-lab --image=busybox:1.36 --restart=Never --overrides='{"spec":{"dnsPolicy":"None","dnsConfig":{"nameservers":["192.0.2.1"]}}}' -- sleep 3600
