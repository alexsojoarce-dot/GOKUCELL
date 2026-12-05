# Genera css/panel-oscuro.css a partir de css/estilos.css.
#   python3 herramientas/tema-oscuro.py
#
# El panel se diseñó claro. Este script recorre cada regla de estilos.css y, si usa
# un color claro (fondos blancos, textos grises oscuros, bordes claros, estados),
# escribe la misma regla con el color equivalente del tema oscuro, aplicada SOLO al
# panel (body.admin-body) y SOLO en pantalla (al imprimir se mantiene claro).
# La barra lateral, que ya es negra, no se toca. Al final se agregan los ajustes
# hechos a mano (herramientas/panel-oscuro-ajustes.css).
import os, re

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def leer_css(ruta):
    """estilos.css es un índice: junta todas sus partes (@import) en orden."""
    texto = open(ruta, encoding="utf-8").read()
    carpeta = os.path.dirname(ruta)
    return re.sub(r'@import url\("([^"]+)"\);', lambda m: leer_css(os.path.join(carpeta, m.group(1))), texto)
css = leer_css(f"{RAIZ}/css/estilos.css")
css = re.sub(r"/\*.*?\*/", "", css, flags=re.S)

FONDO = {   # fondos y superficies
    "var(--white)": "#1c1c1e", "#fff": "#1c1c1e", "#ffffff": "#1c1c1e", "var(--silk)": "#2c2c2e", "#f5f5f7": "#2c2c2e",
    "#fafafc": "#232325", "#e8e8ed": "#3a3a3c", "#e3e3e8": "#3a3a3c", "#ececf0": "#3a3a3c", "#d1d1d6": "#3a3a3c",
    "var(--charcoal)": "#3a3a3c", "var(--smoke)": "#48484a",
    "var(--glass-light)": "rgba(10,10,12,.78)", "rgba(245,245,247,.92)": "rgba(18,18,20,.92)", "rgba(245,245,247,.78)": "rgba(10,10,12,.78)",
    "var(--st-green-bg)": "rgba(48,209,88,.16)", "var(--st-blue-bg)": "rgba(10,132,255,.18)",
    "var(--st-amber-bg)": "rgba(255,159,10,.16)", "var(--st-gray-bg)": "rgba(142,142,147,.2)",
    "#fde8e8": "rgba(255,69,58,.16)", "#ffe5e5": "rgba(255,69,58,.16)",
    "rgba(255,255,255,.9)": "rgba(28,28,30,.9)", "rgba(255,255,255,.85)": "rgba(28,28,30,.85)",
}
TEXTO = {   # colores de letra
    "var(--charcoal)": "#f5f5f7", "var(--black)": "#f5f5f7", "#1d1d1f": "#f5f5f7", "#000": "#f5f5f7",
    "#6e6e73": "#a1a1a6", "#424245": "#d1d1d6", "var(--graphite)": "#d1d1d6", "var(--smoke)": "#d1d1d6",
    "var(--st-green)": "#30d158", "var(--st-blue)": "#4aa3ff", "var(--st-amber)": "#ff9f0a", "var(--st-gray)": "#c7c7cc",
    "var(--link-light)": "#4aa3ff", "var(--blue)": "#2997ff", "#0066cc": "#4aa3ff", "#b42318": "#ff6961", "var(--ember)": "#ff9f0a",
}
BORDE = {   # bordes, líneas y sombras
    "var(--hairline-light)": "rgba(255,255,255,.1)", "var(--field-border)": "#3a3a3c", "#d1d1d6": "#3a3a3c",
    "#e8e8ed": "#3a3a3c", "#e3e3e8": "#3a3a3c", "var(--white)": "#1c1c1e", "#fff": "#1c1c1e", "var(--silk)": "#2c2c2e",
    "rgba(0,0,0,.06)": "rgba(255,255,255,.06)", "rgba(0,0,0,.05)": "rgba(255,255,255,.05)", "rgba(0,0,0,.09)": "rgba(255,255,255,.1)",
}
PROPS = {
    "background": FONDO, "background-color": FONDO, "color": TEXTO, "fill": TEXTO, "stroke": TEXTO, "caret-color": TEXTO,
    "border": BORDE, "border-color": BORDE, "border-top": BORDE, "border-bottom": BORDE, "border-left": BORDE, "border-right": BORDE,
    "border-top-color": BORDE, "border-bottom-color": BORDE, "outline": BORDE, "box-shadow": BORDE,
}
# Ya oscuros o propios de la página pública: no se tocan
EXCLUIR = re.compile(r"^\s*\.(admin-sidebar|admin-menu|admin-brand|admin-store|admin-label|sidebar-|gc-login|site-|hero|main-nav|menu-toggle|footer|catalog|tracking|repair-lookup|map-|ubic-pub|gm-|service-|about-|showcase-|contact-)")

