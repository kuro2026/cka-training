# CKA study matrix — training coverage (not proof of mastery)

The official curriculum contains five domains. A lab **covering** a skill does not imply that the student has mastered it.

| CKA domain | Current lab coverage | Areas still requiring dedicated practice |
|---|---|---|
| Cluster architecture, installation and configuration | 01, 07, 11, 17, 23 | kubeadm init/join/upgrades, etcd snapshot/restore, certificate management, multi-node architecture, CRDs |
| Workloads and scheduling | 02, 04, 09, 12, 15, 16, 21 | PriorityClasses, admission, HPA, sidecars, security contexts |
| Services and networking | 03, 06, 08, 09, 14, 18, 19, 21, 22, 23 | CNI troubleshooting, kube-proxy, Ingress controller behavior, external DNS |
| Storage | 10, 22 | StorageClass/dynamic provisioning, volume expansion, StatefulSet claim templates |
| Troubleshooting | 01–24 (varied depth) | etcd/PKI/node NotReady/containerd failure chains, logs/metrics under time pressure |

Helm 05/13/24 and Kustomize 20 cover their respective application deployment skills. Official exam content, format and version can change: use CNCF/Linux Foundation current curriculum for final checklist.

**Practice progression:** 01–08 foundations → 09–20 multi-fault and breadth → 21–24 extended incidents → additional missing-topic labs → mixed, timed full-length mock exam.

**Mastery criterion:** solve a new variant without hints, provide root-cause evidence, validate the outcome and repeat successfully later.
