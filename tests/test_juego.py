"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import piloto as C  # noqa: E402

CUADRO = 71364.0


def hora(g, a):
    return bytes(g.mem[a + 1:a + 6]).decode()


class Pantallas(unittest.TestCase):
    def test_la_pantalla_de_carga(self):
        g = P.arranca()
        P.cuadros(g, 100)
        self.assertTrue((np.maximum(g.indices(), 1) == F.pantalla_carga()).all())

    def test_la_carretera_sale_del_mapa(self):
        """Lo que se ve, contra el mapa dibujado desde la cinta, sin figuras. Se pinta 20 por 24 casillas de ocho; el corredor y los rivales, fuera"""
        for n, m, x, y, px, py in ((1, "etapa1", 0x71E6, 0x71E9, 16, 0),):
            g = P.corre(n)
            for k in range(12):
                g.mem[0x2099], g.mem[0x209A], g.mem[0x209B] = 0, 0xF6, 0x20
                for r in range(19):
                    g.mem[0x2F68 + 10 * r + 7] = 0x80
                    g.mem[0x2F68 + 10 * r + 2], g.mem[0x2F68 + 10 * r + 3] = 0, 0
                P.vueltas(g, 1)
            P.cuadros(g, 4)
            a = F.mapa(m, g.w(y) // 4, g.w(y) // 4 + 8)
            v = g.indices()[:192, px:px + 144]
            mejor = min((int((v != np.maximum(a[dy:dy + 192, dx:dx + 144], 0)).sum()), dx, dy) for dx in range(((g.w(x) & 0x3FF) - 1) * 8, ((g.w(x) & 0x3FF) + 6) * 8, 8) for dy in range(0, 56, 8))
            self.assertLess(mejor[0], 700, mejor)             # el corredor, con sus nueve casillas de amarillo


class Etapas(unittest.TestCase):
    """Las cuatro, enteras y solo con las teclas (tools/piloto.py)"""

    def test_llano(self):
        g = P.corre(1)
        for k in range(3000):
            g.pulsa(*C.llano(g))
            P.vueltas(g, 1)
            if not g.mem[0x1621]:
                break
        self.assertLess(g.w(0x71E9), 16)
        self.assertEqual(hora(g, 0x1622), "02:42")

    def test_subida(self):
        g = P.corre(2)
        for k in range(30000):
            g.pulsa(*C.subida(g, k))
            g.un_cuadro()
            if not g.mem[0x1746]:
                break
        self.assertGreaterEqual(g.mem[0x1D91], 0x60)
        self.assertEqual(hora(g, 0x1747), "05:03")

    def test_bajada(self):
        g = P.corre(3)
        for k in range(3000):
            g.pulsa(*C.bajada(g))
            P.vueltas(g, 1)
            if not g.mem[0x1641]:
                break
        self.assertGreaterEqual(g.w(0x6B8E), 0x6E8)

    def test_llegada(self):
        g = P.corre(4)
        for k in range(20000):
            if k % 4 == 0:
                g.pulsa(*C.calle(g, k // 4))
            g.un_cuadro()
            if not g.mem[0x163B]:
                break
        self.assertLess(g.w(0x8E77), 3)


class Fallos(unittest.TestCase):
    def test_el_fuego_cuelga_la_bajada(self):
        for teclas, sigue in ((("espacio",), False), ((), True), (("P",), True)):
            g = P.corre(3)
            P.vueltas(g, 10)
            g.pulsa(*teclas)
            P.cuadros(g, 20)
            g.pulsa()
            self.assertEqual(P.cuadros(g, 300, P.VUELTA[3]) is not None, sigue, teclas)
        g = P.corre(3)
        P.vueltas(g, 10)
        g.pulsa("espacio")
        P.cuadros(g, 200)
        self.assertTrue(0x0562 <= g.pc < 0x061C, hex(g.pc))   # se queda esperando una cinta

    def test_choque_lento(self):
        """Por debajo de 16, la resta da la vuelta: de 8 se pasa a 0xF8"""
        for v, queda in ((8, 0xF8), (24, 0x10)):
            g = P.corre(1)
            P.vueltas(g, 72)
            g.mem[0x1D55] = v
            E.cerca(g, 1, 8, 12)
            g.mem[0x2F70], g.mem[0x2F71] = 0x60, 0
            P.vueltas(g, 1)
            self.assertEqual(g.mem[0x1D55], queda)

    def test_en_silencio(self):
        for n in (1, 2, 3, 4):
            g = P.corre(n)
            g.al_psg()
            P.vueltas(g, 22)
            self.assertEqual([x for x in g.al_psg() if x[1] in (8, 9, 10)], [])

    def test_el_color_que_se_compara_mal(self):
        """Con un 0x19 donde hay un 0, la misma imagen y mas deprisa"""
        for n, d in ((1, (0x7312,)), (3, (0x6CB2, 0x6D6A)), (4, (0x8F9D,))):
            t = []
            for p in (0, 1):
                g = P.corre(n)
                self.assertFalse(any(g.mem[0x40:0x80]))
                for a in d:
                    self.assertEqual(g.mem[a], 0)
                    g.mem[a] = 0x19 * p
                r = g.ciclos
                P.vueltas(g, 25)
                t.append((g.ciclos - r) / 25 / CUADRO)
            self.assertLess(t[1], t[0] - .3)

    def test_computer(self):
        """En el llano, el tiempo del primer rival; en la llegada, 11:11 pase lo que pase"""
        g = P.corre(1)
        P.vueltas(g, 1620)
        self.assertEqual(hora(g, 0x24D5), "02:05")
        g = P.corre(4)
        P.vueltas(g, 1650)
        self.assertLess(g.w(0x3001), 16)
        self.assertEqual(hora(g, 0x216F), "11:11")

    def test_hierba_que_brilla(self):
        """En la bajada, por la hierba de fuera del mapa se baja sin caerse"""
        g = P.corre(3)
        x = 0x111 - 20
        g.pon(0x6B8B, [x & 255, x >> 8])
        self.assertIsNone(P.cuadros(g, 180, 0x2061))
        self.assertGreater(g.w(0x6B8E), 24)

    def test_del_diez_en_adelante_no_dice_el_puesto(self):
        self.assertFalse(any(F.MEM["etapa1"][0x1481:0x1491]))


class Mandos(unittest.TestCase):
    def test_menu(self):
        g = P.menu()
        for t, a, n in (("1", 0x1000, 2), ("2", 0x100E, 4), ("4", 0x1001, 5)):
            v = [g.mem[a]]
            for _ in range(n):
                P.teclea(g, t, 10)
                v.append(g.mem[a])
            self.assertEqual(v, [(v[0] + k) % n for k in range(n + 1)])

    def test_el_joystick_no_hace_nada(self):
        """0x123D pone el conector de salida antes de leerlo: lo que se mueva la palanca da igual"""
        for v in (0, 1, 2, 4, 8, 16):
            g = P.corre(1)
            g.mem[0x1000] = 1
            g.palanca[0] = g.palanca[1] = 255 - v
            P.vueltas(g, 10)
            self.assertEqual((g.mem[0x1D55], g.mem[0x1D54], g.psg[7] >> 6), (0, 0, 3))

    def test_la_caida_espera_una_tecla(self):
        g = P.corre(3)
        for _ in range(40):
            g.pulsa(*C.bajada(g))
            P.vueltas(g, 1)
        g.pulsa("P")
        self.assertEqual(P.cuadros(g, 600, 0x2078), 0x2078)   # primero hay que soltar
        g.pulsa()
        self.assertEqual(P.cuadros(g, 10, 0x207B), 0x207B)
        r = hora(g, 0x1642)
        self.assertIsNone(P.cuadros(g, 200, P.VUELTA[3]))
        self.assertEqual(hora(g, 0x1642), r)                  # y el reloj, parado
        P.teclea(g, "O", 10)
        self.assertEqual(P.cuadros(g, 60, P.VUELTA[3]), P.VUELTA[3])

    def test_la_bolsa(self):
        g = P.corre(1)
        x, y = g.w(0x31D3), g.w(0x31D5)
        g.pon(0x71E6, [x - 8 & 255, x - 8 >> 8])
        g.pon(0x71E9, [y - 8 & 255, y - 8 >> 8])
        g.mem[0x1A27], g.mem[0x1D55] = 12, 16
        P.vueltas(g, 16)
        self.assertGreater(g.mem[0x1A27], 0x3A)

    def test_tras_la_ultima_la_primera(self):
        """La N de la llegada busca en la cinta la etapa 1"""
        g = P.corre(4)
        g.pon(0x8E77, [4, 0])
        g.mem[0x1C18] = 0x3F
        P.pulsa_hasta(g, 0x2282, tope=6000)
        P.pulsa_hasta(g, 0xFF00, t="N")
        g.sigue(0x1060)
        self.assertEqual(g.w(0x1061), 0x1BBE)


if __name__ == "__main__":
    unittest.main()
