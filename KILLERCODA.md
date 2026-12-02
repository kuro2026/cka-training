# Killercoda native publication

This repository contains eight original CKA practice labs (`labs/`) and eight native Killercoda wrappers (`scenarios/`).

## Publish
1. Merge `feat/killercoda-native` into `main`.
2. In https://killercoda.com/creators/get-started add GitHub repository `kuro2026/cka-training` and branch `main`.
3. Follow all registration steps Killercoda presents, including any GitHub authorization or webhook requirements.
4. The `scenarios/` directory contains the eight scenarios. Start one, wait for initialization, complete the task, and click CHECK.

## Implementation
- Every scenario uses the official kubeadm single-node environment and clones `main` into `/root/cka-training`.
- Its background script initializes the matching original lab.
- Scenario 05 installs the Helm CLI if missing using the official Helm install script.
- Scenario 08 installs Gateway API v1 CRDs if missing. It does not install a Gateway controller and checks only the HTTPRoute specification.
- Each verifier delegates to the original `labs/ID/check.sh`, which uses a limited practice rubric. The 01 validator checks the student's repaired kubeconfig.
- **Live runtime execution has not been verified** in the Killercoda service. Creator must launch and inspect all eight scenarios and their CHECK results.
- Use disposable lab environments only.
