# tests/check.py · referencia línea por línea

Referencia técnica del código fuente original.

**34 líneas.** [Abrir archivo original](../../tests/check.py) · SHA-256: `1740d4a044662383`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../tests/check.py#L1) | `"""Checks static references and media without external dependencies."""` | Docstring describe pruebas sin dependencias externas. |
| [2](../../tests/check.py#L2) | `from pathlib import Path` | Importa Path para rutas portables. |
| [3](../../tests/check.py#L3) | `from html.parser import HTMLParser` | Importa analizador estándar de HTML. |
| [4](../../tests/check.py#L4) | `from urllib.parse import urlsplit` | Importa urlsplit para separar ruta, protocolo y query. |
| [5](../../tests/check.py#L5) | `import re, zipfile` | Importa regex y manejo ZIP de biblioteca estándar. |
| [6](../../tests/check.py#L6) | `root = Path(__file__).resolve().parents[1] / "dist"` | Resuelve la carpeta dist a partir de la ubicación del script. |
| [7](../../tests/check.py#L7) | `class Scan(HTMLParser):` | Declara clase Scan que hereda HTMLParser. |
| [8](../../tests/check.py#L8) | `def __init__(self):` | Define constructor del escáner. |
| [9](../../tests/check.py#L9) | `super().__init__()` | Inicializa clase padre. |
| [10](../../tests/check.py#L10) | `self.ids, self.assets = [], []` | Prepara listas de IDs y assets. |
| [11](../../tests/check.py#L11) | `def handle_starttag(self, tag, attrs):` | Implementa callback de apertura de etiqueta. |
| [12](../../tests/check.py#L12) | `attrs = dict(attrs)` | Convierte atributos en diccionario. |
| [13](../../tests/check.py#L13) | `if "id" in attrs: self.ids.append(attrs["id"])` | Guarda identificadores HTML para comprobar duplicados. |
| [14](../../tests/check.py#L14) | `if tag in {"link", "script", "img", "video", "source"}:` | Selecciona etiquetas que pueden referenciar recursos. |
| [15](../../tests/check.py#L15) | `for k in ("href", "src"):` | Revisa atributos href y src. |
| [16](../../tests/check.py#L16) | `if k in attrs:` | Comprueba si cada atributo existe. |
| [17](../../tests/check.py#L17) | `parsed = urlsplit(attrs[k])` | Analiza URL en sus componentes. |
| [18](../../tests/check.py#L18) | `if not parsed.scheme and parsed.path: self.assets.append(parsed.path)` | Recopila rutas relativas y descarta servicios externos. |
| [19](../../tests/check.py#L19) | `scan = Scan()` | Instancia analizador. |
| [20](../../tests/check.py#L20) | `scan.feed((root/"index.html").read_text())` | Procesa index.html. |
| [21](../../tests/check.py#L21) | `assert len(scan.ids)==len(set(scan.ids)), "duplicate HTML IDs"` | Falla si hay IDs duplicados. |
| [22](../../tests/check.py#L22) | `for path in scan.assets: assert (root/path).is_file(),path` | Falla si recurso HTML relativo no existe físicamente. |
| [23](../../tests/check.py#L23) | `for css in root.glob("*.css"):` | Recorre las hojas CSS en dist. |
| [24](../../tests/check.py#L24) | `for url in re.findall(r'url\(\s*[\'"]?([^\'")]+)',css.read_text()):` | Extrae rutas usadas en url(...). |
| [25](../../tests/check.py#L25) | `p=urlsplit(url.strip())` | Normaliza URL mediante urlsplit. |
| [26](../../tests/check.py#L26) | `if not p.scheme and not url.startswith("#"): assert (root/p.path).is_file(),(css.name,url)` | Comprueba presencia de recurso relativo no fragmento en el disco. |
| [27](../../tests/check.py#L27) | `for theme in ("winter","spring","lake","beach","autumn","pilot"):` | Itera seis temas Donghua de V11. |
| [28](../../tests/check.py#L28) | `assert (root/f"donghua-{theme}.webp").is_file()` | Comprueba la imagen base de cada tema. |
| [29](../../tests/check.py#L29) | `assert (root/f"{theme}-expression.webp").is_file()` | Comprueba imagen de expresión de cada tema. |
| [30](../../tests/check.py#L30) | `with zipfile.ZipFile(root/"lunaria-demo.epub") as book:` | Abre EPUB de demo como ZIP. |
| [31](../../tests/check.py#L31) | `assert book.testzip() is None` | Verifica integridad de entradas del ZIP. |
| [32](../../tests/check.py#L32) | `assert book.read("mimetype")==b"application/epub+zip"` | Valida mimetype EPUB declarado. |
| [33](../../tests/check.py#L33) | `assert (root/"orbit-loop.mp4").stat().st_size&gt;1000` | Comprueba que video ambiental no es archivo vacío/simbólico. |
| [34](../../tests/check.py#L34) | `print("OK:", len(scan.ids),"HTML IDs,",len(scan.assets),"referencias HTML, CSS, temas y EPUB.")` | Imprime conteos y confirma resultado. |

[Índice de código](README.md)
