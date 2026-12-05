# CKA 16: Scheduling Constraints and Node Affinity

**Time limit: 25 minutes**

The cluster has a healthy node, but the workload remains Pending because of multiple scheduling restrictions.

- Namespace: **`cka-lab`**.
- Existing Deployment: **`dispatcher`**; restore **2 available replicas**.
- Preserve image **`nginx:alpine`**.
- The pods must run on the node labelled **`training.ckalab.io/pool=blue`** and **`training.ckalab.io/zone=west`**.
- Fix the **workload's** scheduling constraints; **do not remove or change node labels or taints**.

Use Kubernetes documentation when necessary. Investigate first, repair and click **CHECK**.
