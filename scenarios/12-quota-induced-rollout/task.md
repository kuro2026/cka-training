# CKA 12: Quota-Induced Rollout Failure

**Time limit: 20 minutes**

A Deployment cannot reach its desired replica count because namespace limits and workload requests disagree.

- Namespace: **`cka-lab`**.
- Existing Deployment **`frontend`** must reach **2 available replicas** using **`nginx:alpine`**.
- Each container must request exactly **`150m` CPU** and **`128Mi` memory**.
- Preserve the existing namespace **ResourceQuota** **`workload-budget`**, without raising its limits.
- Diagnose using controller events and quota usage; do not bypass quota enforcement.

Use Kubernetes documentation when needed. Investigate first, fix the configuration, and click **CHECK**.
