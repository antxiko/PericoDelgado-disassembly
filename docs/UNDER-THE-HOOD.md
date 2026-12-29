# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `53daca4dbb9b990782bddc4681f124b1496dd57e` |
| Bytes in the listings | 151,200 |
| Code | 22,616 bytes |
| Data, all of it named | 128,584 bytes |
| Instructions | 12,919, commented 9,989: 77.3% |

Reassembling the listings gives **the whole tape, both sides, byte for byte**.

The names of the routines, the variables and the data are written by hand, and so are some 130 comments. The rest are written by a program of ours from those names. The music engine is the same as in other Topo games, and its routines keep the names we gave them there.

## The pieces

| | |
|---|---|
| `topo.asm` | the Topo Soft presentation |
| `cargador.asm`, `ranuras.asm` | read side A and look for the RAM |
| `lector.asm` | stays at 0x0562 for the whole game and reads side B |
| `menu.asm` | the loading screen, the menu and the music |
| `etapa1.asm` to `etapa4.asm` | the four events |

![the presentation](imagenes/presentacion.gif)

Each event is **a complete program** read on top of the previous one, in the same place. Only the chosen keys and the times pass from one to the next. On the tape, each is preceded by **a block of a single byte: its number**. That is how the game knows whether it has found the one it wants.

Being four programs, they share a lot, and each one was left with **unused pieces of the others**.

## A road made of tiles

The flat, the descent and the arrival are drawn with pieces of 32 by 32 dots. Many are used upside down as well.

![the tiles of the flat](imagenes/casillas_llano.png)

![those of the descent](imagenes/casillas_bajada.png)

![those of the arrival](imagenes/casillas_llegada.png)

On the flat, each row of the map keeps **the column where it starts** and 27 pieces. Whatever falls outside is grass. That way a winding course takes up little room.

The view is painted in memory and sent whole to the video chip: about **six times a second**.

## The climb

There is no map: there is a list of slopes. The road is drawn once and **shifted three times** to one side at the start, so that it moves two dots at a time. Behind it, always the same mountains.

![the mountains](imagenes/paisaje.png)

| In `menu.asm` | |
|---|---|
| `lee_la_etapa` (0x1085) | reading a stage from the tape |
| `abre_el_menu` (0x180A) | the menu |
| `toca_la_musica` (0x4802) | the music |

| In `etapa1.asm` | |
|---|---|
| `gasta_energia` (0x199B) | the energy |
| `mueve_al_corredor` (0x1C74) | moving the rider |
| `mira_la_cuneta` (0x1F37) | hitting the verge |
| `mueve_a_los_rivales` (0x277D) | the rivals |
| `pinta_la_carretera` (0x6EFB) | painting the road |
| `mira_si_cambia_el_color` (0x7306) | the colour check that goes wrong |

| In `etapa2.asm` | |
|---|---|
| `pinta_la_cuesta` (0x1C66) | painting the slope |
| `avanza` (0x2E4D) | riding uphill |
| `cansancio` (0x3064) | getting tired |

| In `etapa3.asm` | |
|---|---|
| `mira_el_enlace` (0x1B2F) | the development cable |
| `mueve_y_pinta` (0x1C35) | the loop that hangs on fire |
| `mueve_al_corredor` (0x1CC2) | moving the rider |
| `mira_los_tuneles` (0x211A) | the tunnels |

| In `etapa4.asm` | |
|---|---|
| `mueve_al_corredor` (0x1B80) | moving the rider |
| `lo_que_tapa_la_calle` (0x32B6) | lamps and branches |
| `mira_la_meta` (0x33D8) | the finish, and the missing copy |


## The other copies

- **Serie Leyenda (ERBE), two .tsx files:** the same, except for the descent: [no monitor and no hang](SECRETS-AND-BUGS.html).
- **.cas tape:** the first edition, with the tape-reading routine changed for that kind of file.
- **Cartridge made by fans (.rom):** they took the cable out of the descent, but the fire instruction is still there.
- **Italian SIPE magazines, from 1989 and 1990:** they sold the four events **separately**, translated and without Perico's name: *Bykerace*, *Climb Race*, *Slope Race* and *Town Race*. *Slope Race* also carries the monitor and the fire instruction.

For the cartridge and the magazines we have looked at the bytes, not run them.

## Checked

- All four events, from start to finish, **with the keys alone**. To skip the earlier ones, the option to practise one event was set in memory, not on the menu.
- The hang on the descent, the slow crash, the fall, the food bag, the pause, the table of times and going back to the first event.
- That nothing sounds during the races, and what is gained by fixing the colour check.
- The loading screen, dot by dot against what the game paints.

## Not checked

- None of this has been tried on a real MSX.
- The cable: its program has been read, but nothing was plugged in.
- Whole games with several players.
