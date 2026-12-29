#!/usr/bin/env python3
"""La musica: se ejecuta el motor de sonido del menu (0x4802), se apunta lo que escribe en el PSG y se sintetiza a su ritmo: una vez por
interrupcion, 50 por segundo. No hay efectos: las etapas no escriben nada en el PSG.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0x50F2), (1, 0x511D), (2, 0x5132)]
FICHAS, VUELTAS, FIN, PON, TOCA = 0x4CE0, 0x4D78, 0x4D81, 0x47E3, 0x4802


def musica(voces, tope=50 * 900, una_vez=False, corta=None):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    g = P.arranca()
    g.z.iff, g.z.sp = 0, 0x0F00
    for v in range(3):
        g.llama(PON, a=v, de=0)
    for v, a in voces:
        g.llama(PON, a=v, de=a)
    g.z.iff = 0                                             # prepara_la_voz acaba con EI: sin esto se cuela algun paso de mas
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        # por donde va cada voz y lo que le queda de nota; las envolventes van a la deriva y no cuentan para saber si se repite
        e = b"".join(bytes(g.mem[FICHAS + 46 * v + 2:FICHAS + 46 * v + 6]) for v in range(3)) + bytes(g.mem[VUELTAS:FIN])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        if k == corta:
            return out, None
        if una_vez and k and not any(g.w(FICHAS + 46 * v + 2) or g.w(FICHAS + 46 * v + 4) for v in range(3)):
            return out, None
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v, fin=None):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fin or fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    try:
        m = musica(MUSICA)
    except RuntimeError:
        m = musica(MUSICA, corta=90 * HZ)
    pon("musica", *m, fin=4.0)


if __name__ == "__main__":
    main(sys.argv[1])
