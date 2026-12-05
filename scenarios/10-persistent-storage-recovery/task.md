# CKA 10: Persistent Storage Recovery

**Time limit: 20 minutes**

Restore a workload blocked by persistent storage provisioning.

- Namespace: **`cka-lab`**.
- Existing PersistentVolume: **`archive-manual-pv`**, **`1Gi`**, StorageClass **`manual`**, access mode **`ReadWriteOnce`**.
- Existing claim: **`archive-claim`**; bind it to **`archive-manual-pv`**.
- Deployment **`archive`** must have **1 available replica** and mount the claim at **`/backup`**.
- The existing file **`/backup/record.txt`** must remain readable.
- **Do not** delete/recreate the PV or erase its backing data. You may recreate the PVC if required.

Use Kubernetes documentation when needed. Investigate first, fix the configuration, and click **CHECK**.
