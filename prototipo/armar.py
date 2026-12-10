# Junta fuente.html + imagenes.js en index.html (un solo archivo, listo para abrir)
from pathlib import Path
d = Path(__file__).parent
h = (d / "fuente.html").read_text(encoding="utf-8")
(d / "index.html").write_text(h.replace("/*IMGS*/", (d / "imagenes.js").read_text(encoding="utf-8")), encoding="utf-8")
print("index.html actualizado")
