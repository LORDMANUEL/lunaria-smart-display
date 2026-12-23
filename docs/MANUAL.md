# Manual de usuario · Lunaria V11

## 1. Abrir y navegar
1. Abrí **https://nexusmedi.org/lunaria/** desde un navegador moderno. También sirve una instalación propia siguiendo el [README](../README.md).
2. En Echo Show, decí «Alexa, abre Silk»; escribí la dirección y guárdala en favoritos si Silk lo permite.
3. Deslizá a izquierda o derecha, o usá los puntos y flechas del pie. La primera y última tarjeta se conectan en ambas direcciones.
4. Arriba están Apps, Reloj y Pantalla completa. Reloj activa o sale de la vista enfocada. La pantalla completa depende del navegador.

![Reloj con primavera](media/01-reloj-primavera.jpg)

## 2. Reloj y apariencia
- En **Ajustes → Temas**, elegí una colección (Donghua, Anime, Diosas, Ambientales o Todos) y tocá una miniatura.
- **Rotar** cambia los fondos automáticamente al intervalo configurado.
- **Escenas animadas** activa/desactiva partículas, expresiones y efectos ambientales.
- Tocá **Más** para cambiar estilo del reloj, 12/24 horas, modo nocturno, vista inicial y bloqueo de pantalla.
- En Más, se puede colocar una URL HTTPS de una imagen o MP4/WebM autorizado. También se puede seleccionar un video local (máximo 25 MB), elegir cubrir/contener y activar audio. El video ambiental incluido no depende de Internet.
- Para minimizar el uso del dispositivo, desactivá escenas animadas o usá una imagen.

![Galería de temas](media/10-ajustes.jpg)

Las expresiones son capas de imágenes y animaciones CSS, no un avatar que converse. El bloqueo de suspensión necesita HTTPS/localhost y soporte de Wake Lock; Alexa puede detener Silk. No se modifica firmware.

## 3. Música y radio
1. Ir a **Radio**.
2. Filtrar por China, Japón, Anime, Relax, Mis radios o Todas.
3. Tocar una emisora o el botón de reproducción. Ajustar volumen y apagado a 30 minutos.
4. En Ajustes → Más, introducir nombre y URL HTTPS directa de audio para agregar una emisora propia.
5. J1 HITS utiliza su página oficial. Cuando una emisora no funciona, probá otra o abrí el enlace de origen.

![Panel de radio](media/05-radio-anime.jpg)

Las radios se reproducen directamente desde sus servidores; Lunaria no almacena música. Se necesita conexión y algunos navegadores exigen tocar Reproducir.

## 4. Aplicaciones y favoritos
En **Apps**, seleccioná YouTube, Spotify o TikTok; pegá un enlace compatible, abrilo y guardalo en favoritos. ChatGPT abre su sitio oficial en otra pestaña y no recibe contraseñas en Lunaria. Spotify puede exigir cuenta, región o navegador compatible; algunos contenidos de YouTube/TikTok no aceptan incrustaciones.

![Lanzador de aplicaciones](media/06-apps.jpg)

- **Navegador**: abre una URL HTTPS si la web permite incrustación. Si no, usa «Abrir sitio oficial».
- **Añadir aplicación**: nombre, URL y Guardar. Hasta 12 aplicaciones personales; Editar muestra el control de eliminación.
- **Favoritos y playlists**: hasta 10 contenidos compatibles guardados en el navegador. En TikTok usá la URL completa de un video/lista pública; el feed completo se abre aparte.

## 5. Tareas y recordatorios
1. Abrí **Tareas → +**.
2. Escribí una tarea, opcionalmente una fecha futura, y guardá.
3. Marcá el círculo para completar; vuelve a tocarlo para reabrir. La X elimina.
4. Para importar, desplegá «Importar tareas de Amix», pegá una por línea y tocá Importar. Una URL con fragmento `#tareas=...` prepara una lista para revisión; no la agrega sin confirmación.
5. Se guardan como máximo 60 tareas por navegador. El aviso se comprueba cada 15 segundos mientras el panel pueda ejecutarse.

