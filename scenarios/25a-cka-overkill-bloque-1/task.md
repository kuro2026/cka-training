# CKA OVERKILL — BLOQUE 1–5

**5 incidentes · 28 puntos · ~47 minutos**.

Antes de empezar: `cat /tmp/cka-overkill-state` tiene que indicar `READY`. En caso de error revisá `/tmp/cka-overkill-setup.log`.

**Reglas:** se permite consultar documentación oficial, `kubectl`, `helm`, `kubeadm`, logs y herramientas Linux; NO `kubeadm reset`, NO alterar etcd/kube-apiserver, NO borrar namespaces, NO desactivar admission, NO cambiar las cuotas, NO destruir datos persistentes.

Las fallas son intencionales e independientes. Podés resolver las preguntas en cualquier orden, excepto el incidente 17, que se activa al final.

---

## 01 — Acceso administrativo y kubeconfig · 5 puntos · 8 min

- **Archivo del cliente:** `/root/cka-overkill-17/fixtures/client.conf`, en `controlplane`.
- Restaurá `kubectl --kubeconfig=/root/cka-overkill-17/fixtures/client.conf get nodes` usando las credenciales kubeadm existentes.
- Conservá la identidad y certificados actuales, no regeneres PKI ni modifiques API Server. Mostrá el endpoint efectivo del API Server sin alterar otros contextos.

## 02 — RBAC de mínimos privilegios · 6 puntos · 9 min

- **Namespace:** `overkill-rbac`. ServiceAccount `auditor`, Role `pod-reader`, RoleBinding `auditor-binding`.
- Permití `get`, `list`, `watch` sobre Pods y `get` sobre `pods/log`, exclusivamente en `overkill-rbac`.
- No permitas leer Secrets, crear o borrar Pods, ni consultar Pods de otros namespaces.
- Repará los objetos existentes; no uses `cluster-admin`, `edit` ni un ClusterRoleBinding global. Verificá mediante impersonation.

## 03 — Scheduling y anti-affinity · 6 puntos · 10 min

- **Namespace:** `overkill-sched`. Deployment `dispatcher`.
- Dejá **3 réplicas disponibles** de imagen `nginx:alpine`; todas deben ejecutarse solo en nodos etiquetados `overkill.io/pool=blue`.
- Si solo hay un nodo elegible, las tres réplicas deben poder programarse de todos modos.
- Preservá etiquetas de nodos, taints e imagen. No reduzcas réplicas.

## 04 — Rollout roto, recuperación y disponibilidad · 6 puntos · 10 min

- **Namespace:** `overkill-rollout`. Deployment `payments`; PDB `payments-budget`.
- Usá el historial de rollout para restaurar **3 réplicas disponibles** con imagen `nginx:alpine`.
- Preservá Deployment, selector e historial: no lo borres ni recrees.
- Configurá el PDB para garantizar al menos **2 Pods disponibles** durante disrupciones voluntarias, sin bloquear el rollout.

## 05 — ConfigMap, Secret, volumen y probes · 5 puntos · 10 min

- **Namespace:** `overkill-config`. Deployment `profile`, ConfigMap `profile-page`, Secret `profile-auth`.
- Dejá **2 réplicas disponibles** con imagen `nginx:alpine`.
- Una petición `curl http://IP_DEL_POD/` debe devolver `PROFILE-OVERKILL-OK`, contenido proveniente de `profile-page`.
- Cada contenedor debe recibir `APP_TOKEN` por `secretKeyRef` al Secret `profile-auth`, clave `token`, sin copiar el valor literal.
- Las probes HTTP deben comprobar el puerto real de nginx. No reemplaces ConfigMap ni Secret.

---

Progreso local: `python3 /root/cka-overkill-17/check.py`.
El botón CHECK de este escenario verifica solamente las preguntas del bloque.
