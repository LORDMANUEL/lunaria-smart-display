# dist/studio.js · referencia línea por línea

Referencia técnica del código fuente original.

**49 líneas.** [Abrir archivo original](../../dist/studio.js) · SHA-256: `e7dd800dbe302335`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../dist/studio.js#L1) | `(function(){` | Abre función inmediatamente invocada para encapsular el módulo Studio. |
| [2](../../dist/studio.js#L2) | `'use strict';` | Activa modo estricto. |
| [3](../../dist/studio.js#L3) | `var $=function(id){return document.getElementById(id);}, deck=window.LunariaDeck, key='lunaria.custom.widgets.v1', modules=[], editId=nul…` | Define helper DOM, puente LunariaDeck, clave de localStorage, colección de widgets, contadores de generación y caché de assets. |
| [4](../../dist/studio.js#L4) | `if(!deck)return;` | Si no hay carrusel inicializado, sale para no romper el panel. |
| [5](../../dist/studio.js#L5) | `try{var raw=JSON.parse(localStorage.getItem(key)\|\|'[]');if(Array.isArray(raw))modules=raw.filter(function(x){return x&&typeof x.id==='s…` | Lee widgets guardados, valida identificador/nombre/HTML, limita tamaño a 40 KB y seis elementos. |
| [6](../../dist/studio.js#L6) | `function save(){try{localStorage.setItem(key,JSON.stringify(modules));return true;}catch(e){alert('No se pudo guardar: el almacenamiento …` | Persiste módulos en localStorage y comunica error si no hay espacio. |
| [7](../../dist/studio.js#L7) | `var templates={` | Abre catálogo de plantillas. |
| [8](../../dist/studio.js#L8) | `hello:{name:'Hola · Anime',gsap:true,three:false,html:ʼ&lt;style&gt;` | Declara Hola Anime con GSAP habilitado y estilos embebidos. |
| [9](../../dist/studio.js#L9) | `body{display:grid;place-items:center;background:radial-gradient(circle at 50% 45%,#553c70,#142244 70%);font-family:system-ui;color:#fff;t…` | Diseña fondo degradado centrado y tipografía del widget Hola. |
| [10](../../dist/studio.js#L10) | `.scene{position:relative;max-width:420px;padding:22px}.moon{font-size:110px;line-height:1;filter:drop-shadow(0 0 22px #f4b5f5)}h1{font-si…` | Da estilo a escena, luna, encabezado, texto y símbolos flotantes. |
| [11](../../dist/studio.js#L11) | `&lt;/style&gt;&lt;div class="scene"&gt;&lt;i style="top:10%;left:10%"&gt;✿&lt;/i&gt;&lt;i style="top:30%;right:7%"&gt;✦&lt;/i&gt;&lt;i st…` | Define elementos HTML originales, luna y saludo. |
| [12](../../dist/studio.js#L12) | `&lt;script&gt;if(window.gsap){gsap.to('.moon',{y:-13,rotation:8,duration:2.4,yoyo:true,repeat:-1,ease:'sine.inOut'});gsap.from('h1,.sub',…` | Ejecuta animaciones GSAP de luna, texto y partículas solo si existe la biblioteca. |
| [13](../../dist/studio.js#L13) | `space:{name:'Órbita espacial',gsap:false,three:true,html:ʼ&lt;style&gt;html,body{background:#060d20;color:#d7e7fa;overflow:hidden;font-fa…` | Declara plantilla espacial con Three.js y CSS para una variante 2D. |
| [14](../../dist/studio.js#L14) | `&lt;div id="caption"&gt;&lt;h1&gt;Órbita Lunaria&lt;/h1&gt;&lt;p&gt;Exploración espacial · 3D ligera&lt;/p&gt;&lt;/div&gt;&lt;div id="spa…` | Crea título, subtítulo y estructura planeta/órbita fallback. |
| [15](../../dist/studio.js#L15) | `&lt;script&gt;` | Inicia script de escena. |
| [16](../../dist/studio.js#L16) | `try{` | Agrupa inicialización 3D en try para manejar fallos. |
| [17](../../dist/studio.js#L17) | `if(!window.THREE)throw Error('Three no disponible');` | Verifica existencia de Three.js. |
| [18](../../dist/studio.js#L18) | `var host=document.getElementById('spaceCanvas'),scene=new THREE.Scene(),camera=new THREE.PerspectiveCamera(48,innerWidth/Math.max(1,inner…` | Crea Scene, cámara en perspectiva y renderer WebGL de bajo consumo, sin antialias. |
| [19](../../dist/studio.js#L19) | `renderer.setPixelRatio(1);renderer.setSize(innerWidth,innerHeight);host.innerHTML='';host.appendChild(renderer.domElement);camera.positio…` | Fija pixel ratio a 1, tamaño del canvas y posición inicial de cámara. |
| [20](../../dist/studio.js#L20) | `var planet=new THREE.Mesh(new THREE.IcosahedronGeometry(1.35,2),new THREE.MeshStandardMaterial({color:0x477cd7,roughness:.82,metalness:.1…` | Dibuja planeta low-poly mediante IcosahedronGeometry y material estándar. |
| [21](../../dist/studio.js#L21) | `var ring=new THREE.Mesh(new THREE.TorusGeometry(2,.035,5,64),new THREE.MeshBasicMaterial({color:0x9ac4ff}));ring.rotation.x=Math.PI/3;sce…` | Crea anillo con TorusGeometry, aplica inclinación y añade a escena. |
| [22](../../dist/studio.js#L22) | `var sat=new THREE.Group(),body=new THREE.Mesh(new THREE.BoxGeometry(.34,.25,.22),new THREE.MeshStandardMaterial({color:0xdceafa,metalness…` | Crea satélite agrupando cuerpo y paneles con mallas geométricas. |
| [23](../../dist/studio.js#L23) | `scene.add(new THREE.HemisphereLight(0xcedeff,0x152044,2));var sun=new THREE.DirectionalLight(0xcbbaff,2.1);sun.position.set(2,4,4);scene.…` | Añade luz hemisférica y direccional para volumen/sombras aproximadas. |
| [24](../../dist/studio.js#L24) | `var geo=new THREE.BufferGeometry(),pts=[];for(var i=0;i&lt;85;i++){pts.push((Math.random()-.5)*24,(Math.random()-.5)*15,-3-Math.random()*…` | Genera posiciones de estrellas, BufferGeometry y sistema de puntos. |
| [25](../../dist/studio.js#L25) | `var last=0;renderer.setAnimationLoop(function(t){if(t-last&lt;33)return;last=t;var a=t*.00033;planet.rotation.y=a*.32;sat.position.set(Ma…` | Limita animación a cerca de 30 fps, rota planeta, calcula órbita del satélite y renderiza. |
| [26](../../dist/studio.js#L26) | `addEventListener('resize',function(){camera.aspect=innerWidth/Math.max(1,innerHeight);camera.updateProjectionMatrix();renderer.setSize(in…` | Actualiza proporción de cámara y tamaño de renderer al cambiar viewport. |
| [27](../../dist/studio.js#L27) | `}catch(e){document.querySelector('#caption p').textContent='WebGL no disponible · animación 2D ligera';}` | Si falla WebGL, conserva variante 2D y comunica el estado. |
| [28](../../dist/studio.js#L28) | `&lt;/script&gt;ʼ},` | Cierra script y objeto de plantilla espacial. |
| [29](../../dist/studio.js#L29) | `clock:{name:'Reloj personal',gsap:false,three:false,html:ʼ&lt;style&gt;body{display:grid;place-items:center;background:linear-gradient(14…` | Declara reloj personalizado HTML/CSS/JS, fecha/hora local actualizadas cada segundo sin librerías. |
| [30](../../dist/studio.js#L30) | `};` | Cierra las plantillas de fábrica. |
| [31](../../dist/studio.js#L31) | `function getAsset(name){if(!assets[name])assets[name]=fetch('vendor/'+name+'.min.js',{credentials:'same-origin'}).then(function(r){if(!r.…` | Carga scripts vendorizados desde el mismo origen una sola vez por promesa; en error quita caché para permitir reintento. |
| [32](../../dist/studio.js#L32) | `function script(text){return '&lt;script&gt;'+text.replace(/&lt;\/script/gi,'&lt;\\/script')+'&lt;/scr'+'ipt&gt;';}` | Encapsula texto JS en etiqueta script y escapa cierres que romperían el documento srcdoc. |
| [33](../../dist/studio.js#L33) | `async function frameFor(m){var libs='';if(m.gsap)libs+=script(await getAsset('gsap'));if(m.three)libs+=script(await getAsset('three'));va…` | Crea iframe srcdoc con sandbox allow-scripts, sin referrer, permisos sensibles denegados, CSP cerrada, librerías locales opcionales y HTML de usuario. |
| [34](../../dist/studio.js#L34) | `function mount(id){var g=++mountGen;currentId=id;Array.prototype.forEach.call(document.querySelectorAll('.customWidgetHost'),function(el)…` | Monta solo el widget actual, limpia otros hosts, usa contador de generación contra resultados asíncronos obsoletos y muestra errores. |
| [35](../../dist/studio.js#L35) | `function stopPreview(){previewGen++;$('widgetPreview').textContent='';$('widgetPreview').classList.add('hidden');}` | Invalida generación de vista previa y la oculta eliminando iframe anterior. |
| [36](../../dist/studio.js#L36) | `document.addEventListener('lunaria-widget',function(e){if(e.detail!=='studio')stopPreview();if(currentId!==e.detail)mount(e.detail);});` | Escucha evento lunaria-widget: cierra preview al salir de Studio y monta el nuevo widget si corresponde. |
| [37](../../dist/studio.js#L37) | `document.addEventListener('visibilitychange',function(){if(document.hidden){mountGen++;Array.prototype.forEach.call(document.querySelecto…` | Al ocultar página libera iframes/preview; al volver monta la tarjeta activa. |
| [38](../../dist/studio.js#L38) | `function ensureCard(m){var card=$(m.id);if(!card){card=document.createElement('section');card.id=m.id;card.className='page widget customW…` | Crea tarjeta e ID del widget con botón Editar y contenedor iframe; la registra en el carrusel. |
| [39](../../dist/studio.js#L39) | `function renderList(){var list=$('studioList');list.textContent='';if(!modules.length){var p=document.createElement('p');p.className='not…` | Renderiza lista de widgets con Abrir, Editar y Eliminar previa confirmación local; actualiza estado y DOM. |
| [40](../../dist/studio.js#L40) | `function openEditor(id,data){editId=id\|\|null;var m=data\|\|modules.find(function(x){return x.id===id;})\|\|{name:'',html:'&lt;h1&gt;Hol…` | Abre editor con plantilla, widget existente o contenido inicial, sincroniza nombre/HTML/checks y desplaza el editor a la vista. |
| [41](../../dist/studio.js#L41) | `function formValue(){return {id:editId\|\|'userwidget-'+Date.now().toString(36),name:$('widgetName').value.trim().slice(0,40),html:$('wid…` | Lee campos y construye objeto; conserva ID en edición o genera uno, limita nombre a 40 caracteres. |
| [42](../../dist/studio.js#L42) | `$('newWidget').onclick=function(){openEditor();};` | Conecta Nuevo widget con editor vacío. |
| [43](../../dist/studio.js#L43) | `Array.prototype.forEach.call(document.querySelectorAll('[data-template]'),function(b){b.onclick=function(){openEditor(null,templates[b.da…` | Conecta los botones de plantilla con sus objetos iniciales. |
| [44](../../dist/studio.js#L44) | `$('cancelWidget').onclick=function(){$('widgetEditor').classList.add('hidden');stopPreview();};` | Oculta editor y destruye preview al cancelar. |
| [45](../../dist/studio.js#L45) | `$('widgetFile').onchange=function(){var f=this.files&&this.files[0];if(!f)return;if(f.size&gt;40000){alert('Máximo 40 KB de HTML por widg…` | Comprueba archivo HTML máximo 40 KB y lo lee con FileReader para completar editor. |
| [46](../../dist/studio.js#L46) | `$('previewWidget').onclick=function(){var m=formValue();if(!m.html.trim()\|\|m.html.length&gt;40000){alert('Añade HTML válido de hasta 40…` | Valida HTML y crea vista previa asíncrona aislada, ignorando resultados de vistas previas viejas. |
| [47](../../dist/studio.js#L47) | `$('saveWidget').onclick=function(){var m=formValue();if(!m.name\|\|!m.html.trim()\|\|m.html.length&gt;40000){alert('Escribe un nombre y c…` | Valida nombre/HTML/cupo, actualiza o agrega, revierte si no guarda, desmonta host previo, cierra edición y selecciona tarjeta. |
| [48](../../dist/studio.js#L48) | `renderList();if(deck.startup==='last'&&modules.some(function(m){return m.id===deck.initial;}))deck.select(deck.initial,true);else mount(d…` | Renderiza la lista, restaura un widget propio si la vista inicial lo requería o monta tarjeta actual. |
| [49](../../dist/studio.js#L49) | `})();` | Cierra y ejecuta la función Studio. |

[Índice de código](README.md)