def cambiar(valor, tabla):
    nuevo = valor
    for k in sorted(tabla, key=len, reverse=True):
        nuevo = re.sub(re.escape(k) + r"(?![0-9a-fA-F-])", tabla[k], nuevo, flags=re.I)
    return nuevo

def selector(s):
    s = s.strip()
    if s.startswith(":root") or s.startswith("html"): return None
    if s.startswith("body.admin-body") : return s
    if s.startswith(".admin-body"): return "body" + s
    if s.startswith("body"): return None
    return "body.admin-body " + s

def bloques(texto):
    """Devuelve [(prelude, cuerpo)] del nivel actual."""
    out, i, n = [], 0, len(texto)
    while i < n:
        j = texto.find("{", i)
        if j < 0: break
        prelude = texto[i:j].strip(); prof, k = 1, j + 1
        while k < n and prof:
            if texto[k] == "{": prof += 1
            elif texto[k] == "}": prof -= 1
            k += 1
        out.append((prelude, texto[j + 1:k - 1])); i = k
    return out

def procesar(texto):
    salida = []
    for prelude, cuerpo in bloques(texto):
        if prelude.startswith("@media"):
            if "print" in prelude: continue
            dentro = procesar(cuerpo)
            if dentro: salida.append(f"{prelude}{{\n{dentro}}}\n")
            continue
        if prelude.startswith("@supports"):
            dentro = procesar(cuerpo)
            if dentro: salida.append(f"{prelude}{{\n{dentro}}}\n")
            continue
        if prelude.startswith("@"): continue
        sels = [x for x in prelude.split(",") if x.strip() and not EXCLUIR.match(x)]
        sels = [y for y in (selector(x) for x in sels) if y]
        if not sels: continue
        decl = []
        for d in cuerpo.split(";"):
            if ":" not in d: continue
            prop, val = d.split(":", 1); prop = prop.strip().lower(); val = val.strip()
            tabla = PROPS.get(prop)
            if not tabla: continue
            nuevo = cambiar(val, tabla)
            if nuevo != val: decl.append(f"{prop}:{nuevo}")
        if decl: salida.append(f"{','.join(sels)}{{{';'.join(decl)}}}\n")
    return "".join(salida)

generado = procesar(css)
ajustes = open(f"{RAIZ}/herramientas/panel-oscuro-ajustes.css", encoding="utf-8").read()
encabezado = ("/* PANEL OSCURO — archivo GENERADO por herramientas/tema-oscuro.py a partir de estilos.css.\n"
              "   No editar a mano: los ajustes van en herramientas/panel-oscuro-ajustes.css y se vuelve a generar. */\n")
open(f"{RAIZ}/css/panel-oscuro.css", "w", encoding="utf-8").write(
    encabezado + "@media screen{\n" + generado + "}\n\n/* ---------- Ajustes hechos a mano ---------- */\n" + ajustes)
print(f"css/panel-oscuro.css: {generado.count(chr(10))} reglas generadas + ajustes")
