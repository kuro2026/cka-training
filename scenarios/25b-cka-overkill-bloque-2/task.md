# CKA OVERKILL — BLOCK 2 · QUESTIONS 06–09

**4 practical tasks · 25 points · 47-minute suggested time**

## General instructions

Run `cat /tmp/cka-overkill-state` on `controlplane`; the output must be `READY`. If setup fails, inspect `/tmp/cka-overkill-setup.log`.

The cluster is deliberately misconfigured and is **disposable**. You may consult official Kubernetes documentation, `kubectl`, `helm`, `kubeadm`, and Linux diagnostic tools.

**Restrictions for all tasks:** Do not use `kubeadm reset`, change etcd or kube-apiserver, delete namespaces, bypass admission control, modify resource quotas, or destroy persistent data. Additional restrictions are specified per task.

Tasks can be solved in any order except **Task 17, which must be activated last**. This is a practice evaluation, not an official CKA exam.

---

## 06 — Helm release, quota and rendering · 7 points · 15 min

In `overkill-helm`, upgrade the **existing** Helm release `relay` from chart `/root/cka-overkill-17/charts/relay`. Do not uninstall it. Deployment `relay` must have **3 available replicas** of `nginx:alpine`, each requesting exactly **100m CPU** and **128Mi memory**. Service `relay` must be `ClusterIP`, expose **8080**, forward to **80**, and respond over HTTP. Correct the chart's values and templates, confirm Helm status `deployed`, and package the corrected chart in `/root/cka-overkill-17/dist/`. Preserve ResourceQuota `relay-budget` and its current limits; do not bypass admission control.

---

## 07 — Kustomize overlay repair · 6 points · 12 min

Repair production overlay `/root/cka-overkill-17/kustomize/prod` without modifying `kustomize/base`. Applying the overlay must produce Deployment `prod-mosaic` in `overkill-kustomize` with **3 available replicas**, image `nginx:alpine`. Service `prod-mosaic` must be `ClusterIP`, expose **8080**, forward to **80**, and select the Deployment's Pods. Preserve name prefix `prod-`. Verify the render using `kubectl kustomize` and the live resources after `kubectl apply -k`.

---

## 08 — Deployment and Service traffic incident · 6 points · 10 min

In `overkill-traffic`, restore Deployment `shop` to **2 available replicas** using `nginx:alpine`. Existing Service `shop` must remain `ClusterIP`, listen on **8080**, select the application Pods and forward to Pod port **80**. An HTTP GET to `http://shop:8080/` from a `shop` Pod must return the nginx welcome page. Do not change resource names or delete and recreate the Deployment.

---

## 09 — NetworkPolicy ingress, egress and DNS · 6 points · 10 min

In `overkill-policy`, Pods are labelled `app=frontend`, `app=intruder`, and `app=backend`. Backend Pods must accept inbound **TCP/80** only from `frontend` Pods in the same namespace. Frontend Pods must be permitted to send traffic only to backend Pods on **TCP/80** and cluster DNS on **UDP/TCP 53**. Remove broader allowances, considering that NetworkPolicies are additive. Where the CNI enforces policies, `intruder` must not reach the backend over TCP/80. Do not change Pod labels or disable policies. If enforcement is unavailable, verify the intended policy specifications and report that limitation.

---

Progress: `python3 /root/cka-overkill-17/check.py`.
The Killercoda **CHECK** button verifies only Tasks 06–09.
