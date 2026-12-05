# CKA 23: Three-Layer Control Plane and Traffic Recovery

**Time limit: 40 minutes**

The application is inaccessible during a control-plane incident. There are independent faults at the client, scheduler and network-service layers.

- Restore working **local `kubectl` API access** using the existing kubeadm credentials.
- Restore the existing control-plane **`kube-scheduler` static Pod**, without resetting kubeadm or modifying **`kube-apiserver`** or **`etcd`**.
- In namespace **`cka-lab`**, Deployment **`gate`** must reach **2 available replicas**, preserving image **`nginx:alpine`**.
- Existing Service **`gate`** must remain **`ClusterIP`**, listen on **`port 8080`**, select the gate Pods and forward to **Pod port 80**.
- An HTTP request to **`http://gate:8080/`** from a gate Pod must succeed.
- **Do not** reset the cluster, delete the Deployment, remove taints or replace control-plane components. An emergency copy of the original scheduler manifest is kept on the node.

Use Kubernetes documentation if necessary. Diagnose without hints, repair and click **CHECK**.
