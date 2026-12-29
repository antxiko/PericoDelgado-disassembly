#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Perico Delgado Maillot Amarillo'
EDITOR = 'Topo Soft'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/PericoDelgado-disassembly'
SHA1 = '53daca4dbb9b990782bddc4681f124b1496dd57e'
TAM = 151200
CODIGO = 22616
DATOS = 128584
RUTINAS = 1125
INSTRUCCIONES = 12919
COMENTARIOS = 9989


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Perico Delgado Maillot Amarillo</em> es un juego de Topo Soft de 1989 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Perico Delgado Maillot Amarillo</em> is a 1989 Topo Soft game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Perico Delgado Maillot Amarillo - desensamblado comentado',
        'claim': 'Una etapa ciclista en cuatro pruebas: llano, puerto, bajada y llegada. Con <b>los recorridos enteros</b>, '
                 '<b>el bot&oacute;n que cuelga el juego</b> en la bajada y lo que <b>cambi&oacute; en la reedici&oacute;n</b>.',
        'ficha': ['Topo Soft - <b>1989</b>',
                  'de <b>uno</b> a <b>cuatro</b> jugadores',
                  '<b>cinta</b> de dos caras',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>53daca4d...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Perico Delgado Maillot Amarillo - commented disassembly',
        'claim': 'One day of cycling in four events: flat, climb, descent and arrival. With <b>the whole courses</b>, <b>the '
                 'button that hangs the game</b> on the descent and what <b>changed in the re-release</b>.',
        'ficha': ['Topo Soft - <b>1989</b>',
                  '<b>one</b> to <b>four</b> players',
                  'two-sided <b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>53daca4d...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'the four events and their keys', 'las cuatro pruebas y sus teclas'),
  ('THE-RACE.html',
   'LA-CARRERA.html',
   'The race',
   'La carrera',
   'the whole courses, start to finish',
   'los recorridos enteros, de la salida a la meta'),
  ('THE-RIDERS.html',
   'LOS-CICLISTAS.html',
   'The riders',
   'Los ciclistas',
   'the rivals, the motorbikes and the drawings',
   'los rivales, las motos y los dibujos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune, and silent races',
   'una m&uacute;sica, y carreras en silencio'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'a button that hangs it, invented times and a forgotten cable',
   'un bot&oacute;n que lo cuelga, tiempos inventados y un cable olvidado')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
