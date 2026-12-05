# CKA 19: NetworkPolicy Ingress Isolation

**Time limit: 25 minutes**

Repair an ingress NetworkPolicy intended to protect a backend application.

- Namespace: **`cka-lab`**.
- Existing policy **`store-ingress`** must select backend Pods with label **`app=store`**.
- Allow **TCP port `80`** from Pods in the **same namespace** with label **`app=frontend`**.
- Do **not** allow ingress from Pods labelled **`app=intruder`** or other nonmatching sources.
- Preserve the existing **`store`** Deployment and Service.
- Note: CHECK validates the NetworkPolicy API specification; runtime enforcement depends on the cluster CNI.

Use Kubernetes documentation when necessary. Investigate first, repair and click **CHECK**.
