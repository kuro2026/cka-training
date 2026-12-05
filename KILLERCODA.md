# Killercoda native CKA labs — 24 scenarios

This repository hosts 24 original Kubernetes training scenarios under `scenarios/` and their matching scripts under `labs/`.

1. Connect `kuro2026/cka-training` branch `main` in the Killercoda creator portal (https://killercoda.com/creators/get-started).
2. Each native scenario background script clones main, initializes its own lab, and records ready/failed state.
3. The CHECK step delegates to the matching `labs/ID/check.sh`.

**Always use a new disposable `kubernetes-kubeadm-1node` session per scenario.** They are independent and can modify cluster resources. Labs 17 and 23 deliberately break kube-scheduler static Pods; their setup files preserve a recovery backup of the original manifest. Lab 18 changes kube-dns Service selector. Labs 08/14 check Gateway API route specs only, because there is no Gateway controller. NetworkPolicy enforcement depends on CNI; 19/21 check desired policy configuration, not guaranteed isolation. Helm 05/13/24 require the CLI, installed by native scenario setup when absent.

All task descriptions highlight names, namespaces, images, ports, resource constraints, and preservation conditions in bold. Checks are practice rubrics. **Runtime execution of new scenarios has not yet been fully validated on Killercoda.**
