# CKA OVERKILL — BLOCK 1 · QUESTIONS 01–05

**5 practical tasks · 28 points · 47-minute suggested time**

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

Progress: `python3 /root/cka-overkill-17/check.py`.
The Killercoda **CHECK** button verifies only Tasks 01–05.
