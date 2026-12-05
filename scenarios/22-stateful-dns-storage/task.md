# CKA 22: Stateful Storage and DNS Recovery

**Time limit: 35 minutes**

The ledger StatefulSet cannot become available. Restore persistent storage, headless-Service discovery and its readiness criteria, without erasing existing data.

- Namespace: **`cka-lab`**.
- Existing PV: **`ledger-pv`**, capacity **`1Gi`**, class **`manual`**; preserve the PV and its contents.
- Existing PVC: **`ledger-pvc`**; bind it to **`ledger-pv`** (you may recreate only the PVC if required).
- Existing StatefulSet **`ledger`** must have **1 available replica**, image **`busybox:1.36`**, mounting the PVC at **`/data`**.
- Existing headless Service **`ledger-headless`** must select the ledger Pod. Its **`clusterIP`** must remain **`None`**.
- The file **`/data/ledger-record.txt`** must remain readable and contain **`KEEP-LEDGER-DATA`**.
- Pod name **`ledger-0`** must resolve as **`ledger-0.ledger-headless.cka-lab.svc.cluster.local`**.
- **Do not** delete the PV, erase its data, change the image or replace the StatefulSet.

Use Kubernetes documentation if necessary. Diagnose without hints, repair and click **CHECK**.
