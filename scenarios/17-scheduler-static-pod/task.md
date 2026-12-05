# CKA 17: Scheduler Static Pod Recovery

**Time limit: 30 minutes**

A control-plane configuration regression prevents normal workload scheduling.

- Recover the existing **`kube-scheduler`** static Pod on the **control-plane node**.
- Namespace **`cka-lab`**: Deployment **`scheduling-proof`** must reach **1 available replica** with its original image **`nginx:alpine`**.
- Preserve **`kube-apiserver`**, **`etcd`**, **`kube-controller-manager`** and all existing workloads.
- **Do not reset kubeadm**, reinstall the cluster, or move the workload to another node.
- Investigate static Pod manifests, kubelet/container runtime status and scheduling events.

Use Kubernetes documentation when necessary. Investigate first, repair and click **CHECK**.
