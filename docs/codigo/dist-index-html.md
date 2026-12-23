# dist/index.html · referencia línea por línea

Referencia técnica del código fuente original.

**34 líneas.** [Abrir archivo original](../../dist/index.html) · SHA-256: `dd8b9c586ab98c75`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../dist/index.html#L1) | `&lt;!doctype html&gt;` | Declara HTML5 para renderizado estándar. |
| [2](../../dist/index.html#L2) | `&lt;html lang="es"&gt;&lt;head&gt;&lt;meta charset="utf-8"&gt;&lt;meta name="viewport" content="width=device-width, initial-scale=1, view…` | Establece idioma español, codificación, viewport móvil, color de navegador, metadatos y título. |
| [3](../../dist/index.html#L3) | `&lt;style&gt;` | Abre estilos iniciales incrustados. |
| [4](../../dist/index.html#L4) | `:root{--bg:#080f20;--panel:#111e32;--panel2:#17253b;--text:#f4f7ff;--muted:#a9b8cc;--line:#30435d;--gold:#e4c78f;--teal:#76d8c5;--blue:#9…` | Define colores, espaciados y esquema del diseño mediante variables CSS. |
| [5](../../dist/index.html#L5) | `*{box-sizing:border-box}body{margin:0;background:radial-gradient(ellipse at 20% 25%,#1c354d 0%,#0a192b 35%,#070e1b 75%);color:var(--text)…` | Normaliza box model y estilos base del documento, contenedores, encabezado, reloj, tarjetas y textos. |
| [6](../../dist/index.html#L6) | `button,input,select,a{font:inherit}button,a.tap{min-height:46px;min-width:46px;border:1px solid var(--line);border-radius:13px;background…` | Define accesibilidad visual y aspecto general de botones, selectores, estados, campos, radio, overlays y notificaciones. |
| [7](../../dist/index.html#L7) | `@media(max-width:730px){.main{grid-template-columns:1fr}.clockCard{min-height:220px}.clock{font-size:clamp(65px,17vw,120px)}.wrap{gap:10p…` | Adapta rejilla, reloj, botones y espacios a pantallas estrechas. |
| [8](../../dist/index.html#L8) | `@media(min-width:731px) and (max-height:580px){.wrap{padding:12px;gap:8px}.main{gap:10px}.clockCard{min-height:272px;padding:18px}.clock{…` | Compacta el diseño para pantallas horizontales de poca altura. |
| [9](../../dist/index.html#L9) | `@media(prefers-reduced-motion:no-preference){button{transition:background .15s,border-color .15s}}` | Permite transiciones de controles si el usuario no pidió reducir movimiento. |
| [10](../../dist/index.html#L10) | `&lt;/style&gt;&lt;link rel="stylesheet" href="premium.css?v=5"&gt;&lt;link rel="stylesheet" href="themes.css?v=6"&gt;&lt;link rel="styles…` | Cierra estilo base y carga las ocho hojas CSS del diseño, widgets, temas y optimizaciones. |
| [11](../../dist/index.html#L11) | `&lt;body&gt;&lt;div class="bgLayer" id="bgA" aria-hidden="true"&gt;&lt;/div&gt;&lt;div class="bgLayer" id="bgB" aria-hidden="true"&gt;&lt…` | Crea capas dobles de imagen, video ambiental, efectos visuales y cabecera con lanzador/reloj/fullscreen. |
| [12](../../dist/index.html#L12) | `&lt;main class="main widgetDeck" id="widgetDeck" aria-label="Widgets deslizables"&gt;&lt;section class="clockCard widget" id="homeClock"&…` | Abre carrusel y tarjeta reloj con saludo, Wake Lock, hora, fecha e indicadores de alarma/temporizador. |
| [13](../../dist/index.html#L13) | `&lt;section class="content"&gt;&lt;nav class="tabs hidden" aria-label="Panel"&gt;&lt;button data-tab="radio" class="active"&gt;♫ Radio&lt…` | Crea contenedor de tarjetas y navegación alternativa radio/apps/alarmas/ajustes. |
| [14](../../dist/index.html#L14) | `&lt;section class="page active" id="radio"&gt;&lt;div class="label"&gt;Reproductor de radio por internet&lt;/div&gt;&lt;div class="statio…` | Construye el reproductor de radio: estación, filtros, controles, volumen, presets, enlaces y elemento audio. |
| [15](../../dist/index.html#L15) | `&lt;section class="page" id="lists"&gt;&lt;div class="row appsHeading"&gt;&lt;div class="label grow"&gt;Aplicaciones&lt;/div&gt;&lt;butto…` | Abre tarjeta Apps y encabezado de edición. |
| [16](../../dist/index.html#L16) | `&lt;button data-tab="radio" class="appTile" aria-label="Radio" title="Radio"&gt;&lt;span class="tileGlyph radioGlyph"&gt;♫&lt;/span&gt;&l…` | Añade acceso directo a radio. |
| [17](../../dist/index.html#L17) | `&lt;button data-launch="youtube" class="appTile" aria-label="YouTube" title="YouTube"&gt;&lt;span class="tileGlyph youtubeGlyph"&gt;&lt;s…` | Añade icono YouTube con SVG y data-launch. |
| [18](../../dist/index.html#L18) | `&lt;button data-launch="spotify" class="appTile" aria-label="Spotify" title="Spotify"&gt;&lt;span class="tileGlyph spotifyGlyph"&gt;&lt;s…` | Añade icono Spotify con SVG y data-launch. |
| [19](../../dist/index.html#L19) | `&lt;button data-launch="tiktok" class="appTile" aria-label="TikTok" title="TikTok"&gt;&lt;span class="tileGlyph tiktokGlyph"&gt;♪&lt;/spa…` | Añade TikTok y ChatGPT a la rejilla; se enlazan por el proveedor oficial. |
| [20](../../dist/index.html#L20) | `&lt;button id="browseApp" class="appTile" aria-label="Navegador" title="Navegador"&gt;&lt;span class="tileGlyph browserGlyph"&gt;◎&lt;/sp…` | Añade botón para abrir URL mediante el navegador del lanzador. |
| [21](../../dist/index.html#L21) | `&lt;button data-tab="alarm" class="appTile" aria-label="Alarmas" title="Alarmas"&gt;&lt;span class="tileGlyph alarmGlyph"&gt;⏰&lt;/span&g…` | Añade acceso a alarmas. |
| [22](../../dist/index.html#L22) | `&lt;button data-tab="tasks" class="appTile" aria-label="Tareas" title="Tareas"&gt;&lt;span class="tileGlyph taskGlyph"&gt;✓&lt;/span&gt;&…` | Añade tareas, EPUB, Studio y ajustes a la rejilla. |
| [23](../../dist/index.html#L23) | `&lt;button id="showAddApp" class="appTile" aria-label="Añadir aplicación" title="Añadir aplicación"&gt;&lt;span class="tileGlyph addGlyph…` | Añade botón de nueva aplicación personal. |
| [24](../../dist/index.html#L24) | `&lt;/div&gt;&lt;div id="customApps" class="appTiles customAppTiles iconGrid"&gt;&lt;/div&gt;` | Cierra rejilla inicial y prepara contenedor de apps agregadas. |
| [25](../../dist/index.html#L25) | `&lt;div id="browserForm" class="addAppForm hidden"&gt;&lt;div class="field"&gt;&lt;input id="browseURL" type="url" placeholder="https://……` | Define formularios ocultables de navegación/app personal, favoritos y playlists; cierra sección correspondiente. |
| [26](../../dist/index.html#L26) | `&lt;section class="page widget" id="tasks"&gt;&lt;div class="widgetHeader"&gt;&lt;div&gt;&lt;div class="label"&gt;Mi día&lt;/div&gt;&lt;h…` | Define widget Tareas, progreso, formulario de fecha/título, importación y aviso de límites de ejecución. |
| [27](../../dist/index.html#L27) | `&lt;section class="page widget" id="reader"&gt;&lt;div class="widgetHeader readerHead"&gt;&lt;div class="grow"&gt;&lt;div class="label"&g…` | Define lector EPUB con botón de archivo, texto, demo, URL, tamaño y controles de capítulo. |
| [28](../../dist/index.html#L28) | `&lt;section class="page widget" id="studio"&gt;&lt;div class="widgetHeader"&gt;&lt;div&gt;&lt;div class="label"&gt;Personalización&lt;/di…` | Define Studio con plantillas, formulario HTML, importación, dependencias opcionales, preview y lista. |
| [29](../../dist/index.html#L29) | `&lt;section class="page" id="alarm"&gt;&lt;div class="label"&gt;Alarma web experimental&lt;/div&gt;&lt;div class="field"&gt;&lt;input id=…` | Define formulario de alarma, prueba/cancelación y temporizadores de 5, 10 y 25 minutos con advertencia. |
| [30](../../dist/index.html#L30) | `&lt;section class="page" id="config"&gt;&lt;div class="settingsHead"&gt;&lt;div&gt;&lt;div class="label"&gt;Personalización&lt;/div&gt;&l…` | Define galería de 17 temas por colección, Más, Wake Lock, estilo, fondo, audio, rotación, radio personal y formatos. |
| [31](../../dist/index.html#L31) | `&lt;footer class="widgetNav"&gt;&lt;button id="widgetPrev" aria-label="Widget anterior"&gt;‹&lt;/button&gt;&lt;div id="widgetDots" class=…` | Cierra carrusel y crea flechas/puntos de navegación. |
| [32](../../dist/index.html#L32) | `&lt;div class="dialog hidden" id="dialog" role="dialog" aria-modal="true" aria-labelledby="dialogTitle"&gt;&lt;div class="dialogBox launc…` | Crea diálogo multimedia accesible, contenedor iframe, entrada URL, favoritos y fallback del sitio oficial. |
| [33](../../dist/index.html#L33) | `&lt;div class="alarmPanel hidden" id="ringPanel"&gt;&lt;div&gt;&lt;div style="font-size:60px"&gt;⏰&lt;/div&gt;&lt;h1 id="ringTitle"&gt;¡H…` | Define aviso de alarma con apagar/posponer y toast. |
| [34](../../dist/index.html#L34) | `&lt;script src="jszip.min.js"&gt;&lt;/script&gt;&lt;script src="app.js?v=11"&gt;&lt;/script&gt;&lt;script src="studio.js?v=11"&gt;&lt;/sc…` | Carga JSZip, app.js V11 y studio.js V11 en orden, y cierra documento. |

[Índice de código](README.md)
