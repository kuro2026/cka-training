# Killercoda native CKA publication

There are **20** original labs in `labs/` and 20 native scenarios in `scenarios/`.

## Publishing

In https://killercoda.com/creators/get-started connect GitHub repository `kuro2026/cka-training` on branch `main`. The native scenarios are under `scenarios/`; after merging to main, refresh the creator listing as necessary. Each native background task clones main, runs `bash lab start XX`, and sets a readiness flag. CHECK delegates to the corresponding `labs/XX/check.sh`.

## Operational notes

- One new disposable `kubernetes-kubeadm-1node` session **per lab**; all 20 setups assume a fresh namespace and some labs modify cluster resources.
- Scenario 13 installs Helm CLI if it is absent; 14 installs Gateway API v1 CRDs if necessary. The corresponding earlier scenarios 05 and 08 use similar preparation.
- Scenarios 08 and 14 have no Gateway controller; route forwarding is **not** tested. Scenario 19's NetworkPolicy check is structural (CNI enforcement not assumed).
- Scenario 17 intentionally breaks the scheduler static Pod on the playground only. The original manifest is backed up to `/root/cka-scheduler-original.yaml` before changes. Never run this on a real cluster.
- Scenario 18 intentionally modifies the `kube-dns` Service selector, disrupting DNS in that disposable session until fixed.
- The runtime has **not been exhaustively live-tested** on Killercoda. A PASS means checks passed for that environment, not an official CKA assessment.
