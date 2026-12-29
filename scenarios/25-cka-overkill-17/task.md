# CKA OVERKILL — FULL EXAM SIMULATION

**17 practical tasks · 100 points · 150-minute challenge**

## General instructions

Run `cat /tmp/cka-overkill-state` on `controlplane`; the output must be `READY`. If setup fails, inspect `/tmp/cka-overkill-setup.log`.

The cluster is deliberately misconfigured and is **disposable**. You may consult official Kubernetes documentation, `kubectl`, `helm`, `kubeadm`, and Linux diagnostic tools.

**Restrictions for all tasks:** Do not use `kubeadm reset`, change etcd or kube-apiserver, delete namespaces, bypass admission control, modify resource quotas, or destroy persistent data. Additional restrictions are specified per task.

Tasks can be solved in any order except **Task 17, which must be activated last**. This is a practice evaluation, not an official CKA exam.

---

## 01 — Administrative kubeconfig recovery · 5 points · 8 min

On node `controlplane`, restore API access through `/root/cka-overkill-17/fixtures/client.conf`. The command `kubectl --kubeconfig=/root/cka-overkill-17/fixtures/client.conf get nodes` must succeed. Preserve the existing kubeadm administrative credentials, certificates, and unrelated contexts. Verify the effective API server endpoint. Do not modify etcd or kube-apiserver, regenerate PKI, or reset kubeadm.

---

## 02 — Least-privilege RBAC · 6 points · 9 min

In namespace `overkill-rbac`, repair ServiceAccount `auditor`, Role `pod-reader`, and RoleBinding `auditor-binding`. Grant `get`, `list`, and `watch` on Pods and `get` on `pods/log` in this namespace only. The identity must not read Secrets, create or delete Pods, or access Pods in other namespaces. Verify both allowed and denied operations through ServiceAccount impersonation. Do not grant a ClusterRoleBinding, `edit`, or `cluster-admin`.

---

## 03 — Node selection and anti-affinity · 6 points · 10 min

Deployment `dispatcher` in namespace `overkill-sched` is not meeting availability requirements. Restore **3 available replicas** running `nginx:alpine`. All replicas must run on nodes labelled `overkill.io/pool=blue`, and the scheduling rules must permit three replicas even when only one matching node exists. Preserve the Deployment, image, node labels and taints; do not reduce replica count.

---

## 04 — Rollout recovery and voluntary disruptions · 6 points · 10 min

Deployment `payments` in `overkill-rollout` has a failed rollout. Use its revision history to restore **3 available replicas** with image `nginx:alpine`. Repair the existing PodDisruptionBudget `payments-budget` so voluntary evictions require at least **2 healthy Pods**. Verify the rollout completes. Preserve the Deployment, its selector, and the rollout history; do not delete or recreate it. Note: a PDB governs voluntary evictions, not the Deployment rollout controller.

---

## 05 — ConfigMap content, Secret reference and probes · 5 points · 10 min

In `overkill-config`, repair Deployment `profile` to reach **2 available replicas** of `nginx:alpine`. HTTP GET `http://<POD_IP>/` must return content containing `PROFILE-OVERKILL-OK`, served from the existing ConfigMap `profile-page`. Every application container must populate environment variable `APP_TOKEN` using `secretKeyRef` to Secret `profile-auth`, key `token`. HTTP health probes must target nginx's actual listening port. Do not replace the ConfigMap or Secret or hardcode the token.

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

## 14 — HPA resource requests and PDB · 5 points · 8 min

In `overkill-autoscale`, repair Deployment `scale-web`, HorizontalPodAutoscaler `scale-web`, and PodDisruptionBudget `scale-budget`. Each application container must request exactly **100m CPU** and **64Mi memory**. Configure HPA `autoscaling/v2` with **minReplicas 2**, **maxReplicas 4**, and CPU utilization target **60%**. PDB must specify `minAvailable: 2`. Do not install a metrics server solely for this task; if metrics are unavailable, verify configuration rather than runtime scaling.

---

## 15 — CronJob scheduling and manual Job · 4 points · 7 min

In `overkill-batch`, repair CronJob `snapshot` with schedule `*/5 * * * *`, `suspend: false`, `concurrencyPolicy: Forbid`, and `successfulJobsHistoryLimit: 2`. The Job template must use `busybox:1.36` and print `SNAPSHOT_OVERKILL_OK`. Create manual Job `snapshot-manual` from the CronJob. It must reach condition **Complete** and emit the marker in its logs. Do not delete the CronJob.

---

## 16 — CRD schema and custom resource validation · 6 points · 12 min

Repair CRD `widgets.ops.overkill.test` using `/root/cka-overkill-17/fixtures/widgets-crd.yaml`. Preserve group `ops.overkill.test`, version `v1`, kind `Widget`, plural `widgets`, and namespaced scope. The schema must require `spec.replicas` as integer minimum **1** and `spec.image` as a string. Create Widget `blue-widget` in `overkill-crd`, with replicas **2** and image `nginx:alpine`. The Kubernetes API must reject a Widget specifying `spec.replicas: 0`. Do not delete the CRD.

---

## 17 — kube-scheduler static Pod recovery · 8 points · 15 min

**Perform this task LAST.** After finishing all other questions, execute **once** on `controlplane`: `bash /root/cka-overkill-17/activar-17-controlplane.sh`. Recover the existing kube-scheduler static Pod; it must be healthy and able to schedule new Pods. Then create Pod `scheduler-canary` in `overkill-controlplane` with image `nginx:alpine` and status **Running**. Relevant diagnostic paths: `/etc/kubernetes/manifests/kube-scheduler.yaml` and backup `/root/cka-overkill-17/backup/kube-scheduler.yaml.original`. Use the scheduler logs and runtime as needed. Do not reset kubeadm, alter etcd or kube-apiserver, or delete the scheduler component.

---

Progress: `python3 /root/cka-overkill-17/check.py`.
The Killercoda **CHECK** button verifies all 17 tasks.
