# CKA Training — 20 original labs

**Batch 1:** labs 01–08 (foundation; untouched scripts and setup, improved highlighted scenario instructions).

**Batch 2:** labs 09–20 (advanced multi-fault troubleshooting, storage, RBAC, quotas, Helm, Gateway API, CronJobs, node affinity, static Pod kube-scheduler, DNS, NetworkPolicy and Kustomize).

Use only **disposable** Kubernetes environments, never production. Open a native Killercoda scenario under `scenarios/`, one per fresh cluster. Or clone the repo on a fresh kubeadm playground and use:

```bash
bash lab list
bash lab start 09
bash lab check
# Only after attempting: bash lab solution
```

Every lab includes `setup.sh`, `check.sh`, `task.txt`, and `solution.txt`. The native scenario shows a Markdown task with **bold resource names, namespaces, ports, values and restrictions**. No solution clues appear in task text. Checks are practice rubrics only, not official exam grading.

**Order recommended:** 09, 10, 11, 12, 13, 14, 15, 16, 18, 20, 19, then 17. The static scheduler recovery (17) deliberately stops a control-plane component and requires a kubeadm single-node environment. An emergency copy of the scheduler manifest is created at `/root/cka-scheduler-original.yaml`; restoration instruction is in `labs/17/solution.txt`. Run 17 only in a fresh disposable session.

**Prerequisites:** kubectl admin access, Python 3 for grading, required image pulls. Helm CLI for 05/13. Gateway API CRDs for 08/14; **no Gateway controller is installed**, so those labs check HTTPRoute spec and cannot verify forwarding. NetworkPolicy 19 checks API spec; enforcement depends on CNI support. Tests have not been fully executed in a live Killercoda cluster and may need environment adjustments. Bash/setup and check scripts should be verified in a disposable session before treating CHECK as authoritative.
