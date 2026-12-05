# CKA 14: Gateway Rule Precedence and Header Matching

**Time limit: 25 minutes**

Repair the existing HTTPRoute without touching the Gateway.

- HTTPRoute: **`edge`**, namespace **`cka-lab`**; attach to existing Gateway **`edge`** in that namespace.
- Hostname: **`app.example.test`**.
- Request **`/api/admin/...`** with header **`x-team: platform`** → Service **`admin`** port **`9090`**.
- Request **`/api/...`** → Service **`api`** port **`80`**.
- Other paths beginning with **`/`** → Service **`web`** port **`80`**.
- Use **`PathPrefix`** matching. Preserve the Gateway **`edge`**.
- This environment verifies HTTPRoute specifications only: no Gateway controller is installed.

Use Kubernetes documentation when needed. Investigate first, fix the configuration, and click **CHECK**.
