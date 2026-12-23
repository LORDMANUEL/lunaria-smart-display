# deploy/nginx-container.conf · referencia línea por línea

Referencia técnica del código fuente original.

**28 líneas.** [Abrir archivo original](../../deploy/nginx-container.conf) · SHA-256: `5f362f42c38fac78`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../deploy/nginx-container.conf#L1) | `worker_processes 1;` | Limita Nginx a un worker, suficiente para este sitio estático ligero. |
| [2](../../deploy/nginx-container.conf#L2) | `pid /tmp/nginx.pid;` | Guarda PID dentro de /tmp (tmpfs escribible). |
| [3](../../deploy/nginx-container.conf#L3) | `error_log /dev/stderr warn;` | Envía errores nivel warn hacia logs de Docker. |
| [4](../../deploy/nginx-container.conf#L4) | `events { worker_connections 256; }` | Permite hasta 256 conexiones del worker. |
| [5](../../deploy/nginx-container.conf#L5) | `http {` | Abre contexto HTTP. |
| [6](../../deploy/nginx-container.conf#L6) | `include /etc/nginx/mime.types;` | Incluye tabla de tipos MIME instalada con Nginx. |
| [7](../../deploy/nginx-container.conf#L7) | `default_type application/octet-stream;` | Usa tipo binario por defecto cuando no conoce extensión. |
| [8](../../deploy/nginx-container.conf#L8) | `access_log /dev/stdout;` | Envía accesos a stdout para docker logs. |
| [9](../../deploy/nginx-container.conf#L9) | `sendfile on;` | Activa sendfile para entrega eficiente de archivos. |
| [10](../../deploy/nginx-container.conf#L10) | `server_tokens off;` | Oculta versión de servidor. |
| [11](../../deploy/nginx-container.conf#L11) | `keepalive_timeout 30;` | Configura keep-alive de 30 segundos. |
| [12](../../deploy/nginx-container.conf#L12) | `server {` | Abre servidor HTTP dedicado. |
| [13](../../deploy/nginx-container.conf#L13) | `listen 8080;` | Escucha 8080 en el contenedor, puerto no privilegiado. |
| [14](../../deploy/nginx-container.conf#L14) | `server_name _;` | No requiere hostname específico dentro del proxy. |
| [15](../../deploy/nginx-container.conf#L15) | `root /usr/share/nginx/html;` | Apunta al directorio dist montado solo lectura. |
| [16](../../deploy/nginx-container.conf#L16) | `index index.html;` | Selecciona index.html por defecto. |
| [17](../../deploy/nginx-container.conf#L17) | `autoindex off;` | Desactiva listado de archivos. |
| [18](../../deploy/nginx-container.conf#L18) | `add_header X-Content-Type-Options nosniff always;` | Añade nosniff. |
| [19](../../deploy/nginx-container.conf#L19) | `add_header Referrer-Policy strict-origin-when-cross-origin always;` | Restringe la información de referrer entre orígenes. |
| [20](../../deploy/nginx-container.conf#L20) | `location = /index.html {` | Define ubicación exacta de index.html. |
| [21](../../deploy/nginx-container.conf#L21) | `add_header Cache-Control "no-cache" always;` | Pide revalidación del HTML para facilitar actualizaciones. |
| [22](../../deploy/nginx-container.conf#L22) | `add_header X-Content-Type-Options nosniff always;` | Repite nosniff en ubicación de entrada. |
| [23](../../deploy/nginx-container.conf#L23) | `add_header Referrer-Policy strict-origin-when-cross-origin always;` | Repite Referrer-Policy. |
| [24](../../deploy/nginx-container.conf#L24) | `}` | Cierra ubicación index. |
| [25](../../deploy/nginx-container.conf#L25) | `location / { try_files $uri $uri/ =404; }` | Entrega únicamente rutas presentes y 404 si faltan. |
| [26](../../deploy/nginx-container.conf#L26) | `location ~ /\. { deny all; }` | Niega rutas ocultas. |
| [27](../../deploy/nginx-container.conf#L27) | `}` | Cierra bloque server. |
| [28](../../deploy/nginx-container.conf#L28) | `}` | Cierra contexto HTTP. |

[Índice de código](README.md)
