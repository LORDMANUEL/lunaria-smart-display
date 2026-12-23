# deploy/lunaria.conf.template · referencia línea por línea

Referencia técnica del código fuente original.

**21 líneas.** [Abrir archivo original](../../deploy/lunaria.conf.template) · SHA-256: `37c5bd4fa20db20a`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../deploy/lunaria.conf.template#L1) | `# Lunaria Smart Display — sitio independiente` | Identificador usado por el instalador para reconocer este sitio. |
| [2](../../deploy/lunaria.conf.template#L2) | `server {` | Abre bloque server de Nginx. |
| [3](../../deploy/lunaria.conf.template#L3) | `listen @PORT@;` | Escucha puerto elegido por instalador, reemplazando @PORT@. |
| [4](../../deploy/lunaria.conf.template#L4) | `server_name _;` | Nombre de servidor genérico para acceso directo al puerto. |
| [5](../../deploy/lunaria.conf.template#L5) | `root /var/www/lunaria-smart-display/current;` | Sirve la publicación seleccionada por symlink current. |
| [6](../../deploy/lunaria.conf.template#L6) | `index index.html;` | Usa index.html como documento de inicio. |
| [7](../../deploy/lunaria.conf.template#L7) | `autoindex off;` | Desactiva listado de directorios. |
| [8](../../deploy/lunaria.conf.template#L8) | `server_tokens off;` | Oculta versión de Nginx en encabezados/error. |
| [9](../../deploy/lunaria.conf.template#L9) | `add_header X-Content-Type-Options nosniff always;` | Evita que navegador interprete recurso con MIME distinto del declarado. |
| [10](../../deploy/lunaria.conf.template#L10) | `add_header Referrer-Policy strict-origin-when-cross-origin always;` | Limita información de la URL enviada a otros orígenes. |
| [11](../../deploy/lunaria.conf.template#L11) | `# No imponer X-Frame-Options en recursos de Studio: utiliza iframe srcdoc.` | Explica que no se fuerza X-Frame-Options global porque Studio usa iframe srcdoc. |
| [12](../../deploy/lunaria.conf.template#L12) | `location = /index.html {` | Selecciona específicamente documento de entrada. |
| [13](../../deploy/lunaria.conf.template#L13) | `add_header Cache-Control "no-cache" always;` | Pide revalidar index.html al cargar en lugar de depender de una copia vieja. |
| [14](../../deploy/lunaria.conf.template#L14) | `add_header X-Content-Type-Options nosniff always;` | Repite nosniff porque Nginx puede reemplazar encabezados heredados de server. |
| [15](../../deploy/lunaria.conf.template#L15) | `add_header Referrer-Policy strict-origin-when-cross-origin always;` | Repite Referrer-Policy en esta ubicación. |
| [16](../../deploy/lunaria.conf.template#L16) | `}` | Cierra ubicación index. |
| [17](../../deploy/lunaria.conf.template#L17) | `location / {` | Define manejo de rutas generales. |
| [18](../../deploy/lunaria.conf.template#L18) | `try_files $uri $uri/ =404;` | Sirve solo archivo/directorio existente; responde 404 de lo contrario. |
| [19](../../deploy/lunaria.conf.template#L19) | `}` | Cierra ubicación general. |
| [20](../../deploy/lunaria.conf.template#L20) | `location ~ /\. { deny all; }` | Niega archivos o rutas ocultas que empiecen por punto. |
| [21](../../deploy/lunaria.conf.template#L21) | `}` | Cierra server. |

[Índice de código](README.md)
