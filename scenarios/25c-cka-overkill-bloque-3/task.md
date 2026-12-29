# CKA OVERKILL — BLOCK 3 · QUESTIONS 10–13

**4 practical tasks · 24 points · 44-minute suggested time**

## General instructions

Run `cat /tmp/cka-overkill-state` on `controlplane`; the output must be `READY`. If setup fails, inspect `/tmp/cka-overkill-setup.log`.

The cluster is deliberately misconfigured and is **disposable**. You may consult official Kubernetes documentation, `kubectl`, `helm`, `kubeadm`, and Linux diagnostic tools.

**Restrictions for all tasks:** Do not use `kubeadm reset`, change etcd or kube-apiserver, delete namespaces, bypass admission control, modify resource quotas, or destroy persistent data. Additional restrictions are specified per task.

Tasks can be solved in any order except **Task 17, which must be activated last**. This is a practice evaluation, not an official CKA exam.

---

## 10 — Cluster DNS and headless Service · 5 points · 9 min

In `overkill-dns`, repair the DNS behavior of Pod `dns-client` and existing headless Service `cache-headless` for StatefulSet `cache`. A lookup from `dns-client` must resolve `cache-0.cache-headless.overkill-dns.svc.cluster.local`. Preserve `clusterIP: None` and ensure the Service selects the correct Pods. You may recreate `dns-client`, but not the `cache` StatefulSet. Do not modify cluster-wide CoreDNS or Service `kube-dns`.

---

## 11 — Persistent storage and data preservation · 8 points · 14 min

In `overkill-storage`, bind PVC `record-pvc` to existing PV `overkill-record-pv` using **1Gi**, **ReadWriteOnce**, StorageClass `manual`, with PV reclaim policy `Retain`. Deployment `record` must have **1 available replica** of `busybox:1.36`, mounting the volume at `/data`. File `/data/record.txt` must remain readable and contain `KEEP-OVERKILL-RECORD`. Do not delete the PV, erase existing data, change the image or reclaim policy. Recreating the PVC is allowed only if immutable fields require it.

---

## 12 — Gateway API HTTPRoute matching · 6 points · 12 min

Repair HTTPRoute `edge-routes` in `overkill-gateway` using `/root/cka-overkill-17/fixtures/httproute.yaml`. Associate it with Gateway `edge`, listener `http`, hostname `app.overkill.test`. Route path prefix `/api/admin` **with exact header `x-team: ops`** to Service `admin:9090`; `/api` to `api:8080`; and `/` to `web:80`. Apply the repaired route; do not change the backend Services or replace it with Ingress. If no Gateway controller is installed, verify the API object without claiming successful live traffic routing.

---

## 13 — TLS Ingress with multiple paths · 5 points · 9 min

In namespace `overkill-ingress`, repair Ingress `console` for host `console.overkill.test` using `ingressClassName: nginx` and existing TLS Secret `console-tls`. Prefix `/api` must route to Service `api`, port **8080**; prefix `/` to Service `ui`, port **80**. Preserve application images and TLS material. If there is no Ingress controller, verify the API configuration without claiming external HTTP access.

---

Progress: `python3 /root/cka-overkill-17/check.py`.
The Killercoda **CHECK** button verifies only Tasks 10–13.
