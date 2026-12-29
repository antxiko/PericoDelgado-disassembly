"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"topo": 0x9470, "cargador": 0xE048, "ranuras": 0xC350, "lector": 0x0562, "menu": 0x1000, "etapa1": 0x1060, "etapa2": 0x1060, "etapa3": 0x1060, "etapa4": 0x1060}
CODIGO = list(ORG)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; PERICO DELGADO MAILLOT AMARILLO - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_el_fuego_de_la_bajada(self):
        """0x1C66: mira el mando, y con el fuego hace un RET; las otras tres etapas no lo llevan"""
        b3 = bytes(F.MEM["etapa3"])
        self.assertEqual(b3[0x1C69:0x1C6C], b"\xCB\x67\xC0")
        for m in ("etapa1", "etapa2", "etapa4"):
            self.assertNotIn(b"\xCB\x67\xC0", bytes(F.MEM[m]))

    def test_nadie_lee_los_sonidos(self):
        """En las etapas hay sitios donde se apunta que sonido toca, y ninguno se lee; ni se escribe el volumen en el PSG"""
        for m, v in (("etapa1", ("0114a", "0114b")), ("etapa3", ("01154", "01155")), ("etapa4", ("0114d", "0114e"))):
            t = lee("src", m + ".asm")
            for x in v:
                self.assertIn("ld (%sh),a" % x, t)
                self.assertNotIn("(%sh)\t" % x, t.replace("ld (%sh),a" % x, ""))
                self.assertNotIn("ld hl,%sh" % x, t)

    def test_al_corredor_de_la_calle_le_falta_el_ldir(self):
        """0x33F2: en la etapa 4 se prepara la copia del reloj y no se hace; en la 1 y la 3 si"""
        self.assertEqual(bytes(F.MEM["etapa4"][0x33F2:0x33F6]), b"\x01\x09\x00\x3A")
        self.assertEqual(bytes(F.MEM["etapa1"][0x1B68:0x1B6D]), b"\x01\x09\x00\xED\xB0")
        self.assertEqual(bytes(F.MEM["etapa3"][0x1ADD:0x1AE2]), b"\x01\x09\x00\xED\xB0")

    def test_tiempos_inventados(self):
        def t(m, a, n):
            return [bytes(F.MEM[m][a + 9 * k + 1:a + 9 * k + 6]).decode() for k in range(n)]
        self.assertEqual(t("etapa1", 0x24D5, 8), ["02:30", "02:35", "02:33", "02:39", "02:40", "02:42", "02:37", "02:44"])
        self.assertEqual(t("etapa2", 0x3438, 7), ["06:20", "06:21", "06:23", "06:25", "06:27", "06:32", "06:34"])
        self.assertEqual(t("etapa3", 0x270D, 8), ["08:40", "08:43", "08:42", "08:45", "08:47", "08:41", "08:38", "08:49"])
        self.assertEqual(t("etapa4", 0x216F, 8), ["11:11", "11:13", "11:15", "11:20", "11:21", "11:24", "11:28", "11:33"])

    def test_mapas_repetidos(self):
        f3 = [F.fila("etapa3", k) for k in range(450)]
        self.assertEqual(f3[:300], f3[150:])
        f4 = [F.fila("etapa4", k) for k in range(745)]
        self.assertEqual(sum(f4[k] == f4[k + 246] for k in range(499)), 492)

    def test_el_enlace(self):
        """Los puertos del cable solo salen en la etapa 3"""
        for m in ("etapa1", "etapa2", "etapa4", "menu"):
            self.assertNotIn("(03fh)", lee("src", m + ".asm"))
        self.assertIn("in a,(03fh)", lee("src", "etapa3.asm"))


if __name__ == "__main__":
    unittest.main()
