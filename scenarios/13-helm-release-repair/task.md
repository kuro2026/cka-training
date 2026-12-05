# CKA 13: Helm Release Repair Under Pressure

**Time limit: 25 minutes**

An existing Helm installation has multiple defects in both values and templates.

- Existing Chart: **`/root/ops-chart`**.
- Existing release: **`operations`**, namespace **`cka-lab`**. **Upgrade** it; do not uninstall or rename the release.
- Deployment must be named **`operations`**, have **3 available replicas**, image **`nginx:alpine`**.
- Service must be named **`operations`**, type **`ClusterIP`**, **port `8080`**, forwarding to Pod **port `80`**.
- Validate the rendered manifests and package the **corrected** Chart into **`/root`**.

The errors are not all in `values.yaml`.

Use Kubernetes documentation when needed. Investigate first, fix the configuration, and click **CHECK**.
