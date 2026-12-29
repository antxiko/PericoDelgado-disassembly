#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import piloto as C  # noqa: E402

TOCADO = {}


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


class Rapida(Camara):
    """Una imagen de cada tantas, y se ensenian a diez por segundo"""

    def __init__(self, g, cada):
        super().__init__(g)
        self.salta = cada

    def pon(self, k):
        if k % self.salta == 0:
            self.im.append(np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256).copy())
            self.t.append(self.k)
            self.k += 5


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def pasos(c, *p):
    """[(teclas, cuadros)]"""
    for t, n in p:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


def cerca(g, n, dx, dy):
    """Pone al primer rival al lado del corredor, siguiendo su recorrido; dx y dy, en casillas de ocho puntos"""
    X, Y, R = {1: (0x71E6, 0x71E9, 0x2F68), 3: (0x6B8B, 0x6B8E, 0x2EE2)}[n]
    x, y = g.w(X) + dx, g.w(Y) + dy
    g.pon(R, [x & 255, x >> 8, y & 255, y >> 8])


def lleva(c, n, vueltas, piloto, antes=None):
    """Vueltas enteras con las teclas que diga el piloto"""
    v = P.VUELTA[n]
    for k in range(vueltas):
        if antes:
            antes(k)
        c.g.pulsa(*piloto(c.g))
        for _ in range(60):
            if c.cuadros(1, v) == v:
                break


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    c = Camara(P.Maquina().carga(0x9470), cada=2)
    c.cuadros(3000, 0xE048, 0xE1)
    c.guarda(r)
    P.BASE.clear()


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g, cada=2)
    c.cuadros(40)
    for t in ("1", "1", "2", "2", "2", "2", "4", "4", "4", "4", "4"):
        g.pulsa(t)
        c.cuadros(8)
        g.pulsa()
        c.cuadros(42)
    c.guarda(r)


@graba("llano_salida")
def llano_salida(r):
    c = Camara(P.corre(1), cada=2)
    lleva(c, 1, 130, C.llano)
    c.guarda(r)


@graba("llano_entero")
def llano_entero(r):
    """La etapa entera, a camara rapida: una imagen de cada cinco vueltas"""
    g = P.corre(1)
    c = Rapida(g, 5)
    for k in range(3000):
        g.pulsa(*C.llano(g))
        P.vueltas(g, 1)
        c.pon(k)
        if not g.mem[0x1621]:
            break
    c.guarda(r)


@graba("llano_bolsa", "la energia, a doce, y el corredor, unos metros antes de una bolsa de comida")
def llano_bolsa(r):
    g = P.corre(1)
    g.mem[0x1A27] = 12
    g.mem[0x2099], g.mem[0x209A], g.mem[0x209B] = 0, 0xF6, 0x20
    x, y = g.w(0x31D3), g.w(0x31D5)
    g.pon(0x71E6, [x - 8 & 255, x - 8 >> 8]), g.pon(0x71E9, [y - 3 & 255, y - 3 >> 8])
    c = Camara(g, cada=2)
    lleva(c, 1, 26, lambda g: ["Q"] if g.mem[0x1D55] < 20 else [])
    lleva(c, 1, 30, C.llano)
    c.guarda(r)


@graba("llano_cuneta")
def llano_cuneta(r):
    c = Camara(P.corre(1), cada=2)
    lleva(c, 1, 40, C.llano)
    lleva(c, 1, 6, lambda g: ["Q", "P"])
    lleva(c, 1, 50, lambda g: ["Q"])
    c.guarda(r)


@graba("llano_choque_lento", "se le pone un rival encima cuando el corredor va a velocidad 8")
def llano_choque_lento(r):
    g = P.corre(1)
    P.vueltas(g, 60)
    c = Camara(g, cada=2)
    lleva(c, 1, 12, lambda g: [])
    g.mem[0x1D55] = 8
    cerca(g, 1, 8, 12)
    g.mem[0x2F68 + 8], g.mem[0x2F68 + 9] = 0x60, 0
    lleva(c, 1, 40, lambda g: [])
    c.guarda(r)


@graba("pausa")
def pausa(r):
    c = Camara(P.corre(1), cada=2)
    lleva(c, 1, 25, C.llano)
    pasos(c, (("H",), 30), ((), 240), (("P",), 20), ((), 60))
    c.guarda(r)


