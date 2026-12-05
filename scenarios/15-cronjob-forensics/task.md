# CKA 15: CronJob Forensics

**Time limit: 20 minutes**

The existing CronJob is misconfigured. Restore recurring successful executions.

- Namespace: **`cka-lab`**.
- CronJob name: **`snapshot`**.
- Schedule: **`*/5 * * * *`** (every five minutes), with **`suspend: false`**.
- Keep image **`busybox:1.36`** and **`concurrencyPolicy: Forbid`**.
- Each Job must **succeed** and emit exactly **`SNAPSHOT_OK`** to stdout.
- Prove the fixed Job template can complete without waiting for the scheduled minute.

Use Kubernetes documentation when necessary. Investigate first, repair and click **CHECK**.
