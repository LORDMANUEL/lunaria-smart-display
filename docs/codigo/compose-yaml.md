# compose.yaml · referencia línea por línea

Referencia técnica del código fuente original.

**26 líneas.** [Abrir archivo original](../../compose.yaml) · SHA-256: `b9cf81a7a0e1f332`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../compose.yaml#L1) | `services:` | Abre listado de servicios Docker Compose. |
| [2](../../compose.yaml#L2) | `lunaria:` | Declara servicio independiente lunaria. |
| [3](../../compose.yaml#L3) | `image: nginx:stable-bookworm@sha256:552e7481ca93ffccd046aa658dbbed22caefbc09c66fa7cd247cbb90b8a5c609` | Fija imagen base Debian Bookworm Nginx por digest para reproducibilidad. |
| [4](../../compose.yaml#L4) | `user: "101:101"` | Ejecuta usuario/grupo nginx 101 sin privilegios de root. |
| [5](../../compose.yaml#L5) | `entrypoint: ["nginx", "-g", "daemon off;"]` | Arranca Nginx en primer plano como proceso principal. |
| [6](../../compose.yaml#L6) | `restart: unless-stopped` | Reinicia automáticamente salvo parada manual. |
| [7](../../compose.yaml#L7) | `read_only: true` | Deja sistema de archivos raíz en solo lectura. |
| [8](../../compose.yaml#L8) | `cap_drop: [ALL]` | Elimina todas las capacidades Linux adicionales. |
| [9](../../compose.yaml#L9) | `security_opt: ["no-new-privileges:true"]` | Impide obtener nuevos privilegios. |
| [10](../../compose.yaml#L10) | `mem_limit: 96m` | Limita RAM a 96 MiB. |
| [11](../../compose.yaml#L11) | `cpus: 0.50` | Limita CPU a medio núcleo. |
| [12](../../compose.yaml#L12) | `pids_limit: 32` | Limita cantidad de procesos a 32. |
| [13](../../compose.yaml#L13) | `ports:` | Abre lista de puertos publicados. |
| [14](../../compose.yaml#L14) | `- "${LUNARIA_BIND:-0.0.0.0}:${LUNARIA_PORT:-8080}:8080"` | Publica bind y puerto configurables por entorno, predeterminado 0.0.0.0:8080, y conecta a 8080 interno. |
| [15](../../compose.yaml#L15) | `volumes:` | Abre lista de montajes. |
| [16](../../compose.yaml#L16) | `- ./dist:/usr/share/nginx/html:ro` | Monta dist del repositorio solo lectura en raíz web. |
| [17](../../compose.yaml#L17) | `- ./deploy/nginx-container.conf:/etc/nginx/nginx.conf:ro` | Monta configuración propia de Nginx solo lectura. |
| [18](../../compose.yaml#L18) | `tmpfs:` | Declara memoria temporal para rutas que requieren escritura. |
| [19](../../compose.yaml#L19) | `- /tmp:rw,nosuid,nodev,noexec,size=16m,uid=101,gid=101` | Monta /tmp en RAM 16 MiB con usuario 101 y restricciones nosuid/nodev/noexec. |
| [20](../../compose.yaml#L20) | `- /var/cache/nginx:rw,nosuid,nodev,noexec,size=16m,uid=101,gid=101` | Monta caché temporal de Nginx con idénticas restricciones. |
| [21](../../compose.yaml#L21) | `healthcheck:` | Declara comprobación de salud del servicio. |
| [22](../../compose.yaml#L22) | `test: ["CMD", "curl", "--fail", "--silent", "http://127.0.0.1:8080/"]` | Usa curl con fallo HTTP habilitado para verificar página interna. |
| [23](../../compose.yaml#L23) | `interval: 30s` | Ejecuta comprobación cada 30 segundos. |
| [24](../../compose.yaml#L24) | `timeout: 5s` | Límite máximo cinco segundos por intento. |
| [25](../../compose.yaml#L25) | `retries: 3` | Marca unhealthy tras tres fallos. |
| [26](../../compose.yaml#L26) | `start_period: 5s` | Permite cinco segundos de arranque. |

[Índice de código](README.md)
