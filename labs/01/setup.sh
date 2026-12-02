#!/bin/bash
set -euo pipefail
cp /etc/kubernetes/admin.conf /root/cka-admin-backup.conf
mkdir -p /root/.kube
cp /etc/kubernetes/admin.conf /root/.kube/config
kubectl config set-cluster "$(kubectl config view --minify -o jsonpath='{.clusters[0].name}')" --server=https://127.0.0.1:16443
