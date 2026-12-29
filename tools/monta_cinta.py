#!/usr/bin/env python3
"""La cinta (TSX, las dos caras en un fichero), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde carga y se ejecuta:
              topo.raw      0x9470  la presentacion de Topo Soft
              cargador.raw  0xE048  busca la RAM, lee el menu y salta
              ranuras.raw   0xC350  busca la RAM; una parte se copia a 0xAFC8
              lector.raw    0x0562  un trozo del menu que se muda ahi: lee las etapas
              menu.raw      0x1000  el menu, la musica y el que lee las etapas
              etapa1.raw .. etapa4.raw  0x1060  cada etapa, dos bloques seguidos
            de cada etapa hay ademas un bloque de un byte: su numero
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "b6ab187c40a9bb4900b9fd80b53ac77a67f7709bcbf3f504848579caa01a4fc9"
NOMBRES = {5: b"\xEA" * 10 + b"PERICO", 7: b"\xD0" * 10 + b"LOGOTO", 9: b"\xD0" * 10 + b"LOAD  ", 11: b"\xD0" * 10 + b"TEST  "}
BINS = {8: (("topo",), struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 10: (("cargador",), struct.pack("<HHH", 0xE048, 0xE17A, 0xE048)), 12: (("ranuras",), struct.pack("<HHH", 0xC350, 0xC44C, 0xC350))}
CORTES = {}
LECTOR = 0x33D8                                             # donde va, dentro del menu, lo que se copia a 0x0562: lector.asm
BASIC = {6: "autoejecutable.bas"}
BLOQUES = {13: "menu", 17: "etapa1", 18: "etapa1", 20: "etapa2", 21: "etapa2", 23: "etapa3", 24: "etapa3", 26: "etapa4", 27: "etapa4"}
TROZOS = {n: (0, 0x4000) if n % 3 == 2 else (0x4000, None) for n in BLOQUES if n > 13}
NUMEROS = {16: 1, 19: 2, 22: 3, 25: 4}                          # el bloque de un byte que va delante de cada etapa


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(5, 28) if n not in (14, 15)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (ms, cab) in BINS.items():
        assert b[n][:6] == cab, ms
        for m in ms:
            x, y = CORTES.get(m, (0, None))
            sale[m] = b[n][6:][x:y]
    for n, m in BLOQUES.items():
        assert b[n] == cierra(0xFF, b[n][1:-1]), n
        sale[m] = sale.get(m, b"") + b[n][1:-1]
    for n, q in NUMEROS.items():
        assert b[n] == cierra(0xFF, bytes([q])), n
    sale["lector"] = sale["menu"][LECTOR:LECTOR + 0xBA]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    assert r("lector") == r("menu")[LECTOR:LECTOR + 0xBA], "lector.asm no es lo que menu.asm copia a 0x0562"
    datos = dict(NOMBRES)
    datos.update({n: cab + b"".join(r(m) for m in ms) for n, (ms, cab) in BINS.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    datos.update({n: cierra(0xFF, r(m)[slice(*TROZOS.get(n, (0, None)))]) for n, m in BLOQUES.items()})
    datos.update({n: cierra(0xFF, bytes([q])) for n, q in NUMEROS.items()})
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
