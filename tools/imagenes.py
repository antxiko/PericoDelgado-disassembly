#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402

AZUL, GRIS, AMARILLO = 4, 14, 11
T = {"SALIDA": "START", "META": "FINISH", "BOLSA": "BAG", "CORTE": "CUT", "TUNEL": "TUNNEL"}


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def figura(m, a, an, al, papel=15):
    d, k = F.figura(m, a, an, al)
    return np.where(d, papel, np.where(k, AZUL, 1)).astype(np.uint8)


def tira(fs, s=3, hueco=6):
    al = max(f.shape[0] for f in fs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in fs) + hueco), AZUL, np.uint8)
    x = hueco
    for f in fs:
        o[4 + al - f.shape[0]:4 + al, x:x + f.shape[1]] = f
        x += f.shape[1] + hueco
    return dibuja(o, s)


def rotulo(im, xy, t, color=(255, 230, 80), n=15):
    ImageDraw.Draw(im).text(xy, t, fill=color, font=ImageFont.load_default(n), anchor="mm", stroke_width=3, stroke_fill=(0, 0, 0))


def tiras_del_mapa(im, k, n, marcas, en, abajo=False, letra=15):
    """El mapa a 1/k, cortado en n tiras. Con abajo, se corre de abajo arriba y la primera tira es la de abajo del todo; marcas: (x, y, texto), en puntos del mapa"""
    p = im.resize((im.width // k, im.height // k), Image.LANCZOS)
    h = -(-p.height // n)
    o = Image.new("RGB", (n * (p.width + 10) - 10, h), (40, 40, 60))
    for i in range(n):
        a = p.crop((0, h * i, p.width, min(h * (i + 1), p.height)))
        o.paste(a, (((n - 1 - i) if abajo else i) * (p.width + 10), 0))
    for x, y, t in marcas:
        i = y // k // h
        rotulo(o, (((n - 1 - i) if abajo else i) * (p.width + 10) + min(max(x // k, 34), p.width - 34), min(max(y // k % h, 10), h - 10)), T[t] if en else t, n=letra)
    return o


def mapa_llano():
    """Sin las columnas donde no hay mas que hierba"""
    m = F.mapa("etapa1")
    return dibuja(m[:, 2 * 32:41 * 32])


def mapa_bajada():
    """Una de las tres vueltas, que son iguales: el interior del tunel lleva otra casilla de relleno"""
    F_ = F.MAPAS["etapa3"]
    t = F.tuneles()
    o = []
    for k in range(150):
        r = F.fila("etapa3", k)
        x0, dentro = F.MEM["etapa3"][F_[0] + 15 * k], t[0][1] - 4 <= 4 * k + 9 < t[1][0] + 24
        if dentro:
            r = [70 if not x0 <= c < x0 + 14 else q for c, q in enumerate(r)]
        o.append(np.hstack([F.volteada("etapa3", q) if q & 0x80 else F.casilla("etapa3", q) for q in r]))
    return dibuja(np.vstack(o)[:, 36 * 32:84 * 32])


def subida(en):
    """El perfil de la subida, de la salida a la meta, con la inclinacion de cada tramo en color"""
    t, h = F.recorrido()
    C = [(255, 70, 70), (255, 130, 60), (255, 190, 60), (250, 240, 90), (180, 230, 90), (90, 210, 110), (90, 190, 220), (120, 140, 255)]
    al, x0 = 460, 10
    e = (al - 90) / (max(h) - min(h))
    im = Image.new("RGB", (len(t) * 2 + 40, al), (16, 16, 28))
    d = ImageDraw.Draw(im)
    for k, q in enumerate(t):
        y0, y1 = (al - 50 - (h[k + j] - min(h)) * e for j in (0, 1))
        d.polygon([(x0 + 2 * k, y0), (x0 + 2 * k + 2, y1), (x0 + 2 * k + 2, al - 44), (x0 + 2 * k, al - 44)], fill=C[q])
    f = ImageFont.load_default(14)
    d.text((10, al - 34), "START" if en else "SALIDA", fill=(255, 255, 255), font=f)
    d.text((im.width - 10, al - 34), "FINISH" if en else "META", fill=(255, 255, 255), font=f, anchor="ra")
    x = 30
    for k, c in enumerate(C):
        d.rectangle((x, 14, x + 26, 28), fill=c)
        x += 28
    d.text((30, 34), "steepest up                            down" if en else "la cuesta mas dura               bajada", fill=(220, 220, 220), font=f)
    return im


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-28s %s" % (n, im.size), flush=True)
    pon("pantalla_carga", dibuja(F.pantalla_carga(), 2))
    pon("rotulo", dibuja(np.maximum(F.dibujo("menu", 0x1C0A, 6, 27, 0x211A), 1), 3))
    pon("perfil_de_la_carrera", dibuja(np.maximum(F.dibujo("menu", 0x21BC, 8, 22, 0x273C), 1), 3))
    m = mapa_llano()
    pon("mapa_llano", m)
    q = [((x + 2) * 8 - 64, (y + 2) * 8, "BOLSA") for x, y in F.bolsas()] + [(90 * 8 - 64 + 20, 1188 * 8, "SALIDA"), (13 * 8 + 400, 27 * 8, "META")]
    c = [(x, y) for x, y, _t in q]
    s = __import__("piloto").celdas("etapa1")
    fin = sorted(x for x, y in s if y == 28)
    q[-1] = (fin[len(fin) // 2] * 8 - 64, 230, "META")
    assert len(c) == 7
    b = mapa_bajada()
    pon("mapa_bajada", b)
    t = F.tuneles()
    s3 = __import__("piloto").celdas("etapa3")

    def medio(y):
        z = [x for x, v in s3 if v == y]
        return sum(z) // len(z) * 8 - 36 * 32
    r = [(medio(20), 90, "SALIDA"), (medio(t[0][0] - 2), t[0][0] * 8 + 40, "TUNEL"), (medio(t[1][1] + 14), t[1][1] * 8 + 10, "TUNEL")]
    v = dibuja(F.mapa("etapa4"))
    pon("mapa_llegada", v)
    for en in (0, 1):
        x = "_en" if en else ""
        pon("mapa_llano%s_peq" % x, tiras_del_mapa(m, 5, 6, q, en, True))
        pon("mapa_bajada%s_peq" % x, tiras_del_mapa(b, 5, 2, r, en))
        pon("mapa_llegada%s_peq" % x, tiras_del_mapa(v, 2, 9, [(128, 23700, "SALIDA"), (150, 200, "META")], en, True))
        pon("subida_perfil%s" % x, subida(en))
    pon("ciclistas_llano", tira([figura("etapa1", 0x323B + 576 * k, 3, 24) for k in range(9)], 4))
    pon("bolsa", tira([figura("etapa1", 0x467B + 144 * k, 3, 24) for k in range(2)], 4))
    pon("ciclistas_subida", tira([figura("etapa2", 0x3531 + 576 * 4 * k, 6, 48) for k in range(8)], 2))
    pon("pedaladas", tira([figura("etapa2", 0x3531 + 576 * (4 * 4 + k), 6, 48) for k in range(4)], 3))
    pon("cronometro", tira([figura("etapa2", 0x8031 + 320 * k, 4, 40) for k in range(2)], 3))
    pon("paisaje", dibuja(F.paisaje(), 3))
    pon("ciclistas_bajada", tira([figura("etapa3", 0x312A + 144 * k, 3, 24) for k in range(0, 22, 2)], 4))
    pon("ciclistas_llegada", tira([figura("etapa4", 0x4BD3 + 672 * k, 3, 56) for k in range(4)], 3))
    pon("motos_y_coche", tira([figura("etapa4", 0x4BD3 + 672 * k, 3, 56) for k in (4, 5)] + [figura("etapa4", 0x5B93 + 768 * k, 3, 64) for k in range(1)] + [figura("etapa4", 0x6193, 4, 40)], 3))
    pon("farola_y_ramas", tira([np.hstack([figura("etapa4", 0x6413, 4, 24)]), figura("etapa4", 0x64D3, 4, 24), figura("etapa4", 0x6593, 2, 48), figura("etapa4", 0x6653, 2, 48)], 3))
    for e, n in (("etapa1", "llano"), ("etapa3", "bajada"), ("etapa4", "llegada")):
        k = F.CASILLAS[e][1]
        o = np.full((-(-k // 12) * 36, 12 * 36), 1, np.uint8)
        for i in range(k):
            o[i // 12 * 36 + 2:i // 12 * 36 + 34, i % 12 * 36 + 2:i % 12 * 36 + 34] = F.casilla(e, i)
        pon("casillas_" + n, dibuja(o, 2))
    x = np.unpackbits(np.frombuffer(bytes(F.MEM["menu"][0x1274:0x1344]), np.uint8)).reshape(26, 8, 8)
    pon("letras", dibuja(np.pad(np.hstack([np.where(k, 15, 1) for k in x]), 4, constant_values=1), 4))


if __name__ == "__main__":
    main(sys.argv[1])
