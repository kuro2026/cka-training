# CKA OVERKILL — SIMULACRO COMPLETO

**17 incidentes · 100 puntos · 150 minutos**.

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

## 06 — Helm + quota + plantillas divergentes · 7 puntos · 15 min

- **Namespace:** `overkill-helm`. Release instalada `relay`; Chart `/root/cka-overkill-17/charts/relay`.
- Hacé **`helm upgrade`** (no uninstall/install). Deployment `relay`: **3 réplicas disponibles**, imagen `nginx:alpine`.
- Requests exactos por contenedor: **CPU `100m`**, memoria **`128Mi`**.
- Service `relay`: **`ClusterIP`**, **`port: 8080`** y **`targetPort: 80`**, HTTP funcional.
- Preservá ResourceQuota `relay-budget` con sus límites; no desactives admission. Repará values y templates, confirmá estado Helm `deployed` y empaquetá el Chart corregido en `/root/cka-overkill-17/dist/`.

## 07 — Kustomize: overlay multidimensional · 6 puntos · 12 min

- **Namespace:** `overkill-kustomize`. Overlay `/root/cka-overkill-17/kustomize/prod`.
- Sin modificar `kustomize/base`, hacé que `kubectl apply -k` genere Deployment **`prod-mosaic`**, **3 réplicas**, imagen **`nginx:alpine`**.
- Service `prod-mosaic` tipo `ClusterIP`, **port `8080`**, **targetPort `80`**, selector correcto.
- Preservá `namePrefix: prod-`, la base y las transformaciones correctas. Validá render con `kubectl kustomize` y estado con `kubectl`.

## 08 — Servicio inaccesible por fallas independientes · 6 puntos · 10 min

- **Namespace:** `overkill-traffic`. Deployment `shop`, Service `shop`.
- Restaurá **2 Pods disponibles** con imagen `nginx:alpine`, sin recrear el Deployment.
- Service `shop`: `ClusterIP`, puerto **8080** → puerto de Pod **80**.
- Desde un Pod de `shop`, HTTP a `http://shop:8080/` debe devolver HTML de nginx. No cambies nombres.

## 09 — NetworkPolicy: acceso mínimo y DNS de salida · 6 puntos · 10 min

- **Namespace:** `overkill-policy`. Pods con etiquetas `app=frontend`, `app=intruder` y `app=backend`.
- `backend` solo debe aceptar ingreso TCP/80 desde `frontend` del mismo namespace.
- `frontend` debe poder enviar tráfico solamente a `backend:80` y al DNS del clúster UDP/TCP 53.
- `intruder` no debe alcanzar `backend:80` cuando el CNI aplica NetworkPolicy. Eliminá permisos amplios sin alterar labels ni desactivar policies.
- Tené presentes las políticas **aditivas**. Si el CNI no implementa enforcement, comprobá la configuración y reportá la limitación.

## 10 — DNS de cliente y Service headless · 5 puntos · 9 min

- **Namespace:** `overkill-dns`. StatefulSet `cache`, Service `cache-headless`, Pod `dns-client`.
- Desde `dns-client` debe resolverse `cache-0.cache-headless.overkill-dns.svc.cluster.local`.
- El Service debe seguir siendo headless (`clusterIP: None`) y seleccionar el Pod correcto.
- Repará el DNS del cliente sin cambiar CoreDNS global ni Service `kube-dns`. Podés recrear `dns-client`, no StatefulSet `cache`.

## 11 — Rescate de datos persistentes · 8 puntos · 14 min

- **Namespace:** `overkill-storage`. PV `overkill-record-pv`, PVC `record-pvc`, Deployment `record`.
- PVC debe vincularse al PV existente: **1Gi**, **RWO**, StorageClass **`manual`**, reclaim **`Retain`**.
- Deployment `record`: **1 réplica disponible**, imagen **`busybox:1.36`**, volumen montado en `/data`.
- El archivo `/data/record.txt` tiene que conservar `KEEP-OVERKILL-RECORD`.
- No borres PV ni sobrescribas los datos ni cambies imagen/política de reclaim. Solo está permitido recrear el PVC si necesitás corregir campos inmutables.

