# CKA OVERKILL — BLOCK 4 · QUESTIONS 14–17

**4 practical tasks · 23 points · 42-minute suggested time**

## General instructions

Run `cat /tmp/cka-overkill-state` on `controlplane`; the output must be `READY`. If setup fails, inspect `/tmp/cka-overkill-setup.log`.

The cluster is deliberately misconfigured and is **disposable**. You may consult official Kubernetes documentation, `kubectl`, `helm`, `kubeadm`, and Linux diagnostic tools.

**Restrictions for all tasks:** Do not use `kubeadm reset`, change etcd or kube-apiserver, delete namespaces, bypass admission control, modify resource quotas, or destroy persistent data. Additional restrictions are specified per task.

Tasks can be solved in any order except **Task 17, which must be activated last**. This is a practice evaluation, not an official CKA exam.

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
The Killercoda **CHECK** button verifies only Tasks 14–17.
