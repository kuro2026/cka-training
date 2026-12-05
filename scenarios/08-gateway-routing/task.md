# CKA 08: gateway routing

**Time limit: 15 minutes**

Create HTTPRoute **`edge`** in namespace **`cka-lab`** and attach it to Gateway **`edge`** in the same namespace. Match hostname **`app.example.test`** and route path prefix **`/api`** to Service **`api:80`**, and prefix **`/`** to Service **`web:80`**. **Do not modify the Gateway.**

Use Kubernetes documentation if necessary. Click **CHECK** to verify.
