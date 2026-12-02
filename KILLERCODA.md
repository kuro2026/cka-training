# Publish CKA Training scenarios on Killercoda

The original terminal labs remain at `labs/` on `main`. Eight native Killercoda scenario wrappers are under `scenarios/` on this feature branch.

## Creator setup

1. Go to https://killercoda.com/creators/get-started and select Add GitHub repository.
2. Register GitHub repository `kuro2026/cka-training`, branch `main` **after merging** this branch.
3. Follow Killercoda's creator UI instructions for repository access (including any deploy key or webhook it requests).
4. Scenarios should be grouped under `scenarios/`, one directory per lab.
5. Launch each scenario, wait for its background setup, attempt the task, then click CHECK.

## Safety and limitations

- **Not yet integration-tested** on Killercoda's live images. GitHub structure and JSON can be reviewed independently, but successful runtime initialization must be confirmed by opening each scenario.
- Each background script clones the public GitHub **main** branch for the underlying terminal lab and changes only an ephemeral practice cluster.
- The setup marker is `/tmp/cka-lab-ready`; failures are recorded in `/tmp/cka-lab-failed`.
- Lab 05 requires the Helm CLI; lab 08 requires Gateway API v1 CRDs already installed, and does not test actual network traffic. Those may need additional environment provisioning before both labs work natively.
- Lab 01 intentionally alters the student's kubeconfig. Validation uses the student's current config for this lab, rather than the protected validator config.
- Existing original checks are lightweight: partial and sometimes incomplete. Passes are practice feedback, not official CKA scoring.
