# CKA 20: Kustomize Production Overlay Recovery

**Time limit: 25 minutes**

A Kustomize overlay produces resources in the wrong namespace with incorrect images, replica counts and service ports.

- Existing base: **`/root/cka-overlays/base`**. **Do not change base files.**
- Existing overlay: **`/root/cka-overlays/prod`**.
- Apply the **prod overlay** to namespace **`cka-lab`**.
- The resulting Deployment must be **`prod-web`** with **3 available replicas**, image **`nginx:alpine`**.
- The resulting Service must be **`prod-web`**, type **`ClusterIP`**, **port `8080`** to Pod **targetPort `80`**.
- Repair the overlay and apply it using Kustomize; do not manually create replacement resources.

Use Kubernetes documentation when necessary. Investigate first, repair and click **CHECK**.
