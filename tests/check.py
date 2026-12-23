"""Checks static references and media without external dependencies."""
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlsplit
import re, zipfile
root = Path(__file__).resolve().parents[1] / "dist"
class Scan(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids, self.assets = [], []
    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs: self.ids.append(attrs["id"])
        if tag in {"link", "script", "img", "video", "source"}:
            for k in ("href", "src"):
                if k in attrs:
                    parsed = urlsplit(attrs[k])
                    if not parsed.scheme and parsed.path: self.assets.append(parsed.path)
scan = Scan()
scan.feed((root/"index.html").read_text())
assert len(scan.ids)==len(set(scan.ids)), "duplicate HTML IDs"
for path in scan.assets: assert (root/path).is_file(),path
for css in root.glob("*.css"):
    for url in re.findall(r'url\(\s*[\'"]?([^\'")]+)',css.read_text()):
        p=urlsplit(url.strip())
        if not p.scheme and not url.startswith("#"): assert (root/p.path).is_file(),(css.name,url)
for theme in ("winter","spring","lake","beach","autumn","pilot"):
    assert (root/f"donghua-{theme}.webp").is_file()
    assert (root/f"{theme}-expression.webp").is_file()
with zipfile.ZipFile(root/"lunaria-demo.epub") as book:
    assert book.testzip() is None
    assert book.read("mimetype")==b"application/epub+zip"
assert (root/"orbit-loop.mp4").stat().st_size>1000
print("OK:", len(scan.ids),"HTML IDs,",len(scan.assets),"referencias HTML, CSS, temas y EPUB.")
