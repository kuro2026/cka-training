# CKA Training — 24 original labs

**Batch 1:** labs 01–08 (fundamentals, all preserved).

**Batch 2:** labs 09–20 (multi-fault troubleshooting, PV/PVC, RBAC, quotas, Helm, Gateway API, CronJobs, scheduling, kube-scheduler, DNS, NetworkPolicy and Kustomize).

**Batch 3:** labs 21–24 (extreme multi-layer incidents, 9–10/10 *training estimates*): NetworkPolicy + Service + probes; StatefulSet + PV/PVC + DNS; broken kubeconfig + kube-scheduler static Pod + application Service; Helm + quota + template + package.

## Launch

Native Killercoda scenarios are in `scenarios/`, numbered 01–24. Every scenario is intended for a **fresh, disposable** one-node kubeadm playground. Or clone on a fresh playground and run:

```bash
bash lab list
bash lab start 21
bash lab check
# Only after attempting: bash lab solution
```

Each task is in English with **bold identifiers, image names, namespaces, ports, and restrictions**. No debugging hints are embedded in the task. Scripts `setup.sh`, `check.sh`, `task.txt`, `solution.txt` are in `labs/ID/`.

**Environment/safety:** Helm CLI needed for labs 05, 13 and 24 (native background scripts install it when missing). Gateway API CRDs needed for labs 08 and 14 (native setup installs them if missing). The Gateway labs verify spec, not actual HTTP forwarding, because no Gateway controller is present. NetworkPolicy runtime enforcement depends on CNI; labs 19/21 validate policy structure and intended allowed traffic. Labs 17/23 intentionally break the scheduler static Pod **only in disposable clusters**; backups are saved locally. Lab 18 modifies kube-dns Service selector. **Do not run these scripts on production clusters**.

Static script and manifest CI passes should not be mistaken for live exercise verification. New labs have **not been exhaustively tested live on Killercoda**. A PASS means the local practice rubric passed, not a predicted CKA result. Continue reviewing and testing each scenario.
