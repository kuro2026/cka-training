# CKA OVERKILL — BLOQUE 6–9

**4 incidentes · 25 puntos · ~47 minutos**.

Antes de empezar: `cat /tmp/cka-overkill-state` tiene que indicar `READY`. En caso de error revisá `/tmp/cka-overkill-setup.log`.

**Reglas:** se permite consultar documentación oficial, `kubectl`, `helm`, `kubeadm`, logs y herramientas Linux; NO `kubeadm reset`, NO alterar etcd/kube-apiserver, NO borrar namespaces, NO desactivar admission, NO cambiar las cuotas, NO destruir datos persistentes.

Las fallas son intencionales e independientes. Podés resolver las preguntas en cualquier orden, excepto el incidente 17, que se activa al final.

---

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

---

Progreso local: `python3 /root/cka-overkill-17/check.py`.
El botón CHECK de este escenario verifica solamente las preguntas del bloque.