## 12 — Gateway API: tres rutas y precedencia · 6 puntos · 12 min

- **Namespace:** `overkill-gateway`. Archivo `/root/cka-overkill-17/fixtures/httproute.yaml`.
- Configurá `HTTPRoute` **`edge-routes`**, asociado al Gateway **`edge`**, listener **`http`**, host **`app.overkill.test`**.
- PathPrefix **`/api/admin`** + header exacto **`x-team: ops`** → Service **`admin:9090`**.
- PathPrefix **`/api`** → Service **`api:8080`**.
- PathPrefix **`/`** → Service **`web:80`**.
- No modifiques los Services ni reemplaces con Ingress. Si falta controller, entregá el manifiesto correcto y documentá que no pudiste verificar tráfico real.

## 13 — Ingress + TLS + path routing · 5 puntos · 9 min

- **Namespace:** `overkill-ingress`. Ingress `console`, Secret TLS `console-tls`, Services `ui` y `api`.
- Host `console.overkill.test`, `ingressClassName: nginx`, TLS usando `console-tls`.
- PathPrefix **`/api`** → **`api:8080`**; PathPrefix **`/`** → **`ui:80`**.
- No cambies imágenes. Si no hay Ingress Controller, validá el recurso a nivel API y no afirmes acceso externo.

## 14 — HPA, recursos y disrupciones · 5 puntos · 8 min

- **Namespace:** `overkill-autoscale`. Deployment `scale-web`, HPA `scale-web`, PDB `scale-budget`.
- Cada contenedor requiere requests exactos **`cpu: 100m`** y **`memory: 64Mi`**.
- HPA autoscaling/v2: **minReplicas 2**, **maxReplicas 4**, **CPU 60%**.
- PDB **`minAvailable: 2`**. No instales un servidor de métricas artificial si no está disponible: verificá configuración sin afirmar escalado real.

## 15 — CronJob, suspensión y ejecución manual · 4 puntos · 7 min

- **Namespace:** `overkill-batch`. CronJob `snapshot`.
- Schedule **`*/5 * * * *`**, **`suspend: false`**, **`concurrencyPolicy: Forbid`**, **`successfulJobsHistoryLimit: 2`**.
- Imagen **`busybox:1.36`**, marcador en la salida **`SNAPSHOT_OVERKILL_OK`**.
- Creá Job manual **`snapshot-manual`** a partir del CronJob; debe estar **Complete** y sus logs deben contener el marcador. No borres el CronJob.

## 16 — CRD y validación de Custom Resources · 6 puntos · 12 min

- **Namespace:** `overkill-crd`. Archivo `/root/cka-overkill-17/fixtures/widgets-crd.yaml`.
- Repará CRD **`widgets.ops.overkill.test`**, grupo **`ops.overkill.test`**, versión **`v1`**, kind **`Widget`**, recurso namespaced **`widgets`**.
- El esquema requiere `spec.replicas` integer mínimo 1 y `spec.image` string obligatorio.
- Creá Widget **`blue-widget`** con réplicas 2 e imagen `nginx:alpine`. Un Widget con réplicas 0 debe ser rechazado por la validación del API Server. No borres CRD.

## 17 — Emergencia del control plane: scheduler static Pod · 8 puntos · 15 min

- **SOLO AL TERMINAR LAS DEMÁS TAREAS**: ejecutá una vez `bash /root/cka-overkill-17/activar-17-controlplane.sh`.
- Restaurá el **`kube-scheduler` static Pod** existente; debe estar Ready y poder asignar nuevos Pods.
- No uses `kubeadm reset`, no modifiques etcd ni kube-apiserver, ni borres el scheduler.
- Inspeccioná `/etc/kubernetes/manifests/kube-scheduler.yaml`, logs y runtime. Backup en `/root/cka-overkill-17/backup/kube-scheduler.yaml.original`.
- Una vez recuperado, creá Pod **`scheduler-canary`** en `overkill-controlplane`, imagen `nginx:alpine`, estado **Running**.

---

Progreso local: `python3 /root/cka-overkill-17/check.py`.
El botón CHECK de este escenario verifica las 17 tareas.
