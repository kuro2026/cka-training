# CKA OVERKILL — BLOQUE 14–17

**4 incidentes · 23 puntos · ~42 minutos**.

Antes de empezar: `cat /tmp/cka-overkill-state` tiene que indicar `READY`. En caso de error revisá `/tmp/cka-overkill-setup.log`.

**Reglas:** se permite consultar documentación oficial, `kubectl`, `helm`, `kubeadm`, logs y herramientas Linux; NO `kubeadm reset`, NO alterar etcd/kube-apiserver, NO borrar namespaces, NO desactivar admission, NO cambiar las cuotas, NO destruir datos persistentes.

Las fallas son intencionales e independientes. Podés resolver las preguntas en cualquier orden, excepto el incidente 17, que se activa al final.

---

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
El botón CHECK de este escenario verifica solamente las preguntas del bloque.
