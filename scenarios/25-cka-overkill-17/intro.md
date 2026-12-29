# CKA Overkill — Full Exam Simulation

**17 tasks · 100 points · 150 minutes**

This is a timed, hands-on Kubernetes troubleshooting simulation. The practice environment intentionally contains several independent faults.

## Before you begin

On node `controlplane`, run:

```bash
cat /tmp/cka-overkill-state
```

It must print `READY`. If it prints `FAILED`, inspect `/tmp/cka-overkill-setup.log` before beginning.

**Scope:** all 17 tasks. The complete English exam reference is available at `/root/cka-overkill-17/EXAMEN.md` when the repository can be reached during initialization.

**Safety:** Use only a disposable kubeadm practice cluster. These scenarios deliberately damage workload and, in Task 17, control-plane configuration.

**Environment limitations:** Some Gateway API, Ingress, HPA, or NetworkPolicy checks may require components not installed on this Killercoda image. Follow each question's stated validation criteria rather than assuming live traffic is testable.

**Validation:** CHECK is a training rubric; full end-to-end compatibility with every Killercoda environment has not been verified.
