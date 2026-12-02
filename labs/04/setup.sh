#!/bin/bash
set -euo pipefail
kubectl create deployment api -n cka-lab --image=nginx:alpine --replicas=2
kubectl patch deployment api -n cka-lab --type=strategic -p '{"spec":{"template":{"spec":{"containers":[{"name":"nginx","readinessProbe":{"httpGet":{"path":"/missing","port":81}}}]}}}}' 
