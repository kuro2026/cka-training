# CKA 24: Helm Release, Quota and Template Forensics

**Time limit: 35 minutes**

An installed release is deployed but the application fails its SLO. Diagnose the Chart, rendered resources and namespace quota before upgrading.

- Namespace: **`cka-lab`**.
- Existing Helm Chart: **`/root/guard-chart`**.
- Existing release: **`guard`**; **upgrade** the existing release, **do not uninstall**.
- Deployment **`guard`** must have **3 available replicas**, image **`nginx:alpine`**.
- Each container must request exactly **`100m` CPU** and **`128Mi` memory**.
- Service **`guard`**, type **`ClusterIP`**, must expose **port `8080`**, **targetPort `80`**.
- Preserve ResourceQuota **`guard-budget`** with its existing limits; do not bypass admission control.
- Confirm Service HTTP works and package the **corrected** Chart under **`/root`**.

**Multiple independent faults exist in the Chart and the currently installed release.**

Use Kubernetes documentation if necessary. Diagnose without hints, repair and click **CHECK**.
