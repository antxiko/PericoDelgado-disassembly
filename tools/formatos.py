"""Los dibujos, los mapas y las tablas de las cuatro etapas, sacados de la cinta (work/*.raw)."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
ORG = {"menu": 0x1000, "etapa1": 0x1060, "etapa2": 0x1060, "etapa3": 0x1060, "etapa4": 0x1060}
MEM = {}
for _m, _a in ORG.items():
    with open(os.path.join(W, _m + ".raw"), "rb") as _f:
        _d = _f.read()
    MEM[_m] = bytearray(_a) + _d + bytearray(0x10000 - _a - len(_d))
COLORES = {"menu": 0x1700, "etapa1": 0x1900, "etapa2": 0x1A00, "etapa3": 0x1900, "etapa4": 0x1900}
CASILLAS = {"etapa1": (0x479B, 70), "etapa3": (0x400A, 72), "etapa4": (0x6713, 65)}  # 144 bytes: 128 de puntos y 16 colores
# donde empieza, bytes por fila y filas. En las etapas 1 y 3 el primer byte es la columna donde empieza la fila
MAPAS = {"etapa1": (0x732E, 28, 303), "etapa3": (0x6D88, 15, 450), "etapa4": (0x348B, 8, 745)}
COLUMNAS = {"etapa1": 60, "etapa3": 88, "etapa4": 8}
FIGURAS = {"etapa1": 0x323B}                                  # 24 x 24 puntos, mascara y dibujo: nueve posturas por cuatro medios pasos


def w(m, a):
    return MEM[m][a] | MEM[m][a + 1] << 8


def color(m, c):
    """(tinta, papel) del VDP para un color del Spectrum, segun la tabla de esa parte"""
    v = MEM[m][COLORES[m] + (c & 0x7F)]
    return v >> 4, v & 15


def puntos(b, ancho):
    return np.unpackbits(np.frombuffer(bytes(b), np.uint8)).reshape(-1, ancho * 8)


def casilla(m, n):
    """32 x 32 en colores del VDP; con el bit 7, cabeza abajo"""
    a = CASILLAS[m][0] + 144 * (n & 0x7F)
    p = puntos(MEM[m][a:a + 128], 4)
    c = np.array([color(m, x) for x in MEM[m][a + 128:a + 144]], np.uint8).reshape(4, 4, 2)
    t, f = (np.kron(c[:, :, k], np.ones((8, 8), np.uint8)) for k in (0, 1))
    return np.where(p, t, f).astype(np.uint8)


def fila(m, k):
    """Las casillas de una fila del mapa, con las de fuera a 0"""
    a, n, _f = MAPAS[m]
    x = MEM[m][a + n * k:a + n * k + n]
    if m == "etapa4":
        return list(x)
    o = [0] * COLUMNAS[m]
    for i, q in enumerate(x[1:]):
        if x[0] + i < len(o):
            o[x[0] + i] = q
    return o


def mapa(m, desde=0, hasta=None):
    """El mapa entero o unas filas, en colores del VDP"""
    T = {}
    filas = []
    for k in range(desde, hasta or MAPAS[m][2]):
        r = []
        for q in fila(m, k):
            if q not in T:
                T[q] = casilla(m, q)
                if q & 0x80:
                    T[q] = volteada(m, q)
            r.append(T[q])
        filas.append(np.hstack(r))
    return np.vstack(filas)


def volteada(m, q):
    """La casilla del reves: las lineas de abajo arriba, y tambien sus colores"""
    return casilla(m, q)[::-1]


def figura(m, a, ancho, alto):
    """(dibujo, mascara): dibujo, 1 donde hay tinta; mascara, 1 donde se ve el fondo. Byte de mascara y byte de dibujo, alternados."""
    f = np.unpackbits(np.frombuffer(bytes(MEM[m][a:a + 2 * ancho * alto]), np.uint8)).reshape(alto, ancho, 2, 8)
    return f[:, :, 1].reshape(alto, -1), f[:, :, 0].reshape(alto, -1)


def dibujo(m, a, filas, columnas, colores=None):
    """Los del marcador y los rotulos: filas x columnas casillas de ocho por ocho, los puntos seguidos y los colores del Spectrum detras"""
    b = MEM[m][a:a + 8 * filas * columnas]
    p = np.unpackbits(np.frombuffer(bytes(b), np.uint8)).reshape(filas * 8, columnas * 8)
    if colores is None:
        return p
    c = MEM[m][colores:colores + filas * columnas]
    t, f = (np.kron(np.array([color(m, x)[k] for x in c], np.uint8).reshape(filas, columnas), np.ones((8, 8), np.uint8)) for k in (0, 1))
    return np.where(p, t, f).astype(np.uint8)


def pantalla_carga():
    """192 x 256: 6.144 bytes de puntos, ya por casillas, y 768 colores del Spectrum, con su propia tabla de dieciseis"""
    M = MEM["menu"]
    o = np.zeros((192, 256), np.uint8)
    for k in range(768):
        c = M[0x40CC + k]
        b = c >> 3 & 8
        t, f = M[0x28A0 + (c & 7 | b)], M[0x28A0 + (c >> 3 & 7 | b)]
        p = np.unpackbits(np.frombuffer(bytes(M[0x28CC + 8 * k:0x28CC + 8 * k + 8]), np.uint8)).reshape(8, 8)
        y, x = k // 32 * 8, k % 32 * 8
        o[y:y + 8, x:x + 8] = np.where(p, t, f)
    return np.maximum(o, 1)


def tuneles():
    """[(linea donde se corta, linea a la que pasa, cuanto se corre, si es el interior)]"""
    r = []
    for k in range(6):
        a = 0x21A8 + 7 * k
        d = w("etapa3", a + 4)
        r.append((w("etapa3", a), w("etapa3", a + 2), d - 0x10000 * (d > 0x7FFF), MEM["etapa3"][a + 6]))
    return r


def bolsas():
    """[(columna, linea)] en casillas de ocho por ocho"""
    return [(w("etapa1", 0x31D3 + 5 * k) & 0x3FF, w("etapa1", 0x31D5 + 5 * k)) for k in range(5)]


def recorrido():
    """La altura de la carretera de la subida, tramo a tramo, desde la salida hasta la meta"""
    M = MEM["etapa2"]
    d = [x - 256 * (x > 127) for x in M[0x1D92:0x1D9A]]
    t, h = [M[0x1E1A + k] & 7 for k in range(0x104, 0x301)], [0]
    for x in t:
        h.append(h[-1] - d[x])
    return t, h


def paisaje():
    """Las montanias de la subida, 192 por 128 puntos: 24 trozos de 32 por 32, con los colores de la pantalla"""
    M = MEM["etapa2"]
    o = np.zeros((128, 192), np.uint8)
    for k in range(24):
        a = 0x217C + 128 * k
        o[k // 6 * 32:k // 6 * 32 + 32, k % 6 * 32:k % 6 * 32 + 32] = puntos(M[a:a + 128], 4)
    c = np.array([[color("etapa2", M[0x7D31 + 32 * y + x + 4]) for x in range(24)] for y in range(16)], np.uint8)
    t, f = (np.kron(c[:, :, k], np.ones((8, 8), np.uint8)) for k in (0, 1))
    return np.where(o, t, f).astype(np.uint8)
