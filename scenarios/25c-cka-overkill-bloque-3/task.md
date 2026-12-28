# CKA OVERKILL — BLOQUE 10–13

**4 incidentes · 24 puntos · ~44 minutos**.

Antes de empezar: `cat /tmp/cka-overkill-state` tiene que indicar `READY`. En caso de error revisá `/tmp/cka-overkill-setup.log`.

**Reglas:** se permite consultar documentación oficial, `kubectl`, `helm`, `kubeadm`, logs y herramientas Linux; NO `kubeadm reset`, NO alterar etcd/kube-apiserver, NO borrar namespaces, NO desactivar admission, NO cambiar las cuotas, NO destruir datos persistentes.

Las fallas son intencionales e independientes. Podés resolver las preguntas en cualquier orden, excepto el incidente 17, que se activa al final.

---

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

---

Progreso local: `python3 /root/cka-overkill-17/check.py`.
El botón CHECK de este escenario verifica solamente las preguntas del bloque.
