# CKA 18: DNS Double Failure: Client and Service

**Time limit: 25 minutes**

Cluster DNS is broken for more than one reason. Find and repair both causes.

- Namespace **`cka-lab`**: Pod **`client`** must resolve **`kubernetes.default.svc.cluster.local`** using the cluster DNS.
- Keep Pod name **`client`** and image **`busybox:1.36`**.
- Restore correct Service-to-CoreDNS selection for Service **`kube-dns`** in namespace **`kube-system`**.
- **Do not** replace CoreDNS or the DNS Service, alter the DNS cluster IP, or change unrelated Pods.
- Verify name resolution from **inside `client`**.

Use Kubernetes documentation when necessary. Investigate first, repair and click **CHECK**.
