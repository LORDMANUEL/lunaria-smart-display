# Servidor portable y empaquetado · referencia línea por línea

Los enlaces señalan las líneas del código Go, manifiestos y scripts de instalación de los paquetes 11.0.0. No incluye archivos binarios ni textos de instrucciones.

## server.go
[131 líneas](../../server.go) · SHA-256: `8ec891ca6b6397c3`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../server.go#L1) | `// Lunaria Smart Display: a lightweight, local-only-by-default HTTP server.` | Identifica el servidor embebido y la escucha local por defecto. |
| [2](../../server.go#L2) | `// Copyright 2026 Luis Manuel Fajardo Rivera / Lunaria Studio.` | Aviso de titularidad de Lunaria. |
| [3](../../server.go#L3) | `// See LICENSE for source usage terms.` | Remite a los términos del archivo LICENSE. |
| [4](../../server.go#L4) | `package main` | Declara paquete ejecutable main. |
| [5](../../server.go#L5) | `—` | Separación visual entre bloques del archivo. |
| [6](../../server.go#L6) | `import (` | Abre lista de imports de biblioteca estándar. |
| [7](../../server.go#L7) | `"bytes"` | bytes permite leer cada recurso por desplazamiento para HTTP Range. |
| [8](../../server.go#L8) | `"context"` | context coordina el cierre con plazo. |
| [9](../../server.go#L9) | `"embed"` | embed incorpora recursos en el binario. |
| [10](../../server.go#L10) | `"flag"` | flag analiza argumentos CLI. |
| [11](../../server.go#L11) | `"fmt"` | fmt imprime versión. |
| [12](../../server.go#L12) | `"io/fs"` | io/fs valida rutas de archivos embebidos. |
| [13](../../server.go#L13) | `"log"` | log registra escucha y errores. |
| [14](../../server.go#L14) | `"mime"` | mime registra extensiones del panel. |
| [15](../../server.go#L15) | `"net"` | net abre sockets TCP y valida host/puerto. |
| [16](../../server.go#L16) | `"net/http"` | net/http implementa servidor y HTTP estándar. |
| [17](../../server.go#L17) | `"os"` | os lee variables de entorno e interrupciones. |
| [18](../../server.go#L18) | `"os/signal"` | os/signal transforma señales en cancelación. |
| [19](../../server.go#L19) | `"path"` | path normaliza rutas web. |
| [20](../../server.go#L20) | `"strings"` | strings compara y divide rutas. |
| [21](../../server.go#L21) | `"syscall"` | syscall identifica SIGTERM. |
| [22](../../server.go#L22) | `"time"` | time soporta intervalos y plazos. |
| [23](../../server.go#L23) | `)` | Cierra los imports. |
| [24](../../server.go#L24) | `—` | Separación visual entre bloques del archivo. |
| [25](../../server.go#L25) | `// Embed only the public web assets, never the repository, docs, or secrets.` | Aclara que se incorpora solamente dist, nunca documentos privados. |
| [26](../../server.go#L26) | `//` | Separa comentario y directiva de compilación. |
| [27](../../server.go#L27) | `//go:embed dist` | Directiva de compilación que embebe la carpeta dist en el ejecutable. |
| [28](../../server.go#L28) | `var webAssets embed.FS` | Declara un sistema de archivos embebido de solo lectura. |
| [29](../../server.go#L29) | `—` | Separación visual entre bloques del archivo. |
| [30](../../server.go#L30) | `const version = "11.0.0"` | Fija versión pública del binario. |
| [31](../../server.go#L31) | `const defaultListen = "127.0.0.1:8787"` | Establece escucha predeterminada loopback puerto 8787. |
| [32](../../server.go#L32) | `—` | Separación visual entre bloques del archivo. |
| [33](../../server.go#L33) | `func init() {` | Inicialización antes de main. |
| [34](../../server.go#L34) | `for extension, kind := range map[string]string{` | Recorre mapa de extensión a MIME para recursos integrados. |
| [35](../../server.go#L35) | `".html": "text/html; charset=utf-8", ".css": "text/css; charset=utf-8",` | Registra HTML y CSS con codificación UTF-8. |
| [36](../../server.go#L36) | `".js": "application/javascript; charset=utf-8", ".webp": "image/webp",` | Registra JavaScript y WebP con los MIME correctos. |
| [37](../../server.go#L37) | `".mp4": "video/mp4", ".epub": "application/epub+zip",` | Registra MP4 y EPUB para reproducción y descarga. |
| [38](../../server.go#L38) | `} {` | Cierra literal del mapa y abre iteración. |
| [39](../../server.go#L39) | `_ = mime.AddExtensionType(extension, kind)` | Registra cada extensión; descarta error no crítico de MIME. |
| [40](../../server.go#L40) | `}` | Cierra iteración de tipos. |
| [41](../../server.go#L41) | `}` | Cierra init. |
| [42](../../server.go#L42) | `—` | Separación visual entre bloques del archivo. |
| [43](../../server.go#L43) | `// appHandler intentionally serves only embedded files. Directory listings,` | Documenta la regla de acceso únicamente a recursos embebidos. |
| [44](../../server.go#L44) | `// dotfiles, traversal, non-HTTP read methods, and alternate roots are rejected.` | Explicita exclusión de listado, ocultos, traversal y métodos de escritura. |
| [45](../../server.go#L45) | `func appHandler(w http.ResponseWriter, r *http.Request) {` | Declara handler HTTP con ResponseWriter y Request. |
| [46](../../server.go#L46) | `w.Header().Set("X-Content-Type-Options", "nosniff")` | Añade nosniff a todas las respuestas. |
| [47](../../server.go#L47) | `w.Header().Set("Referrer-Policy", "strict-origin-when-cross-origin")` | Limita el referrer enviado a otros sitios. |
| [48](../../server.go#L48) | `if r.Method != http.MethodGet && r.Method != http.MethodHead {` | Solo permite GET y HEAD; no admite escritura ni upload. |
| [49](../../server.go#L49) | `w.Header().Set("Allow", "GET, HEAD")` | Declara métodos aceptados por cabecera Allow. |
| [50](../../server.go#L50) | `http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)` | Devuelve 405 para métodos no soportados. |
| [51](../../server.go#L51) | `return` | Termina el handler sin servir un archivo. |
| [52](../../server.go#L52) | `}` | Cierra chequeo de método. |
| [53](../../server.go#L53) | `name := strings.TrimPrefix(r.URL.Path, "/")` | Elimina barra inicial de la ruta web. |
| [54](../../server.go#L54) | `if name == "" {` | Comprueba si la ruta es raíz. |
| [55](../../server.go#L55) | `name = "index.html"` | Traduce raíz a index.html. |
| [56](../../server.go#L56) | `}` | Cierra tratamiento de raíz. |
| [57](../../server.go#L57) | `if !fs.ValidPath(name) \|\| name != path.Clean(name) \|\| strings.ContainsAny(name, "\\:") {` | Rechaza rutas inválidas, normalización distinta, barras invertidas y dos puntos. |
| [58](../../server.go#L58) | `http.NotFound(w, r)` | Devuelve 404 en ruta no permitida. |
| [59](../../server.go#L59) | `return` | Termina para evitar acceso. |
| [60](../../server.go#L60) | `}` | Cierra validación. |
| [61](../../server.go#L61) | `for _, component := range strings.Split(name, "/") {` | Recorre cada segmento de ruta. |
| [62](../../server.go#L62) | `if strings.HasPrefix(component, ".") {` | Rechaza todo componente que empiece por punto. |
| [63](../../server.go#L63) | `http.NotFound(w, r)` | Devuelve 404 para recursos ocultos. |
| [64](../../server.go#L64) | `return` | Termina. |
| [65](../../server.go#L65) | `}` | Cierra filtro de componente. |
| [66](../../server.go#L66) | `}` | Cierra bucle de componentes. |
| [67](../../server.go#L67) | `data, err := webAssets.ReadFile("dist/" + name)` | Lee el archivo exacto dentro de dist embebido (sin disco del host). |
| [68](../../server.go#L68) | `if err != nil {` | Comprueba si no existe o no puede leerse. |
| [69](../../server.go#L69) | `http.NotFound(w, r)` | Devuelve 404. |
| [70](../../server.go#L70) | `return` | Termina handler. |
| [71](../../server.go#L71) | `}` | Cierra manejo de error. |
| [72](../../server.go#L72) | `if name == "index.html" {` | Identifica documento principal. |
| [73](../../server.go#L73) | `w.Header().Set("Cache-Control", "no-cache")` | Pide revalidación del HTML en cada navegación. |
| [74](../../server.go#L74) | `} else {` | Para recursos que no son index. |
| [75](../../server.go#L75) | `w.Header().Set("Cache-Control", "public, max-age=3600")` | Permite caché de una hora para archivos estáticos. |
| [76](../../server.go#L76) | `}` | Cierra bifurcación de caché. |
| [77](../../server.go#L77) | `if kind := mime.TypeByExtension(path.Ext(name)); kind != "" {` | Busca MIME según extensión. |
| [78](../../server.go#L78) | `w.Header().Set("Content-Type", kind)` | Asigna Content-Type detectado. |
| [79](../../server.go#L79) | `}` | Cierra chequeo de MIME. |
| [80](../../server.go#L80) | `// ServeContent handles HTTP HEAD, byte ranges, and content lengths.` | Documenta el uso de ServeContent para HEAD/rangos/longitud. |
| [81](../../server.go#L81) | `http.ServeContent(w, r, name, time.Time{}, bytes.NewReader(data))` | Sirve los bytes mediante reader seekable y lógica HTTP nativa. |
| [82](../../server.go#L82) | `}` | Cierra appHandler. |
| [83](../../server.go#L83) | `—` | Separación visual entre bloques del archivo. |
| [84](../../server.go#L84) | `func main() {` | Punto de entrada del ejecutable. |
| [85](../../server.go#L85) | `listenDefault := os.Getenv("LUNARIA_LISTEN")` | Consulta variable de entorno LUNARIA_LISTEN (systemd). |
| [86](../../server.go#L86) | `if listenDefault == "" {` | Comprueba si está vacía. |
| [87](../../server.go#L87) | `listenDefault = defaultListen` | Usa loopback predeterminado. |
| [88](../../server.go#L88) | `}` | Cierra configuración de fallback. |
| [89](../../server.go#L89) | `address := flag.String("listen", listenDefault, "Address and port; default 127.0.0.1:8787")` | Declara parámetro de línea de comando listen. |
| [90](../../server.go#L90) | `printVersion := flag.Bool("version", false, "Print Lunaria version")` | Declara opción version. |
| [91](../../server.go#L91) | `flag.Parse()` | Analiza argumentos. |
| [92](../../server.go#L92) | `if *printVersion {` | Si se solicita version. |
| [93](../../server.go#L93) | `fmt.Println("Lunaria Smart Display " + version)` | Imprime nombre y versión, sin abrir puerto. |
| [94](../../server.go#L94) | `return` | Termina ejecución. |
| [95](../../server.go#L95) | `}` | Cierra opción de versión. |
| [96](../../server.go#L96) | `if _, _, err := net.SplitHostPort(*address); err != nil {` | Comprueba formato de host:puerto. |
| [97](../../server.go#L97) | `log.Fatalf("Invalid listen address: %v", err)` | Falla explícitamente con dirección inválida. |
| [98](../../server.go#L98) | `}` | Cierra validación. |
| [99](../../server.go#L99) | `server := &http.Server{` | Construye servidor HTTP estándar. |
| [100](../../server.go#L100) | `Addr: *address, Handler: http.HandlerFunc(appHandler), ReadHeaderTimeout: 5 * time.Second,` | Asigna dirección, handler y cinco segundos máximos para cabeceras. |
| [101](../../server.go#L101) | `ReadTimeout: 10 * time.Second, WriteTimeout: 30 * time.Second, IdleTimeout: 30 * time.Second,` | Define límites de lectura/escritura/conexión ociosa. |
| [102](../../server.go#L102) | `MaxHeaderBytes: 16 &lt;&lt; 10,` | Limita cabeceras a 16 KiB. |
| [103](../../server.go#L103) | `}` | Cierra configuración. |
| [104](../../server.go#L104) | `handled, err := runService(server)` | Detecta si se ejecuta bajo servicio de Windows o de forma portable. |
| [105](../../server.go#L105) | `if err != nil {` | Comprueba fallo del servicio. |
| [106](../../server.go#L106) | `log.Fatal(err)` | Informa error y termina. |
| [107](../../server.go#L107) | `}` | Cierra manejo de error. |
| [108](../../server.go#L108) | `if handled {` | Si el servicio SCM fue el responsable de ejecutar. |
| [109](../../server.go#L109) | `return` | Termina main para no iniciar otro listener. |
| [110](../../server.go#L110) | `}` | Cierra rama modo servicio. |
| [111](../../server.go#L111) | `listener, err := net.Listen("tcp", server.Addr)` | Intenta abrir listener TCP para modo portable/Linux. |
| [112](../../server.go#L112) | `if err != nil {` | Comprueba si bind falla. |
| [113](../../server.go#L113) | `log.Fatal(err)` | Imprime error y termina (por ejemplo puerto ocupado). |
| [114](../../server.go#L114) | `}` | Cierra manejo de bind. |
| [115](../../server.go#L115) | `log.Printf("Lunaria %s: http://%s/", version, listener.Addr())` | Registra URL y puerto enlazado. |
| [116](../../server.go#L116) | `ctx, stop := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)` | Crea contexto cancelable por Ctrl+C o SIGTERM. |
| [117](../../server.go#L117) | `defer stop()` | Libera suscripción a señales al salir. |
| [118](../../server.go#L118) | `done := make(chan struct{})` | Canal de confirmación de cierre. |
| [119](../../server.go#L119) | `go func() {` | Inicia goroutine encargada de cierre ordenado. |
| [120](../../server.go#L120) | `defer close(done)` | Cierra canal al acabar la goroutine. |
| [121](../../server.go#L121) | `&lt;-ctx.Done()` | Espera señal de parada. |
| [122](../../server.go#L122) | `shutdown, cancel := context.WithTimeout(context.Background(), 5*time.Second)` | Crea plazo de cinco segundos para cierre. |
| [123](../../server.go#L123) | `defer cancel()` | Libera contexto de plazo. |
| [124](../../server.go#L124) | `_ = server.Shutdown(shutdown)` | Solicita Shutdown del servidor HTTP. |
| [125](../../server.go#L125) | `}()` | Ejecuta goroutine. |
| [126](../../server.go#L126) | `if err := server.Serve(listener); err != nil && err != http.ErrServerClosed {` | Sirve el listener y diferencia cierre normal de fallo. |
| [127](../../server.go#L127) | `log.Fatal(err)` | Muestra fallo inesperado. |
| [128](../../server.go#L128) | `}` | Cierra manejo de Serve. |
| [129](../../server.go#L129) | `stop()` | Cancela contexto si Serve terminó. |
| [130](../../server.go#L130) | `&lt;-done` | Espera fin de goroutine de cierre. |
| [131](../../server.go#L131) | `}` | Cierra main. |

## service_windows.go
[65 líneas](../../service_windows.go) · SHA-256: `bebc2029041bbffe`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../service_windows.go#L1) | `//go:build windows` | Restricción de compilación: solo GOOS windows. |
| [2](../../service_windows.go#L2) | `—` | Separación visual entre bloques del archivo. |
| [3](../../service_windows.go#L3) | `package main` | Paquete ejecutable. |
| [4](../../service_windows.go#L4) | `—` | Separación visual entre bloques del archivo. |
| [5](../../service_windows.go#L5) | `import (` | Abre imports. |
| [6](../../service_windows.go#L6) | `"context"` | context para cierre con plazo. |
| [7](../../service_windows.go#L7) | `"errors"` | errors permite comparar errores de cierre. |
| [8](../../service_windows.go#L8) | `"net"` | net abre listener. |
| [9](../../service_windows.go#L9) | `"net/http"` | net/http sirve recursos y apaga servidor. |
| [10](../../service_windows.go#L10) | `"time"` | time establece timeout. |
| [11](../../service_windows.go#L11) | `—` | Separación visual entre bloques del archivo. |
| [12](../../service_windows.go#L12) | `"golang.org/x/sys/windows/svc"` | x/sys/windows/svc implementa SCM nativo. |
| [13](../../service_windows.go#L13) | `)` | Cierra imports. |
| [14](../../service_windows.go#L14) | `—` | Separación visual entre bloques del archivo. |
| [15](../../service_windows.go#L15) | `const windowsServiceName = "LunariaSmartDisplay"` | Define nombre exacto del servicio a registrar. |
| [16](../../service_windows.go#L16) | `—` | Separación visual entre bloques del archivo. |
| [17](../../service_windows.go#L17) | `type lunariaService struct{ server *http.Server }` | Estructura con referencia al servidor HTTP. |
| [18](../../service_windows.go#L18) | `—` | Separación visual entre bloques del archivo. |
| [19](../../service_windows.go#L19) | `// Execute implements the Windows Service Control Manager lifecycle.` | Documenta que Execute implementa ciclo de vida SCM. |
| [20](../../service_windows.go#L20) | `func (s *lunariaService) Execute(_ []string, requests &lt;-chan svc.ChangeRequest, changes chan&lt;- svc.Status) (bool, uint32) {` | Firma de handler: recibe cambios SCM y envía estado del servicio. |
| [21](../../service_windows.go#L21) | `changes &lt;- svc.Status{State: svc.StartPending}` | Informa al SCM inicio pendiente. |
| [22](../../service_windows.go#L22) | `listener, err := net.Listen("tcp", s.server.Addr)` | Intenta bind antes de declarar servicio corriendo. |
| [23](../../service_windows.go#L23) | `if err != nil {` | Comprueba error de bind. |
| [24](../../service_windows.go#L24) | `return true, 1` | Retorna código de error específico 1. |
| [25](../../service_windows.go#L25) | `}` | Cierra error. |
| [26](../../service_windows.go#L26) | `errCh := make(chan error, 1)` | Canal buffer para final de Serve. |
| [27](../../service_windows.go#L27) | `go func() { errCh &lt;- s.server.Serve(listener) }()` | Ejecuta servidor en goroutine. |
| [28](../../service_windows.go#L28) | `current := svc.Status{State: svc.Running, Accepts: svc.AcceptStop \| svc.AcceptShutdown}` | Define estado Running y acepta Stop/Shutdown. |
| [29](../../service_windows.go#L29) | `changes &lt;- current` | Notifica Running a SCM. |
| [30](../../service_windows.go#L30) | `for {` | Abre bucle del servicio. |
| [31](../../service_windows.go#L31) | `select {` | Selecciona entre final del servidor y solicitudes SCM. |
| [32](../../service_windows.go#L32) | `case err := &lt;-errCh:` | Recibe resultado de Serve. |
| [33](../../service_windows.go#L33) | `if err != nil && !errors.Is(err, http.ErrServerClosed) {` | Comprueba error distinto de cierre esperado. |
| [34](../../service_windows.go#L34) | `return true, 2` | Retorna código específico 2. |
| [35](../../service_windows.go#L35) | `}` | Cierra condición. |
| [36](../../service_windows.go#L36) | `return false, 0` | Retorna cierre exitoso. |
| [37](../../service_windows.go#L37) | `case request, ok := &lt;-requests:` | Recibe petición SCM (o canal cerrado). |
| [38](../../service_windows.go#L38) | `if !ok {` | Verifica que canal sigue activo. |
| [39](../../service_windows.go#L39) | `return false, 0` | Termina si canal cerrado. |
| [40](../../service_windows.go#L40) | `}` | Cierra condición. |
| [41](../../service_windows.go#L41) | `switch request.Cmd {` | Selecciona comando SCM. |
| [42](../../service_windows.go#L42) | `case svc.Interrogate:` | Interrogate consulta estado actual. |
| [43](../../service_windows.go#L43) | `changes &lt;- current` | Responde con Running actual. |
| [44](../../service_windows.go#L44) | `case svc.Stop, svc.Shutdown:` | Stop o Shutdown solicitan apagar. |
| [45](../../service_windows.go#L45) | `changes &lt;- svc.Status{State: svc.StopPending}` | Informa StopPending. |
| [46](../../service_windows.go#L46) | `ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)` | Prepara contexto de cierre máximo cinco segundos. |
| [47](../../service_windows.go#L47) | `_ = s.server.Shutdown(ctx)` | Apaga servidor HTTP ordenadamente. |
| [48](../../service_windows.go#L48) | `cancel()` | Cancela contexto. |
| [49](../../service_windows.go#L49) | `return false, 0` | Termina servicio con éxito. |
| [50](../../service_windows.go#L50) | `}` | Cierra switch. |
| [51](../../service_windows.go#L51) | `}` | Cierra select. |
| [52](../../service_windows.go#L52) | `}` | Cierra bucle. |
| [53](../../service_windows.go#L53) | `}` | Cierra Execute. |
| [54](../../service_windows.go#L54) | `—` | Separación visual entre bloques del archivo. |
| [55](../../service_windows.go#L55) | `// A portable double click/console invocation does not run under SCM.` | Explica que modo portable no depende de SCM. |
| [56](../../service_windows.go#L56) | `func runService(server *http.Server) (bool, error) {` | Declara función runService especial Windows. |
| [57](../../service_windows.go#L57) | `isService, err := svc.IsWindowsService()` | Detecta contexto de servicio mediante API nativa. |
| [58](../../service_windows.go#L58) | `if err != nil {` | Comprueba error. |
| [59](../../service_windows.go#L59) | `return false, err` | Devuelve error al llamador sin intentar otro servicio. |
| [60](../../service_windows.go#L60) | `}` | Cierra condición. |
| [61](../../service_windows.go#L61) | `if !isService {` | Si no está siendo ejecutado por SCM. |
| [62](../../service_windows.go#L62) | `return false, nil` | Informa al main que debe usar modo portable. |
| [63](../../service_windows.go#L63) | `}` | Cierra modo portable. |
| [64](../../service_windows.go#L64) | `return true, svc.Run(windowsServiceName, &lunariaService{server: server})` | Arranca ciclo de vida Windows con nombre y handler. |
| [65](../../service_windows.go#L65) | `}` | Cierra runService. |

## service_other.go
[8 líneas](../../service_other.go) · SHA-256: `a909665517603493`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../service_other.go#L1) | `//go:build !windows` | Comentario/directiva: go:build !windows |
| [2](../../service_other.go#L2) | `—` | Separación visual entre bloques del archivo. |
| [3](../../service_other.go#L3) | `package main` | Declara paquete ejecutable main. |
| [4](../../service_other.go#L4) | `—` | Separación visual entre bloques del archivo. |
| [5](../../service_other.go#L5) | `import "net/http"` | Abre las dependencias importadas por el módulo. |
| [6](../../service_other.go#L6) | `—` | Separación visual entre bloques del archivo. |
| [7](../../service_other.go#L7) | `// On Unix, systemd handles process supervision; run as an ordinary executable.` | Comentario/directiva: On Unix, systemd handles process supervision; run as an ordinary executable. |
| [8](../../service_other.go#L8) | `func runService(_ *http.Server) (bool, error) { return false, nil }` | En Unix no hay SCM Windows; devuelve false para ejecutar el servidor normal bajo systemd. |

## server_test.go
[56 líneas](../../server_test.go) · SHA-256: `3e2a25e40340e28d`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../server_test.go#L1) | `package main` | Declara paquete ejecutable main. |
| [2](../../server_test.go#L2) | `—` | Separación visual entre bloques del archivo. |
| [3](../../server_test.go#L3) | `import (` | Abre las dependencias importadas por el módulo. |
| [4](../../server_test.go#L4) | `"io"` | Nombre de biblioteca estándar importada por la prueba. |
| [5](../../server_test.go#L5) | `"net/http"` | Nombre de biblioteca estándar importada por la prueba. |
| [6](../../server_test.go#L6) | `"net/http/httptest"` | Nombre de biblioteca estándar importada por la prueba. |
| [7](../../server_test.go#L7) | `"strings"` | Nombre de biblioteca estándar importada por la prueba. |
| [8](../../server_test.go#L8) | `"testing"` | Nombre de biblioteca estándar importada por la prueba. |
| [9](../../server_test.go#L9) | `)` | Cierra el bloque anterior de configuración o ejecución. |
| [10](../../server_test.go#L10) | `—` | Separación visual entre bloques del archivo. |
| [11](../../server_test.go#L11) | `func TestEmbeddedApp(t *testing.T) {` | Inicia una prueba automatizada de EmbeddedApp. |
| [12](../../server_test.go#L12) | `for _, name := range []string{"/", "/app.js", "/donghua-spring.webp", "/lunaria-demo.epub", "/vendor/three.min.js"} {` | Itera los recursos o rutas de prueba listados para verificar cada comportamiento. |
| [13](../../server_test.go#L13) | `req := httptest.NewRequest(http.MethodGet, name, nil)` | Simula una solicitud GET/HEAD/POST al handler sin abrir un puerto real. |
| [14](../../server_test.go#L14) | `w := httptest.NewRecorder()` | Crea un recolector de código HTTP, cabeceras y cuerpo para comprobar el resultado. |
| [15](../../server_test.go#L15) | `appHandler(w, req)` | Ejecuta el handler real del servidor sobre la solicitud simulada. |
| [16](../../server_test.go#L16) | `if w.Code != 200 \|\| w.Body.Len() == 0 {` | Comprueba código HTTP y/o longitud y cabeceras de la respuesta esperada. |
| [17](../../server_test.go#L17) | `t.Fatalf("%s: %d, %d bytes", name, w.Code, w.Body.Len())` | Falla la prueba y reporta dato observado si la aserción anterior no se cumple. |
| [18](../../server_test.go#L18) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [19](../../server_test.go#L19) | `if w.Header().Get("X-Content-Type-Options") != "nosniff" {` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [20](../../server_test.go#L20) | `t.Fatal("missing header")` | Falla la prueba y reporta dato observado si la aserción anterior no se cumple. |
| [21](../../server_test.go#L21) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [22](../../server_test.go#L22) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [23](../../server_test.go#L23) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [24](../../server_test.go#L24) | `—` | Separación visual entre bloques del archivo. |
| [25](../../server_test.go#L25) | `func TestVideoRange(t *testing.T) {` | Inicia una prueba automatizada de VideoRange. |
| [26](../../server_test.go#L26) | `req := httptest.NewRequest(http.MethodGet, "/orbit-loop.mp4", nil)` | Simula una solicitud GET/HEAD/POST al handler sin abrir un puerto real. |
| [27](../../server_test.go#L27) | `req.Header.Set("Range", "bytes=0-1023")` | Establece cabecera Range para comprobar entrega parcial real de MP4. |
| [28](../../server_test.go#L28) | `w := httptest.NewRecorder()` | Crea un recolector de código HTTP, cabeceras y cuerpo para comprobar el resultado. |
| [29](../../server_test.go#L29) | `appHandler(w, req)` | Ejecuta el handler real del servidor sobre la solicitud simulada. |
| [30](../../server_test.go#L30) | `if w.Code != 206 \|\| w.Body.Len() != 1024 \|\| !strings.HasPrefix(w.Header().Get("Content-Range"), "bytes 0-1023/") {` | Comprueba código HTTP y/o longitud y cabeceras de la respuesta esperada. |
| [31](../../server_test.go#L31) | `t.Fatalf("range = %d, %d, %s", w.Code, w.Body.Len(), w.Header().Get("Content-Range"))` | Falla la prueba y reporta dato observado si la aserción anterior no se cumple. |
| [32](../../server_test.go#L32) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [33](../../server_test.go#L33) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [34](../../server_test.go#L34) | `—` | Separación visual entre bloques del archivo. |
| [35](../../server_test.go#L35) | `func TestNoDirectoryListingOrTraversal(t *testing.T) {` | Inicia una prueba automatizada de NoDirectoryListingOrTraversal. |
| [36](../../server_test.go#L36) | `for _, path := range []string{"/vendor/", "/../LICENSE", "/%2e%2e/LICENSE", "/missing.html", "/.git/config", "/vendor%5c..%5cindex.html"} {` | Itera los recursos o rutas de prueba listados para verificar cada comportamiento. |
| [37](../../server_test.go#L37) | `w := httptest.NewRecorder()` | Crea un recolector de código HTTP, cabeceras y cuerpo para comprobar el resultado. |
| [38](../../server_test.go#L38) | `appHandler(w, httptest.NewRequest(http.MethodGet, path, nil))` | Simula una solicitud GET/HEAD/POST al handler sin abrir un puerto real. |
| [39](../../server_test.go#L39) | `if w.Code != 404 {` | Comprueba código HTTP y/o longitud y cabeceras de la respuesta esperada. |
| [40](../../server_test.go#L40) | `t.Fatalf("%s unexpectedly returned %d", path, w.Code)` | Falla la prueba y reporta dato observado si la aserción anterior no se cumple. |
| [41](../../server_test.go#L41) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [42](../../server_test.go#L42) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [43](../../server_test.go#L43) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [44](../../server_test.go#L44) | `func TestMethodsAndHEAD(t *testing.T) {` | Inicia una prueba automatizada de MethodsAndHEAD. |
| [45](../../server_test.go#L45) | `w := httptest.NewRecorder()` | Crea un recolector de código HTTP, cabeceras y cuerpo para comprobar el resultado. |
| [46](../../server_test.go#L46) | `appHandler(w, httptest.NewRequest(http.MethodPost, "/", strings.NewReader("data")))` | Simula una solicitud GET/HEAD/POST al handler sin abrir un puerto real. |
| [47](../../server_test.go#L47) | `if w.Code != 405 {` | Comprueba código HTTP y/o longitud y cabeceras de la respuesta esperada. |
| [48](../../server_test.go#L48) | `t.Fatal(w.Code)` | Falla la prueba y reporta dato observado si la aserción anterior no se cumple. |
| [49](../../server_test.go#L49) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [50](../../server_test.go#L50) | `w = httptest.NewRecorder()` | Crea un recolector de código HTTP, cabeceras y cuerpo para comprobar el resultado. |
| [51](../../server_test.go#L51) | `appHandler(w, httptest.NewRequest(http.MethodHead, "/", nil))` | Simula una solicitud GET/HEAD/POST al handler sin abrir un puerto real. |
| [52](../../server_test.go#L52) | `b, _ := io.ReadAll(w.Result().Body)` | Lee el cuerpo de la respuesta registrada para comprobar que HEAD no entrega contenido. |
| [53](../../server_test.go#L53) | `if w.Code != 200 \|\| len(b) != 0 {` | Comprueba código HTTP y/o longitud y cabeceras de la respuesta esperada. |
| [54](../../server_test.go#L54) | `t.Fatal(w.Code, len(b))` | Falla la prueba y reporta dato observado si la aserción anterior no se cumple. |
| [55](../../server_test.go#L55) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [56](../../server_test.go#L56) | `}` | Cierra el bloque anterior de configuración o ejecución. |

## go.mod
[5 líneas](../../go.mod) · SHA-256: `32f439638fa6b9e4`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../go.mod#L1) | `module github.com/LORDMANUEL/lunaria-smart-display` | Identifica módulo Go por el repositorio oficial. |
| [2](../../go.mod#L2) | `—` | Separación visual entre bloques del archivo. |
| [3](../../go.mod#L3) | `go 1.24.0` | Establece versión mínima declarada del lenguaje Go. |
| [4](../../go.mod#L4) | `—` | Separación visual entre bloques del archivo. |
| [5](../../go.mod#L5) | `require golang.org/x/sys v0.38.0` | Fija dependencia de integración con servicio Windows. |

## go.sum
[2 líneas](../../go.sum) · SHA-256: `28b936a5baa45bf6`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../go.sum#L1) | `golang.org/x/sys v0.38.0 h1:3yZWxaJjBmCWXqhN1qh02AkOnCQ1poK6oF+a7xWL6Gc=` | Checksum del módulo o su go.mod para verificar integridad al resolver dependencias. |
| [2](../../go.sum#L2) | `golang.org/x/sys v0.38.0/go.mod h1:OgkHotnGiDImocRcuBABYBEXf8A9a87e/uXjp9XT3ks=` | Checksum del módulo o su go.mod para verificar integridad al resolver dependencias. |

## packaging/build.sh
[49 líneas](../../packaging/build.sh) · SHA-256: `0a178a3aa57f6ebc`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/build.sh#L1) | `#!/usr/bin/env bash` | Comentario/directiva: !/usr/bin/env bash |
| [2](../../packaging/build.sh#L2) | `# Build downloadable packages from a clean checkout; no root required.` | Comentario/directiva: Build downloadable packages from a clean checkout; no root required. |
| [3](../../packaging/build.sh#L3) | `set -Eeuo pipefail` | Configura Bash/sh para abortar errores y, cuando aplica, variables no definidas. |
| [4](../../packaging/build.sh#L4) | `cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."` | Cambia al directorio necesario para resolver rutas relativas. |
| [5](../../packaging/build.sh#L5) | `GO="${GO:-go}"` | Permite elegir ejecutable Go por variable de entorno. |
| [6](../../packaging/build.sh#L6) | `VERSION=11.0.0` | Fija versión de los artefactos resultantes. |
| [7](../../packaging/build.sh#L7) | `OUT="${OUT:-$PWD/downloads}"` | Define o resuelve ruta absoluta del directorio de artefactos. |
| [8](../../packaging/build.sh#L8) | `mkdir -p "$OUT"` | Prepara el directorio de salida. |
| [9](../../packaging/build.sh#L9) | `OUT="$(cd "$OUT" && pwd)"` | Define o resuelve ruta absoluta del directorio de artefactos. |
| [10](../../packaging/build.sh#L10) | `WORK="$(mktemp -d)"` | Crea un área temporal aislada para construir paquetes. |
| [11](../../packaging/build.sh#L11) | `trap 'rm -rf "$WORK"' EXIT` | Elimina únicamente el área temporal propia cuando termina el build. |
| [12](../../packaging/build.sh#L12) | `export CGO_ENABLED=0` | Desactiva CGO para ejecutables autocontenidos. |
| [13](../../packaging/build.sh#L13) | `"$GO" test ./...` | Ejecuta pruebas Go antes de construir paquetes. |
| [14](../../packaging/build.sh#L14) | `"$GO" vet ./...` | Realiza análisis estático Go antes de empaquetar. |
| [15](../../packaging/build.sh#L15) | `for arch in amd64 arm64; do` | Construye paquete Debian por separado para amd64 y arm64. |
| [16](../../packaging/build.sh#L16) | `root="$WORK/deb-$arch"` | Selecciona arbol staging del paquete para su arquitectura. |
| [17](../../packaging/build.sh#L17) | `install -d "$root/DEBIAN" "$root/usr/bin" "$root/lib/systemd/system" "$root/etc/default" "$root/usr/share/doc/lunaria-smart-display/licenses"` | Crea directorios de staging; no modifica la instalación de producción. |
| [18](../../packaging/build.sh#L18) | `GOOS=linux GOARCH="$arch" "$GO" build -trimpath -ldflags="-s -w -buildid=" -o "$root/usr/bin/lunaria-smart-display" .` | Compila ejecutable Linux para arquitectura iterada con recursos dist embebidos y símbolos reducidos. |
| [19](../../packaging/build.sh#L19) | `install -m 0644 packaging/debian/lunaria-smart-display.service "$root/lib/systemd/system/lunaria-smart-display.service"` | Copia archivo al árbol de paquete con permiso explícito. |
| [20](../../packaging/build.sh#L20) | `install -m 0644 packaging/debian/lunaria-smart-display.default "$root/etc/default/lunaria-smart-display"` | Copia archivo al árbol de paquete con permiso explícito. |
| [21](../../packaging/build.sh#L21) | `for script in postinst prerm postrm; do install -m 0755 "packaging/debian/$script" "$root/DEBIAN/$script"; done` | Instala los tres scripts mantenedores con permisos ejecutables. |
| [22](../../packaging/build.sh#L22) | `printf '/etc/default/lunaria-smart-display\n' &gt; "$root/DEBIAN/conffiles"` | Declara archivo editable de configuración para preservar cambios locales en actualizaciones. |
| [23](../../packaging/build.sh#L23) | `install -m 0644 LICENSE "$root/usr/share/doc/lunaria-smart-display/copyright"` | Copia archivo al árbol de paquete con permiso explícito. |
| [24](../../packaging/build.sh#L24) | `install -m 0644 LICENSES.md THIRD_PARTY_NOTICES.md "$root/usr/share/doc/lunaria-smart-display/"` | Copia archivo al árbol de paquete con permiso explícito. |
| [25](../../packaging/build.sh#L25) | `cp -a licenses/. "$root/usr/share/doc/lunaria-smart-display/licenses/"` | Copia los archivos de distribución y avisos hacia el paquete, preservando licencias de terceros. |
| [26](../../packaging/build.sh#L26) | `cat &gt; "$root/DEBIAN/control" &lt;&lt;CONTROL` | Escribe metadatos de control que dpkg interpreta al instalar. |
| [27](../../packaging/build.sh#L27) | `Package: lunaria-smart-display` | Campo estándar de metadatos Debian: Package: lunaria-smart-display |
| [28](../../packaging/build.sh#L28) | `Version: $VERSION` | Campo estándar de metadatos Debian: Version: $VERSION |
| [29](../../packaging/build.sh#L29) | `Section: web` | Campo estándar de metadatos Debian: Section: web |
| [30](../../packaging/build.sh#L30) | `Priority: optional` | Campo estándar de metadatos Debian: Priority: optional |
| [31](../../packaging/build.sh#L31) | `Architecture: $arch` | Campo estándar de metadatos Debian: Architecture: $arch |
| [32](../../packaging/build.sh#L32) | `Maintainer: Lunaria Studio &lt;43154524+LORDMANUEL@users.noreply.github.com&gt;` | Campo estándar de metadatos Debian: Maintainer: Lunaria Studio <43154524+LORDMANUEL@users.noreply.github.com> |
| [33](../../packaging/build.sh#L33) | `Depends: systemd` | Campo estándar de metadatos Debian: Depends: systemd |
| [34](../../packaging/build.sh#L34) | `Homepage: https://github.com/LORDMANUEL/lunaria-smart-display` | Campo estándar de metadatos Debian: Homepage: https://github.com/LORDMANUEL/lunaria-smart-display |
| [35](../../packaging/build.sh#L35) | `Description: Lunaria local smart display` | Campo estándar de metadatos Debian: Description: Lunaria local smart display |
| [36](../../packaging/build.sh#L36) | `Animated clock, internet radio, app launcher, local tasks, EPUB and widgets.` | Instrucción del flujo de construcción o prueba: Animated clock, internet radio, app launcher, local tasks, EPUB and widgets. |
| [37](../../packaging/build.sh#L37) | `Embedded static assets; default loopback HTTP binding 127.0.0.1:8787.` | Instrucción del flujo de construcción o prueba: Embedded static assets; default loopback HTTP binding 127.0.0.1:8787. |
| [38](../../packaging/build.sh#L38) | `CONTROL` | Cierra el bloque anterior de configuración o ejecución. |
| [39](../../packaging/build.sh#L39) | `dpkg-deb --root-owner-group -Zxz -z6 --build "$root" "$OUT/lunaria-smart-display_${VERSION}_${arch}.deb"` | Empaqueta staging con propietario root dentro del .deb y compresión XZ; no necesita root real. |
| [40](../../packaging/build.sh#L40) | `done` | Cierra el bloque anterior de configuración o ejecución. |
| [41](../../packaging/build.sh#L41) | `win="$WORK/windows"` | Define árbol de staging del ZIP Windows. |
| [42](../../packaging/build.sh#L42) | `install -d "$win/licenses"` | Crea directorios de staging; no modifica la instalación de producción. |
| [43](../../packaging/build.sh#L43) | `GOOS=windows GOARCH=amd64 "$GO" build -trimpath -ldflags="-s -w -buildid=" -o "$win/Lunaria.exe" .` | Compila ejecutable Windows amd64 y servicio SCM nativo. |
| [44](../../packaging/build.sh#L44) | `cp packaging/windows/* "$win/"` | Copia los archivos de distribución y avisos hacia el paquete, preservando licencias de terceros. |
| [45](../../packaging/build.sh#L45) | `cp LICENSE LICENSES.md THIRD_PARTY_NOTICES.md "$win/"` | Copia los archivos de distribución y avisos hacia el paquete, preservando licencias de terceros. |
| [46](../../packaging/build.sh#L46) | `cp -a licenses/. "$win/licenses/"` | Copia los archivos de distribución y avisos hacia el paquete, preservando licencias de terceros. |
| [47](../../packaging/build.sh#L47) | `(cd "$win"; zip -q -r "$OUT/Lunaria_${VERSION}_windows_x64.zip" .)` | Comprime paquete Windows conservando ejecutable, scripts y avisos. |
| [48](../../packaging/build.sh#L48) | `(cd "$OUT"; sha256sum lunaria-smart-display_"${VERSION}"_amd64.deb lunaria-smart-display_"${VERSION}"_arm64.deb Lunaria_"${VERSION}"_windows_x64.zip &gt; SHA256SUMS)` | Genera sumas SHA256 de los tres artefactos para verificación de integridad. |
| [49](../../packaging/build.sh#L49) | `echo "Packages saved to $OUT"` | Muestra información de estado o instrucciones al administrador. |

## packaging/debian/lunaria-smart-display.default
[3 líneas](../../packaging/debian/lunaria-smart-display.default) · SHA-256: `4d004fdfad9072f0`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/debian/lunaria-smart-display.default#L1) | `# The default is only accessible on this machine. Set 0.0.0.0:8787 for a` | Comentario/directiva: The default is only accessible on this machine. Set 0.0.0.0:8787 for a |
| [2](../../packaging/debian/lunaria-smart-display.default#L2) | `# trusted LAN, or keep localhost and use a TLS reverse proxy.` | Comentario/directiva: trusted LAN, or keep localhost and use a TLS reverse proxy. |
| [3](../../packaging/debian/lunaria-smart-display.default#L3) | `LUNARIA_LISTEN=127.0.0.1:8787` | Fija IP y puerto loopback; puede editarse para la LAN o mantener proxy TLS. |

## packaging/debian/lunaria-smart-display.service
[23 líneas](../../packaging/debian/lunaria-smart-display.service) · SHA-256: `64d132b22c8c1ad9`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/debian/lunaria-smart-display.service#L1) | `[Unit]` | Sección del archivo de configuración systemd: [Unit] |
| [2](../../packaging/debian/lunaria-smart-display.service#L2) | `Description=Lunaria Smart Display` | Configura nombre visible en systemctl: `Lunaria Smart Display`. |
| [3](../../packaging/debian/lunaria-smart-display.service#L3) | `After=network.target` | Configura orden de arranque tras red básica: `network.target`. |
| [4](../../packaging/debian/lunaria-smart-display.service#L4) | `—` | Separación visual entre bloques del archivo. |
| [5](../../packaging/debian/lunaria-smart-display.service#L5) | `[Service]` | Sección del archivo de configuración systemd: [Service] |
| [6](../../packaging/debian/lunaria-smart-display.service#L6) | `Type=simple` | Configura servicio simple de primer plano: `simple`. |
| [7](../../packaging/debian/lunaria-smart-display.service#L7) | `DynamicUser=yes` | Configura usuario dinámico no privilegiado: `yes`. |
| [8](../../packaging/debian/lunaria-smart-display.service#L8) | `EnvironmentFile=-/etc/default/lunaria-smart-display` | Configura archivo de configuración opcional: `-/etc/default/lunaria-smart-display`. |
| [9](../../packaging/debian/lunaria-smart-display.service#L9) | `ExecStart=/usr/bin/lunaria-smart-display` | Configura ejecutable instalado del servicio: `/usr/bin/lunaria-smart-display`. |
| [10](../../packaging/debian/lunaria-smart-display.service#L10) | `Restart=on-failure` | Configura reinicio ante fallo: `on-failure`. |
| [11](../../packaging/debian/lunaria-smart-display.service#L11) | `RestartSec=3` | Configura intervalo de reinicio: `3`. |
| [12](../../packaging/debian/lunaria-smart-display.service#L12) | `NoNewPrivileges=yes` | Configura prohibir escalada: `yes`. |
| [13](../../packaging/debian/lunaria-smart-display.service#L13) | `PrivateTmp=yes` | Configura temporales privados: `yes`. |
| [14](../../packaging/debian/lunaria-smart-display.service#L14) | `ProtectHome=yes` | Configura bloquear directorios personales: `yes`. |
| [15](../../packaging/debian/lunaria-smart-display.service#L15) | `ProtectSystem=strict` | Configura sistema de archivos protegido: `strict`. |
| [16](../../packaging/debian/lunaria-smart-display.service#L16) | `RestrictSUIDSGID=yes` | Configura limitar creación de archivos suid/sgid: `yes`. |
| [17](../../packaging/debian/lunaria-smart-display.service#L17) | `RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6` | Configura familias de sockets necesarias: `AF_UNIX AF_INET AF_INET6`. |
| [18](../../packaging/debian/lunaria-smart-display.service#L18) | `MemoryMax=96M` | Configura límite de RAM: `96M`. |
| [19](../../packaging/debian/lunaria-smart-display.service#L19) | `CPUQuota=50%` | Configura límite de CPU: `50%`. |
| [20](../../packaging/debian/lunaria-smart-display.service#L20) | `TasksMax=32` | Configura límite de procesos/hilos: `32`. |
| [21](../../packaging/debian/lunaria-smart-display.service#L21) | `—` | Separación visual entre bloques del archivo. |
| [22](../../packaging/debian/lunaria-smart-display.service#L22) | `[Install]` | Sección del archivo de configuración systemd: [Install] |
| [23](../../packaging/debian/lunaria-smart-display.service#L23) | `WantedBy=multi-user.target` | Configura objetivo de arranque: `multi-user.target`. |

## packaging/debian/postinst
[8 líneas](../../packaging/debian/postinst) · SHA-256: `e414dfe7c2d40984`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/debian/postinst#L1) | `#!/bin/sh` | Comentario/directiva: !/bin/sh |
| [2](../../packaging/debian/postinst#L2) | `set -e` | Configura Bash/sh para abortar errores y, cuando aplica, variables no definidas. |
| [3](../../packaging/debian/postinst#L3) | `if [ "$1" = configure ] && [ -d /run/systemd/system ]; then` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [4](../../packaging/debian/postinst#L4) | `systemctl daemon-reload` | Solicita a systemd releer unidades tras agregar o retirar paquete. |
| [5](../../packaging/debian/postinst#L5) | `systemctl enable lunaria-smart-display.service` | Habilita arranque automático del servicio específico. |
| [6](../../packaging/debian/postinst#L6) | `systemctl restart lunaria-smart-display.service` | Reinicia solo Lunaria para aplicar binario/configuración. |
| [7](../../packaging/debian/postinst#L7) | `fi` | Cierra el bloque anterior de configuración o ejecución. |
| [8](../../packaging/debian/postinst#L8) | `exit 0` | Termina con código de salida indicado; 0 representa éxito. |

## packaging/debian/postrm
[6 líneas](../../packaging/debian/postrm) · SHA-256: `11231521bfe30720`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/debian/postrm#L1) | `#!/bin/sh` | Comentario/directiva: !/bin/sh |
| [2](../../packaging/debian/postrm#L2) | `set -e` | Configura Bash/sh para abortar errores y, cuando aplica, variables no definidas. |
| [3](../../packaging/debian/postrm#L3) | `if [ -d /run/systemd/system ]; then` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [4](../../packaging/debian/postrm#L4) | `systemctl daemon-reload` | Solicita a systemd releer unidades tras agregar o retirar paquete. |
| [5](../../packaging/debian/postrm#L5) | `fi` | Cierra el bloque anterior de configuración o ejecución. |
| [6](../../packaging/debian/postrm#L6) | `exit 0` | Termina con código de salida indicado; 0 representa éxito. |

## packaging/debian/prerm
[6 líneas](../../packaging/debian/prerm) · SHA-256: `82e2006dc865663c`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/debian/prerm#L1) | `#!/bin/sh` | Comentario/directiva: !/bin/sh |
| [2](../../packaging/debian/prerm#L2) | `set -e` | Configura Bash/sh para abortar errores y, cuando aplica, variables no definidas. |
| [3](../../packaging/debian/prerm#L3) | `if [ "$1" = remove ] && [ -d /run/systemd/system ]; then` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [4](../../packaging/debian/prerm#L4) | `systemctl disable --now lunaria-smart-display.service \|\| true` | Deshabilita y detiene solo Lunaria al retirar el paquete. |
| [5](../../packaging/debian/prerm#L5) | `fi` | Cierra el bloque anterior de configuración o ejecución. |
| [6](../../packaging/debian/prerm#L6) | `exit 0` | Termina con código de salida indicado; 0 representa éxito. |

## packaging/windows/Install-Service.ps1
[37 líneas](../../packaging/windows/Install-Service.ps1) · SHA-256: `59de0270ac092ea3`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/windows/Install-Service.ps1#L1) | `# Run from an elevated Windows PowerShell. Only creates LunariaSmartDisplay.` | Comentario/directiva: Run from an elevated Windows PowerShell. Only creates LunariaSmartDisplay. |
| [2](../../packaging/windows/Install-Service.ps1#L2) | `param([string] $Listen = '127.0.0.1:8787')` | Declara la dirección y puerto de escucha como parámetro del instalador Windows. |
| [3](../../packaging/windows/Install-Service.ps1#L3) | `$ErrorActionPreference = 'Stop'` | Convierte errores PowerShell en fallos que pueden capturarse. |
| [4](../../packaging/windows/Install-Service.ps1#L4) | `$principal = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())` | Consulta identidad y rol del usuario actual sin leer credenciales. |
| [5](../../packaging/windows/Install-Service.ps1#L5) | `if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run PowerShell as administrator.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [6](../../packaging/windows/Install-Service.ps1#L6) | `if ($Listen -notmatch '^(127\.0\.0\.1\|0\.0\.0\.0):([0-9]{4,5})$') { throw 'Use 127.0.0.1:PORT (local) or 0.0.0.0:PORT (trusted LAN).' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [7](../../packaging/windows/Install-Service.ps1#L7) | `$port = [int]($Listen.Split(':')[1])` | Define valor de configuración o variable usada en la operación siguiente. |
| [8](../../packaging/windows/Install-Service.ps1#L8) | `if ($port -lt 1024 -or $port -gt 65535) { throw 'Port must be 1024-65535.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [9](../../packaging/windows/Install-Service.ps1#L9) | `$name = 'LunariaSmartDisplay'` | Define nombre único del servicio en Windows SCM. |
| [10](../../packaging/windows/Install-Service.ps1#L10) | `if (Get-Service -Name $name -ErrorAction SilentlyContinue) { throw 'Lunaria service exists. Uninstall it first to upgrade.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [11](../../packaging/windows/Install-Service.ps1#L11) | `if (Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue) { throw "Port $port is occupied. Pick another port." }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [12](../../packaging/windows/Install-Service.ps1#L12) | `$source = Join-Path $PSScriptRoot 'Lunaria.exe'` | Resuelve ejecutable adjunto en la carpeta extraída. |
| [13](../../packaging/windows/Install-Service.ps1#L13) | `if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw 'Lunaria.exe must be next to this script.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [14](../../packaging/windows/Install-Service.ps1#L14) | `$target = Join-Path $env:ProgramFiles 'LunariaSmartDisplay'` | Selecciona carpeta dedicada en Program Files. |
| [15](../../packaging/windows/Install-Service.ps1#L15) | `$exe = Join-Path $target 'Lunaria.exe'` | Construye ruta exacta donde reside solamente Lunaria.exe. |
| [16](../../packaging/windows/Install-Service.ps1#L16) | `if (Test-Path -LiteralPath $exe) { throw 'Existing Lunaria executable detected. Remove the previous service first or rename its backup.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [17](../../packaging/windows/Install-Service.ps1#L17) | `New-Item -ItemType Directory -Path $target -Force \| Out-Null` | Crea carpeta dedicada a Lunaria. |
| [18](../../packaging/windows/Install-Service.ps1#L18) | `Copy-Item -LiteralPath $source -Destination $exe` | Copia ejecutable desde paquete verificado hacia carpeta del servicio. |
| [19](../../packaging/windows/Install-Service.ps1#L19) | `# LocalService has less privilege than LocalSystem. The service reads embedded files.` | Comentario/directiva: LocalService has less privilege than LocalSystem. The service reads embedded files. |
| [20](../../packaging/windows/Install-Service.ps1#L20) | `$binary = '"{0}" --listen {1}' -f $exe,$Listen` | Construye comando del servicio con ruta entre comillas y argumento listen. |
| [21](../../packaging/windows/Install-Service.ps1#L21) | `try {` | Inicia operaciones de servicio con recuperación en caso de fallo. |
| [22](../../packaging/windows/Install-Service.ps1#L22) | `& sc.exe create $name binPath= $binary start= auto obj= 'NT AUTHORITY\LocalService' DisplayName= 'Lunaria Smart Display'` | Registra servicio automático bajo identidad LocalService de privilegios reducidos. |
| [23](../../packaging/windows/Install-Service.ps1#L23) | `if ($LASTEXITCODE -ne 0) { throw "Service creation failed: $LASTEXITCODE" }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [24](../../packaging/windows/Install-Service.ps1#L24) | `& sc.exe description $name 'Self-hosted Lunaria smart display (local by default).'` | Añade descripción al servicio Lunaria. |
| [25](../../packaging/windows/Install-Service.ps1#L25) | `Start-Service -Name $name` | Inicia servicio dedicado. |
| [26](../../packaging/windows/Install-Service.ps1#L26) | `(Get-Service -Name $name).WaitForStatus('Running',[TimeSpan]::FromSeconds(15))` | Espera que SCM confirme estado Running antes de prueba. |
| [27](../../packaging/windows/Install-Service.ps1#L27) | `$response = Invoke-WebRequest -Uri "http://127.0.0.1:$port/" -UseBasicParsing -TimeoutSec 10` | Comprobación HTTP localhost con plazo; verifica servidor del servicio. |
| [28](../../packaging/windows/Install-Service.ps1#L28) | `if ($response.StatusCode -ne 200 -or $response.Content -notmatch 'Lunaria') { throw 'HTTP smoke test failed.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [29](../../packaging/windows/Install-Service.ps1#L29) | `Write-Host "Lunaria running: http://127.0.0.1:$port/" -ForegroundColor Green` | Muestra información de estado o instrucciones al administrador. |
| [30](../../packaging/windows/Install-Service.ps1#L30) | `} catch {` | Si falla, intenta revertir la creación del servicio y el archivo propio. |
| [31](../../packaging/windows/Install-Service.ps1#L31) | `if (Get-Service -Name $name -ErrorAction SilentlyContinue) {` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [32](../../packaging/windows/Install-Service.ps1#L32) | `Stop-Service -Name $name -ErrorAction SilentlyContinue` | Detiene únicamente Lunaria. |
| [33](../../packaging/windows/Install-Service.ps1#L33) | `& sc.exe delete $name \| Out-Null` | Retira únicamente el registro de servicio Lunaria del SCM. |
| [34](../../packaging/windows/Install-Service.ps1#L34) | `}` | Cierra el bloque anterior de configuración o ejecución. |
| [35](../../packaging/windows/Install-Service.ps1#L35) | `if (Test-Path -LiteralPath $exe) { Remove-Item -LiteralPath $exe -ErrorAction SilentlyContinue }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [36](../../packaging/windows/Install-Service.ps1#L36) | `throw` | Interrumpe con mensaje de error sin continuar operaciones. |
| [37](../../packaging/windows/Install-Service.ps1#L37) | `}` | Cierra el bloque anterior de configuración o ejecución. |

## packaging/windows/Run-Lunaria.cmd
[7 líneas](../../packaging/windows/Run-Lunaria.cmd) · SHA-256: `1511d2b4f96b4ff7`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/windows/Run-Lunaria.cmd#L1) | `@echo off` | Oculta eco de comandos en el lanzador CMD. |
| [2](../../packaging/windows/Run-Lunaria.cmd#L2) | `title Lunaria Smart Display - localhost` | Define título de la consola para identificar Lunaria. |
| [3](../../packaging/windows/Run-Lunaria.cmd#L3) | `echo Starting Lunaria at http://127.0.0.1:8787/` | Muestra información de estado o instrucciones al administrador. |
| [4](../../packaging/windows/Run-Lunaria.cmd#L4) | `start "Lunaria Smart Display" "%~dp0Lunaria.exe" --listen 127.0.0.1:8787` | Inicia el ejecutable portable en una consola separada. |
| [5](../../packaging/windows/Run-Lunaria.cmd#L5) | `timeout /t 2 /nobreak &gt;nul` | Da un breve margen al servidor para enlazar el puerto. |
| [6](../../packaging/windows/Run-Lunaria.cmd#L6) | `start "" http://127.0.0.1:8787/` | Abre el navegador en la URL local una vez iniciado el servidor. |
| [7](../../packaging/windows/Run-Lunaria.cmd#L7) | `echo Close the Lunaria server window or press Ctrl+C there to stop.` | Muestra información de estado o instrucciones al administrador. |

## packaging/windows/Uninstall-Service.ps1
[13 líneas](../../packaging/windows/Uninstall-Service.ps1) · SHA-256: `11d8c510d4263af0`

| Línea | Código (extracto) | Explicación |
|---:|---|---|
| [1](../../packaging/windows/Uninstall-Service.ps1#L1) | `$ErrorActionPreference = 'Stop'` | Convierte errores PowerShell en fallos que pueden capturarse. |
| [2](../../packaging/windows/Uninstall-Service.ps1#L2) | `$principal = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())` | Consulta identidad y rol del usuario actual sin leer credenciales. |
| [3](../../packaging/windows/Uninstall-Service.ps1#L3) | `if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { throw 'Run PowerShell as administrator.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [4](../../packaging/windows/Uninstall-Service.ps1#L4) | `$name = 'LunariaSmartDisplay'` | Define nombre único del servicio en Windows SCM. |
| [5](../../packaging/windows/Uninstall-Service.ps1#L5) | `$exe = Join-Path (Join-Path $env:ProgramFiles 'LunariaSmartDisplay') 'Lunaria.exe'` | Construye ruta exacta donde reside solamente Lunaria.exe. |
| [6](../../packaging/windows/Uninstall-Service.ps1#L6) | `$service = Get-CimInstance Win32_Service -Filter "Name='$name'" -ErrorAction Stop` | Consulta metadatos de servicio dedicado para confirmar ruta antes de retirar. |
| [7](../../packaging/windows/Uninstall-Service.ps1#L7) | `if (-not $service) { Write-Host 'Lunaria service is not installed.'; exit 0 }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [8](../../packaging/windows/Uninstall-Service.ps1#L8) | `if (-not $service.PathName.StartsWith(('"'+$exe+'"'),[StringComparison]::OrdinalIgnoreCase)) { throw 'Service path does not match Lunaria package; no changes made.' }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [9](../../packaging/windows/Uninstall-Service.ps1#L9) | `Stop-Service -Name $name -ErrorAction Stop` | Detiene únicamente Lunaria. |
| [10](../../packaging/windows/Uninstall-Service.ps1#L10) | `& sc.exe delete $name` | Retira únicamente el registro de servicio Lunaria del SCM. |
| [11](../../packaging/windows/Uninstall-Service.ps1#L11) | `if ($LASTEXITCODE -ne 0) { throw "Delete service failed: $LASTEXITCODE" }` | Evalúa condición de seguridad/entorno antes de ejecutar los comandos de la rama. |
| [12](../../packaging/windows/Uninstall-Service.ps1#L12) | `Remove-Item -LiteralPath $exe -ErrorAction Stop` | Quita solo ejecutable específico de Lunaria; no borra directorios recursivamente. |
| [13](../../packaging/windows/Uninstall-Service.ps1#L13) | `Write-Host 'Lunaria service removed; browser data retained.'` | Muestra información de estado o instrucciones al administrador. |

[Volver al índice](README.md)
