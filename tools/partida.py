"""El juego en el emulador: el menu y cada etapa, como las carga el juego (con la cinta) o con lo que haga falta escrito en la memoria."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import CARA_B, VUELTA, Maquina  # noqa: E402

BASE = {}
MODO = 0x1001                                                 # 0, etapa completa; 1 a 4, practica de esa etapa
JUGADORES = 0x100E


def cuadros(g, n, *pcs):
    for _ in range(n):
        p = g.un_cuadro(*pcs)
        if p is not None and p in pcs:
            return p
    return None


def pon(k):
    g = BASE["g"].vuelve(BASE[k])
    g.etapa = BASE["etapa"].get(k, 0)
    g.pulsa()
    return g


def guarda(g, k, etapa=0):
    BASE["g"] = g
    g.etapa = etapa
    BASE.setdefault("etapa", {})[k] = etapa
    BASE[k] = g.guarda()


def teclea(g, t, n=6):
    g.pulsa(t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, n)


def arranca():
    """Lo primero que hace el menu: la pantalla de carga con la musica"""
    if "arranca" not in BASE:
        guarda(Maquina().carga(), "arranca")
    return pon("arranca")


def pulsa_hasta(g, *pcs, t="espacio", tope=3000):
    """Una tecla, que se pulsa y se suelta, hasta una de esas direcciones"""
    for k in range(tope):
        g.pulsa(*([] if k % 20 < 10 else [t]))
        p = g.un_cuadro(*pcs)
        if p is not None and p in pcs:
            g.pulsa()
            return p
    raise RuntimeError("no llega: %04X" % g.pc)


def menu():
    """La pantalla de carga y los creditos esperan una tecla cada uno"""
    if "menu" not in BASE:
        g = arranca()
        cuadros(g, 100)
        pulsa_hasta(g, 0x1813)
        cuadros(g, 20)
        guarda(g, "menu")
    return pon("menu")


def cinta(g, *hasta):
    """Sigue, dandole los bloques de la cinta a la rutina que los lee"""
    g.sigue(*hasta)


def elige(modo=0, jugadores=1):
    """Las opciones del menu y el 0; se queda en la pantalla del perfil"""
    k = "perfil%d%d" % (modo, jugadores)
    if k not in BASE:
        g = menu()
        g.mem[MODO], g.mem[JUGADORES] = modo, jugadores - 1
        pulsa_hasta(g, 0x18BE, t="0")
        cuadros(g, 200)
        guarda(g, k)
    return pon(k)


def llega(n, modo=None, jugadores=1):
    """La etapa n recien cargada de la cinta, en la pantalla que dice a quien le toca"""
    k = "llega%d%d" % (n, jugadores)
    if k not in BASE:
        g = elige(n, jugadores)
        g.etapa = n
        g.bloque = CARA_B - 1 + 3 * (n - 1)
        pulsa_hasta(g, 0x1063)
        pulsa_hasta(g, 0xFF00)
        g.sigue(0x1060)
        cuadros(g, 150)
        guarda(g, k, n)
    return pon(k)


def corre(n, jugadores=1):
    """La etapa n, en la primera vuelta de la carrera"""
    k = "corre%d%d" % (n, jugadores)
    if k not in BASE:
        g = llega(n, jugadores=jugadores)
        pulsa_hasta(g, VUELTA[n])
        guarda(g, k, n)
    return pon(k)


def vueltas(g, n):
    for _ in range(n):
        if cuadros(g, 500, VUELTA[g.etapa]) is None:
            raise RuntimeError("se ha parado: %04X" % g.pc)