@graba("subida_salida")
def subida_salida(r):
    g = P.corre(2)
    c = Camara(g, cada=2)
    for k in range(1100):
        g.pulsa(*C.subida(g, k))
        c.cuadros(1)
    c.guarda(r)


@graba("subida_entera")
def subida_entera(r):
    """A camara rapida: una imagen de cada cuarenta cuadros"""
    g = P.corre(2)
    c = Rapida(g, 40)
    for k in range(40000):
        g.pulsa(*C.subida(g, k))
        g.un_cuadro()
        c.pon(k)
        if not g.mem[0x1746]:
            break
    c.guarda(r)


@graba("subida_meta", "el corredor, ya cerca de la meta")
def subida_meta(r):
    g = P.corre(2)
    g.pon(0x1D90, [0, 0x5E])
    c = Camara(g, cada=2)
    for k in range(2500):
        g.pulsa(*C.subida(g, k))
        if c.cuadros(1, 0x3315) == 0x3315:
            break
    c.guarda(r)


@graba("bajada_salida")
def bajada_salida(r):
    c = Camara(P.corre(3), cada=2)
    lleva(c, 3, 175, C.bajada)
    c.guarda(r)


@graba("bajada_entera")
def bajada_entera(r):
    g = P.corre(3)
    c = Rapida(g, 5)
    for k in range(3000):
        g.pulsa(*C.bajada(g))
        P.vueltas(g, 1)
        c.pon(k)
        if not g.mem[0x1641]:
            break
    c.guarda(r)


@graba("bajada_caida")
def bajada_caida(r):
    c = Camara(P.corre(3), cada=2)
    lleva(c, 3, 40, C.bajada)
    c.g.pulsa("P")
    c.cuadros(400, 0x207B)
    c.g.pulsa()
    c.cuadros(80)
    pasos(c, (("O",), 12), ((), 40))
    c.guarda(r)


@graba("bajada_fuego")
def bajada_fuego(r):
    c = Camara(P.corre(3), cada=2)
    lleva(c, 3, 60, C.bajada)
    pasos(c, (("espacio",), 30), ((), 150), (("P",), 30), ((), 30))
    c.guarda(r)


@graba("llegada_salida")
def llegada_salida(r):
    g = P.corre(4)
    c = Camara(g, cada=2)
    for k in range(900):
        if k % 4 == 0:
            g.pulsa(*C.calle(g, k // 4))
        c.cuadros(1)
    c.guarda(r)


@graba("llegada_entera")
def llegada_entera(r):
    g = P.corre(4)
    c = Rapida(g, 40)
    for k in range(20000):
        if k % 4 == 0:
            g.pulsa(*C.calle(g, k // 4))
        g.un_cuadro()
        c.pon(k)
        if not g.mem[0x163B]:
            break
    c.guarda(r)


@graba("llegada_meta", "el corredor, a unos metros de la meta")
def llegada_meta(r):
    g = P.corre(4)
    g.pon(0x8E77, [0x50, 0]), g.pon(0x8E7D, [0x50, 0])
    g.mem[0x1C18] = 0x30
    c = Camara(g, cada=2)
    for k in range(900):
        if k % 4 == 0:
            g.pulsa(*C.calle(g, k // 4))
        if c.cuadros(1, 0x211B) == 0x211B:
            break
    g.pulsa()
    c.cuadros(260)
    c.guarda(r)


@graba("llegada_acera")
def llegada_acera(r):
    g = P.corre(4)
    c = Camara(g, cada=2)
    for k in range(700):
        if k % 4 == 0:
            g.pulsa(*(["espacio"] if k // 4 % 2 else []) + (["P"] if k > 60 else []))
        c.cuadros(1)
    c.guarda(r)


@graba("tabla", "se le pone en la linea de meta cuando el primer rival ya ha llegado, en etapa completa")
def tabla(r):
    g = P.corre(1)
    g.mem[P.MODO] = 0
    P.vueltas(g, 1625)
    g.pon(0x71E9, [0x12, 0])
    g.mem[0x1D55] = 0x3C
    c = Camara(g, cada=2)
    g.pulsa("Q")
    c.cuadros(1500, 0x2487)
    g.pulsa()
    c.cuadros(420)
    pasos(c, (("espacio",), 10), ((), 200), (("espacio",), 10), ((), 100))
    c.guarda(r)


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        ESCENAS[n](os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(*sys.argv[1:])
