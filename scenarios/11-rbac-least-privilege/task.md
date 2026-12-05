# CKA 11: RBAC Least Privilege in Two Namespaces

**Time limit: 20 minutes**

Repair overprivileged RBAC and extend strictly scoped read-only access.

- User: **`analyst`**.
- Namespace **`cka-lab`**: allow **`get`** and **`list`** on **`pods` only**.
- Namespace **`cka-audit`**: allow **`get`** and **`list`** on **`configmaps` only**.
- User **must not** read **`secrets`**, delete Pods, list Pods in **`cka-audit`**, or list ConfigMaps in **`default`**.
- Use namespace-scoped **Roles** and **RoleBindings**; repair the existing binding rather than granting cluster-wide permissions.

Use Kubernetes documentation when needed. Investigate first, fix the configuration, and click **CHECK**.
