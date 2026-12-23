# Casos de uso · Lunaria Smart Display

Cada flujo describe un uso real de las funciones existentes de V11. Los ejemplos son ficticios y no contienen datos de un usuario.

| Caso | Persona / objetivo | Flujo | Resultado y límites |
|---|---|---|---|
| CU-01 Reloj de escritorio | Tener la hora visible y estilo personalizado | Ajustes → Donghua → Primavera → Reloj | Hora, fecha, partículas y expresión; la animación depende del rendimiento. |
| CU-02 Mesita de noche | Ambiente suave y música para dormir | Tema lunar → Radio Relax → 30 min → reloj | Radio se detiene al vencer si el navegador sigue activo; alarma nativa recomendada. |
| CU-03 Música internacional | Escuchar música china, japonesa o anime | Radio → China/Japón/Anime → estación | Audio directo de fuente externa, si está disponible. |
| CU-04 Productividad | Organizar tres prioridades | Tareas → añadir o importar lista → completar | Progreso local persistente; aviso web sin garantía en suspensión. |
| CU-05 Estudio | Leer un libro propio | Lectura → archivo EPUB → capítulos y Aa | Lectura textual local y recuperación de capítulo, sin DRM. |
| CU-06 Lanzador | Acceder a música o herramientas web | Apps → seleccionar servicio → pegar enlace → guardar favorito | Reproductores oficiales o sitio externo cuando no hay embed. |
| CU-07 Pantalla creativa | Crear una tarjeta personalizada | Studio → plantilla Hola → GSAP → guardar | El widget se agrega al carrusel; ejecución local aislada. |
| CU-08 3D ligera | Explorar widget espacial | Studio → Órbita → guardar | Three.js si WebGL es compatible; fallback 2D. |
| CU-09 Fondo personal | Usar un video o foto propios | Más → fondo HTTPS/video local; ajustar encuadre y silencio | Video local de hasta 25 MB, sin subirlo al servidor. |
| CU-10 Pomodoro simple | Medir 25 minutos de concentración | Alarmas → 25 min → Reloj | Indicador mientras activo; sonido mientras página viva. |
| CU-11 Autoalojamiento | Operar sin depender del alojamiento de ChatGPT | Clonar → instalador Debian o Docker Compose → HTTPS | Servidor estático; no requiere otra PC encendida mientras el servidor está activo. |
| CU-12 Pantalla de tienda | Mostrar fondo y hora decorativos | Tema ambiental → reloj grande → pantalla completa | Uso visual, no señalización comercial garantizada ni control remoto de hardware. |

## Escenario de aceptación de CU-01
**Dado** el panel abierto sin alarmas, **cuando** el usuario selecciona Invierno y vuelve a Reloj, **entonces** se muestra el fondo de invierno con reloj grande y sin indicador de alarma. Al activar una alarma futura, el indicador aparece; al cancelarla, desaparece.

## Escenario de aceptación de CU-04
**Dado** el widget Tareas sin datos, **cuando** se agregan tres tareas y se completa una, **entonces** se indican dos pendientes y una completada. La recarga conserva las tres si localStorage funciona.

## Escenario de aceptación de CU-05
**Dado** el panel local funcionando, **cuando** se abre el EPUB de demostración y se navega al segundo capítulo, **entonces** se muestra el contador 2/2 y el texto, conservando el capítulo cuando IndexedDB está disponible.

## Escenario de aceptación de CU-07
**Dado** Studio con capacidad disponible, **cuando** se guarda la plantilla Hola con GSAP, **entonces** aparece en la navegación y su animación se ejecuta en iframe; salir de la tarjeta detiene su montaje.

## Escenario de aceptación de CU-11
**Dado** un servidor con Docker Compose y puerto disponible, **cuando** se ejecuta `docker compose up -d --wait`, **entonces** el servicio se presenta saludable y responde HTTP 200. Tras poner proxy HTTPS, el acceso por ruta correcta incluye todos los recursos. Los servicios existentes no se sustituyen.

## Qué no promete Lunaria
Sincronización multiusuario, control del firmware de Alexa, funcionamiento de recordatorios con navegador suspendido, reproducción de contenidos restringidos por el proveedor, ni IA integrada de forma automática.

[Manual de usuario](MANUAL.md) · [Instalación Debian](DEBIAN.md) · [Docker](DOCKER.md)
