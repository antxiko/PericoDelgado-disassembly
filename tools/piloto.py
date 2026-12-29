"""Un ciclista que mira el mapa: que teclas pulsar en cada vuelta para no salirse. Sirve para recorrer las etapas enteras solo con el teclado."""
import formatos as F

_CELDAS = {}


def celdas(m):
    """{(columna, linea)} de ocho en ocho puntos: donde el color de la casilla es el de la carretera"""
    if m not in _CELDAS:
        s = set()
        a0 = F.CASILLAS[m][0]
        for k in range(F.MAPAS[m][2]):
            for c, q in enumerate(F.fila(m, k)):
                t = F.MEM[m][a0 + 144 * (q & 127) + 128:a0 + 144 * (q & 127) + 144]
                for i, v in enumerate(t):
                    y = 3 - i // 4 if q & 128 else i // 4
                    if {"etapa1": v == 0x78, "etapa3": v == 0x78, "etapa4": not v & 0x40}[m]:
                        s.add((4 * c + i % 4, 4 * k + y))
        _CELDAS[m] = s
    return _CELDAS[m]


_LEJOS = {}


def distancias(m, metas):
    """{celda: pasos hasta la mas cercana de las metas, sin salir de la carretera}"""
    if m not in _LEJOS:
        s = {c for c in celdas(m) if all((c[0] + p, c[1] + q) in celdas(m) for p in (-1, 0, 1) for q in (0, 1))}
        d = {c: 0 for c in s if c[1] in metas}
        borde = list(d)
        while borde:
            sig = []
            for x, y in borde:
                for z in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
                    if z in s and z not in d:
                        d[z] = d[(x, y)] + 1
                        sig.append(z)
            borde = sig
        _LEJOS[m] = d
    return _LEJOS[m]


def _s(b):
    return b - 256 if b > 127 else b


def _mira(d, m, tabla, x, y, h, giro, gira, lejos):
    """Lo que se acerca a la meta yendo asi unos pasos: girando hacia un lado durante un trozo y luego recto. Salirse cuesta caro"""
    d0 = d.get((int(x), int(y)))
    for k in range(lejos):
        if giro and k and k % gira == 0 and k <= gira * 5:
            h = (h + giro) & 15
        a = tabla + 2 * (0x30 | h)
        x += _s(F.MEM[m][a]) / 32
        y += _s(F.MEM[m][a + 1]) / 32
        q = d.get((int(x), int(y)))
        if q is None:
            return k - 60
        d1 = q
    return (d0 - d1) if d0 is not None else -d1 / 1000


def llano(g):
    """Etapa 1: Q para correr, O y P para girar"""
    x, y, h = (g.w(0x71E6) & 0x3FF) + 10.5, g.w(0x71E9) + 12.5, g.mem[0x1D54]
    s = distancias("etapa1", (27, 28))
    mejor = max(((_mira(s, "etapa1", 0x1D59, x, y, (h + d) & 15, z, 2, 24) - (abs(d) + abs(z)) * .1, d) for d in (0, -1, 1) for z in (0, -1, 1)), key=lambda q: q[0])
    return {0: ["Q"], 1: ["Q", "P"], -1: ["Q", "O"]}[mejor[1]]


CORTES = tuple(F.w("etapa3", 0x21A8 + 7 * k) + 6 for k in range(6)) + (0x6E8 + 6,)


def _baja(d, x, y, h, giro, vel, dura):
    """Como _mira, para la bajada: solo hay tres rumbos (6, 8 y 10), se tarda dos vueltas en cambiar, y girando mas se corre de lado"""
    if h & 1 and not giro:
        h &= 14
    x0 = d.get((int(x) + 12 - (h - 6) // 2, int(y) + 9))
    d1 = x0
    for k in range(22):
        if giro and k < dura:
            if 6 <= h + giro <= 10:
                h += giro
            else:
                x -= giro
        a = 0x1DCF + 2 * (vel & 0x30 | h & 15)
        x += _s(F.MEM["etapa3"][a]) / 32
        y += _s(F.MEM["etapa3"][a + 1]) / 32
        q = d.get((int(x) + 12 - (h - 6) // 2, int(y) + 9))
        if q is None:
            return k - 60
        d1 = q
        if q == 0:
            return 100 - k
    return (x0 - d1) if x0 is not None else 0


def bajada(g):
    """Etapa 3: O y P para girar; Q para frenar"""
    x, y, h = g.w(0x6B8B), g.w(0x6B8E), g.mem[0x6B90]
    s, v = distancias("etapa3", CORTES), []
    for z, dura in ((0, 0), (1, 2), (-1, 2), (1, 4), (-1, 4), (1, 9), (-1, 9)):
        v.append((_baja(s, x, y, h, z, g.mem[0x1DC9], dura) - dura * .1, z))
    q, z = max(v)
    return {0: [], 1: ["O"], -1: ["P"]}[z] + (["Q"] if q < 3 and g.mem[0x1DC9] > 0x10 else [])


def calle(g, k):
    """Etapa 4: a pulsar el fuego, y al carril con mas calle por delante"""
    s = celdas("etapa4")
    col = g.mem[0x8E74] + g.mem[0x1C17] // 8 + 2
    y = g.w(0x8E77) + 11

    def libre(c):
        n = 0
        while n < 60 and all((c + p, y - n) in s for p in range(-1, 6)):
            n += 1
        return n
    aqui = libre(col)
    lados = {d: max(libre(col + d * j) for j in range(1, 14)) for d in (-1, 1)}
    t = ["espacio"] if k % 2 else []
    if aqui < 45:
        d = max(lados, key=lados.get)
        if lados[d] > aqui:
            t.append("P" if d > 0 else "O")
    return t


def subida(g, k):
    """Etapa 2: a pulsar izquierda, cuadro si y cuadro no; la marcha, corta en las cuestas"""
    t = ["P"] if k % 2 else []
    quiere = {0: 2, 1: 3, 2: 3, 3: 4, 4: 5, 5: 6, 6: 8, 7: 9}[g.mem[0x2E3B]]
    if k % 40 < 4 and g.mem[0x2E3C] != quiere:
        t.append("Q" if g.mem[0x2E3C] < quiere else "A")
    return t