![Tareas de ejemplo](media/07-tareas.jpg)

## 6. Lectura EPUB
1. Abrí **Lectura → + EPUB** para elegir un archivo propio de hasta 20 MB sin DRM. Alternativamente, «Abrir enlace» admite una URL HTTPS directa que permita la lectura por CORS.
2. «Leer demo» abre el libro incluido *Un momento de calma*.
3. Cambiá de capítulo con las flechas y tamaño con Aa.
4. La lectura extrae texto, no ejecuta HTML/scripts del libro. Guarda el capítulo en IndexedDB cuando el navegador lo admite.

![Libro abierto](media/08-lectura-epub.jpg)

## 7. Studio: widgets propios
1. Abrí **Lunaria Studio**, elegí una plantilla (Hola, Órbita, Reloj propio) o + Widget.
2. Poné el nombre, pegá HTML/CSS/JavaScript o importá un HTML local. Límite 40 KB de código por widget.
3. Marcá GSAP o Three.js solo si el código utiliza esa biblioteca. Tocá Vista previa y Guardar widget.
4. Se agrega la tarjeta al carrusel (máximo seis). Edición y eliminación desde Studio.
5. El HTML personalizado corre en iframe aislado, sin red arbitraria, cámara, micrófono ni acceso al almacenamiento del panel. WebGL puede no existir en Silk: la plantilla espacial tiene un reemplazo 2D.

![Studio](media/09-studio.jpg)
![Widget Hola en ejecución](media/11-widget-gsap.jpg)

### Ejemplo HTML
```html
<style>
  body { display:grid; place-items:center; height:100vh; background:#182747;
         color:white; margin:0; font-family:system-ui; }
  #saludo { font-size:clamp(24px,8vw,64px); }
</style>
<h1 id="saludo">¡Buen día!</h1>
<script>
  if (window.gsap) {
    gsap.to("#saludo", {y:-12, duration:1.4, yoyo:true, repeat:-1});
  }
</script>
```
Marcá GSAP para que se cargue la biblioteca incorporada.

## 8. Alarmas y temporizador
- En Alarmas elegí hora y tocá Activar; si ya pasó, se programa para mañana.
- Probar permite escuchar el sonido de prueba; Quitar elimina la alarma. El reloj solo muestra indicador cuando existe una alarma o temporizador activo.
- Temporizador de 5, 10 o 25 minutos y Detener.
- Posponer crea un temporizador de cinco minutos tras el aviso.
- Para despertar o citas importantes, usá las alarmas nativas de Alexa. Lunaria no puede sonar si el navegador se suspendió o cerró.

![Alarmas](media/12-alarmas.jpg)

## 9. Privacidad, almacenamiento y solución de problemas
- No se necesita cuenta de Lunaria. Las preferencias, favoritos, tareas y widgets están en localStorage; EPUB y videos locales, en IndexedDB. El contenido no se sube a Nexus.
- Cada navegador, dominio y puerto tiene su propia información. Limpiar los datos del sitio elimina los datos locales. La app no tiene sincronización ni respaldo automático de usuario.
- **Pantalla apagada**: HTTPS y activar Wake Lock; verificar que diga «PANTALLA ACTIVA». El equipo puede suspender de todos modos.
- **Radio sin audio**: verificar volumen, red y abrir reproductor oficial.
- **Web que no carga**: usar página oficial; no quitar protecciones de iframe.
- **EPUB no abre**: revisar tamaño, DRM, URL directa/CORS y estructura.
- **Widget lento**: desactivar Three.js, reducir partículas o borrar el widget; se detiene al cambiar de tarjeta.
- **Actualización**: recargar página. Si cambiás de servidor, las configuraciones no se migran.

[Volver al README](../README.md) · [Casos de uso](CASOS-DE-USO.md) · [Arquitectura](ARCHITECTURE.md)
