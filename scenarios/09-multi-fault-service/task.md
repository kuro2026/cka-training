# CKA 09: Multi-fault Service Recovery

**Time limit: 20 minutes**

A production workload is failing health checks and is unreachable through its Service.

- Namespace: **`cka-lab`**
- Existing Deployment: **`receipt`**; restore **3 available replicas** using the existing image **`nginx:alpine`**.
- Existing Service: **`receipt`**, type **`ClusterIP`**, external Service **port `8080`**, Pod **targetPort `80`**.
- Ensure the Service actually selects the Deployment's Pods and an HTTP request to **`http://receipt:8080/`** succeeds.
- **Do not** replace the image, delete the Deployment, or rename either resource.

Multiple independent faults exist. Identify all of them.

Use Kubernetes documentation when needed. Investigate first, fix the configuration, and click **CHECK**.
