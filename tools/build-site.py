#!/usr/bin/env python3
"""Builds docs/index.html and docs/privacy/index.html from docs/_src/ with every asset
(CSS, JS, font, icons, screenshots) embedded, so the pages render even when a CDN edge
or a network serves stale/blocked /assets files. Edit docs/_src/* or docs/assets/*, then run:
    python3 tools/build-site.py
"""
import base64, pathlib, re

ROOT = pathlib.Path(__file__).resolve().parent.parent / "docs"
A = ROOT / "assets"

def data_uri(path, mime):
    return f"data:{mime};base64," + base64.b64encode(path.read_bytes()).decode()

FONT = data_uri(A / "host-grotesk.woff2", "font/woff2")
ICON = data_uri(A / "icon.svg", "image/svg+xml")
CSS = (A / "styles.css").read_text().replace("url('./host-grotesk.woff2')", f"url('{FONT}')")
JS = (A / "main.js").read_text()
IMAGES = {"app-kirim": "image/webp", "app-terima": "image/webp", "app-riwayat": "image/webp", "qr": "image/svg+xml"}

def build(src, out):
    s = (ROOT / "_src" / src).read_text()
    s = re.sub(r'\s*<link rel="preload" href="[^"]*host-grotesk\.woff2"[^>]*>', "", s)
    s = re.sub(r'<link rel="stylesheet" href="[^"]*styles\.css[^"]*">\s*(<style>)?',
               lambda m: "<style>\n" + CSS + ("\n" if m.group(1) else "\n</style>"), s)
    s = re.sub(r'<script src="[^"]*main\.js[^"]*" defer></script>', "<script>\n" + JS + "\n</script>", s)
    s = re.sub(r'src="[^"]*assets/icon\.svg[^"]*"', f'src="{ICON}"', s)
    used = {}
    def img(m):
        name = m.group(1)
        used[name] = IMAGES[name]
        return f'src="data:," data-embed="{name}"'
    s = re.sub(r'src="[^"]*assets/(app-kirim|app-terima|app-riwayat|qr)\.(?:webp|svg)[^"]*"', img, s)
    if used:
        table = ",\n".join(f'"{n}":"{data_uri(A / (n + (".svg" if t.endswith("svg+xml") else ".webp")), t)}"' for n, t in used.items())
        s = s.replace("</body>", "<script>\n(function(){var d={\n" + table +
                      "\n};document.querySelectorAll('img[data-embed]').forEach(function(i){i.src=d[i.getAttribute('data-embed')];});})();\n</script>\n</body>")
    (ROOT / out).parent.mkdir(parents=True, exist_ok=True)
    (ROOT / out).write_text(s)
    left = re.findall(r'(?:src|href)="[^"]*assets/[^"]+"', s)
    print(out, f"{len(s)//1024} KB", "remaining asset refs:", left)

build("index.html", "index.html")
build("privacy.html", "privacy/index.html")
# Same page at a fresh URL (never cached by any browser or CDN edge); use this one in Play Console.
build("privacy.html", "kebijakan-privasi/index.html")
build("terms.html", "ketentuan-layanan/index.html")
