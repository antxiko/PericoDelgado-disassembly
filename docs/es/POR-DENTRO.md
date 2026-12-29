# Por dentro

## Los números

| | |
|---|---|
| Volcado | sha1 `53daca4dbb9b990782bddc4681f124b1496dd57e` |
| Bytes en los listados | 151.200 |
| Código | 22.616 bytes |
| Datos, todos con nombre | 128.584 bytes |
| Instrucciones | 12.919, comentadas 9.989: el 77,3 % |

Al reensamblar los listados sale **la cinta entera, las dos caras, byte a byte**.

Los nombres de las rutinas, las variables y los datos están escritos a mano, y también unos 130 comentarios. Los demás los escribe un programa nuestro a partir de esos nombres. El motor de música es el mismo que en otros juegos de Topo, y sus rutinas conservan los nombres que les pusimos allí.

## Las piezas

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador.asm`, `ranuras.asm` | leen la cara A y buscan la RAM |
| `lector.asm` | se queda en 0x0562 toda la partida y lee la cara B |
| `menu.asm` | la pantalla de carga, el menú y la música |
| `etapa1.asm` a `etapa4.asm` | las cuatro pruebas |

![la presentación](../imagenes/presentacion.gif)

Cada prueba es **un programa completo** que se lee encima del anterior, en el mismo sitio. De una a otra solo pasan las teclas elegidas y los tiempos. En la cinta, delante de cada una va **un bloque de un solo byte: su número**. Así el juego sabe si ha encontrado la que busca.

Al ser cuatro programas, comparten mucho, y en cada uno quedaron **trozos sin usar de los otros**.

## Una carretera de casillas

El llano, la bajada y la llegada se dibujan con trozos de 32 por 32 puntos. Muchos se usan también boca abajo.

![las casillas del llano](../imagenes/casillas_llano.png)

![las de la bajada](../imagenes/casillas_bajada.png)

![las de la llegada](../imagenes/casillas_llegada.png)

En el llano, cada fila del mapa guarda **en qué columna empieza** y 27 trozos. Lo que cae fuera es hierba. Así un recorrido que serpentea ocupa poco.

La vista se pinta en la memoria y se manda entera al chip de vídeo: unas **seis veces por segundo**.

## La subida

No hay mapa: hay una lista de inclinaciones. La carretera está dibujada una vez y **corrida tres veces** hacia un lado al empezar, para que avance de dos en dos puntos. Detrás, siempre las mismas montañas.

![las montañas](../imagenes/paisaje.png)

| En `menu.asm` | |
|---|---|
| `lee_la_etapa` (0x1085) | leer una etapa de la cinta |
| `abre_el_menu` (0x180A) | el menú |
| `toca_la_musica` (0x4802) | la música |

| En `etapa1.asm` | |
|---|---|
| `gasta_energia` (0x199B) | la energía |
| `mueve_al_corredor` (0x1C74) | mover al corredor |
| `mira_la_cuneta` (0x1F37) | chocar con la cuneta |
| `mueve_a_los_rivales` (0x277D) | los rivales |
| `pinta_la_carretera` (0x6EFB) | pintar la carretera |
| `mira_si_cambia_el_color` (0x7306) | el color que se compara mal |

| En `etapa2.asm` | |
|---|---|
| `pinta_la_cuesta` (0x1C66) | pintar la cuesta |
| `avanza` (0x2E4D) | avanzar cuesta arriba |
| `cansancio` (0x3064) | el cansancio |

| En `etapa3.asm` | |
|---|---|
| `mira_el_enlace` (0x1B2F) | el cable de desarrollo |
| `mueve_y_pinta` (0x1C35) | la vuelta que se cuelga con el fuego |
| `mueve_al_corredor` (0x1CC2) | mover al corredor |
| `mira_los_tuneles` (0x211A) | los túneles |

| En `etapa4.asm` | |
|---|---|
| `mueve_al_corredor` (0x1B80) | mover al corredor |
| `lo_que_tapa_la_calle` (0x32B6) | farolas y ramas |
| `mira_la_meta` (0x33D8) | la meta, y la copia que falta |


## Las otras copias

- **Serie Leyenda (ERBE), dos ficheros .tsx:** igual, menos la bajada: [sin monitor y sin el cuelgue](SECRETOS-Y-FALLOS.html).
- **Cinta .cas:** la primera edición, con la rutina que lee la cinta cambiada para esa clase de fichero.
- **Cartucho hecho por aficionados (.rom):** en la bajada quitaron el cable, pero la instrucción del fuego sigue ahí.
- **Revistas italianas de SIPE, de 1989 y 1990:** vendieron las cuatro pruebas **por separado**, traducidas y sin el nombre de Perico: *Bykerace*, *Climb Race*, *Slope Race* y *Town Race*. *Slope Race* lleva también el monitor y la instrucción del fuego.

Lo del cartucho y las revistas está visto en sus bytes, no ejecutado.

## Comprobado

- Las cuatro pruebas, de la salida a la meta, **solo con las teclas**. Para no pasar por las anteriores, la opción de practicar una prueba se puso en la memoria, no en el menú.
- El cuelgue de la bajada, el choque lento, la caída, la bolsa, la pausa, la tabla de tiempos y la vuelta a la primera prueba.
- Que en las carreras no suena nada, y lo que se gana corrigiendo el color.
- La pantalla de carga, punto a punto contra lo que pinta el juego.

## Sin comprobar

- Nada de esto se ha probado en un MSX de verdad.
- El cable: se ha leído su programa, pero no se ha conectado nada.
- Partidas enteras de varios jugadores.
