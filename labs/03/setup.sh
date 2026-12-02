#!/bin/bash
set -euo pipefail
kubectl create deployment web -n cka-lab --image=nginx:alpine
kubectl expose deployment web -n cka-lab --port=80 --target-port=81
kubectl patch svc web -n cka-lab -p '{"spec":{"selector":{"app":"wrong"}}}' 
