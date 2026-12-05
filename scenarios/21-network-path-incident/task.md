# CKA 21: Four-Fault Network Incident

**Time limit: 35 minutes**

The backend has been reported unavailable, while its containers appear to be running. Diagnose each independent fault and restore the intended request path.

- Namespace: **`cka-lab`**.
- Existing Deployment **`catalog`** must have **3 available replicas** using the existing image **`nginx:alpine`**.
- Existing Service **`catalog`** must be type **`ClusterIP`**, expose **port `8080`**, select the backend Pods and forward to **Pod port `80`**.
- HTTP requests from a Pod labelled **`app=frontend`** to **`http://catalog:8080/`** must succeed.
- Existing NetworkPolicy **`catalog-ingress`** must select **`app=catalog`** and allow ingress **TCP `80`** only from Pods labelled **`app=frontend`** in the same namespace.
- **Do not** delete or recreate the Deployment or Service, change the image, or grant broad NetworkPolicy access.

**Multiple unrelated root causes exist.** CHECK verifies configuration and positive HTTP connectivity; isolation enforcement also depends on CNI support.

Use Kubernetes documentation if necessary. Diagnose without hints, repair and click **CHECK**.
