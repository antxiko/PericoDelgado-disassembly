; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el menu, la pantalla de carga y la musica
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01000


; ----------------------------------------------------------------------
; DATOS ajustes: El mando, la prueba, las seis teclas (fila y bit), los
;   jugadores y el que corre: las etapas no pisan nada de aqui
;   0x1000..0x1010  (16 bytes)
DATA_ajustes:
	defb 000h,000h,0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h,0f3h,020h,000h,000h	; 1000  .....@.@... . ..

; ----------------------------------------------------------------------
; DATOS tiempos_de_los_jugadores: Cinco de nueve bytes, lo unico que pasa de
;   una etapa a otra
;   0x1010..0x103d  (45 bytes)
DATA_tiempos_de_los_jugadores:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,000h,030h,030h,03ah,030h,030h,0ffh	; 1010  .00:00....00:00.
	defb 000h,000h,000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,000h,030h,030h,03ah,030h	; 1020  ...00:00....00:0
	defb 030h,0ffh,000h,000h,000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 1030  0....00:00...

; ----------------------------------------------------------------------
; DATOS resto_103D: Un trozo de programa que nadie ejecuta
;   0x103d..0x1060  (35 bytes)
DATA_resto_103D:
	defb 021h,001h,01bh,0e5h,016h,000h,0d5h,021h,090h,0f4h,07eh,0feh,021h,0dah,0f0h,012h	; 103d  !......!..~.!...
	defb 02bh,07eh,0feh,020h,0c2h,0f0h,012h,0cdh,086h,017h,022h,084h,020h,0c3h,0e3h,010h	; 104d  +~. ......". ...
	defb 0cdh,031h,014h	; 105d

; ======================================================================
; CODIGO 0x1060..0x10bc  (92 bytes)
; ======================================================================


entra:		; Aqui salta el cargador
	jp empieza_el_menu		;1060   ; la pantalla de carga, la musica y los creditos
pide_la_cinta:		; Pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo
	xor a			;1063   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;1064   ; borra los puntos y pone el color A
	ld ix,010bch		;1067   ; textos
	call escribe_los_textos		;106b   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;106e   ; todas
	call espera_una_tecla		;1071   ; cualquiera
	call espera_que_suelten		;1074   ; todas
	ld hl,lee_la_etapa		;1077   ; el lector se muda antes de leer: la etapa cae encima de este programa
	ld de,0ff00h		;107a   ; la rutina: lo que acaba de copiar ahi
	ld bc,00037h		;107d   ; 55 bytes
	ldir		;1080   ; copia se ejecuta en: la rutina
	jp 0ff00h		;1082   ; lo que acaba de copiar ahi
lee_la_etapa:		; Se ejecuta en 0xFF00: busca el numero de la etapa y lee sus dos bloques en 0x1060 y 0x5060
	ld ix,0fff0h		;1085   ; el numero de etapa que se ha leido
	ld de,00001h		;1089
	ld a,0ffh		;108c
	scf			;108e   ; acarreo: lee_la_etapa dice que no
	call 00562h		;108f   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,lee_la_etapa		;1092   ; mal leido: vuelve a buscar el numero
	ld a,(0fff0h)		;1094   ; el numero de etapa que se ha leido
	cp 001h		;1097   ; el numero lo escribe el menu si se practica una etapa
	jr nz,lee_la_etapa		;1099   ; no: se ejecuta en 0xFF00
	ld ix,entra		;109b   ; los primeros 16 KB, encima del menu
	ld de,04000h		;109f
	ld a,0ffh		;10a2
	scf			;10a4   ; acarreo: lee_la_etapa dice que no
	call 00562h		;10a5   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,lee_la_etapa		;10a8   ; no: se ejecuta en 0xFF00
	ld de,04408h		;10aa   ; y lo que quede: cada etapa mide lo suyo
	ld ix,05060h		;10ad
	ld a,0ffh		;10b1
	scf			;10b3   ; acarreo: lee_la_etapa dice que no
	call 00562h		;10b4   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jp c,entra		;10b7   ; si: aqui salta el cargador
	jr lee_la_etapa		;10ba   ; se ejecuta en 0xFF00

; ----------------------------------------------------------------------
; DATOS textos_de_la_cinta: Textos
;   0x10bc..0x10f9  (61 bytes)
DATA_textos_de_la_cinta:
	defb 004h,006h,004h,020h,020h,020h,020h,050h,049h,04eh,043h,048h,041h,020h,055h,04eh	; 10bc  ...    PINCHA UN
	defb 041h,020h,054h,045h,043h,04ch,0c1h,008h,008h,004h,020h,020h,020h,020h,020h,020h	; 10cc  A TECL....      
	defb 020h,0d9h,004h,00ah,044h,050h,04fh,04eh,020h,045h,04eh,020h,04dh,041h,052h,043h	; 10dc   ...DPON EN MARC
	defb 048h,041h,020h,045h,04ch,020h,043h,041h,053h,045h,054h,0c5h,0ffh	; 10ec  HA EL CASET..

; ======================================================================
; CODIGO 0x10f9..0x1145  (76 bytes)
; ======================================================================


linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de debajo
	inc l			;10f9
	ld a,l			;10fa
	and 03fh		;10fb   ; A: solo los bits de 0x3F
	ret nz			;10fd   ; sale de linea_siguiente_en_la_vram si no es cero
	sub 03fh		;10fe   ; A - 0x3F
	ld l,a			;1100
	ld a,h			;1101
	add a,008h		;1102   ; A + 8
	ld h,a			;1104
	ret			;1105   ; fin de linea_siguiente_en_la_vram
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1106   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1107
	and 0f8h		;1108   ; A: solo los bits de 0xF8
	ld l,a			;110a
	ld h,000h		;110b   ; H a cero, para multiplicar solo L
	add hl,hl			;110d   ; HL x 2, y quedan 2
	add hl,hl			;110e   ; HL x 2, y quedan 1
	add hl,hl			;110f   ; HL x 2, y ya esta
	ld a,b			;1110
	and 03fh		;1111   ; A: solo los bits de 0x3F
	or l			;1113
	ld l,a			;1114
	ld a,b			;1115
	and 0c0h		;1116   ; A: solo los bits de 0xC0
	rrca			;1118   ; A: gira a la derecha
	rrca			;1119   ; A: gira a la derecha
	rrca			;111a   ; A: gira a la derecha
	or h			;111b   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;111c
	pop af			;111d   ; A y banderas otra vez, como en 0x1106
	ret			;111e   ; fin de casilla_a_vram
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	di			;111f   ; sin interrupciones mientras: de la linea B y la columna C, en puntos, a HL
	push hl			;1120   ; guarda HL, que saldra en DE
	call casilla_a_vram		;1121   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;1124
	ld c,e			;1125
	add a,a			;1126   ; de doble en doble, hasta por 8
	add a,a			;1127   ; de doble en doble, hasta por 8
	add a,a			;1128   ; de doble en doble, hasta por 8
	ld b,a			;1129
	pop de			;112a   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;112b   ; guarda BC mientras llama a un_byte_a_vram y linea_siguiente_en_la_vram
	push hl			;112c   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;112d
ensenia_un_dibujo_2:
	push bc			;112f   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;1130   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;1131   ; A, en HL
	ld c,040h		;1134
	add hl,bc			;1136   ; HL + BC
	inc de			;1137   ; DE al byte siguiente, para la proxima
	pop bc			;1138   ; BC otra vez: al acabar una casilla pasa a la de debajo
	dec c			;1139
	jp nz,ensenia_un_dibujo_2		;113a   ; no: atras, a 0x112F: A, en HL
	pop hl			;113d   ; HL otra vez: al acabar una casilla pasa a la de debajo
	call linea_siguiente_en_la_vram		;113e   ; al acabar una casilla pasa a la de debajo
	pop bc			;1141   ; BC otra vez, como en 0x112B
	djnz ensenia_un_dibujo_1		;1142   ; repite desde 0x112B, B vueltas
	ret			;1144   ; fin de ensenia_un_dibujo

; ----------------------------------------------------------------------
; DATOS resto_1145: Trozo sin uso: escribe cifras grandes, y el principio de
;   mirar el mando
;   0x1145..0x1193  (78 bytes)
DATA_resto_1145:
	defb 0cdh,006h,011h,0ebh,0ddh,07eh,000h,0ddh,023h,0feh,0ffh,0c8h,0d5h,06fh,026h,000h	; 1145  .....~..#....o&.
	defb 001h,054h,013h,0d6h,010h,06fh,029h,029h,029h,029h,025h,025h,009h,006h,008h,07eh	; 1155  .T...o))))%%...~
	defb 012h,014h,023h,07eh,012h,014h,023h,07ah,0e6h,006h,0c2h,07ch,011h,07bh,0c6h,020h	; 1165  ..#~..#z...|.{. 
	defb 05fh,038h,004h,07ah,0d6h,008h,057h,010h,0e6h,0d1h,01ch,018h,0c7h,03ah,000h,010h	; 1175  _8.z..W......:..
	defb 0a7h,028h,003h,0c3h,0bfh,011h,0ddh,021h,002h,010h,01eh,000h,006h,005h	; 1185  .(.....!......

; ======================================================================
; CODIGO 0x1193..0x11bf  (44 bytes)
; ======================================================================


mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;1193   ; Z si esta pulsada
	jr nz,mira_las_cinco_1		;1196   ; no: adelante, a 0x119E
	scf			;1198   ; acarreo: mira_las_cinco dice que no
	rl e		;1199   ; E: a la izquierda, con el acarreo
	jp mira_las_cinco_2		;119b   ; adelante, a 0x11A1: Z si esta pulsada
mira_las_cinco_1:
	and a			;119e   ; mira si A es cero
	rl e		;119f   ; E: a la izquierda, con el acarreo
mira_las_cinco_2:
	inc ix		;11a1   ; IX al byte siguiente
	inc ix		;11a3   ; IX al byte siguiente
	djnz mira_las_cinco		;11a5   ; repite desde 0x1193, B vueltas: Z si esta pulsada
	ld ix,0100ch		;11a7
	call mira_una_tecla		;11ab   ; Z si esta pulsada
	jr nz,mira_las_cinco_3		;11ae   ; no: adelante, a 0x11B2
	set 5,e		;11b0   ; pone el bit 5 de E
mira_las_cinco_3:
	ld a,e			;11b2
	ret			;11b3   ; fin de mira_las_cinco
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;11b4   ; la fila de la tecla
	out (0aah),a		;11b7   ; que fila del teclado
	in a,(0a9h)		;11b9   ; la fila del teclado
	and (ix+001h)		;11bb   ; el bit de la tecla
	ret			;11be   ; fin de mira_una_tecla

; ----------------------------------------------------------------------
; DATOS resto_11BF: Trozo sin uso: el joystick; el menu solo mira el teclado
;   0x11bf..0x11ec  (45 bytes)
DATA_resto_11BF:
	defb 03eh,007h,0d3h,0a0h,0dbh,0a2h,0f6h,0c0h,0f5h,03eh,007h,0d3h,0a0h,0f1h,000h,01eh	; 11bf  >........>......
	defb 000h,01fh,038h,002h,0cbh,0dbh,01fh,038h,002h,0cbh,0d3h,01fh,038h,002h,0cbh,0cbh	; 11cf  ..8....8....8...
	defb 01fh,038h,002h,0cbh,0c3h,01fh,038h,002h,0cbh,0e3h,07bh,018h,0bbh	; 11df  .8....8...{..

; ======================================================================
; CODIGO 0x11ec..0x11f8  (12 bytes)
; ======================================================================


espera_una_tecla:		; Cualquiera
	call hay_alguna_tecla		;11ec   ; mira las nueve filas
	jr z,espera_una_tecla		;11ef   ; si: cualquiera
	ret			;11f1   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;11f2   ; mira las nueve filas
	jr nz,espera_que_suelten		;11f5   ; no: todas
	ret			;11f7   ; fin de espera_que_suelten

; ----------------------------------------------------------------------
; DATOS resto_11F8: Trozo sin uso: una fila del teclado
;   0x11f8..0x1207  (15 bytes)
DATA_resto_11F8:
	defb 0c5h,04fh,0f3h,0dbh,0aah,0e6h,0f0h,081h,0d3h,0aah,0dbh,0a9h,0fbh,0c1h,0c9h	; 11f8  .O.............

; ======================================================================
; CODIGO 0x1207..0x121c  (21 bytes)
; ======================================================================


hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1207
hay_alguna_tecla_1:
	in a,(0aah)		;1209   ; que fila del teclado
	and 0f0h		;120b   ; A: solo los bits de 0xF0
	add a,c			;120d
	out (0aah),a		;120e   ; que fila del teclado
	in a,(0a9h)		;1210   ; la fila del teclado
	cp 0ffh		;1212   ; es 0xFF? (la fila del teclado)
	ret nz			;1214   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;1215
	ld a,009h		;1216
	cp c			;1218
	ret z			;1219   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;121a   ; atras, a 0x1209: que fila del teclado

; ----------------------------------------------------------------------
; DATOS cifras: Del 0 al 9, ocho bytes cada una
;   0x121c..0x126c  (80 bytes)
DATA_cifras:
	defb 000h,038h,044h,044h,000h,044h,044h,038h,000h,000h,010h,010h,000h,010h,010h,000h	; 121c  .8DD.DD8........
	defb 000h,038h,004h,004h,010h,040h,040h,038h,000h,038h,004h,004h,038h,004h,004h,038h	; 122c  .8...@@8.8..8..8
	defb 000h,000h,044h,044h,038h,004h,004h,000h,000h,038h,040h,040h,038h,004h,004h,038h	; 123c  ..DD8....8@@8..8
	defb 000h,038h,040h,040h,038h,044h,044h,038h,000h,038h,004h,004h,000h,004h,004h,000h	; 124c  .8@@8DD8.8......
	defb 000h,038h,044h,044h,038h,044h,044h,038h,000h,038h,044h,044h,038h,004h,004h,038h	; 125c  .8DD8DD8.8DD8..8

; ----------------------------------------------------------------------
; DATOS dos_puntos: El signo
;   0x126c..0x1274  (8 bytes)
DATA_dos_puntos:
	defb 000h,000h,000h,010h,000h,010h,000h,000h	; 126c  ........

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, ocho bytes cada una
;   0x1274..0x1344  (208 bytes)
DATA_letras:
	defb 000h,00fh,01fh,036h,07eh,0fch,0cch,000h,000h,00fh,01bh,03eh,07eh,0ech,0fch,000h	; 1274  ...6~......>~...
	defb 000h,00fh,01fh,038h,070h,0fch,0fch,000h,000h,00fh,01fh,03bh,076h,0feh,0fch,000h	; 1284  ...8p......;v...
	defb 000h,00fh,01fh,038h,07ch,0e0h,0fch,000h,000h,00fh,01fh,038h,07ch,0f0h,0e0h,000h	; 1294  ...8|......8|...
	defb 000h,00fh,01fh,038h,072h,0feh,0fch,000h,000h,00dh,01bh,03eh,07eh,0f4h,0ech,000h	; 12a4  ...8r......>~...
	defb 000h,006h,00eh,01ch,03ch,078h,078h,000h,000h,003h,007h,04eh,0deh,0fch,07ch,000h	; 12b4  ....<xx....N..|.
	defb 000h,00dh,01bh,03eh,07ch,0f4h,0c4h,000h,000h,00ch,01ch,038h,078h,0f0h,0fch,000h	; 12c4  ...>|......8x...
	defb 000h,009h,01bh,03eh,07eh,0fch,0d4h,000h,000h,00dh,01fh,03eh,07eh,0ech,0dch,000h	; 12d4  ...>~......>~...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fch,000h,000h,00fh,01dh,03ah,07ch,0f0h,0e0h,000h	; 12e4  ...:v......:|...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fah,000h,000h,00fh,01dh,03ah,07ch,0f8h,0ech,000h	; 12f4  ...:v......:|...
	defb 000h,007h,01ch,03eh,00eh,0fch,0f8h,000h,000h,07fh,07fh,03ch,078h,0f0h,0e0h,000h	; 1304  ...>.......<x...
	defb 000h,00dh,01bh,036h,07eh,0fch,0fch,000h,000h,00dh,01bh,016h,03ch,038h,070h,000h	; 1314  ...6~.......<8p.
	defb 000h,009h,015h,03eh,07eh,0fch,0ech,000h,000h,01bh,01eh,01ch,03ch,06ch,0cch,000h	; 1324  ...>~.......<l..
	defb 000h,00dh,01bh,03eh,07ch,0f0h,0e0h,000h,000h,01fh,03fh,00ch,030h,0fch,0fch,000h	; 1334  ...>|.....?.0...

; ----------------------------------------------------------------------
; DATOS espacio: En blanco
;   0x1344..0x1354  (16 bytes)
DATA_espacio:
	defb 006h,000h,01dh,03fh,07eh,0ech,0dch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1344  ...?~...........

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Del 0 al 9 y los dos puntos, de 8 por 16; aqui no se
;   usan
;   0x1354..0x1404  (176 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1354  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 1364  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 1374  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1384  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 1394  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13a4  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13b4  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 13c4  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13d4  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13e4  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 13f4  ................

; ======================================================================
; CODIGO 0x1404..0x1426  (34 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;1404   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;1407
	ld bc,01800h		;140a
	call llena_la_vram		;140d   ; BC bytes con el valor de A
	ld hl,00000h		;1410
	ld a,h			;1413
	ld bc,01800h		;1414
	call llena_la_vram		;1417   ; BC bytes con el valor de A
	ret			;141a   ; fin de pantalla_de_un_color
borra_media_pantalla:		; Los dos tercios de abajo
	ld hl,00800h		;141b
	ld bc,01000h		;141e   ; el mando, 0 teclado y 1 joystick
	ld a,000h		;1421
	jp llena_la_vram		;1423   ; BC bytes con el valor de A

; ----------------------------------------------------------------------
; DATOS resto_1426: Trozo sin uso: deshacer la pantalla del Spectrum, con sus
;   colores en 0x5800
;   0x1426..0x14a2  (124 bytes)
DATA_resto_1426:
	defb 001h,000h,003h,0c5h,0afh,008h,03ch,028h,03fh,008h,0cdh,091h,014h,0e6h,01fh,0feh	; 1426  ......<(?.......
	defb 017h,038h,002h,0d6h,008h,047h,087h,087h,087h,087h,06fh,026h,000h,029h,0ebh,0cdh	; 1436  .8...G....o&.)..
	defb 091h,014h,0e6h,01fh,0feh,013h,038h,002h,0d6h,00ch,0c6h,000h,04fh,0ebh,059h,016h	; 1446  ......8.....O.Y.
	defb 000h,019h,011h,000h,058h,019h,07eh,0feh,000h,028h,0cah,0ddh,021h,08ch,014h,0ddh	; 1456  ....X.~..(..!...
	defb 071h,000h,0ddh,070h,001h,0cdh,005h,015h,0c1h,00bh,078h,0b1h,020h,0b5h,021h,000h	; 1466  q..p......x. .!.
	defb 058h,03eh,018h,054h,05dh,013h,001h,01fh,000h,036h,000h,0edh,0b0h,001h,001h,000h	; 1476  X>.T]....6......
	defb 009h,03dh,0c2h,079h,014h,0c9h,008h,006h,000h,0a0h,0ffh,0e5h,02ah,0a0h,014h,0edh	; 1486  .=.y........*...
	defb 05fh,00fh,08dh,0aeh,06fh,022h,0a0h,014h,0e1h,0c9h,000h,000h	; 1496  _...o"......

; ======================================================================
; CODIGO 0x14a2..0x156e  (204 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;14a2   ; guarda HL, que saldra en DE
	ld de,0106ch		;14a3
	cp 041h		;14a6   ; 0x41?
	jr nc,una_letra_1		;14a8   ; no: adelante, a 0x14B4
	ld de,0124ch		;14aa
	cp 020h		;14ad   ; 0x20?
	jr z,una_letra_1		;14af   ; si: adelante, a 0x14B4
	ld de,0109ch		;14b1   ; 4252: para sumarlo
una_letra_1:
	ld l,a			;14b4
	ld h,000h		;14b5   ; H a cero, para multiplicar solo L
	add hl,hl			;14b7   ; HL x 2, y quedan 2
	add hl,hl			;14b8   ; HL x 2, y quedan 1
	add hl,hl			;14b9   ; HL x 2, y ya esta
	add hl,de			;14ba   ; HL + 4252
	pop de			;14bb   ; DE, con lo que habia en HL
	push de			;14bc   ; guarda DE, que saldra en HL
	ld bc,00008h		;14bd
	call copia_a_vram		;14c0   ; BC bytes de HL a DE
	exx			;14c3   ; cambia al otro juego de registros
	push bc			;14c4   ; guarda BC: hace falta para otra cosa
	exx			;14c5   ; vuelve a los de antes
	pop bc			;14c6   ; BC otra vez, como en 0x14C4
	pop hl			;14c7   ; HL, con lo que habia en DE
	ld a,h			;14c8
	add a,020h		;14c9   ; A + 0x20
	ld h,a			;14cb
	ld a,c			;14cc
	call color_del_msx		;14cd   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;14d0
	call llena_la_vram		;14d3   ; BC bytes con el valor de A
	ret			;14d6   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;14d7   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;14da   ; lee el byte que toca
	exx			;14db   ; cambia al otro juego de registros
	ld c,a			;14dc
	exx			;14dd   ; vuelve a los de antes
	inc de			;14de   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;14df   ; lee el byte que toca
	res 7,a		;14e0   ; quita el bit 7 de A
	push hl			;14e2   ; guarda HL mientras llama a una_letra
	push de			;14e3   ; guarda DE mientras llama a una_letra
	call una_letra		;14e4   ; sus ocho puntos y su color
	pop de			;14e7   ; DE otra vez, como en 0x14E3
	pop hl			;14e8   ; HL otra vez, como en 0x14E2
	ld bc,00040h		;14e9   ; 64: para sumarlo
	ld a,h			;14ec
	or 007h		;14ed   ; A, con los bits de 7 puestos
	add hl,bc			;14ef   ; HL + 64
	cp h			;14f0   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;14f1   ; no: adelante, a 0x14FE
	res 6,l		;14f3   ; quita el bit 6 de 64, byte bajo
	res 7,l		;14f5   ; quita el bit 7 de 64, byte bajo
	and 018h		;14f7   ; A: solo los bits de 0x18
	ld h,a			;14f9
	ld a,008h		;14fa
	add a,l			;14fc
	ld l,a			;14fd
escribe_un_texto_2:
	ld a,(de)			;14fe   ; lee el byte que toca
	inc de			;14ff   ; DE al byte siguiente, para la proxima
	bit 7,a		;1500   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1502   ; no: atras, a 0x14DF: sus ocho puntos y su color
	ret			;1504   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;1505   ; la columna del texto, o el final
	cp 0ffh		;1508   ; es 0xFF? (la columna del texto, o el final)
	ret z			;150a   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;150b   ; x 8: la columna del texto, o el final
	add a,a			;150c   ; x 8: la columna del texto, o el final
	add a,a			;150d   ; x 8: la columna del texto, o el final
	ld c,a			;150e   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;150f   ; la linea del texto
	add a,a			;1512   ; x 8: la linea del texto
	add a,a			;1513   ; x 8: la linea del texto
	add a,a			;1514   ; x 8: la linea del texto
	ld b,a			;1515   ; sigue la cuenta del sitio en la tabla
	push ix		;1516   ; IX pasa a DE
	pop de			;1518   ; y ya esta en DE
	inc de			;1519   ; DE al byte siguiente, para la proxima
	inc de			;151a   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;151b   ; el color, y letras hasta la que lleva el bit 7
	push de			;151e   ; DE pasa a IX
	pop ix		;151f   ; y ya esta en IX
	jr escribe_los_textos		;1521   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1523   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;1524   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;1525   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;1526   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;1527   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;152a   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;152b
	call llena_la_vram		;152e   ; BC bytes con el valor de A
	ld bc,00040h		;1531   ; 64: para sumarlo
	add hl,bc			;1534   ; HL + 64
	ex de,hl			;1535   ; HL pasa a DE, y al reves
	inc hl			;1536   ; HL al byte siguiente, para la proxima
	pop bc			;1537   ; BC otra vez, como en 0x1525
	dec c			;1538
	jp nz,colores_de_un_dibujo_1		;1539   ; no: atras, a 0x1525: el color del Spectrum que hay en A
	pop de			;153c   ; DE otra vez: al acabar una casilla pasa a la de debajo
	ld bc,00007h		;153d   ; 7: para sumarlo
	ex de,hl			;1540   ; HL pasa a DE, y al reves
	add hl,bc			;1541   ; HL + 7
	call linea_siguiente_en_la_vram		;1542   ; al acabar una casilla pasa a la de debajo
	ex de,hl			;1545   ; HL pasa a DE: al acabar una casilla pasa a la de debajo
	pop bc			;1546   ; BC otra vez, como en 0x1523
	djnz colores_de_un_dibujo		;1547   ; repite desde 0x1523, B vueltas: el color del Spectrum que hay en A
	ret			;1549   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;154a   ; los ocho del VDP
	call borra_los_puntos		;154d   ; los 16 KB
	call llena_los_nombres		;1550   ; por columnas de ocho casillas
	ld b,0f1h		;1553
	call llena_los_colores		;1555   ; todos con el valor de B
	jp enciende_la_pantalla		;1558   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;155b
	ld hl,0156eh		;155d   ; los ocho registros
	ld b,008h		;1560
manda_los_registros_1:
	outi		;1562
	ld a,b			;1564
	or 080h		;1565   ; A, con los bits de 0x80 puestos
	out (c),a		;1567
	and 07fh		;1569   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;156b   ; no: atras, a 0x1562
	ret			;156d   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Los ocho registros
;   0x156e..0x1576  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 156e  ..6.....

; ======================================================================
; CODIGO 0x1576..0x15e3  (109 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;1576
	ld de,04000h		;1579
	ld b,000h		;157c   ; 0 vueltas
	jr llena_los_colores_1		;157e   ; adelante, a 0x1586: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;1580
	ld de,01800h		;1583
llena_los_colores_1:
	call apunta_para_escribir		;1586   ; HL, la direccion de la VRAM
	ld c,098h		;1589
llena_los_colores_2:
	out (c),b		;158b
	dec de			;158d   ; DE, una vuelta menos
	ld a,d			;158e   ; queda algo en DE?
	or e			;158f   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;1590   ; no: atras, a 0x158B
	ret			;1592   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas: asi un dibujo se manda seguido de arriba abajo
	ld hl,01800h		;1593
	call apunta_para_escribir		;1596   ; HL, la direccion de la VRAM
	ld a,098h		;1599
	ld b,003h		;159b   ; 3 vueltas
llena_los_nombres_1:
	xor a			;159d   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;159e
	add a,008h		;15a0   ; A + 8
	jr nc,llena_los_nombres_2		;15a2   ; no: atras, a 0x159E
	inc a			;15a4
	cp 008h		;15a5   ; 8?
	jr nz,llena_los_nombres_2		;15a7   ; no: atras, a 0x159E
	djnz llena_los_nombres_1		;15a9   ; repite desde 0x159D, 3 vueltas
	ret			;15ab   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;15ac
	ld b,0e2h		;15ae
	out (c),b		;15b0
	ld b,081h		;15b2
	out (c),b		;15b4
	ret			;15b6   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;15b7   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15b8   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;15b9   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;15bc   ; recupera el A guardado: a la VRAM
	out (098h),a		;15bd   ; a la VRAM
	ex af,af'			;15bf   ; guarda A en el otro juego
	dec bc			;15c0   ; BC, una vuelta menos
	ld a,b			;15c1   ; queda algo en BC?
	or c			;15c2   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;15c3   ; no: atras, a 0x15BC: a la VRAM
	ei			;15c5   ; vuelven las interrupciones, y con ellas la musica
	ret			;15c6   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	di			;15c7   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;15c8   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;15c9   ; HL, la direccion de la VRAM
	ex af,af'			;15cc   ; recupera el A guardado: a la VRAM
	out (098h),a		;15cd   ; a la VRAM
	ei			;15cf   ; vuelven las interrupciones, y con ellas la musica
	ret			;15d0   ; fin de un_byte_a_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;15d1   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;15d2   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;15d3   ; HL, la direccion de la VRAM
	ex de,hl			;15d6   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_1:
	ld a,(hl)			;15d7   ; lee el byte que toca: a la VRAM
	out (098h),a		;15d8   ; a la VRAM
	inc hl			;15da   ; HL al byte siguiente, para la proxima
	dec bc			;15db   ; BC, una vuelta menos
	ld a,b			;15dc   ; queda algo en BC?
	or c			;15dd   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;15de   ; no: atras, a 0x15D7: a la VRAM
	ei			;15e1   ; vuelven las interrupciones, y con ellas la musica
	ret			;15e2   ; fin de copia_a_vram

; ----------------------------------------------------------------------
; DATOS resto_15E3: Trozo sin uso: copiar a la VRAM
;   0x15e3..0x15f4  (17 bytes)
DATA_resto_15E3:
	defb 0f3h,0ebh,0cdh,0f4h,015h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,0e9h,015h	; 15e3  ......~..#.x....
	defb 0c9h	; 15f3

; ======================================================================
; CODIGO 0x15f4..0x1601  (13 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;15f4
	out (099h),a		;15f5   ; al VDP
	ld a,h			;15f7
	and 03fh		;15f8   ; solo 14 bits de direccion
	or 040h		;15fa   ; bit 6: es para escribir
	out (099h),a		;15fc   ; al VDP
	ex (sp),hl			;15fe   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;15ff   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1600   ; fin de apunta_para_escribir

; ----------------------------------------------------------------------
; DATOS resto_1601: Trozo sin uso: apuntar a la VRAM
;   0x1601..0x160e  (13 bytes)
DATA_resto_1601:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 1601  {..z.?.@.....

; ======================================================================
; CODIGO 0x160e..0x1617  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;160e   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01700h		;160f   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;1612   ; A + el byte de color del MSX para cada uno
	ld l,a			;1613
	ld a,(hl)			;1614   ; lee el byte que toca
	pop hl			;1615   ; HL otra vez, como en 0x160E
	ret			;1616   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_1617: Trozo sin uso, copiado de las etapas: la otra forma de
;   deshacer la pantalla
;   0x1617..0x1700  (233 bytes)
DATA_resto_1617:
	defb 008h,047h,079h,0c6h,028h,04fh,0feh,028h,0c4h,022h,017h,0c9h,004h,041h,0c2h,000h	; 1617  .Gy.(O.(."...A..
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h,001h,000h,030h,030h,03ah,030h,030h	; 1627  .00:00.....00:00
	defb 0ffh,000h,000h,000h,0d9h,016h,0ffh,0d9h,001h,0e0h,001h,0c5h,0d9h,015h,0d9h,020h	; 1637  ............... 
	defb 003h,0f1h,018h,041h,008h,0cdh,0dch,016h,0e6h,01fh,0feh,017h,038h,002h,0d6h,008h	; 1647  ...A........8...
	defb 047h,087h,087h,087h,087h,06fh,026h,000h,029h,0ebh,0cdh,0dch,016h,0e6h,01fh,0feh	; 1657  G....o&.).......
	defb 013h,038h,002h,0d6h,00ch,0c6h,000h,04fh,0cdh,0c3h,016h,0feh,011h,028h,0cdh,0ddh	; 1667  .8.....O.....(..
	defb 021h,0a0h,016h,0ddh,071h,000h,0ddh,070h,001h,0cdh,0a5h,016h,0d9h,014h,0d9h,0c1h	; 1677  !...q..p........
	defb 00bh,078h,0b1h,020h,0b6h,006h,017h,0c5h,00eh,013h,0cdh,0a5h,016h,00dh,0cbh,079h	; 1687  .x. ...........y
	defb 028h,0f8h,0c1h,005h,0cbh,078h,028h,0efh,0c9h,008h,006h,011h,0a0h,0ffh,0c5h,0cbh	; 1697  (....x(.........
	defb 020h,0cbh,020h,0cbh,020h,0cbh,021h,0cbh,021h,0cbh,021h,0cdh,072h,011h,07ch,0c6h	; 16a7   . . .!.!.!.r.|.
	defb 020h,067h,03eh,011h,001h,008h,000h,0cdh,002h,018h,0c1h,0c9h,0c5h,0cbh,020h,0cbh	; 16b7   g>........... .
	defb 020h,0cbh,020h,0cbh,021h,0cbh,021h,0cbh,021h,0cdh,072h,011h,07ch,0c6h,020h,067h	; 16c7   . .!.!.!.r.|. g
	defb 0cdh,01ch,018h,0c1h,0c9h,0e5h,02ah,0ebh,016h,0edh,05fh,00fh,08dh,0aeh,06fh,022h	; 16d7  ......*..._...o"
	defb 0ebh,016h,0e1h,0c9h,000h,098h,0e5h,011h,0f6h,010h,0feh,041h,030h,00ah,011h,086h	; 16e7  ...........A0...
	defb 013h,0feh,020h,028h,003h,011h,026h,011h,06fh	; 16f7  .. (..&.o

; ----------------------------------------------------------------------
; DATOS colores_del_msx: El byte de color del MSX para cada uno de los 128 del
;   Spectrum
;   0x1700..0x1780  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,061h,091h,0c1h,071h,081h,0f1h,014h,044h,064h,094h,0c4h,074h,084h,0f4h	; 1700  .Aa..q...Dd..t..
	defb 016h,046h,066h,096h,0c6h,076h,086h,0f6h,019h,049h,069h,099h,0c9h,079h,089h,0f9h	; 1710  .Ff..v...Ii..y..
	defb 01ch,04ch,06ch,09ch,0cch,07ch,08ch,0fch,017h,047h,067h,097h,0c7h,077h,087h,0f7h	; 1720  .Ll..|...Gg..w..
	defb 018h,048h,068h,098h,0c8h,078h,088h,0f8h,01fh,04fh,06fh,09fh,0cfh,07fh,08fh,0ffh	; 1730  .Hh..x...Oo.....
	defb 011h,051h,081h,091h,021h,071h,091h,0f1h,015h,055h,085h,095h,025h,075h,095h,0f5h	; 1740  .Q..!q...U..%u..
	defb 018h,058h,088h,098h,028h,078h,098h,0f8h,019h,059h,089h,099h,029h,079h,099h,0f9h	; 1750  .X..(x...Y..)y..
	defb 012h,052h,082h,092h,022h,072h,092h,0f2h,017h,057h,087h,097h,027h,077h,097h,0f7h	; 1760  .R.."r...W..'w..
	defb 019h,059h,089h,099h,029h,079h,099h,0f9h,01fh,05fh,08fh,09fh,02fh,07fh,09fh,0ffh	; 1770  .Y..)y..._../...

; ======================================================================
; CODIGO 0x1780..0x17c5  (69 bytes)
; ======================================================================


pon_la_interrupcion:		; En 0x0038, y calla las voces
	ld a,0c3h		;1780
	ld hl,interrupcion_del_menu		;1782   ; la rutina: solo la musica
	ld (00038h),a		;1785
	ld (00039h),hl		;1788
	im 1		;178b
	call calla_las_voces		;178d   ; las tres, a una partitura vacia, y espera cinco cuadros
	ei			;1790   ; vuelven las interrupciones, y con ellas la musica
	ret			;1791   ; fin de pon_la_interrupcion
interrupcion_del_menu:		; Solo la musica
	di			;1792   ; sin interrupciones mientras: al VDP
	push af			;1793   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;1794   ; al VDP
	and a			;1796   ; es cero? (al VDP)
	jp p,interrupcion_del_menu_1		;1797   ; segun el signo, adelante
	push hl			;179a   ; guarda HL mientras llama a toca_la_musica
	push de			;179b   ; guarda DE mientras llama a toca_la_musica
	push bc			;179c   ; guarda BC mientras llama a toca_la_musica
	exx			;179d   ; cambia al otro juego de registros
	ex af,af'			;179e   ; guarda A en el otro juego
	push af			;179f   ; guarda A y banderas mientras llama a toca_la_musica
	push hl			;17a0   ; guarda HL mientras llama a toca_la_musica
	push de			;17a1   ; guarda DE mientras llama a toca_la_musica
	push bc			;17a2   ; guarda BC mientras llama a toca_la_musica
	push ix		;17a3   ; guarda IX mientras llama a toca_la_musica
	push iy		;17a5   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;17a7   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;17aa   ; IY otra vez, como en 0x17A5
	pop ix		;17ac   ; IX otra vez, como en 0x17A3
	pop bc			;17ae   ; BC otra vez, como en 0x17A2
	pop de			;17af   ; DE otra vez, como en 0x17A1
	pop hl			;17b0   ; HL otra vez, como en 0x17A0
	pop af			;17b1   ; A y banderas otra vez, como en 0x179F
	ex af,af'			;17b2   ; recupera el A guardado
	exx			;17b3   ; vuelve a los de antes: al VDP
	pop bc			;17b4   ; BC otra vez: al VDP
	pop de			;17b5   ; DE otra vez: al VDP
	pop hl			;17b6   ; HL otra vez: al VDP
	in a,(099h)		;17b7   ; al VDP
	ld a,(017c5h)		;17b9   ; pantalla encendida, con interrupcion y sprites de 16 por 16
	out (099h),a		;17bc   ; al VDP
	ld a,081h		;17be
	out (099h),a		;17c0   ; al VDP
interrupcion_del_menu_1:
	pop af			;17c2   ; A y banderas otra vez, como en 0x1793
	ei			;17c3   ; vuelven las interrupciones, y con ellas la musica
	ret			;17c4   ; fin de interrupcion_del_menu

; ----------------------------------------------------------------------
; DATOS valor_del_registro_1: Pantalla encendida, con interrupcion y sprites
;   de 16 por 16
;   0x17c5..0x17c6  (1 bytes)
DATA_valor_del_registro_1:
	defb 0e2h	; 17c5

; ----------------------------------------------------------------------
; DATOS resto_17C6: Trozo sin uso: el color del borde
;   0x17c6..0x17cd  (7 bytes)
DATA_resto_17C6:
	defb 0d3h,099h,03eh,087h,0d3h,099h,0c9h	; 17c6

; ======================================================================
; CODIGO 0x17cd..0x186e  (161 bytes)
; ======================================================================


empieza_el_menu:		; La pantalla de carga, la musica y los creditos
	ld sp,00fffh		;17cd
	call muda_el_lector		;17d0   ; A 0x0562, donde se queda toda la partida
	call pantalla_de_carga		;17d3   ; los puntos, y los colores del Spectrum pasados a los del MSX
	call pon_la_interrupcion		;17d6   ; en 0x0038, y calla las voces
	call musica_y_tecla		;17d9   ; pone la partitura la primera vez y espera una tecla
	call prepara_la_pantalla		;17dc   ; SCREEN 2, con la VRAM limpia
pinta_la_portada:		; El rotulo y los creditos
	ld a,000h		;17df
	call pantalla_de_un_color		;17e1   ; borra los puntos y pone el color A
	ld hl,01c0ah		;17e4   ; perico Delgado, 27 por 6 casillas
	ld b,000h		;17e7
	ld c,010h		;17e9
	ld d,006h		;17eb
	ld e,01bh		;17ed
	push de			;17ef   ; guarda DE, que saldra en BC
	call ensenia_un_dibujo		;17f0   ; D filas de E casillas, de la memoria a la VRAM
	pop bc			;17f3   ; BC, con lo que habia en DE
	ld hl,0211ah		;17f4   ; del Spectrum
	ld de,02080h		;17f7
	call colores_de_un_dibujo		;17fa   ; los del Spectrum, pasados a los del MSX
	ld ix,0191fh		;17fd   ; programa, graficos y musica
	call escribe_los_textos		;1801   ; columna, linea y texto, hasta un 0xFF
	call musica_y_tecla		;1804   ; pone la partitura la primera vez y espera una tecla
	call borra_media_pantalla		;1807   ; los dos tercios de abajo
abre_el_menu:		; Las cinco opciones
	call pon_las_opciones		;180a   ; copia los textos de lo elegido dentro del menu
	call espera_que_suelten		;180d   ; todas
	ld hl,00100h		;1810   ; las vueltas sin tocar nada antes de volver a los creditos
abre_el_menu_1:
	ld (0186eh),hl		;1813   ; guarda la cuenta para que vuelvan los creditos
	ld ix,0195fh		;1816   ; las cinco opciones
	call escribe_los_textos		;181a   ; columna, linea y texto, hasta un 0xFF
	call mira_el_1_al_5		;181d   ; las opciones del menu, un bit por cada una
	bit 0,e		;1820   ; el 0
	jp nz,comienza_la_etapa		;1822   ; no: el perfil de la carrera, y a leer la cinta
	bit 2,e		;1825   ; el 3
	jr z,abre_el_menu_2		;1827   ; si: adelante, a 0x1835: el 1
	call borra_media_pantalla		;1829   ; los dos tercios de abajo
	call redefine_y_vuelve_al_teclado		;182c   ; las teclas nuevas valen para el teclado, asi que lo elige
	call borra_media_pantalla		;182f   ; los dos tercios de abajo
	jp abre_el_menu		;1832   ; las cinco opciones
abre_el_menu_2:
	bit 4,e		;1835   ; el 1
	jr z,abre_el_menu_3		;1837   ; si: adelante, a 0x1843: el 2
	ld hl,01000h		;1839   ; el mando, 0 teclado y 1 joystick
	ld a,(hl)			;183c   ; lee el mando, 0 teclado y 1 joystick
	inc a			;183d   ; el mando, 0 teclado y 1 joystick + 1
	and 001h		;183e   ; solo hay dos mandos
	ld (hl),a			;1840   ; lo guarda en el mando, 0 teclado y 1 joystick
	jr abre_el_menu		;1841   ; las cinco opciones
abre_el_menu_3:
	bit 3,e		;1843   ; el 2
	jr z,abre_el_menu_4		;1845   ; si: adelante, a 0x1851: el 4
	ld hl,0100eh		;1847   ; los jugadores, menos uno
	ld a,(hl)			;184a   ; lee los jugadores, menos uno
	inc a			;184b   ; los jugadores, menos uno + 1
	and 003h		;184c   ; de uno a cuatro jugadores
	ld (hl),a			;184e   ; lo guarda en los jugadores, menos uno
	jr abre_el_menu		;184f   ; las cinco opciones
abre_el_menu_4:
	bit 1,e		;1851   ; el 4
	jr z,abre_el_menu_6		;1853   ; si: adelante, a 0x1862: la cuenta para que vuelvan los creditos
	ld hl,01001h		;1855   ; la prueba elegida, 0 la etapa completa
	ld a,(hl)			;1858   ; lee la prueba elegida, 0 la etapa completa
	inc a			;1859   ; la prueba elegida, 0 la etapa completa + 1
	cp 005h		;185a   ; etapa completa y cuatro practicas
	jr c,abre_el_menu_5		;185c   ; si: adelante, a 0x185F
	xor a			;185e   ; A a cero, y sin acarreo
abre_el_menu_5:
	ld (hl),a			;185f   ; lo guarda en la prueba elegida, 0 la etapa completa
	jr abre_el_menu		;1860   ; las cinco opciones
abre_el_menu_6:
	ld hl,(0186eh)		;1862   ; la cuenta para que vuelvan los creditos
	dec hl			;1865   ; HL, al byte de antes de la cuenta para que vuelvan los creditos
	ld a,h			;1866   ; queda algo en HL?
	or l			;1867   ; cero si los dos bytes de HL lo son
	jp nz,abre_el_menu_1		;1868   ; no: atras, a 0x1813: la cuenta para que vuelvan los creditos
	jp pinta_la_portada		;186b   ; el rotulo y los creditos

; ----------------------------------------------------------------------
; DATOS var_186E: La cuenta para que vuelvan los creditos
;   0x186e..0x1870  (2 bytes)
DATA_var_186E:
	defb 000h,000h	; 186e

; ======================================================================
; CODIGO 0x1870..0x1917  (167 bytes)
; ======================================================================


pon_las_opciones:		; Copia los textos de lo elegido dentro del menu
	ld a,(01000h)		;1870   ; el mando, 0 teclado y 1 joystick
	ld hl,019f7h		;1873   ; TECLADO y JOYSTICK
	add a,a			;1876   ; x 16: el mando, 0 teclado y 1 joystick
	add a,a			;1877   ; x 16: el mando, 0 teclado y 1 joystick
	add a,a			;1878   ; x 16: el mando, 0 teclado y 1 joystick
	add a,a			;1879   ; x 16: el mando, 0 teclado y 1 joystick
	add a,l			;187a   ; HL + A, sin tocar otros registros: TECLADO y JOYSTICK
	ld l,a			;187b   ; L, ya sumado
	adc a,h			;187c   ; el acarreo pasa a H
	sub l			;187d   ; sin contar L dos veces
	ld h,a			;187e   ; H, ya sumado: HL listo
	ld de,01965h		;187f   ; el texto del mando
	ld bc,00010h		;1882   ; 16 bytes
	ldir		;1885   ; copia BC bytes de HL a DE en: el texto del mando
	ld a,(0100eh)		;1887   ; los jugadores, menos uno
	ld hl,01a17h		;188a   ; cuatro textos
	add a,a			;188d   ; x 16: los jugadores, menos uno
	add a,a			;188e   ; x 16: los jugadores, menos uno
	add a,a			;188f   ; x 16: los jugadores, menos uno
	add a,a			;1890   ; x 16: los jugadores, menos uno
	add a,l			;1891   ; HL + A, sin tocar otros registros: cuatro textos
	ld l,a			;1892   ; L, ya sumado
	adc a,h			;1893   ; el acarreo pasa a H
	sub l			;1894   ; sin contar L dos veces
	ld h,a			;1895   ; H, ya sumado: HL listo
	ld de,0197ch		;1896   ; el texto de los jugadores
	ld bc,00010h		;1899   ; 16 bytes
	ldir		;189c   ; copia BC bytes de HL a DE en: el texto de los jugadores
	ld a,(01001h)		;189e   ; la prueba elegida, 0 la etapa completa
	ld hl,01a57h		;18a1   ; cinco textos
	ld bc,00033h		;18a4   ; 51: para sumarlo
pon_las_opciones_1:
	and a			;18a7   ; mira si A es cero
	jr z,pon_las_opciones_2		;18a8   ; si: adelante, a 0x18AE: el texto de la prueba
	add hl,bc			;18aa   ; cinco textos + 51
	dec a			;18ab
	jr pon_las_opciones_1		;18ac   ; atras, a 0x18A7
pon_las_opciones_2:
	ld de,019abh		;18ae   ; el texto de la prueba
	ld bc,00033h		;18b1   ; 51 bytes
	ldir		;18b4   ; copia cinco textos en: el texto de la prueba
	ld ix,0195fh		;18b6   ; las cinco opciones
	call escribe_los_textos		;18ba   ; columna, linea y texto, hasta un 0xFF
	ret			;18bd   ; fin de pon_las_opciones
comienza_la_etapa:		; El perfil de la carrera, y a leer la cinta
	ld a,000h		;18be
	call pantalla_de_un_color		;18c0   ; borra los puntos y pone el color A
	ld hl,021bch		;18c3   ; 22 por 8 casillas
	ld b,040h		;18c6
	ld c,028h		;18c8
	ld d,008h		;18ca
	ld e,016h		;18cc
	push de			;18ce   ; guarda DE, que saldra en BC
	call ensenia_un_dibujo		;18cf   ; D filas de E casillas, de la memoria a la VRAM
	pop bc			;18d2   ; BC, con lo que habia en DE
	ld hl,0273ch		;18d3   ; del Spectrum
	ld de,02940h		;18d6
	call colores_de_un_dibujo		;18d9   ; los del Spectrum, pasados a los del MSX
	ld ix,01b56h		;18dc   ; textos
	call escribe_los_textos		;18e0   ; columna, linea y texto, hasta un 0xFF
	ld hl,0100eh		;18e3   ; los jugadores, menos uno
	inc (hl)			;18e6   ; los jugadores, menos uno + 1
	call espera_que_suelten		;18e7   ; todas
	call espera_una_tecla		;18ea   ; cualquiera
	call calla_las_voces		;18ed   ; las tres, a una partitura vacia, y espera cinco cuadros
	ld ix,01bbdh		;18f0   ; textos
	call escribe_los_textos		;18f4   ; columna, linea y texto, hasta un 0xFF
	ld a,(01001h)		;18f7   ; 0 es la etapa completa, y entonces no hay nada que cambiar
	and a			;18fa   ; es cero? (0 es la etapa completa)
	jp z,pide_la_cinta		;18fb   ; si: pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo
	push af			;18fe   ; guarda A y banderas: hace falta para otra cosa (las practicas van del 1 al 4)
	dec a			;18ff   ; las practicas van del 1 al 4, y la tabla empieza en 0
	add a,a			;1900   ; dos bytes por etapa
	ld hl,01917h		;1901   ; el de su segundo bloque
	add a,l			;1904   ; HL + A, sin tocar otros registros: el de su segundo bloque
	ld l,a			;1905   ; L, ya sumado
	adc a,h			;1906   ; el acarreo pasa a H
	sub l			;1907   ; sin contar L dos veces
	ld h,a			;1908   ; H, ya sumado: HL listo
	ld a,(hl)			;1909   ; lee el byte que toca
	inc hl			;190a   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;190b
	ld l,a			;190c
	ld (010abh),hl		;190d   ; dentro del lector, antes de mudarlo
	pop af			;1910   ; A y banderas otra vez: dentro del lector
	ld (01098h),a		;1911   ; dentro del lector: que numero tiene que buscar
	jp pide_la_cinta		;1914   ; pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo

; ----------------------------------------------------------------------
; DATOS largo_de_cada_etapa: El de su segundo bloque
;   0x1917..0x191f  (8 bytes)
DATA_largo_de_cada_etapa:
	defb 008h,044h,000h,03dh,088h,037h,0bch,03fh	; 1917  .D.=.7.?

; ----------------------------------------------------------------------
; DATOS creditos: Programa, graficos y musica
;   0x191f..0x195f  (64 bytes)
DATA_creditos:
	defb 005h,010h,007h,050h,052h,04fh,047h,052h,041h,04dh,041h,03ah,020h,052h,041h,046h	; 191f  ...PROGRAMA: RAF
	defb 041h,059h,04fh,020h,047h,04fh,04dh,045h,05ah,0a0h,005h,012h,047h,047h,052h,041h	; 192f  AYO GOMEZ...GGRA
	defb 046h,049h,043h,04fh,053h,03ah,020h,041h,043h,045h,0a0h,005h,014h,005h,04dh,055h	; 193f  FICOS: ACE....MU
	defb 053h,049h,043h,041h,03ah,020h,047h,04fh,04dh,049h,04eh,04fh,04ch,041h,0d3h,0ffh	; 194f  SICA: GOMINOLA..

; ----------------------------------------------------------------------
; DATOS textos_del_menu: Las cinco opciones; lo elegido se copia dentro
;   0x195f..0x19f7  (152 bytes)
DATA_textos_del_menu:
	defb 007h,00ah,002h,031h,03ah,020h,054h,045h,043h,04ch,041h,044h,04fh,020h,020h,020h	; 195f  ...1: TECLADO   
	defb 020h,020h,020h,020h,020h,020h,0a0h,007h,00ch,002h,032h,03ah,020h,055h,04eh,020h	; 196f        ....2: UN 
	defb 04ah,055h,047h,041h,044h,04fh,052h,020h,020h,020h,020h,020h,020h,0a0h,007h,00eh	; 197f  JUGADOR      ...
	defb 004h,033h,03ah,020h,052h,045h,044h,045h,046h,049h,04eh,045h,020h,054h,045h,043h	; 198f  .3: REDEFINE TEC
	defb 04ch,041h,053h,020h,020h,0a0h,007h,010h,005h,034h,03ah,020h,043h,04fh,04dh,050h	; 199f  LAS  ....4: COMP
	defb 045h,054h,049h,043h,049h,04fh,04eh,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 19af  ETICION         
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,045h,054h,041h,050h	; 19bf              ETAP
	defb 041h,020h,043h,04fh,04dh,050h,04ch,045h,054h,041h,020h,020h,020h,020h,020h,0a0h	; 19cf  A COMPLETA     .
	defb 007h,013h,007h,030h,03ah,020h,043h,04fh,04dh,049h,045h,04eh,05ah,041h,020h,045h	; 19df  ...0: COMIENZA E
	defb 054h,041h,050h,041h,020h,020h,0a0h,0ffh	; 19ef  TAPA  ..

; ----------------------------------------------------------------------
; DATOS los_dos_mandos: TECLADO y JOYSTICK
;   0x19f7..0x1a17  (32 bytes)
DATA_los_dos_mandos:
	defb 054h,045h,043h,04ch,041h,044h,04fh,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 19f7  TECLADO         
	defb 04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,020h,020h,020h,020h,020h,020h,020h	; 1a07  JOYSTICK        

; ----------------------------------------------------------------------
; DATOS cuantos_jugadores: Cuatro textos
;   0x1a17..0x1a57  (64 bytes)
DATA_cuantos_jugadores:
	defb 055h,04eh,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,020h,020h,020h,020h,020h	; 1a17  UN JUGADOR      
	defb 044h,04fh,053h,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h,020h,020h,020h	; 1a27  DOS JUGADORES   
	defb 054h,052h,045h,053h,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h,020h,020h	; 1a37  TRES JUGADORES  
	defb 043h,055h,041h,054h,052h,04fh,020h,04ah,055h,047h,041h,044h,04fh,052h,045h,053h	; 1a47  CUATRO JUGADORES

; ----------------------------------------------------------------------
; DATOS las_pruebas: Cinco textos
;   0x1a57..0x1b56  (255 bytes)
DATA_las_pruebas:
	defb 043h,04fh,04dh,050h,045h,054h,049h,043h,049h,04fh,04eh,020h,020h,020h,020h,020h	; 1a57  COMPETICION     
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1a67                  
	defb 045h,054h,041h,050h,041h,020h,043h,04fh,04dh,050h,04ch,045h,054h,041h,020h,020h	; 1a77  ETAPA COMPLETA  
	defb 020h,020h,020h,050h,052h,041h,043h,054h,049h,043h,041h,020h,020h,020h,020h,020h	; 1a87     PRACTICA     
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1a97                  
	defb 020h,020h,020h,054h,045h,052h,052h,045h,04eh,04fh,020h,04ch,04ch,041h,04eh,04fh	; 1aa7     TERRENO LLANO
	defb 020h,020h,020h,020h,020h,020h,050h,052h,041h,043h,054h,049h,043h,041h,020h,020h	; 1ab7        PRACTICA  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1ac7                  
	defb 020h,020h,020h,020h,020h,020h,053h,055h,042h,049h,044h,041h,020h,044h,045h,020h	; 1ad7        SUBIDA DE 
	defb 050h,055h,045h,052h,054h,04fh,053h,020h,020h,050h,052h,041h,043h,054h,049h,043h	; 1ae7  PUERTOS  PRACTIC
	defb 041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1af7  A               
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,042h,041h,04ah,041h,044h,041h,020h	; 1b07           BAJADA 
	defb 044h,045h,020h,050h,055h,045h,052h,054h,04fh,053h,020h,020h,050h,052h,041h,043h	; 1b17  DE PUERTOS  PRAC
	defb 054h,049h,043h,041h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1b27  TICA            
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04ch,04ch,045h,047h	; 1b37              LLEG
	defb 041h,044h,041h,020h,041h,020h,04dh,045h,054h,041h,020h,020h,020h,020h,020h	; 1b47  ADA A META     

; ----------------------------------------------------------------------
; DATOS textos_del_perfil: Textos
;   0x1b56..0x1bbd  (103 bytes)
DATA_textos_del_perfil:
	defb 004h,010h,004h,020h,020h,020h,050h,045h,052h,046h,049h,04ch,020h,044h,045h,020h	; 1b56  ...   PERFIL DE 
	defb 043h,041h,052h,052h,045h,052h,041h,020h,020h,0a0h,001h,015h,002h,052h,045h,042h	; 1b66  CARRERA  ....REB
	defb 04fh,042h,049h,04eh,041h,020h,04ch,041h,020h,043h,049h,04eh,054h,041h,020h,050h	; 1b76  OBINA LA CINTA P
	defb 04fh,052h,020h,04ch,041h,020h,043h,041h,052h,041h,020h,0c2h,004h,016h,004h,020h	; 1b86  OR LA CARA .... 
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,059h,020h,0a0h,004h,017h,044h,020h	; 1b96           Y ...D 
	defb 020h,020h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h,020h,054h,045h,043h,04ch	; 1ba6    PULSA UNA TECL
	defb 041h,020h,020h,020h,020h,0a0h,0ffh	; 1bb6

; ----------------------------------------------------------------------
; DATOS espacios_para_borrarlos: Textos
;   0x1bbd..0x1c0a  (77 bytes)
DATA_espacios_para_borrarlos:
	defb 001h,015h,005h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1bbd  ...             
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1bcd                  
	defb 020h,0a0h,004h,016h,004h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1bdd   ....           
	defb 020h,0a0h,004h,017h,044h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 1bed   ...D           
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh	; 1bfd             ..

; ----------------------------------------------------------------------
; DATOS rotulo: Perico Delgado, 27 por 6 casillas
;   0x1c0a..0x211a  (1296 bytes)
DATA_rotulo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1c9a  ................
	defb 0ffh,0ffh,0ffh,0f8h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 1caa  ................
	defb 07fh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,081h,0f1h	; 1cba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,03eh,03fh,0ffh,0e1h,0ffh,0ffh	; 1cca  ..........>?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,00fh,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh	; 1cda  ................
	defb 0ffh,0ffh,0ffh,0ffh,081h,0ffh,01fh,0ffh,0e0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1cea  ................
	defb 0ffh,0ffh,0ffh,0f0h,07fh,0f8h,07fh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0feh,00fh	; 1cfa  ................
	defb 0ffh,00fh,0ffh,0e0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0f0h,037h	; 1d0a  ...............7
	defb 0fch,03fh,0ffh,0ffh,0e0h,0ffh,0ffh,0ffh,0ffh,0feh,006h,0ffh,087h,0ffh,0c0h,07fh	; 1d1a  .?..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0f0h,023h,0fch,01fh,0ffh,0ffh,0c0h	; 1d2a  ..........#.....
	defb 0ffh,0ffh,0ffh,0ffh,0feh,004h,07fh,083h,0ffh,0c0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1d3a  ................
	defb 0f0h,03fh,0ffh,0ffh,0f8h,041h,0fch,01fh,0ffh,0ffh,0c1h,0ffh,0ffh,0ffh,0ffh,0ffh	; 1d4a  .?...A..........
	defb 008h,03fh,083h,0ffh,0c0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,03fh,0ffh,0ffh,0f9h	; 1d5a  .?..........?...
	defb 0c0h,0f8h,01fh,0ffh,0f3h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,038h,01fh,083h,0ffh,0c0h	; 1d6a  ...........8....
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,03fh,0ffh,0ffh,0ffh,080h,078h,01fh,0fch,071h	; 1d7a  .......?....x..q
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,00fh,003h,0ffh,0c0h,0fch,07fh,0ffh,0ffh,0ffh	; 1d8a  ................
	defb 0ffh,0f0h,03fh,0ffh,0ffh,0ffh,080h,078h,01fh,0f0h,070h,0ffh,0fch,03fh,0f1h,0ffh	; 1d9a  ..?....x..p..?..
	defb 0ffh,0f0h,00fh,003h,0ffh,0c0h,0f8h,01fh,0ffh,0ffh,0ffh,0ffh,0e0h,03fh,0c3h,0ffh	; 1daa  .............?..
	defb 0ffh,000h,070h,01fh,0f0h,071h,08fh,0e0h,01fh,0c0h,07fh,0ffh,0e0h,00fh,003h,0ffh	; 1dba  ..p..q..........
	defb 0c0h,0f8h,007h,0ffh,0ffh,0ffh,0ffh,0e0h,07fh,080h,0ffh,0ffh,000h,0f0h,03fh,0f0h	; 1dca  ..............?.
	defb 021h,081h,0c0h,00fh,080h,03fh,0ffh,0e0h,01fh,007h,0ffh,0c0h,0f0h,000h,0ffh,0ffh	; 1dda  !....?..........
	defb 0ffh,0ffh,0e0h,07fh,000h,07fh,0feh,000h,0e0h,03fh,0f0h,021h,001h,0c0h,00fh,080h	; 1dea  .........?.!....
	defb 01fh,0ffh,0c0h,01eh,007h,0ffh,080h,0f0h,000h,03fh,09fh,0ffh,0fbh,0e0h,07fh,000h	; 1dfa  .........?......
	defb 03fh,0feh,000h,0c0h,07fh,0f0h,003h,001h,080h,007h,000h,073h,0ffh,0c0h,01eh,007h	; 1e0a  ?..........s....
	defb 0ffh,080h,0f0h,010h,03fh,007h,0ffh,0f1h,0e0h,07eh,000h,0e7h,0feh,001h,080h,041h	; 1e1a  ....?....~.....A
	defb 0e0h,002h,001h,080h,087h,000h,0c3h,0ffh,0c0h,03eh,00fh,007h,081h,0e0h,030h,03eh	; 1e2a  .........>....0>
	defb 003h,0cfh,0e0h,0e0h,07eh,001h,087h,0fch,001h,000h,080h,0e0h,000h,083h,081h,09eh	; 1e3a  ....~...........
	defb 001h,003h,0ffh,080h,03ch,00eh,003h,081h,0e0h,070h,03eh,003h,00fh,0c0h,060h,07ch	; 1e4a  ....<....p>...`|
	defb 002h,007h,0fch,000h,001h,000h,060h,001h,083h,081h,0feh,001h,001h,0ffh,080h,03ch	; 1e5a  ......`........<
	defb 01ch,001h,081h,0e0h,070h,01ch,000h,00fh,080h,020h,07ch,002h,003h,0fch,001h,002h	; 1e6a  ....p.... |.....
	defb 000h,020h,021h,083h,001h,0feh,003h,001h,0ffh,080h,03ch,018h,000h,081h,0c0h,0f2h	; 1e7a  . !.......<.....
	defb 01ch,004h,00fh,000h,0c0h,078h,006h,003h,0f8h,003h,086h,004h,020h,033h,003h,003h	; 1e8a  .....x...... 3..
	defb 0fch,003h,043h,0ffh,000h,078h,038h,010h,081h,0c0h,0e0h,018h,00ch,00fh,001h,0c0h	; 1e9a  ..C..x8.........
	defb 0f8h,006h,087h,0f8h,003h,08ch,00ch,020h,03fh,003h,003h,0fch,003h,0c3h,0ffh,000h	; 1eaa  ....... ?.......
	defb 078h,030h,030h,001h,0c1h,0e4h,010h,00ch,00eh,001h,0c0h,0f0h,007h,087h,0f8h,003h	; 1eba  x00.............
	defb 0dch,00eh,020h,03fh,003h,003h,0fch,007h,0c3h,0ffh,000h,070h,070h,038h,001h,0c1h	; 1eca  .. ?.......pp8..
	defb 0e4h,004h,018h,00eh,003h,0c0h,0f0h,00fh,087h,0f0h,003h,0f8h,01eh,060h,03fh,003h	; 1eda  .............`?.
	defb 083h,0f0h,007h,087h,0ffh,000h,060h,070h,079h,001h,0c1h,0c4h,00ch,018h,01eh,003h	; 1eea  ......`py.......
	defb 0c0h,0e0h,00fh,00fh,0f0h,003h,0f8h,018h,0e0h,03fh,007h,081h,0f2h,007h,087h,0ffh	; 1efa  .........?......
	defb 000h,060h,0e0h,063h,003h,0c3h,0c8h,01ch,038h,01ch,007h,080h,0e4h,00fh,00fh,0f0h	; 1f0a  .`.c....8.......
	defb 007h,0f8h,003h,0c0h,07eh,007h,081h,0e6h,003h,00fh,0feh,000h,0c0h,0e0h,00fh,003h	; 1f1a  ....~...........
	defb 0c3h,088h,018h,030h,01ch,007h,080h,0cch,006h,01fh,0e0h,007h,0f0h,00fh,0c0h,07eh	; 1f2a  ...0...........~
	defb 007h,0c0h,0c6h,002h,00fh,0feh,000h,081h,0e0h,03fh,003h,083h,098h,038h,070h,01ch	; 1f3a  .........?...8p.
	defb 00fh,080h,0cch,004h,01fh,0e0h,007h,0f0h,01fh,080h,07eh,007h,0c0h,00eh,000h,01fh	; 1f4a  ..........~.....
	defb 0feh,000h,083h,0e0h,07eh,003h,091h,038h,038h,070h,01ch,00fh,0a0h,09ch,000h,03fh	; 1f5a  ....~..88p.....?
	defb 0e0h,007h,0f0h,03fh,020h,07eh,007h,0e0h,00fh,000h,03fh,0feh,000h,003h,0e0h,0fch	; 1f6a  ...? ~....?.....
	defb 003h,098h,070h,038h,060h,018h,00fh,020h,01eh,000h,07fh,0c0h,007h,0f8h,03ch,060h	; 1f7a  ..p8`.. ......<`
	defb 07eh,007h,0e0h,01fh,000h,07fh,0feh,000h,007h,0e0h,0f1h,003h,03fh,0f0h,038h,002h	; 1f8a  ~...........?.8.
	defb 018h,00fh,060h,03eh,000h,0ffh,0f0h,00fh,0fch,000h,0e0h,07fh,087h,0f0h,01fh,080h	; 1f9a  ..`>............
	defb 0ffh,0feh,000h,00fh,0f0h,003h,003h,07fh,0e0h,078h,002h,010h,006h,060h,03fh,001h	; 1faa  .........x...`?.
	defb 0ffh,0fch,00fh,0feh,003h,0e0h,07fh,0e7h,0f8h,03fh,0e3h,0ffh,0ffh,080h,01fh,0f8h	; 1fba  .........?......
	defb 00fh,082h,07fh,0e0h,078h,006h,004h,004h,0e0h,07fh,0c7h,0ffh,0ffh,00fh,0ffh,01fh	; 1fca  ....x...........
	defb 0f8h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,03fh,0fch,07fh,0e0h,0feh,040h,07ch	; 1fda  .........?....@|
	defb 006h,00eh,000h,0f0h,07fh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0ffh	; 1fea  ................
	defb 0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0f9h,0f8h,040h,0ffh,00fh,09eh,001h,0f8h,0ffh	; 1ffa  .........@......
	defb 0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 200a  ................
	defb 0ffh,0ffh,0ffh,0f1h,080h,0ffh,0cfh,0ffh,083h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 201a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e3h,081h	; 202a  ................
	defb 0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 203a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e1h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; 204a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 205a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 206a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; 207a  ................
	defb 007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 208a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,00fh,0ffh,0ffh,0ffh,0ffh	; 209a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 20fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 210a  ................

; ----------------------------------------------------------------------
; DATOS colores_del_rotulo: Del Spectrum
;   0x211a..0x21bc  (162 bytes)
DATA_colores_del_rotulo:
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 211a  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 212a  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 213a  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 214a  0000000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 215a  0000000000000000
	defb 030h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 216a  0ppppppppppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,078h,078h,078h,078h	; 217a  ppppppppppppxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 218a  xxxxxxxxxxxxxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 219a  xxxxxxx000000000
	defb 030h,030h,030h,030h,030h,030h,030h,078h,078h,078h,030h,030h,030h,030h,030h,030h	; 21aa  0000000xxx000000
	defb 030h,038h	; 21ba

; ----------------------------------------------------------------------
; DATOS perfil_de_la_carrera: 22 por 8 casillas
;   0x21bc..0x273c  (1408 bytes)
DATA_perfil_de_la_carrera:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 21fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 220c  ................
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 221c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,01fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 222c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d4h	; 223c  ................
	defb 0e3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 224c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0a8h,0eeh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 225c  .......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,053h,0efh,0dfh,0ffh,0ffh	; 226c  ...........S....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 227c  ................
	defb 0feh,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 228c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,04fh,0efh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 229c  .......O........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,09fh,0ffh,0fbh	; 22ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 22bc  ................
	defb 0ffh,0ffh,0e5h,03fh,0efh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 22cc  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d2h,07fh,0efh,0feh,0ffh,0ffh,0ffh,0ffh	; 22dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a9h,0ffh	; 22ec  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 22fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,091h,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 230c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04dh,0ffh,0efh,0ffh,0cfh,0ffh	; 231c  ..........M.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 232c  ................
	defb 0afh,0ffh,0ffh,0ffh,077h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 233c  ....w...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,04dh,0ffh,0efh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh	; 234c  ......M.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,09fh,0ffh,0efh,0ffh	; 235c  ................
	defb 07dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 236c  }...............
	defb 0ffh,0eah,03dh,0ffh,0efh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 237c  ..=.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d4h,0fdh,0ffh,0ffh,0ffh,07fh,0afh,0ffh,0ffh	; 238c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh	; 239c  ................
	defb 0efh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 23ac  ................
	defb 0ffh,0ffh,0feh,053h,0fdh,0ffh,0ffh,0ffh,0ffh,0f2h,051h,0ffh,0ffh,0ffh,0ffh,0ffh	; 23bc  ...S......Q.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,02fh,0ffh,0ffh,0efh,0ffh,07fh,0f8h	; 23cc  ........./......
	defb 02ah,055h,055h,055h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,09fh	; 23dc  *UUU............
	defb 0fdh,0ffh,0ffh,0ffh,07fh,0fbh,015h,02ah,0aah,0aah,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 23ec  .......*........
	defb 0ffh,0ffh,0ffh,0ffh,0d5h,03fh,0fdh,0ffh,0efh,0ffh,0ffh,0ffh,0f8h,015h,055h,055h	; 23fc  .....?........UU
	defb 05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0a8h,0ffh,0ffh,0ffh,0ffh,0ffh	; 240c  _...............
	defb 07fh,0fbh,0ffh,0d8h,000h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; 241c  ................
	defb 053h,0ffh,0fdh,0ffh,0efh,0ffh,0ffh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0ffh	; 242c  S...............
	defb 0fdh,055h,03fh,0ffh,0ffh,0f2h,087h,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh	; 243c  .U?.............
	defb 0ffh,0ffh,0efh,0ffh,0ffh,055h,04ah,0aah,08ah,0bfh,0ffh,0a9h,03fh,0bfh,0ffh,0ffh	; 244c  .....UJ.....?...
	defb 0efh,0ffh,07fh,0fbh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,02ah,0a5h,055h,055h,057h	; 245c  ...........*.UUW
	defb 0fdh,054h,0ffh,0bfh,0fdh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh	; 246c  .T..............
	defb 0ffh,055h,050h,000h,00ah,0aah,0a8h,0a1h,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0ffh	; 247c  .UP.............
	defb 0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,060h,003h,0ffh,0c0h,00dh,054h,007h,0ffh,0bfh	; 248c  .......`....T...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,06fh,0fbh,0ffh	; 249c  .............o..
	defb 0ffh,0c2h,0aah,077h,0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh,0ffh,0ffh	; 24ac  ...w............
	defb 0efh,0ffh,0ffh,0efh,0ffh,0ffh,0dfh,0fch,001h,07fh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh	; 24bc  ................
	defb 0ffh,0fbh,0ffh,0dfh,0ffh,0ffh,0efh,0ffh,0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h	; 24cc  .........o......
	defb 0ffh,0ffh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,06fh	; 24dc  ...............o
	defb 0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0ffh,0ffh,0dfh	; 24ec  ................
	defb 0feh,0ffh,0efh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh	; 24fc  ................
	defb 0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh	; 250c  ...........o....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh	; 251c  ................
	defb 0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh	; 252c  .o..............
	defb 0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh	; 253c  ................
	defb 0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0efh,0ffh,0ffh	; 254c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 255c  ................
	defb 0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh	; 256c  ................
	defb 07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 257c  .........o......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,06fh	; 258c  ...............o
	defb 0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh	; 259c  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0efh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh	; 25ac  ................
	defb 0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh	; 25bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh	; 25cc  ................
	defb 0ffh,06fh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh	; 25dc  .o..............
	defb 0ffh,0dfh,0feh,0ffh,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 25ec  .......o........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0afh,0fbh,0ffh	; 25fc  ................
	defb 0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh,07fh,0fbh,0ffh,0dfh,0feh,0ffh	; 260c  ................
	defb 0ffh,0ffh,0ffh,0cfh,0fbh,0ffh,0dfh,0feh,0ffh,0f7h,0ffh,0bfh,0fdh,0ffh,0efh,0ffh	; 261c  ................
	defb 07fh,0fbh,0ffh,0dfh,0feh,0ffh,0efh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h	; 262c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,0ffh	; 263c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 264c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,0ffh,067h,0f9h,03fh,0d9h,0feh,04fh,0f4h,0ffh	; 265c  ........g.?..O..
	defb 027h,0fdh,03fh,0c9h,0feh,093h,0f5h,03fh,0ach,0ffh,0ffh,0ffh,0f4h,0ffh,0a7h,0fdh	; 266c  '.?....?........
	defb 03fh,0c9h,0feh,0cfh,0ech,0ffh,0a7h,0f9h,03fh,0c9h,0feh,093h,0f5h,03fh,0b4h,0ffh	; 267c  ?.......?....?..
	defb 0ffh,0ffh,0f4h,0ffh,027h,0f9h,03fh,0e9h,0ffh,04fh,0e4h,0ffh,0a7h,0fbh,03fh,0e9h	; 268c  ....'.?..O....?.
	defb 0feh,093h,0f5h,03fh,0a4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 269c  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26dc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26ec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 26fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 270c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 271c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 272c  ................

; ----------------------------------------------------------------------
; DATOS colores_del_perfil: Del Spectrum
;   0x273c..0x27ec  (176 bytes)
DATA_colores_del_perfil:
	defb 078h,060h,060h,060h,060h,060h,060h,060h,060h,058h,060h,078h,078h,038h,060h,060h	; 273c  x````````X`xx8``
	defb 060h,060h,060h,078h,078h,078h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 274c  ```xxx``````````
	defb 038h,078h,060h,038h,060h,060h,060h,060h,060h,078h,078h,078h,060h,060h,060h,060h	; 275c  8x`8`````xxx````
	defb 060h,060h,060h,060h,060h,070h,038h,020h,020h,020h,060h,060h,058h,060h,060h,060h	; 276c  `````p8   ``X```
	defb 078h,078h,060h,068h,068h,068h,068h,028h,060h,060h,060h,060h,020h,020h,060h,020h	; 277c  xx`hhhh(````  ` 
	defb 020h,020h,058h,018h,050h,010h,010h,078h,060h,060h,060h,068h,020h,028h,060h,060h	; 278c    X.P..x```h (``
	defb 060h,020h,020h,060h,020h,060h,020h,020h,060h,020h,020h,060h,020h,078h,060h,020h	; 279c  `  ` `  `  ` x` 
	defb 020h,060h,020h,020h,060h,020h,060h,020h,020h,060h,020h,060h,020h,020h,060h,020h	; 27ac   `  ` `  ` `  ` 
	defb 020h,060h,020h,078h,060h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 27bc   ` x`           
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,060h,060h,028h,068h,028h,068h	; 27cc            ``(h(h
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,060h	; 27dc  hhhhhhhhhhhhhhh`

; ======================================================================
; CODIGO 0x27ec..0x28a0  (180 bytes)
; ======================================================================


pantalla_de_carga:		; Los puntos, y los colores del Spectrum pasados a los del MSX
	di			;27ec   ; sin interrupciones mientras: el registro 1
	call apaga_la_pantalla		;27ed   ; el registro 1
	ld hl,01800h		;27f0
	ld a,l			;27f3
	out (099h),a		;27f4   ; al VDP
	ld a,h			;27f6
	and 03fh		;27f7   ; solo 14 bits de direccion
	or 040h		;27f9   ; bit 6: es para escribir
	out (099h),a		;27fb   ; al VDP
	ex (sp),hl			;27fd   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;27fe   ; tiempo muerto: el VDP no va mas deprisa
	ld bc,00000h		;27ff
pantalla_de_carga_1:
	ld a,c			;2802
	out (098h),a		;2803   ; a la VRAM
	inc bc			;2805   ; BC, uno mas
	ld a,b			;2806
	cp 003h		;2807   ; 3?
	jr nz,pantalla_de_carga_1		;2809   ; no: atras, a 0x2802: a la VRAM
	ld hl,028cch		;280b   ; 6
	ld de,00000h		;280e
	ld bc,01800h		;2811
	ex de,hl			;2814   ; HL pasa a DE: 6
	ld a,l			;2815
	out (099h),a		;2816   ; al VDP
	ld a,h			;2818
	and 03fh		;2819   ; solo 14 bits de direccion
	or 040h		;281b   ; bit 6: es para escribir
	out (099h),a		;281d   ; al VDP
	ex (sp),hl			;281f   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2820   ; tiempo muerto: el VDP no va mas deprisa
	ex de,hl			;2821   ; HL pasa a DE, y al reves
pantalla_de_carga_2:
	ld a,(hl)			;2822   ; lee el byte que toca: a la VRAM
	out (098h),a		;2823   ; a la VRAM
	inc hl			;2825   ; HL al byte siguiente, para la proxima
	dec bc			;2826   ; BC, una vuelta menos
	ld a,b			;2827   ; queda algo en BC?
	or c			;2828   ; cero si los dos bytes de BC lo son
	jr nz,pantalla_de_carga_2		;2829   ; no: atras, a 0x2822: a la VRAM
	ld a,001h		;282b
	ld b,a			;282d
	ld c,007h		;282e
	ld a,b			;2830
	out (099h),a		;2831   ; al VDP
	ld a,c			;2833
	or 080h		;2834   ; A, con los bits de 0x80 puestos
	out (099h),a		;2836   ; al VDP
	ld bc,00300h		;2838
	ld de,02000h		;283b
	ld hl,040cch		;283e   ; 768, del Spectrum
pantalla_de_carga_3:
	push bc			;2841   ; guarda BC: hace falta para otra cosa
	ld a,(hl)			;2842   ; lee 768, del Spectrum
	and a			;2843   ; mira si A es cero
	jr z,pantalla_de_carga_4		;2844   ; si: adelante, a 0x2874
	push hl			;2846   ; guarda HL: hace falta para otra cosa
	push bc			;2847   ; guarda BC: hace falta para otra cosa
	ld b,a			;2848
	and 007h		;2849   ; A: solo los bits de 7
	ld c,a			;284b
	ld a,b			;284c
	and 078h		;284d   ; A: solo los bits de 0x78
	rrca			;284f   ; A: gira a la derecha
	rrca			;2850   ; A: gira a la derecha
	rrca			;2851   ; A: gira a la derecha
	ld l,a			;2852
	and 008h		;2853   ; A: solo los bits de 8
	or c			;2855
	ld c,a			;2856
	ld a,l			;2857
	ld hl,028a0h		;2858   ; el de cada uno de los dieciseis
	add a,l			;285b   ; A + el de cada uno de los dieciseis
	ld l,a			;285c
	ld a,h			;285d
	adc a,000h		;285e   ; A + 0, con el acarreo
	ld h,a			;2860
	ld b,(hl)			;2861
	ld hl,028a0h		;2862   ; el de cada uno de los dieciseis
	ld a,c			;2865
	add a,l			;2866   ; A + el de cada uno de los dieciseis
	ld l,a			;2867
	ld a,h			;2868
	adc a,000h		;2869   ; A + 0, con el acarreo
	ld h,a			;286b
	ld a,(hl)			;286c   ; lee el byte que toca
	rrca			;286d   ; A: gira a la derecha
	rrca			;286e   ; A: gira a la derecha
	rrca			;286f   ; A: gira a la derecha
	rrca			;2870   ; A: gira a la derecha
	or b			;2871
	pop bc			;2872   ; BC otra vez, como en 0x2847
	pop hl			;2873   ; HL otra vez, como en 0x2846
pantalla_de_carga_4:
	ld bc,00008h		;2874
	inc hl			;2877   ; HL al byte siguiente, para la proxima
	ex de,hl			;2878   ; HL pasa a DE, y al reves
	push bc			;2879   ; guarda BC: hace falta para otra cosa (al VDP)
	push af			;287a   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;287b
	out (099h),a		;287c   ; al VDP
	ld a,h			;287e
	and 03fh		;287f   ; solo 14 bits de direccion
	or 040h		;2881   ; bit 6: es para escribir
	out (099h),a		;2883   ; al VDP
	ex (sp),hl			;2885   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;2886   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;2887   ; A y banderas otra vez: a la VRAM
	inc b			;2888
pantalla_de_carga_5:
	out (098h),a		;2889   ; a la VRAM
	dec c			;288b
	jp nz,pantalla_de_carga_5		;288c   ; no: atras, a 0x2889: a la VRAM
	dec b			;288f
	jp nz,pantalla_de_carga_5		;2890   ; no: atras, a 0x2889: a la VRAM
	pop bc			;2893   ; BC otra vez, como en 0x2879
	add hl,bc			;2894   ; HL + BC
	ex de,hl			;2895   ; HL pasa a DE, y al reves
	pop bc			;2896   ; BC otra vez, como en 0x2841
	dec bc			;2897   ; BC, una vuelta menos
	ld a,b			;2898   ; queda algo en BC?
	or c			;2899   ; cero si los dos bytes de BC lo son
	jr nz,pantalla_de_carga_3		;289a   ; no: atras, a 0x2841
	call enciende_al_acabar_el_cuadro		;289c   ; el registro 1
	ret			;289f   ; fin de pantalla_de_carga

; ----------------------------------------------------------------------
; DATOS color_del_msx_en_la_carga: El de cada uno de los dieciseis
;   0x28a0..0x28b0  (16 bytes)
DATA_color_del_msx_en_la_carga:
	defb 001h,004h,006h,00dh,00ch,007h,009h,00eh,001h,004h,006h,008h,002h,007h,00ah,00fh	; 28a0  ................

; ======================================================================
; CODIGO 0x28b0..0x28cc  (28 bytes)
; ======================================================================


apaga_la_pantalla:		; El registro 1
	in a,(099h)		;28b0   ; al VDP
	ld a,0a2h		;28b2
	out (099h),a		;28b4   ; al VDP
	ld a,081h		;28b6
	out (099h),a		;28b8   ; al VDP
	ret			;28ba   ; fin de apaga_la_pantalla
enciende_al_acabar_el_cuadro:		; El registro 1
	in a,(099h)		;28bb   ; al VDP
	and a			;28bd   ; es cero? (al VDP)
	jp p,enciende_al_acabar_el_cuadro		;28be   ; salta: el registro 1
	in a,(099h)		;28c1   ; al VDP
	ld a,0e2h		;28c3
	out (099h),a		;28c5   ; al VDP
	ld a,081h		;28c7
	out (099h),a		;28c9   ; al VDP
	ret			;28cb   ; fin de enciende_al_acabar_el_cuadro

; ----------------------------------------------------------------------
; DATOS puntos_de_la_pantalla_de_carga: 6.144 bytes
;   0x28cc..0x40cc  (6144 bytes)
DATA_puntos_de_la_pantalla_de_carga:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 28cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0f0h,0f0h,0ffh,0ffh,0f8h,081h,00fh,07fh,037h,023h	; 28dc  ..............7#
	defb 0ffh,0c7h,003h,0f1h,0f8h,0f8h,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh	; 28ec  ..............?.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 28fc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 290c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 291c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh	; 292c  ................
	defb 0ffh,0ffh,0ffh,0f0h,081h,00fh,006h,004h,0ffh,0f8h,000h,03eh,0ffh,0ffh,0ffh,07fh	; 293c  ...........>....
	defb 0ffh,0ffh,07fh,03fh,01fh,00fh,087h,083h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 294c  ...?............
	defb 0ffh,0ffh,0e7h,0e1h,0e0h,0e0h,0c0h,0c0h,0ffh,0ffh,0ffh,0ffh,07fh,07fh,07fh,07fh	; 295c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 296c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 297c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0f0h,0f0h	; 298c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 299c  .......?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 29cc  ................
	defb 0f8h,0f9h,0ffh,0ffh,0ffh,0ffh,0feh,0feh,041h,0c0h,080h,080h,000h,000h,000h,000h	; 29dc  ........A.......
	defb 0fch,0f8h,078h,078h,070h,0f0h,0e0h,0c0h,01fh,01fh,01fh,01fh,01fh,03fh,03fh,07fh	; 29ec  ..xxp........??.
	defb 0ffh,0ffh,0fch,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh,0f3h,071h,070h,071h,021h,021h,003h	; 29fc  ..........qpq!!.
	defb 0c1h,0f9h,0ffh,0ffh,08fh,081h,001h,001h,0ffh,0ffh,0ffh,0fch,0e0h,0c0h,0c0h,080h	; 2a0c  ................
	defb 0ffh,0ffh,0ffh,03fh,01fh,00fh,00fh,007h,0ffh,0ffh,0ffh,0f1h,0c0h,080h,080h,000h	; 2a1c  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh,073h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a2c  .....?.s........
	defb 008h,038h,0f0h,0f0h,0e0h,0e0h,0c0h,0c0h,03fh,01fh,00fh,00fh,00fh,01fh,01eh,01eh	; 2a3c  .8......?.......
	defb 083h,083h,003h,003h,003h,007h,007h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a4c  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,080h,07fh,0feh,0fch,0f8h,0f8h,0f0h,0f0h,0f0h	; 2a5c  ................
	defb 0ffh,0ffh,07fh,01fh,007h,000h,000h,010h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,03fh	; 2a6c  ..............??
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0f1h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0e0h,0e0h	; 2a8c  ................
	defb 03fh,03fh,03fh,03fh,07fh,07fh,07fh,07eh,0ffh,0ffh,0ffh,0c3h,080h,000h,000h,000h	; 2a9c  ????...~........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2aac  ......?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2abc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2acc  ................
	defb 0feh,0fch,0fch,0fch,0f8h,0f8h,0f8h,0f0h,001h,001h,000h,001h,003h,003h,003h,003h	; 2adc  ................
	defb 080h,000h,001h,002h,086h,08ch,0dch,0f8h,041h,080h,000h,000h,004h,00ch,00eh,01eh	; 2aec  ........A.......
	defb 0e0h,0e0h,060h,020h,020h,020h,020h,060h,002h,000h,001h,021h,033h,03fh,03fh,03fh	; 2afc  ..`    `...!3???
	defb 001h,083h,083h,083h,003h,003h,003h,003h,080h,081h,081h,001h,003h,003h,003h,083h	; 2b0c  ................
	defb 087h,09eh,0feh,0feh,0fch,0fch,0fch,0f0h,000h,001h,001h,003h,003h,003h,007h,007h	; 2b1c  ................
	defb 0c3h,003h,001h,001h,043h,0c3h,0c3h,087h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b2c  ....C...........
	defb 0c0h,080h,080h,080h,000h,000h,000h,000h,03eh,03ch,03ch,03ch,078h,078h,070h,060h	; 2b3c  ........><<<xxp`
	defb 00fh,00eh,01ch,018h,038h,030h,070h,070h,007h,003h,001h,000h,010h,030h,038h,079h	; 2b4c  ....80pp.....08y
	defb 081h,081h,081h,081h,081h,001h,001h,001h,0e0h,0e0h,0e0h,0c0h,0c0h,0c1h,0c1h,0c1h	; 2b5c  ................
	defb 030h,070h,070h,0f2h,0e0h,0e4h,0e4h,0c4h,03eh,03eh,01ch,01ch,018h,010h,004h,00ch	; 2b6c  0pp.....>>......
	defb 003h,003h,000h,004h,00ch,00ch,018h,018h,0cfh,00fh,00fh,00fh,00fh,00eh,00eh,01eh	; 2b7c  ................
	defb 0e0h,0c0h,080h,000h,001h,001h,003h,003h,0e0h,060h,020h,0c0h,0c0h,0c0h,0c0h,0c0h	; 2b8c  .........` .....
	defb 07eh,07ch,07ch,078h,0f8h,0f0h,0f0h,0e0h,001h,002h,002h,006h,006h,007h,00fh,00fh	; 2b9c  ~||x............
	defb 087h,007h,003h,003h,087h,087h,087h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bcc  ................
	defb 0f0h,0f0h,0e0h,0e0h,0e0h,0c0h,0f0h,0fch,003h,007h,007h,007h,007h,007h,00fh,00fh	; 2bdc  ................
	defb 0f8h,0f8h,0f0h,0f0h,0f0h,0f8h,0fch,0feh,018h,003h,00fh,01fh,03fh,03ch,000h,003h	; 2bec  ............?<..
	defb 0e0h,0c0h,0c0h,080h,020h,060h,0e0h,0e0h,03fh,07eh,07eh,07eh,07eh,07eh,07fh,07fh	; 2bfc  .... `..?~~~~~..
	defb 007h,007h,007h,007h,007h,007h,087h,0e7h,081h,081h,0c0h,0c0h,0e0h,0e0h,0f0h,0f8h	; 2c0c  ................
	defb 0f2h,0e6h,0c6h,00eh,00fh,01fh,01fh,03fh,007h,003h,002h,000h,000h,000h,080h,0e3h	; 2c1c  .......?........
	defb 087h,00fh,00fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0ffh	; 2c2c  ....?...........
	defb 000h,000h,000h,000h,000h,000h,000h,080h,060h,0c0h,081h,083h,003h,007h,00fh,01fh	; 2c3c  ........`.......
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0f0h,0f8h,063h,00fh,03fh,07eh,0fch,0f1h,003h,00fh	; 2c4c  ........c.?~....
	defb 003h,003h,003h,003h,003h,003h,003h,082h,0c3h,0c3h,083h,091h,098h,03fh,07fh,07fh	; 2c5c  .............?..
	defb 0c8h,088h,098h,038h,070h,0f0h,0e0h,0e0h,01ch,018h,038h,038h,038h,038h,078h,078h	; 2c6c  ...8p.....8888xx
	defb 038h,030h,070h,070h,060h,002h,002h,006h,01ch,01ch,01ch,01ch,018h,018h,010h,004h	; 2c7c  80pp`...........
	defb 007h,007h,00fh,00fh,00fh,00fh,006h,004h,080h,080h,080h,0a0h,020h,060h,060h,0e0h	; 2c8c  ............ ``.
	defb 0e4h,0cch,0cch,09ch,01eh,03eh,03fh,07fh,00fh,006h,004h,000h,000h,000h,001h,0c7h	; 2c9c  .....>?.........
	defb 00fh,01fh,01fh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2cac  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2cbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08bh,017h	; 2ccc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0d1h,00fh,0cfh,0efh,0ffh,0ffh,0ffh,0f0h,079h	; 2cdc  ...............y
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b0h,079h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,07fh	; 2cec  .......y........
	defb 0f8h,0feh,0ffh,0ffh,0ffh,0ffh,017h,02fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0e0h,0ceh	; 2cfc  ......./........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b8h,05bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,005h,035h	; 2d0c  .......[.......5
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d2c  ................
	defb 0e0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d3c  ........?.......
	defb 0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d4c  ................
	defb 0e0h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0f1h,0e3h,0e1h,0f0h,0f8h,0feh	; 2d5c  ................
	defb 040h,040h,080h,081h,001h,003h,007h,00fh,07ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d6c  @@......|.......
	defb 006h,00fh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,00eh,09eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d7c  ................
	defb 000h,001h,083h,0e7h,0ffh,0ffh,0ffh,0ffh,0f0h,0f8h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d8c  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2d9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2dac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2dbc  ................
	defb 0f0h,0e2h,0ffh,0ffh,0ffh,0ffh,0feh,0fch,057h,08bh,0ffh,0ffh,08bh,045h,002h,0f1h	; 2dcc  ........W....E..
	defb 080h,03ch,0ffh,0ffh,0e2h,0f1h,0f0h,062h,0b9h,050h,0ffh,0ffh,08bh,017h,057h,08bh	; 2ddc  .<.....b.P....W.
	defb 079h,0b0h,0ffh,0ffh,0e2h,0d1h,080h,03ch,097h,016h,0ffh,0ffh,0f0h,079h,0b8h,051h	; 2dec  y......<.....y.Q
	defb 032h,002h,0ffh,0ffh,02eh,09fh,02fh,096h,0ceh,0e0h,0ffh,0ffh,016h,02fh,02fh,016h	; 2dfc  2...../......//.
	defb 05fh,0beh,0ffh,0ffh,017h,02fh,032h,002h,03fh,00bh,0ffh,0ffh,0c2h,0e5h,0e6h,0c0h	; 2e0c  _..../2.?.......
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0f9h,059h,05ch,0ffh,0ffh,0ffh,0ffh,017h,0cbh,0cbh,017h	; 2e1c  ......Y\........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,0aah,055h,0aeh,077h	; 2e5c  ...........U.U.w
	defb 0ffh,0ffh,0ffh,08fh,0c7h,07bh,0efh,057h,0ffh,0ffh,0ffh,080h,012h,049h,002h,015h	; 2e6c  .....{.W.....I..
	defb 0ffh,0ffh,0ffh,000h,000h,020h,041h,002h,0ffh,0ffh,0ffh,097h,03fh,07fh,05fh,0bfh	; 2e7c  ..... A.....?._.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e8c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2e9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fah,0fch,0fah,0f4h	; 2eac  ................
	defb 0ffh,0ffh,0ffh,028h,01eh,04fh,008h,014h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ebc  ...(.O..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2ecc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2edc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2eec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2efc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f2c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f3c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f4c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,055h,0abh,075h,0bah,055h,0eah,075h	; 2f5c  .........U.u.U.u
	defb 0eah,07fh,0dbh,07eh,0fdh,0deh,0bfh,0ddh,082h,065h,0cah,084h,040h,0edh,0f8h,0f8h	; 2f6c  ...~.....e..@...
	defb 081h,002h,019h,082h,085h,023h,005h,00ah,07fh,0ffh,07fh,0ffh,0ffh,07fh,0ffh,0ffh	; 2f7c  .....#..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0efh,0dfh	; 2f8c  ................
	defb 0f1h,0f3h,0f3h,0e7h,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2f9c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,0f0h,0e8h,0f0h,0e8h,0d0h,0e2h,0d0h	; 2fac  ................
	defb 03fh,03fh,016h,059h,00fh,01fh,014h,0adh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2fbc  ??.Y............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,038h,048h,03ch,07ah	; 2fcc  ............8H<z
	defb 000h,000h,000h,000h,000h,000h,0c0h,090h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ffc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; 300c  ................
	defb 000h,000h,000h,000h,000h,003h,004h,007h,000h,000h,000h,000h,0ddh,02fh,0dfh,0ffh	; 301c  ............./..
	defb 000h,000h,000h,002h,077h,0ffh,0ffh,0ffh,000h,000h,000h,040h,000h,0c0h,099h,0ffh	; 302c  ....w......@....
	defb 000h,000h,000h,000h,000h,000h,080h,098h,000h,000h,000h,000h,000h,000h,000h,000h	; 303c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 304c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,075h,0eah,0d7h,0fah,075h,0eah,03dh	; 305c  .........u...u.=
	defb 0aah,057h,0fah,0ddh,0abh,075h,0bah,057h,0eeh,0ffh,0deh,0f7h,0efh,0d9h,0b7h,05dh	; 306c  .W...u.W.......]
	defb 085h,00bh,087h,08bh,097h,04bh,017h,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 307c  .....K..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0cfh,08fh,0dfh,0bfh,0bch,0fch,0fch,0f9h	; 308c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 309c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,0d0h,0e8h,0f1h,0e0h,0d4h,0e8h,0d0h	; 30ac  ................
	defb 070h,07dh,03eh,009h,01fh,029h,010h,02bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 30bc  p}>..).+........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0b9h,0ffh,0ffh,0c8h,000h,000h,000h	; 30cc  ................
	defb 068h,0beh,0ffh,0fah,080h,022h,014h,000h,000h,000h,060h,094h,000h,000h,000h,000h	; 30dc  h...."....`.....
	defb 000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30fc  ................
	defb 00ch,043h,000h,000h,000h,006h,01bh,077h,089h,054h,000h,000h,000h,000h,000h,080h	; 310c  .C.....w.T......
	defb 09fh,04fh,06bh,01eh,003h,000h,000h,000h,0ebh,0f7h,07dh,0aah,010h,000h,003h,000h	; 311c  .Ok.......}.....
	defb 0d7h,0eah,056h,089h,030h,00ah,004h,000h,0ffh,0e7h,046h,001h,000h,000h,080h,000h	; 312c  ..V.0.....F.....
	defb 0ffh,0efh,06bh,080h,000h,000h,000h,000h,080h,0fch,080h,000h,000h,000h,000h,000h	; 313c  ..k.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 314c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,054h,0aah,045h,0a2h,055h,0abh,055h	; 315c  .........T.E.U.U
	defb 0aah,055h,0bah,0d7h,0aah,05fh,0aah,055h,0abh,05eh,0aeh,074h,0b8h,0dfh,0fch,0bch	; 316c  .U..._.U.^.t....
	defb 097h,02fh,0dfh,02fh,0dfh,0afh,057h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 317c  ././..W.........
	defb 0fdh,0fah,0fch,0f9h,0f9h,0fdh,0fbh,0fbh,0f9h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 318c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0f0h,0f2h,0fah	; 319c  ................
	defb 0ffh,0ffh,09fh,00fh,04fh,027h,023h,00bh,0a0h,0d4h,0e0h,0d0h,0e0h,054h,0a0h,0d1h	; 31ac  ....O'#......T..
	defb 01fh,03dh,00fh,07eh,001h,029h,019h,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 31bc  .=.~.)..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,040h,034h,002h,000h,000h	; 31cc  ...........@4...
	defb 000h,000h,000h,000h,000h,000h,007h,01fh,000h,000h,000h,000h,040h,0e0h,0f0h,0f0h	; 31dc  ............@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31ec  ................
	defb 000h,000h,000h,000h,000h,007h,01fh,01fh,000h,007h,007h,01fh,0feh,0fdh,0feh,0f4h	; 31fc  ................
	defb 040h,080h,0a0h,040h,080h,040h,085h,00ah,03fh,01fh,00fh,003h,081h,001h,002h,000h	; 320c  @..@.@..?.......
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h	; 321c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 322c  ................
	defb 000h,000h,000h,000h,003h,090h,013h,005h,000h,000h,000h,01bh,035h,0ffh,0ffh,02eh	; 323c  ............5...
	defb 068h,003h,0d1h,066h,0edh,0feh,0f7h,0aah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 324c  h..f............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,055h,0eah,0f5h,0eah,0d5h,0aeh,047h	; 325c  .........U.....G
	defb 0abh,055h,0aeh,05dh,0aeh,0dfh,0ach,07fh,009h,0ech,0bch,06eh,0dah,0f8h,0f9h,052h	; 326c  .U.].......n...R
	defb 0dfh,0bfh,05fh,0bfh,07fh,0afh,07fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 327c  .._.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0bfh,0ffh,0bfh,01fh,03fh,0dfh,0bfh	; 328c  .............?..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0fch,0fch,0feh,0feh,0ffh,0ffh,0ffh	; 329c  ................
	defb 03dh,075h,0c8h,090h,0e8h,070h,0e8h,0b5h,0a0h,0d0h,0e0h,0b0h,0ech,050h,060h,0b0h	; 32ac  =u...p.......P`.
	defb 03fh,034h,01bh,00fh,01fh,02fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 32bc  ?4.../.?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,003h,00fh,0ffh,0ffh,0feh	; 32cc  ................
	defb 03fh,0feh,0fdh,0eah,0d5h,0eah,041h,0a6h,0b0h,0f8h,078h,0c4h,082h,0a2h,051h,0e1h	; 32dc  ?.....A...x...Q.
	defb 000h,0f0h,03fh,0aah,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 32ec  ..?.P...........
	defb 037h,03fh,03eh,07fh,0ffh,0fbh,0ffh,0fdh,0eah,0d5h,0a8h,050h,0a0h,0d0h,0a1h,042h	; 32fc  7?>........P...B
	defb 090h,043h,086h,03dh,07eh,09ah,003h,006h,000h,0c0h,020h,0f0h,0c0h,040h,080h,000h	; 330c  .C.=~..... ..@..
	defb 0e0h,0f0h,078h,0bch,05eh,0beh,0deh,0fbh,000h,000h,000h,000h,000h,000h,000h,000h	; 331c  ..x.^...........
	defb 000h,000h,000h,000h,000h,000h,000h,0c3h,000h,001h,002h,014h,03ah,03ch,0f5h,0fah	; 332c  ............:<..
	defb 000h,080h,080h,040h,040h,000h,020h,020h,015h,000h,000h,000h,000h,000h,000h,000h	; 333c  ...@@.  ........
	defb 015h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 334c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a2h,0c5h,0aeh,055h,0aah,075h,0aeh,0d5h	; 335c  ...........U.u..
	defb 0bbh,057h,0bdh,057h,0eeh,05fh,0adh,056h,0c1h,088h,081h,020h,004h,080h,001h,080h	; 336c  .W.W._.V... ....
	defb 07fh,0ffh,07fh,0ffh,07fh,0dfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 337c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0bfh,0ffh,0e7h,0e7h,0e7h,0e7h,0e7h	; 338c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 339c  ................
	defb 0f7h,0deh,0f8h,0e0h,0e4h,0f3h,0f0h,0f9h,029h,010h,098h,048h,048h,030h,0e0h,0d0h	; 33ac  ........)..HH0..
	defb 078h,069h,053h,028h,02fh,017h,048h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 33bc  xiS(/.H.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0aah,055h,02ah,082h,025h,000h,020h	; 33cc  ..........U*.%. 
	defb 040h,088h,000h,040h,000h,000h,001h,000h,050h,0e8h,074h,0a8h,054h,0bah,05dh,086h	; 33dc  @..@....P.t.T.].
	defb 080h,0c0h,0d0h,0f0h,0fch,0ffh,0ffh,07dh,007h,007h,00fh,00fh,01eh,03fh,07eh,0ffh	; 33ec  .......}.....?~.
	defb 0feh,0fdh,0fah,06dh,0fah,075h,0eah,0d4h,083h,047h,087h,006h,005h,007h,002h,001h	; 33fc  ...m.u...G......
	defb 02dh,0f5h,0e5h,06eh,0e1h,03bh,01fh,01eh,002h,001h,002h,081h,0c0h,081h,0f0h,0cch	; 340c  -..n.;..........
	defb 002h,001h,082h,041h,080h,041h,000h,000h,087h,079h,0b5h,05ch,0ach,05ch,0bah,074h	; 341c  ...A.A...y.\.\.t
	defb 0f7h,0fbh,0fdh,07fh,01fh,01fh,007h,003h,0fdh,07ah,0b4h,0fah,0f4h,0eah,0d7h,0efh	; 342c  .........z......
	defb 010h,010h,048h,089h,004h,02fh,07eh,07fh,000h,000h,007h,07fh,0cbh,0bfh,0efh,0ffh	; 343c  ..H../~.........
	defb 000h,02fh,059h,07ah,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 344c  ./Yz............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,0d5h,0a3h,0d5h,0eah,0f7h,0ebh,057h	; 345c  ...............W
	defb 0bdh,0eah,0bfh,075h,0efh,0f5h,0fah,0d7h,001h,08ah,050h,0f0h,0f9h,0e8h,0a0h,049h	; 346c  ...u......P....I
	defb 07fh,0bfh,07fh,0bfh,07fh,0bfh,05fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 347c  ......_?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 348c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 349c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,0d0h,0e9h,0f0h,0e8h,0f0h,0f8h,0f4h	; 34ac  ................
	defb 094h,00ah,007h,00dh,027h,003h,046h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 34bc  ....'.F.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,084h,030h,030h,0c8h,000h	; 34cc  ............00..
	defb 001h,008h,000h,020h,050h,020h,054h,0a8h,005h,00ah,007h,003h,001h,003h,001h,000h	; 34dc  ... P T.........
	defb 037h,09fh,07fh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; 34ec  7...............
	defb 0eah,050h,0a4h,040h,0a9h,0d2h,0a4h,045h,001h,039h,045h,07fh,09eh,012h,013h,035h	; 34fc  .P.@...E.9E....5
	defb 04ch,0ech,0d8h,048h,049h,079h,0ach,0bch,0e2h,042h,061h,025h,001h,001h,082h,002h	; 350c  L..HIy...Ba%....
	defb 000h,000h,000h,000h,000h,001h,00ch,07bh,0b8h,060h,0a3h,004h,01fh,0eeh,0ffh,0bfh	; 351c  .......{.`......
	defb 006h,009h,077h,0feh,0ffh,0ffh,0dfh,0ffh,0e7h,0deh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 352c  ..w.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 353c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 354c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,055h,0afh,047h,0aeh,0d5h,0fah,0d5h	; 355c  .........U.G....
	defb 0bfh,0d7h,0aah,055h,02ah,054h,0aah,075h,0ech,04ah,0fah,05fh,0abh,07fh,0afh,0d5h	; 356c  ...U*T.u.J._....
	defb 05fh,02fh,017h,02fh,017h,08bh,005h,08bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 357c  _/./............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 358c  ................
	defb 0ffh,0ffh,03fh,03fh,03fh,09fh,09fh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 359c  ..???...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0f4h,0fah,0fch,0feh,0fdh,0feh,0fdh	; 35ac  ................
	defb 083h,001h,042h,001h,000h,001h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 35bc  ..B.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,080h,080h,000h,000h,00bh,0efh,0ffh	; 35cc  ................
	defb 050h,080h,000h,000h,001h,04fh,0bfh,0ffh,001h,00fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 35dc  P....O....?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0feh,0feh,0fbh,0fdh,0ffh,07bh,0bdh,07fh,0fdh	; 35ec  ............{...
	defb 0aah,05ah,0b8h,0e8h,05ch,0b4h,052h,0a7h,028h,071h,07ch,020h,085h,009h,002h,08fh	; 35fc  .Z..\.R.(q| ....
	defb 0d7h,0b9h,081h,08fh,038h,03fh,0efh,0fbh,00ch,0f9h,06bh,0bfh,0ffh,0f7h,0ffh,0ffh	; 360c  ....8?....k.....
	defb 03fh,0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 361c  ?...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 362c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 363c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 364c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,055h,0aah,057h,0eah,055h,0aeh,055h	; 365c  .........U.W.U.U
	defb 0aah,05dh,0aah,057h,0bah,075h,0bbh,055h,0abh,05fh,0efh,055h,0aeh,055h,0aah,0ffh	; 366c  .].W.u.U._.U.U..
	defb 0e5h,0e3h,0e5h,0b2h,0f1h,072h,0a1h,0f0h,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,07fh,0bfh	; 367c  .....r..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 368c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 369c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36ac  ................
	defb 080h,009h,080h,040h,0a0h,040h,090h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36bc  ...@.@..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36dc  ................
	defb 0fdh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36ec  ................
	defb 057h,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 36fc  W...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 370c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 371c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 372c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 373c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 374c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 375c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 376c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 377c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 378c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 379c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 37cc  ................
	defb 0aah,055h,08ah,045h,0aeh,07bh,0deh,0f5h,0aah,047h,0aah,055h,08fh,017h,0afh,01dh	; 37dc  .U.E.{...G.U....
	defb 08eh,034h,0c2h,055h,0b2h,0cdh,0fah,054h,06bh,015h,0aah,01dh,0bah,054h,0abh,057h	; 37ec  .4.U...Tk....T.W
	defb 0bfh,05dh,0beh,0f5h,0ffh,0d4h,0bah,0d5h,0ffh,015h,087h,057h,0ffh,075h,07bh,057h	; 37fc  .].........W.u{W
	defb 0fah,054h,08bh,0a1h,0d3h,0f1h,093h,04bh,0aah,090h,0c7h,0ffh,0ffh,0ffh,0ffh,0ffh	; 380c  .T.....K........
	defb 042h,0e0h,0ech,0f8h,0edh,0fbh,0fdh,0fdh,0bah,075h,0fbh,0fdh,0ffh,0ffh,0ffh,0ffh	; 381c  B........u......
	defb 07fh,017h,0afh,047h,0e7h,0ddh,0eah,0fdh,0ffh,047h,0a2h,053h,0ffh,0d4h,0eah,075h	; 382c  ...G.....G.S...u
	defb 0ffh,047h,0a3h,053h,0ffh,03bh,09fh,057h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 383c  .G.S.;.W........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,003h,001h,0ach,001h,001h,001h	; 384c  ................
	defb 072h,033h,01ah,013h,052h,013h,01eh,03fh,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 385c  r3..R..?.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 386c  .U.U.U.U.U.U.U.U
	defb 0aah,055h,08ah,045h,08ah,045h,08ah,045h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 387c  .U.E.E.E.U.U.U.U
	defb 0aah,055h,0aah,057h,0bfh,07bh,0ffh,0ffh,0abh,07dh,0feh,0feh,0fdh,0fah,0f5h,0fah	; 388c  .U.W.{...}......
	defb 055h,0eah,0d3h,0a1h,0d6h,0bdh,016h,0adh,056h,0abh,0d6h,0adh,0dah,075h,0fbh,0afh	; 389c  U.......V....u..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 38cc  ................
	defb 06fh,07dh,0eah,075h,0eah,0d5h,08ah,057h,0b6h,04dh,0aah,007h,028h,055h,0a8h,055h	; 38dc  o}.u...W.M..(U.U
	defb 0eah,045h,0a9h,054h,0bah,075h,0abh,07fh,0eeh,0fch,0f8h,0f5h,0ebh,0f7h,0aeh,07fh	; 38ec  .E.T.u..........
	defb 0bfh,0f7h,0f6h,0d5h,09fh,050h,0bah,0f5h,0ffh,01ah,0bch,076h,0ebh,051h,0a3h,0d7h	; 38fc  .....P.....v.Q..
	defb 09bh,03fh,07bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 390c  .?{.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 391c  ................
	defb 0fah,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,01dh,08fh,05fh,0b9h,0f5h,0e8h,0f4h	; 392c  ........?.._....
	defb 0ffh,047h,0abh,053h,0ffh,037h,09bh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 393c  .G.S.7..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0fbh,0f7h,06bh,0f5h,0aah,05dh	; 394c  ........?...k..]
	defb 0d2h,097h,092h,0d3h,0beh,073h,0fah,077h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 395c  .....s.w.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 396c  .U.U.U.U.U.U.U.U
	defb 08ah,045h,08ah,045h,08bh,047h,0afh,05fh,0afh,05dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 397c  .E.E.G._.]......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,0eeh,0dbh,0efh,0d4h,0a9h,0d2h,0a9h	; 398c  ................
	defb 05bh,0adh,0d6h,0a3h,0ceh,007h,0ach,054h,03eh,075h,0bah,077h,0dbh,077h,0abh,0ddh	; 399c  [......T>u.w.w..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39bc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 39cc  ................
	defb 0aah,075h,0e3h,0c4h,0aeh,05fh,0abh,055h,08bh,017h,0a9h,0d5h,06ah,075h,0ffh,0ffh	; 39dc  .u..._.U....ju..
	defb 0eeh,0ddh,0bah,0fdh,0ebh,0cfh,0aeh,0dch,0beh,073h,0e3h,0d7h,0aeh,0ddh,0bah,0fdh	; 39ec  .........s......
	defb 0ffh,0d1h,0fah,057h,07eh,075h,0f6h,0d5h,0a7h,0cfh,0efh,03fh,09fh,01fh,09fh,03bh	; 39fc  ...W~u.....?...;
	defb 0ffh,0f7h,0afh,07fh,0efh,0dfh,0bdh,07bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a0c  .......{........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a1c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f5h,0feh,0fdh,0fah,0fch,0ffh,0ffh	; 3a2c  ................
	defb 0ffh,057h,06bh,077h,03fh,0f7h,0bbh,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a3c  .Wkw?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,0d5h,0aeh,057h,0eah,055h,0bah,055h	; 3a4c  ...........W.U.U
	defb 0beh,057h,0efh,0d5h,0beh,05dh,0bbh,057h,0aah,055h,0aah,0d5h,06ah,0f5h,0eah,0d5h	; 3a5c  .W...].W.U..j...
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3a6c  .U.U.U.U.U.U.U.U
	defb 0afh,05fh,0afh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3a7c  ._._............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0b5h,0dah,0e5h,0d2h,0adh,0dah,0efh	; 3a8c  ................
	defb 0abh,0dfh,0abh,0d5h,0aah,055h,0eeh,0dfh,07ah,0edh,0bbh,057h,0beh,0f5h,0fbh,095h	; 3a9c  .....U..z..W....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3aac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3abc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3acc  ................
	defb 0ebh,0d5h,0afh,077h,0bbh,06fh,0fbh,0dfh,03eh,05fh,0bah,073h,0ebh,0d7h,0beh,0ffh	; 3adc  ...w.o..>_.s....
	defb 0b8h,075h,0fbh,0d7h,0efh,05dh,0feh,075h,0ebh,0cfh,08fh,05dh,0b9h,0f1h,0ebh,0d7h	; 3aec  .u...].u...]....
	defb 09fh,05ch,0bah,05dh,0feh,0ddh,09eh,05fh,0a9h,0f5h,06bh,057h,07eh,05fh,0ffh,0fdh	; 3afc  .\.]..._..kW~_..
	defb 0feh,0f5h,0abh,05fh,0afh,05fh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b0c  ..._._..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0fah,0f5h,0ebh,0f7h,0afh,05fh	; 3b1c  ..............._
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh	; 3b2c  ................
	defb 09fh,0d7h,09bh,057h,09fh,0ffh,09bh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b3c  ...W............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,055h,0aah,0d7h,0bfh,0ddh,0feh,077h	; 3b4c  .........U.....w
	defb 0abh,055h,0aah,076h,0ebh,055h,0abh,05fh,0eah,0f5h,0eah,075h,0fah,0f5h,0aah,075h	; 3b5c  .U.v.U._...u...u
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0abh,055h,0aah,055h,0aah,055h,0aah,055h	; 3b6c  .U.U.U.U.U.U.U.U
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3b7c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d6h,0fbh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; 3b8c  ................
	defb 0bbh,0ffh,0ddh,0fbh,0ffh,0bfh,09fh,0fbh,0feh,0fdh,0deh,0ffh,071h,0f9h,0f5h,0cbh	; 3b9c  ............q...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3bcc  ................
	defb 0aeh,05ch,0bah,077h,0ebh,0f7h,0ffh,05dh,0ffh,0feh,0fbh,0feh,0fah,0f5h,0ffh,0ffh	; 3bdc  .\.w...]........
	defb 0e7h,0c7h,0afh,0dch,0b8h,0f5h,0ebh,0f7h,0afh,0fdh,0beh,0f5h,0e7h,0d7h,0afh,05ch	; 3bec  ...............\
	defb 03eh,0fdh,0fah,0ddh,0bah,0ddh,0bfh,0ffh,0e6h,055h,067h,057h,06fh,05fh,0ffh,0ffh	; 3bfc  >........UgWo_..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c0c  ................
	defb 0feh,0fch,0f8h,0ffh,0ffh,0ffh,0ffh,0fch,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,02fh,03ch	; 3c1c  ............../<
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh	; 3c2c  ................
	defb 00fh,04fh,08bh,04fh,0afh,05bh,0efh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c3c  .O.O.[..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ebh,0fdh,0fah,05dh,0feh,0fdh,0ffh,077h	; 3c4c  ...........]...w
	defb 0bah,055h,0aah,05dh,0beh,055h,0bfh,055h,0dah,0f5h,0eah,075h,0eah,0d5h,0aah,0d5h	; 3c5c  .U.].U.U...u....
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,057h,0abh,057h,0afh,057h,0afh,057h	; 3c6c  .U.U.U.U.W.W.W.W
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh,0bfh,0bfh,0bfh,0ffh,03fh,05fh,01fh	; 3c7c  .............?_.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3c8c  ................
	defb 0fdh,0dfh,0bfh,0ddh,0f7h,0dbh,0b5h,0dfh,0ffh,0bbh,05fh,0bfh,057h,0fdh,0b6h,05bh	; 3c9c  .........._.W..[
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ccc  ................
	defb 0f9h,075h,0ebh,0d7h,0efh,05dh,0fbh,0f5h,0eah,0fch,0eah,0bdh,0ffh,0ffh,0fah,0ech	; 3cdc  .u...]..........
	defb 0aeh,0fdh,0bfh,0f5h,0e7h,0d7h,0aeh,0ddh,0b8h,075h,0ffh,0f7h,0afh,03fh,03fh,07fh	; 3cec  .........u...??.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3cfc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ebh,0c7h,08fh,01fh	; 3d0c  ................
	defb 0f6h,0e3h,0eeh,0feh,0fbh,0fah,0fdh,0fdh,074h,04eh,0cah,06ch,064h,0f8h,03ch,03fh	; 3d1c  ........tN.ld.<?
	defb 07fh,07fh,03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0ffh,0fdh	; 3d2c  ..??............
	defb 0ebh,057h,0a7h,057h,08bh,047h,097h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d3c  .W.W.G..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0beh,07dh,0feh,075h,0beh,06bh,0d7h,0f3h	; 3d4c  .........}.u.k..
	defb 0aah,076h,0eah,0d7h,0bbh,0dfh,0afh,0dfh,06ah,075h,0aah,0d5h,0aah,0d5h,0aah,055h	; 3d5c  .v......ju.....U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0abh,057h,0aah,055h,0abh,055h,0aah,055h	; 3d6c  .U.U.U.U.W.U.U.U
	defb 0fdh,07fh,0fch,0fdh,0fdh,0feh,0beh,056h,02fh,0f7h,0c7h,007h,0e7h,0cfh,00fh,00fh	; 3d7c  .......V/.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3d8c  ................
	defb 0b5h,0fbh,0d7h,0bdh,0dah,0b7h,0fah,0d5h,0edh,05bh,0aeh,05bh,0adh,057h,0afh,0dah	; 3d9c  .........[.[.W..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dcc  ................
	defb 0fbh,07fh,0afh,07dh,0b9h,071h,0ebh,0d7h,0fah,0edh,0ffh,0ffh,0dah,0fch,0fah,0d5h	; 3ddc  ...}.q..........
	defb 0bah,0f5h,0ffh,0d7h,0bfh,0dfh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3dec  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0ech,0ffh,0ffh,0ffh,0ffh,0bfh,05fh,079h,0e8h	; 3dfc  ............._y.
	defb 0feh,0fch,0f8h,0f1h,0e3h,0ffh,0ffh,0ffh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e0c  ................
	defb 0f9h,0f9h,0fch,0fch,0feh,0ffh,0ffh,0ffh,01fh,01fh,03fh,03fh,07fh,0ffh,0ffh,0ffh	; 3e1c  ..........??....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0fdh,0fah,0f5h,0eah,0d4h,0bah,055h,0a0h,04ah	; 3e2c  .............U.J
	defb 043h,02fh,007h,057h,0abh,07fh,0ffh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e3c  C/.W..._........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0adh,0bfh,0f7h,0e7h,0fdh,07fh,0ffh,0feh	; 3e4c  ................
	defb 0feh,0ffh,0feh,0bbh,0f6h,0f3h,0f2h,0dfh,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3e5c  .........U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3e6c  .U.U.U.U.U.U.U.U
	defb 0afh,056h,0afh,055h,0a3h,045h,0a3h,046h,0cfh,09fh,037h,0ffh,0efh,0dfh,0ffh,0ffh	; 3e7c  .V.U.E.F..7.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3e8c  ................
	defb 0bah,0d5h,0fah,0b5h,0dah,0b5h,0dah,0b5h,0afh,05dh,0aeh,056h,0afh,055h,0abh,056h	; 3e9c  .........].V.U.V
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3eac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ebc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ecc  ................
	defb 0efh,07dh,0fbh,075h,0ffh,0d7h,0bfh,05dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3edc  .}.u...]........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3eec  ................
	defb 0c6h,0ddh,0fch,0f6h,0f5h,0fah,0fah,0f2h,09ch,094h,0d8h,0c8h,0f0h,079h,07fh,03fh	; 3efc  .............y.?
	defb 0ffh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f0c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh	; 3f1c  ................
	defb 0fah,0fch,0eah,0d0h,0e8h,052h,086h,051h,085h,02ch,05ah,0b6h,04eh,0e7h,023h,0d5h	; 3f2c  .....R.Q.,Z.N.#.
	defb 06bh,01fh,07fh,02fh,013h,02fh,0b7h,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3f3c  k.././..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0edh,056h,0adh,05ah,0adh,05ah,0ach,0d1h	; 3f4c  .........V.Z.Z..
	defb 052h,093h,01eh,013h,01ah,01bh,032h,0f3h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3f5c  R.....2..U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 3f6c  .U.U.U.U.U.U.U.U
	defb 0a3h,045h,0a2h,045h,0a2h,045h,0a2h,045h,0ffh,077h,0eah,055h,0eah,055h,0eah,055h	; 3f7c  .E.E.E.E.w.U.U.U
	defb 0ffh,0ffh,0ffh,05fh,0afh,05fh,0abh,055h,0ffh,0ffh,0ffh,0ffh,0f7h,0fbh,0efh,055h	; 3f8c  ..._._.U.......U
	defb 0feh,0bah,0ddh,0bah,0f5h,0d2h,0b0h,0deh,0aeh,0d7h,06bh,0a3h,00eh,04eh,058h,04fh	; 3f9c  ..........k..NXO
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fbc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fcc  ................
	defb 0f9h,071h,0ebh,0d7h,0efh,07fh,0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fdc  .q..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3fec  ................
	defb 0f2h,0f8h,0f8h,0fch,0ffh,0c7h,08fh,01fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 3ffc  ........?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 400c  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fdh,0fbh,0feh,0fdh,0fah,0f4h,0cah,0a1h,051h,0a3h	; 401c  ..............Q.
	defb 037h,01fh,02ch,01ah,0bdh,06ah,0f1h,0d2h,0c3h,0adh,0deh,0ffh,06ch,0fah,039h,0feh	; 402c  7.,..j......l.9.
	defb 0fbh,07fh,09fh,00fh,043h,00fh,0dfh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 403c  ....C.._........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0aah,05ch,0a0h,000h,000h,000h,000h,00ch	; 404c  .........\......
	defb 052h,053h,05ah,05fh,012h,053h,01eh,01bh,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 405c  RSZ_.S...U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 406c  .U.U.U.U.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h,0aah,055h	; 407c  .U.U.U.U.U.U.U.U
	defb 0aah,055h,0aah,055h,0aah,055h,0aah,055h,0abh,055h,0aah,055h,0abh,055h,0aah,055h	; 408c  .U.U.U.U.U.U.U.U
	defb 094h,090h,094h,0b4h,0f4h,09ch,0dch,09eh,0d9h,062h,001h,003h,001h,061h,092h,007h	; 409c  .........b...a..
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40ac  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 40bc  ................

; ----------------------------------------------------------------------
; DATOS colores_de_la_pantalla_de_carga: 768, del Spectrum
;   0x40cc..0x43cc  (768 bytes)
DATA_colores_de_la_pantalla_de_carga:
	defb 038h,038h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 40cc  8800000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,038h	; 40dc  0000000000000888
	defb 038h,038h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h	; 40ec  8800000000000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,038h,038h,038h	; 40fc  0000000000000888
	defb 038h,038h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h	; 410c  88pppppppppppppp
	defb 070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,070h,038h,038h,038h	; 411c  ppppppppppppp888
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 412c  xxxxxxxxxxxxxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h,038h,038h	; 413c  xxxxxxxxxxxxx888
	defb 038h,038h,078h,078h,078h,070h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 414c  88xxxpxxxxxxxxxx
	defb 078h,078h,078h,038h,078h,078h,078h,078h,078h,078h,030h,030h,030h,038h,038h,038h	; 415c  xxx8xxxxxx000888
	defb 030h,030h,070h,070h,070h,038h,078h,038h,070h,070h,030h,030h,038h,038h,038h,038h	; 416c  00ppp8x8pp008888
	defb 038h,038h,038h,020h,020h,038h,038h,038h,078h,078h,038h,078h,078h,038h,030h,038h	; 417c  888  888xx8xx808
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 418c  8888888888888888
	defb 038h,038h,038h,020h,020h,038h,038h,038h,078h,070h,038h,078h,078h,038h,030h,038h	; 419c  888  888xp8xx808
	defb 038h,06fh,06fh,06fh,06fh,068h,068h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 41ac  8oooohhooooooooo
	defb 068h,038h,038h,020h,020h,060h,038h,078h,070h,038h,038h,078h,078h,038h,030h,038h	; 41bc  h88  `8xp88xx808
	defb 038h,06fh,06fh,06fh,06fh,06fh,06fh,068h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; 41cc  8oooooohoooooooo
	defb 06fh,038h,038h,020h,020h,060h,038h,078h,070h,038h,038h,068h,068h,038h,030h,038h	; 41dc  o88  `8xp88hh808
	defb 038h,06fh,068h,068h,06fh,068h,068h,068h,078h,07dh,06fh,068h,068h,068h,06fh,06fh	; 41ec  8ohhohhhx}ohhhoo
	defb 06fh,038h,038h,020h,060h,030h,038h,078h,078h,070h,078h,068h,068h,038h,030h,038h	; 41fc  o88 `08xxpxhh808
	defb 038h,068h,038h,078h,06fh,068h,068h,078h,070h,078h,06fh,06fh,068h,068h,068h,06fh	; 420c  8h8xohhxpxoohhho
	defb 06fh,038h,038h,020h,060h,038h,078h,078h,078h,038h,078h,078h,028h,038h,030h,038h	; 421c  o88 `8xxx8xx(808
	defb 038h,038h,038h,078h,06fh,068h,078h,078h,070h,078h,078h,078h,078h,068h,068h,068h	; 422c  888xohxxpxxxxhhh
	defb 068h,038h,038h,020h,060h,038h,078h,078h,078h,078h,078h,078h,078h,038h,038h,038h	; 423c  h88 `8xxxxxxx888
	defb 038h,038h,038h,038h,038h,078h,078h,078h,070h,078h,078h,078h,078h,038h,078h,078h	; 424c  88888xxxpxxxx8xx
	defb 078h,038h,038h,020h,060h,060h,038h,078h,070h,070h,038h,078h,078h,038h,038h,038h	; 425c  x88 ``8xpp8xx888
	defb 038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 426c  88888xxxxxxxxxxx
	defb 078h,038h,038h,020h,020h,060h,038h,078h,070h,070h,078h,078h,078h,078h,038h,038h	; 427c  x88  `8xppxxxx88
	defb 038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 428c  88888xxxxxxxxxxx
	defb 078h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h,038h	; 429c  x888xxxxxxxxxx88
	defb 038h,038h,020h,020h,020h,020h,030h,030h,060h,070h,060h,070h,070h,030h,030h,038h	; 42ac  88    00`p`pp008
	defb 038h,078h,078h,038h,038h,038h,038h,038h,038h,060h,060h,060h,038h,038h,038h,038h	; 42bc  8xx888888```8888
	defb 038h,038h,020h,020h,020h,030h,030h,070h,060h,038h,038h,038h,070h,070h,030h,038h	; 42cc  88   00p`888pp08
	defb 038h,060h,078h,038h,038h,038h,038h,038h,038h,060h,060h,020h,038h,038h,038h,038h	; 42dc  8`x888888`` 8888
	defb 038h,038h,020h,020h,030h,030h,030h,070h,048h,038h,038h,008h,038h,070h,030h,038h	; 42ec  88  000pH88.8p08
	defb 038h,060h,060h,038h,038h,038h,038h,038h,038h,060h,020h,020h,038h,038h,038h,038h	; 42fc  8``888888`  8888
	defb 038h,038h,020h,030h,030h,030h,070h,068h,048h,008h,038h,028h,008h,038h,070h,038h	; 430c  88 000phH.8(.8p8
	defb 038h,060h,060h,038h,038h,038h,038h,038h,038h,060h,020h,020h,038h,038h,038h,038h	; 431c  8``888888`  8888
	defb 038h,038h,030h,028h,030h,030h,030h,068h,038h,038h,038h,038h,030h,038h,070h,038h	; 432c  880(000h888808p8
	defb 038h,020h,060h,038h,038h,038h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 433c  8 `8880088888888
	defb 038h,038h,030h,028h,030h,030h,038h,038h,038h,038h,038h,038h,030h,038h,038h,038h	; 434c  880(008888880888
	defb 038h,020h,020h,038h,038h,038h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 435c  8  8880088888888
	defb 038h,038h,030h,028h,030h,038h,030h,030h,038h,038h,038h,030h,030h,038h,030h,038h	; 436c  880(080088800808
	defb 038h,060h,038h,038h,038h,038h,038h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 437c  8`88888088888888
	defb 038h,038h,030h,030h,038h,038h,030h,030h,038h,038h,038h,038h,038h,030h,030h,038h	; 438c  8800880088888008
	defb 038h,078h,078h,038h,038h,038h,038h,038h,038h,038h,078h,078h,038h,038h,038h,038h	; 439c  8xx8888888xx8888
	defb 038h,038h,030h,038h,038h,038h,030h,030h,038h,038h,038h,038h,030h,030h,030h,038h	; 43ac  8808880088880008
	defb 038h,078h,078h,038h,038h,038h,038h,038h,038h,038h,078h,078h,038h,038h,038h,038h	; 43bc  8xx8888888xx8888

; ======================================================================
; CODIGO 0x43cc..0x43d8  (12 bytes)
; ======================================================================


muda_el_lector:		; A 0x0562, donde se queda toda la partida
	ld hl,043d8h		;43cc   ; lo que se copia a 0x0562
	ld de,00562h		;43cf   ; la rutina: la LD-BYTES del Spectrum, con los puertos del MSX
	ld bc,000bah		;43d2   ; 186 bytes
	ldir		;43d5   ; copia lo que se copia en: la rutina
	ret			;43d7   ; fin de muda_el_lector

; ----------------------------------------------------------------------
; DATOS lector_mudado: Lo que se copia a 0x0562: esta en lector.asm
;   0x43d8..0x4492  (186 bytes)
DATA_lector_mudado:
	defb 021h,00bh,006h,0e5h,0f5h,03eh,008h,0d3h,0abh,03eh,00eh,0d3h,0a0h,0f1h,014h,008h	; 43d8  !....>...>......
	defb 015h,0f3h,03eh,005h,04fh,0bfh,0cdh,0e8h,005h,030h,0fbh,021h,015h,004h,010h,0feh	; 43e8  ..>.O....0.!....
	defb 02bh,07ch,0b5h,020h,0f9h,0cdh,0e4h,005h,030h,0ech,006h,09ch,0cdh,0e4h,005h,030h	; 43f8  +|. ....0......0
	defb 0e5h,03eh,0c6h,0b8h,030h,0e0h,024h,020h,0f1h,006h,0c9h,0cdh,0e8h,005h,030h,0d6h	; 4408  .>..0.$ ......0.
	defb 078h,0feh,0d4h,030h,0f4h,0cdh,0e8h,005h,0d0h,026h,000h,006h,0b0h,018h,018h,008h	; 4418  x..0.....&......
	defb 020h,005h,0ddh,075h,000h,018h,00ah,0cbh,019h,0adh,0c0h,079h,017h,04fh,013h,018h	; 4428   ..u.......y.O..
	defb 002h,0ddh,023h,01bh,008h,006h,0b2h,02eh,001h,0cdh,0e4h,005h,0d0h,03eh,0cbh,0b8h	; 4438  ..#..........>..
	defb 0cbh,015h,006h,0b0h,0d2h,0cbh,005h,07ch,0adh,067h,07ah,0b3h,020h,0d1h,07ch,0feh	; 4448  .......|.gz. .|.
	defb 001h,0c9h,0cdh,0e8h,005h,0d0h,03eh,016h,03dh,020h,0fdh,0a7h,004h,000h,0c8h,03eh	; 4458  ......>.= .....>
	defb 000h,0dbh,0a2h,02fh,0a9h,0e6h,080h,0cah,0eeh,005h,079h,02fh,04fh,0edh,05fh,0e6h	; 4468  .../......y/O._.
	defb 00fh,0d3h,099h,03eh,087h,0d3h,099h,037h,0c9h,01eh,013h,03eh,009h,0d3h,0abh,03eh	; 4478  ...>...7...>...>
	defb 001h,0d3h,099h,03eh,087h,0d3h,099h,0c9h,07fh,0ffh	; 4488  ...>......

; ======================================================================
; CODIGO 0x4492..0x44ae  (28 bytes)
; ======================================================================


redefine_y_vuelve_al_teclado:		; Las teclas nuevas valen para el teclado, asi que lo elige
	call redefine_las_teclas		;4492   ; seis
	ld a,000h		;4495   ; 0, para el mando, 0 teclado y 1 joystick
	ld (01000h),a		;4497   ; guarda el mando, 0 teclado y 1 joystick
	ret			;449a   ; fin de redefine_y_vuelve_al_teclado
mira_el_1_al_5:		; Las opciones del menu, un bit por cada una
	ld ix,044aeh		;449b   ; fila y bit del 1, 2, 3, 4 y 0
	push hl			;449f   ; guarda HL mientras llama a mira_las_cinco
	ld hl,044b8h		;44a0   ; un byte a cero
	ld (hl),000h		;44a3   ; 0, en un byte a cero
	ld e,000h		;44a5
	ld b,005h		;44a7
	call mira_las_cinco		;44a9   ; B parejas de fila y bit
	pop hl			;44ac   ; HL otra vez, como en 0x449F
	ret			;44ad   ; fin de mira_el_1_al_5

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Fila y bit del 1, 2, 3, 4 y 0
;   0x44ae..0x44b8  (10 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,010h,0f0h,001h	; 44ae  ..........

; ----------------------------------------------------------------------
; DATOS var_44B8: Un byte a cero
;   0x44b8..0x44b9  (1 bytes)
DATA_var_44B8:
	defb 000h	; 44b8

; ======================================================================
; CODIGO 0x44b9..0x45d0  (279 bytes)
; ======================================================================


redefine_las_teclas:		; Seis: pausa, fuego, arriba, abajo, izquierda y derecha
	call borra_media_pantalla		;44b9   ; los dos tercios de abajo
	call empieza_a_apuntar		;44bc   ; quita las marcas del teclado
	ld b,060h		;44bf
	ld c,040h		;44c1
	call casilla_a_vram		;44c3   ; de la linea B y la columna C, en puntos, a HL
	ld de,045d7h		;44c6
	call escribe_un_texto		;44c9   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;44cc   ; la apunta con su fila y su bit
	ld a,0f1h		;44cf
	ex af,af'			;44d1   ; guarda A en el otro juego: la tecla pulsada
	ld a,(0478ah)		;44d2   ; la tecla pulsada
	ld b,060h		;44d5
	ld c,0a0h		;44d7
	call casilla_a_vram		;44d9   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;44dc   ; 0x24?
	push af			;44de   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;44df   ; escribe el de las que no son una letra
	pop af			;44e2   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_1		;44e3   ; si: adelante, a 0x44E8: de la linea B y la columna C
	call una_letra		;44e5   ; sus ocho puntos y su color
redefine_las_teclas_1:
	ld b,070h		;44e8
	ld c,040h		;44ea
	call casilla_a_vram		;44ec   ; de la linea B y la columna C, en puntos, a HL
	ld de,045deh		;44ef
	call escribe_un_texto		;44f2   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;44f5   ; la apunta con su fila y su bit
	ld a,0f1h		;44f8
	ex af,af'			;44fa   ; recupera el A guardado: la tecla pulsada
	ld a,(0478ah)		;44fb   ; la tecla pulsada
	ld b,070h		;44fe
	ld c,0a0h		;4500
	call casilla_a_vram		;4502   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;4505   ; 0x24?
	push af			;4507   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;4508   ; escribe el de las que no son una letra
	pop af			;450b   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_2		;450c   ; si: adelante, a 0x4511: de la linea B y la columna C
	call una_letra		;450e   ; sus ocho puntos y su color
redefine_las_teclas_2:
	ld b,080h		;4511
	ld c,040h		;4513
	call casilla_a_vram		;4515   ; de la linea B y la columna C, en puntos, a HL
	ld de,045e6h		;4518
	call escribe_un_texto		;451b   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;451e   ; la apunta con su fila y su bit
	ld a,0f1h		;4521
	ex af,af'			;4523   ; guarda A en el otro juego: la tecla pulsada
	ld a,(0478ah)		;4524   ; la tecla pulsada
	ld b,080h		;4527
	ld c,0a0h		;4529
	call casilla_a_vram		;452b   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;452e   ; 0x24?
	push af			;4530   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;4531   ; escribe el de las que no son una letra
	pop af			;4534   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_3		;4535   ; si: adelante, a 0x453A: de la linea B y la columna C
	call una_letra		;4537   ; sus ocho puntos y su color
redefine_las_teclas_3:
	ld b,090h		;453a
	ld c,040h		;453c
	call casilla_a_vram		;453e   ; de la linea B y la columna C, en puntos, a HL
	ld de,045eeh		;4541
	call escribe_un_texto		;4544   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;4547   ; la apunta con su fila y su bit
	ld a,0f1h		;454a
	ex af,af'			;454c   ; recupera el A guardado: la tecla pulsada
	ld a,(0478ah)		;454d   ; la tecla pulsada
	ld b,090h		;4550   ; 144 vueltas
	ld c,0a0h		;4552
	call casilla_a_vram		;4554   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;4557   ; 0x24?
	push af			;4559   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;455a   ; escribe el de las que no son una letra
	pop af			;455d   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_4		;455e   ; si: adelante, a 0x4563: 160 vueltas
	call una_letra		;4560   ; sus ocho puntos y su color
redefine_las_teclas_4:
	ld b,0a0h		;4563   ; 160 vueltas
	ld c,040h		;4565
	call casilla_a_vram		;4567   ; de la linea B y la columna C, en puntos, a HL
	ld de,045f9h		;456a
	call escribe_un_texto		;456d   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;4570   ; la apunta con su fila y su bit
	ld a,0f1h		;4573
	ex af,af'			;4575   ; guarda A en el otro juego: la tecla pulsada
	ld a,(0478ah)		;4576   ; la tecla pulsada
	ld b,0a0h		;4579   ; 160 vueltas
	ld c,0a0h		;457b
	call casilla_a_vram		;457d   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;4580   ; 0x24?
	push af			;4582   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;4583   ; escribe el de las que no son una letra
	pop af			;4586   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_5		;4587   ; si: adelante, a 0x458C: 176 vueltas
	call una_letra		;4589   ; sus ocho puntos y su color
redefine_las_teclas_5:
	ld b,0b0h		;458c   ; 176 vueltas
	ld c,040h		;458e
	call casilla_a_vram		;4590   ; de la linea B y la columna C, en puntos, a HL
	ld de,045d0h		;4593   ; PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA
	call escribe_un_texto		;4596   ; el color, y letras hasta la que lleva el bit 7
	call pide_una_tecla		;4599   ; la apunta con su fila y su bit
	ld a,0f1h		;459c
	ex af,af'			;459e   ; recupera el A guardado: la tecla pulsada
	ld a,(0478ah)		;459f   ; la tecla pulsada
	ld b,0b0h		;45a2   ; 176 vueltas
	ld c,0a0h		;45a4
	call casilla_a_vram		;45a6   ; de la linea B y la columna C, en puntos, a HL
	cp 024h		;45a9   ; 0x24?
	push af			;45ab   ; guarda A y banderas mientras llama a nombre_de_una_tecla
	call c,nombre_de_una_tecla		;45ac   ; escribe el de las que no son una letra
	pop af			;45af   ; A y banderas otra vez: sus ocho puntos y su color
	jr c,redefine_las_teclas_6		;45b0   ; si: adelante, a 0x45B5: todas
	call una_letra		;45b2   ; sus ocho puntos y su color
redefine_las_teclas_6:
	call espera_que_suelten		;45b5   ; todas
	jp espera_una_tecla		;45b8   ; cualquiera
nombre_de_una_tecla:		; Escribe el de las que no son una letra
	ld d,000h		;45bb
	push hl			;45bd   ; guarda HL: el bucle lo gasta
	push bc			;45be   ; guarda BC: el bucle lo gasta
	ld b,a			;45bf
	ld hl,04624h		;45c0   ; cuantas letras, color y nombre
nombre_de_una_tecla_1:
	ld e,(hl)			;45c3   ; E, de cuantas letras, color y nombre
	inc e			;45c4   ; cuantas letras, color y nombre + 1
	inc e			;45c5   ; cuantas letras, color y nombre + 1
	add hl,de			;45c6   ; cuantas letras, color y nombre + DE
	djnz nombre_de_una_tecla_1		;45c7   ; repite desde 0x45C3, B vueltas
	ex de,hl			;45c9   ; HL pasa a DE: cuantas letras, color y nombre
	inc de			;45ca   ; DE al byte siguiente, para la proxima
	pop bc			;45cb   ; BC otra vez, como en 0x45BE
	pop hl			;45cc   ; HL otra vez, como en 0x45BD
	jp escribe_un_texto		;45cd   ; el color, y letras hasta la que lleva el bit 7

; ----------------------------------------------------------------------
; DATOS textos_de_redefinir: PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA y DERECHA
;   0x45d0..0x4602  (50 bytes)
DATA_textos_de_redefinir:
	defb 004h,050h,041h,055h,053h,041h,0a0h,002h,046h,055h,045h,047h,04fh,0a0h,005h,041h	; 45d0  .PAUSA..FUEGO..A
	defb 052h,052h,049h,042h,041h,0a0h,005h,041h,042h,041h,04ah,04fh,020h,0a0h,005h,049h	; 45e0  RRIBA..ABAJO ..I
	defb 05ah,051h,055h,049h,045h,052h,044h,041h,0a0h,005h,044h,045h,052h,045h,043h,048h	; 45f0  ZQUIERDA..DERECH
	defb 041h,0a0h	; 4600

; ----------------------------------------------------------------------
; DATOS nombres_del_spectrum: ESPACIO, S SHIFT, C SHIFT y ENTER; nadie los lee
;   0x4602..0x4624  (34 bytes)
DATA_nombres_del_spectrum:
	defb 047h,045h,053h,050h,041h,043h,049h,04fh,0a0h,047h,053h,020h,053h,048h,049h,046h	; 4602  GESPACIO.GS SHIF
	defb 054h,0a0h,047h,043h,020h,053h,048h,049h,046h,054h,0a0h,047h,045h,04eh,054h,045h	; 4612  T.GC SHIFT.GENTE
	defb 052h,0a0h	; 4622

; ----------------------------------------------------------------------
; DATOS nombres_de_las_teclas: Cuantas letras, color y nombre
;   0x4624..0x46ee  (202 bytes)
DATA_nombres_de_las_teclas:
	defb 001h,001h,001h,005h,047h,053h,048h,049h,046h,0d4h,004h,047h,043h,054h,052h,0cch	; 4624  ....GSHIF..GCTR.
	defb 005h,047h,047h,052h,041h,050h,0c8h,004h,047h,043h,041h,050h,0d3h,001h,047h,0a0h	; 4634  .GGRAP..GCAP..G.
	defb 003h,047h,046h,020h,0b1h,003h,047h,046h,020h,0b2h,003h,047h,046h,020h,0b3h,003h	; 4644  .GF ..GF ..GF ..
	defb 047h,046h,020h,0b4h,003h,047h,046h,020h,0b5h,006h,047h,045h,053h,043h,041h,050h	; 4654  GF ..GF ..GESCAP
	defb 0c5h,003h,047h,054h,041h,0c2h,004h,047h,053h,054h,04fh,0d0h,002h,047h,042h,0d3h	; 4664  ..GTA..GSTO..GB.
	defb 006h,047h,053h,045h,04ch,045h,043h,0d4h,005h,047h,045h,04eh,054h,045h,0d2h,007h	; 4674  .GSELEC..GENTE..
	defb 047h,045h,053h,050h,041h,043h,049h,0cfh,004h,047h,048h,04fh,04dh,0c5h,003h,047h	; 4684  GESPACI..GHOM..G
	defb 049h,04eh,0d3h,003h,047h,044h,045h,0cch,00bh,047h,043h,055h,052h,053h,04fh,052h	; 4694  IN..GDE..GCURSOR
	defb 020h,049h,05ah,051h,0a0h,00bh,047h,043h,055h,052h,053h,04fh,052h,020h,041h,052h	; 46a4   IZQ..GCURSOR AR
	defb 052h,0a0h,00bh,047h,043h,055h,052h,053h,04fh,052h,020h,041h,042h,04ah,0a0h,00bh	; 46b4  R..GCURSOR ABJ..
	defb 047h,043h,055h,052h,053h,04fh,052h,020h,044h,043h,048h,0a0h,001h,047h,0a0h,001h	; 46c4  GCURSOR DCH..G..
	defb 047h,0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h	; 46d4  G..G..G..G..G..G
	defb 0a0h,001h,047h,0a0h,001h,047h,0a0h,001h,047h,0a0h	; 46e4  ..G..G..G.

; ======================================================================
; CODIGO 0x46ee..0x4740  (82 bytes)
; ======================================================================


empieza_a_apuntar:		; Quita las marcas del teclado
	ld hl,01002h		;46ee
	ld (04788h),hl		;46f1   ; guarda donde se apunta la tecla
	ld hl,04740h		;46f4   ; las 72 teclas, por filas
	ld b,048h		;46f7   ; 72 vueltas
empieza_a_apuntar_1:
	res 7,(hl)		;46f9   ; quita el bit 7 de las 72 teclas, por filas
	inc hl			;46fb   ; HL al byte siguiente de las 72 teclas, por filas
	djnz empieza_a_apuntar_1		;46fc   ; repite desde 0x46F9, 72 vueltas
	ret			;46fe   ; fin de empieza_a_apuntar
pide_una_tecla:		; La apunta con su fila y su bit; si ya se ha usado, pide otra
	ld hl,(04788h)		;46ff   ; donde se apunta la tecla
	call espera_que_suelten		;4702   ; todas
pide_una_tecla_1:
	ld de,0f000h		;4705
pide_una_tecla_2:
	ld a,d			;4708
	out (0aah),a		;4709   ; que fila del teclado
	in a,(0a9h)		;470b   ; la fila del teclado
	ld b,008h		;470d   ; 8 vueltas
pide_una_tecla_3:
	rrca			;470f   ; A: gira a la derecha
	jr nc,pide_una_tecla_4		;4710   ; no: adelante, a 0x471D
	inc e			;4712
	djnz pide_una_tecla_3		;4713   ; repite desde 0x470F, 8 vueltas
	inc d			;4715
	ld a,d			;4716
	cp 0f9h		;4717   ; 0xF9?
	jr nz,pide_una_tecla_2		;4719   ; no: atras, a 0x4708: que fila del teclado
	jr pide_una_tecla_1		;471b   ; atras, a 0x4705: que fila del teclado
pide_una_tecla_4:
	ld a,000h		;471d   ; 0, para guardarlo donde apunta HL
	scf			;471f   ; acarreo: pide_una_tecla dice que no
pide_una_tecla_5:
	rra			;4720   ; 0, para guardarlo donde apunta HL: a la derecha: el bit 0 sale al acarreo
	djnz pide_una_tecla_5		;4721   ; repite desde 0x4720, B vueltas
	ld (hl),d			;4723
	inc hl			;4724   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;4725   ; lo guarda donde apunta HL
	inc hl			;4726   ; HL al byte siguiente, para la proxima
	push hl			;4727   ; guarda HL: hace falta para otra cosa (las 72 teclas, por filas)
	ld d,000h		;4728   ; D a cero: solo cuenta E
	ld hl,04740h		;472a   ; las 72 teclas, por filas
	add hl,de			;472d   ; las 72 teclas, por filas + DE
	ld a,(hl)			;472e   ; lee las 72 teclas, por filas
	bit 7,a		;472f   ; bit 7 de las 72 teclas, por filas?
	jr z,pide_una_tecla_6		;4731   ; no: adelante, a 0x4736: la tecla pulsada
	pop hl			;4733   ; HL otra vez, como en 0x4727
	jr pide_una_tecla		;4734   ; la apunta con su fila y su bit
pide_una_tecla_6:
	ld (0478ah),a		;4736   ; guarda la tecla pulsada
	set 7,(hl)		;4739   ; pone el bit 7 de las 72 teclas, por filas
	pop hl			;473b   ; saca HL, que se guardo antes de llegar aqui
	ld (04788h),hl		;473c   ; guarda donde se apunta la tecla
	ret			;473f   ; fin de pide_una_tecla

; ----------------------------------------------------------------------
; DATOS teclado: Las 72 teclas, por filas; con el bit 7, ya elegida
;   0x4740..0x4788  (72 bytes)
DATA_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; 4740  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 4750  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 4760  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 4770  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; 4780  ........

; ----------------------------------------------------------------------
; DATOS variables_4788: donde se apunta la tecla; la tecla pulsada
;   0x4788..0x478b  (3 bytes)
DATA_variables_4788:
	defb 000h,000h,000h	; 4788

; ======================================================================
; CODIGO 0x478b..0x47b6  (43 bytes)
; ======================================================================


musica_y_tecla:		; Pone la partitura la primera vez y espera una tecla
	ld a,(047b6h)		;478b   ; si la musica ya suena
	and a			;478e   ; es cero? (si la musica ya suena)
	jr nz,musica_y_tecla_1		;478f   ; no: adelante, a 0x47AB: si la musica ya suena
	call calla_las_voces		;4791   ; las tres, a una partitura vacia, y espera cinco cuadros
	xor a			;4794   ; A a cero, para busca una ficha sin partitura
	ld de,050f2h		;4795   ; la partitura, primera voz
	call toca_en_una_voz_libre		;4798   ; busca una ficha sin partitura
	ld a,001h		;479b
	ld de,0511dh		;479d   ; la partitura, segunda voz
	call toca_en_una_voz_libre		;47a0   ; busca una ficha sin partitura
	ld a,002h		;47a3
	ld de,05132h		;47a5   ; la partitura, tercera voz, y lo que queda detras
	call toca_en_una_voz_libre		;47a8   ; busca una ficha sin partitura
musica_y_tecla_1:
	ld a,001h		;47ab   ; 1, para si la musica ya suena
	ld (047b6h),a		;47ad   ; guarda si la musica ya suena
musica_y_tecla_2:
	call hay_alguna_tecla		;47b0   ; mira las nueve filas
	jr z,musica_y_tecla_2		;47b3   ; si: atras, a 0x47B0: mira las nueve filas
	ret			;47b5   ; fin de musica_y_tecla

; ----------------------------------------------------------------------
; DATOS var_47B6: Si la musica ya suena
;   0x47b6..0x47b7  (1 bytes)
DATA_var_47B6:
	defb 000h	; 47b6

; ======================================================================
; CODIGO 0x47b7..0x4bf5  (1086 bytes)
; ======================================================================


toca_en_una_voz_libre:		; Busca una ficha sin partitura; si no hay, la de la voz A
	push af			;47b7   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;47b8   ; guarda DE mientras llama a multiplica
	and 07fh		;47b9   ; A: solo los bits de 0x7F
	ld de,0002eh		;47bb
	call multiplica		;47be   ; HL = A por DE
	ld de,04ce0h		;47c1   ; las fichas de las voces
	add hl,de			;47c4   ; HL + las fichas de las voces
	push hl			;47c5   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;47c6   ; lee el byte que toca
	inc hl			;47c7   ; HL al byte siguiente, que es el que toca
	or (hl)			;47c8   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_2		;47c9   ; si: adelante, a 0x47DD
	ld d,003h		;47cb
	ld hl,04ce0h		;47cd   ; las fichas de las voces
	ld bc,0002eh		;47d0   ; 46: para sumarlo
toca_en_una_voz_libre_1:
	inc hl			;47d3   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;47d4   ; lee las fichas de las voces
	dec hl			;47d5   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;47d6   ; las fichas de las voces, junto con las fichas de las voces
	jr z,toca_en_una_voz_libre_3		;47d7   ; si: adelante, a 0x47E0
	add hl,bc			;47d9   ; las fichas de las voces + 46
	dec d			;47da
	jr nz,toca_en_una_voz_libre_1		;47db   ; no: atras, a 0x47D3
toca_en_una_voz_libre_2:
	pop hl			;47dd   ; HL otra vez, como en 0x47C5
	jr prepara_la_voz_1		;47de   ; adelante, a 0x47EF: 46 vueltas
toca_en_una_voz_libre_3:
	pop de			;47e0   ; DE otra vez, como en 0x47B8
	jr prepara_la_voz_1		;47e1   ; adelante, a 0x47EF: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;47e3   ; guarda A y banderas mientras llama a multiplica
	push de			;47e4   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;47e5
	call multiplica		;47e8   ; HL = A por DE
	ld de,04ce0h		;47eb   ; las fichas de las voces
	add hl,de			;47ee   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;47ef   ; guarda HL: el bucle lo gasta
	xor a			;47f0   ; A a cero, y sin acarreo
	ld b,02eh		;47f1   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;47f3   ; lo guarda donde apunta HL
	inc hl			;47f4   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;47f5   ; repite desde 0x47F3, 46 vueltas
	pop hl			;47f7   ; HL otra vez, como en 0x47EF
	pop de			;47f8   ; DE otra vez, como en 0x47E4
	ld (hl),e			;47f9
	inc hl			;47fa   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;47fb
	inc hl			;47fc   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;47fd
	inc hl			;47fe   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;47ff
	pop af			;4800   ; A y banderas otra vez, como en 0x47E3
	ret			;4801   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;4802   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;4803
	xor a			;4805   ; A a cero, y sin acarreo
	ld ix,04ce0h		;4806   ; las fichas de las voces
	ld de,04cd5h		;480a   ; la copia de los registros del PSG
	ld hl,04cddh		;480d   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;4810   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;4811   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;4812   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;4813   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (04cd3h),a		;4814   ; guarda que voz es
	ld a,(ix+004h)		;4817   ; lo que queda de la nota
	or (ix+005h)		;481a   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;481d   ; no: un cuadro menos de esta nota
	xor a			;4820   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;4821   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;4824   ; por donde va la partitura
	ld b,(ix+003h)		;4827   ; por donde va, byte alto
	ld a,b			;482a   ; BC es cero? (por donde va, byte alto)
	or c			;482b   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;482c   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;482f
	cp 080h		;4830   ; 0x80?
	jp c,es_una_nota		;4832   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;4835   ; A - 0x80
	ld hl,04cb5h		;4837   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;483a   ; HL, la palabra A de la tabla HL
	jp (hl)			;483d   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;483e   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;483f   ; HL, donde se guarda
	pop af			;4842   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;4843
	ld hl,04bf5h		;4844   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;4847   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;484a   ; guarda el periodo
	ld (ix+00bh),h		;484d   ; guarda el periodo, byte alto
	inc bc			;4850   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;4851   ; si hay tono o ruido
	call mezcla_del_canal		;4854   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;4857   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;485a   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;485e   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;4861   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;4865   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;4869   ; guarda por donde va la partitura
	ld (ix+003h),b		;486c   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;486f   ; la duracion de las notas
	ld h,(ix+007h)		;4872   ; la duracion, byte alto
	ld (ix+004h),l		;4875   ; guarda lo que queda de la nota
	ld (ix+005h),h		;4878   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;487b   ; lo que queda de la nota
	ld h,(ix+005h)		;487e   ; lo que queda, byte alto
	dec hl			;4881   ; HL, al byte de antes
	ld (ix+004h),l		;4882   ; guarda lo que queda de la nota
	ld (ix+005h),h		;4885   ; guarda lo que queda, byte alto
	push ix		;4888   ; IX pasa a IY
	pop iy		;488a   ; y ya esta en IY
	ld d,002h		;488c
	ld c,000h		;488e
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;4890   ; espera del volumen
	or a			;4893   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;4894   ; si: adelante, a 0x489D: escalones de volumen que quedan
	dec a			;4896   ; espera del volumen - 1
	ld (iy+00ch),a		;4897   ; guarda espera del volumen
	inc c			;489a
	jr paso_de_volumen_3		;489b   ; adelante, a 0x48BE: bit 0 de que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;489d   ; escalones de volumen que quedan
	or a			;48a0   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;48a1   ; si: adelante, a 0x48B9
	dec a			;48a3   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;48a4   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;48a7   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;48aa   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;48ad   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;48b0   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;48b3   ; guarda espera del volumen
	inc c			;48b6
	jr paso_de_volumen_3		;48b7   ; adelante, a 0x48BE: bit 0 de que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;48b9   ; IY al byte siguiente
	dec d			;48bb
	jr nz,paso_de_volumen		;48bc   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;48be
	or a			;48bf   ; A es cero?
	jr nz,paso_de_volumen_4		;48c0   ; no: adelante, a 0x48C9: espera del tono
	bit 0,(ix+02dh)		;48c2   ; bit 0 de que envolventes dan vueltas?
	call nz,arranca_el_volumen		;48c6   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;48c9   ; IX pasa a IY
	pop iy		;48cb   ; y ya esta en IY
	ld d,003h		;48cd
	ld c,000h		;48cf
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;48d1   ; espera del tono
	or a			;48d4   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;48d5   ; si: adelante, a 0x48DE: escalones de tono que quedan
	dec a			;48d7   ; espera del tono - 1
	ld (iy+010h),a		;48d8   ; guarda espera del tono
	inc c			;48db
	jr paso_de_tono_5		;48dc   ; adelante, a 0x4929: bit 1 de que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;48de   ; escalones de tono que quedan
	or a			;48e1   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;48e2   ; si: adelante, a 0x4924
	dec a			;48e4   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;48e5   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;48e8   ; lo que suma cada escalon de tono
	or a			;48eb   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;48ec   ; segun el signo, adelante
	ld a,(iy+01dh)		;48ef   ; lo que suma cada escalon de tono
	cpl			;48f2
	inc a			;48f3   ; lo que suma cada escalon de tono + 1
	ld e,a			;48f4   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;48f5   ; lo que suma la envolvente al periodo
	sub e			;48f8   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;48f9   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;48fc   ; lo que suma al periodo, byte alto
	sbc a,000h		;48ff   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;4901   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;4903   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;4906   ; adelante, a 0x491B: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;4908   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;490b   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;490e   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;4911   ; lo que suma al periodo, byte alto
	adc a,000h		;4914   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;4916   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;4918   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;491b   ; cuadros por escalon de tono
	ld (iy+010h),a		;491e   ; guarda espera del tono
	inc c			;4921
	jr paso_de_tono_5		;4922   ; adelante, a 0x4929: bit 1 de que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;4924   ; IY al byte siguiente
	dec d			;4926
	jr nz,paso_de_tono		;4927   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;4929
	or a			;492a   ; A es cero?
	jr nz,saca_la_voz		;492b   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;492d   ; bit 1 de que envolventes dan vueltas?
	call nz,arranca_el_tono		;4931   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;4934   ; BC otra vez: el volumen
	pop de			;4935   ; DE otra vez: el volumen
	pop hl			;4936   ; HL otra vez: el volumen
	ld a,(ix+009h)		;4937   ; el volumen
	add a,(ix+02ah)		;493a   ; lo que suma la envolvente al volumen
	and 00fh		;493d   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;493f   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;4940   ; el periodo
	add a,(ix+02bh)		;4943   ; lo que suma la envolvente al periodo
	ld (de),a			;4946   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;4947   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;4948   ; el periodo, byte alto
	adc a,(ix+02ch)		;494b   ; lo que suma al periodo, byte alto
	ld (de),a			;494e   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;494f   ; DE al byte siguiente, para la proxima
	push de			;4950   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;4951   ; 46: para sumarlo
	add ix,de		;4954   ; IX, 46 mas: a lo que sigue
	pop de			;4956   ; DE otra vez, como en 0x4950
	pop af			;4957   ; A y banderas otra vez, como en 0x4810
	inc a			;4958
	inc hl			;4959   ; HL al byte siguiente, para la proxima
	dec b			;495a
	jp nz,una_voz		;495b   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,04d6ah		;495e   ; las cuentas del ruido
	ld d,002h		;4962
	ld c,000h		;4964
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;4966   ; espera del ruido
	or a			;4969   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;496a   ; si: adelante, a 0x4973: escalones del ruido que quedan
	dec a			;496c   ; espera del ruido - 1
	ld (iy+000h),a		;496d   ; guarda espera del ruido
	inc c			;4970
	jr envolvente_del_ruido_3		;4971   ; adelante, a 0x4994: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;4973   ; escalones del ruido que quedan
	or a			;4976   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;4977   ; si: adelante, a 0x498F
	dec a			;4979   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;497a   ; guarda escalones del ruido que quedan
	ld a,(04d76h)		;497d   ; lo que suma su envolvente
	add a,(iy+006h)		;4980   ; lo que suma cada escalon de ruido
	ld (04d76h),a		;4983   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;4986   ; cuadros por escalon de ruido
	ld (iy+000h),a		;4989   ; guarda espera del ruido
	inc c			;498c
	jr envolvente_del_ruido_3		;498d   ; adelante, a 0x4994: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;498f   ; IY al byte siguiente
	dec d			;4991
	jr nz,envolvente_del_ruido		;4992   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;4994
	or a			;4995   ; A es cero?
	jr nz,envolvente_del_ruido_4		;4996   ; no: adelante, a 0x49A0: el ruido de base
	ld a,(04d74h)		;4998   ; que envolventes se repiten
	bit 2,a		;499b   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;499d   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(04d75h)		;49a0   ; el ruido de base
	ld e,a			;49a3   ; el ruido de base, a E
	ld a,(04d76h)		;49a4   ; lo que suma su envolvente
	add a,e			;49a7   ; lo que suma su envolvente + el ruido de base
	ld (04cdbh),a		;49a8   ; guarda el periodo del ruido
	call manda_al_psg		;49ab   ; los once primeros registros, de la copia al PSG
	pop af			;49ae   ; A y banderas otra vez, como en 0x4802
	ret			;49af   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;49b0   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;49b2
arranca_el_volumen_1:
	ld a,(ix+020h)		;49b4   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;49b7   ; guarda espera del volumen
	ld a,(ix+016h)		;49ba   ; cuantos escalones de volumen
	ld (ix+00eh),a		;49bd   ; guarda escalones de volumen que quedan
	inc ix		;49c0   ; IX al byte siguiente
	dec d			;49c2
	jr nz,arranca_el_volumen_1		;49c3   ; no: atras, a 0x49B4: cuadros por escalon de volumen
	pop ix		;49c5   ; IX otra vez, como en 0x49B0
	ret			;49c7   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;49c8
	push ix		;49ca   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;49cc   ; cuadros por escalon de tono
	ld (ix+010h),a		;49cf   ; guarda espera del tono
	ld a,(ix+018h)		;49d2   ; cuantos escalones de tono
	ld (ix+013h),a		;49d5   ; guarda escalones de tono que quedan
	inc ix		;49d8   ; IX al byte siguiente
	dec d			;49da
	jr nz,arranca_el_tono_1		;49db   ; no: atras, a 0x49CC: cuadros por escalon de tono
	pop ix		;49dd   ; IX otra vez, como en 0x49CA
	ret			;49df   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;49e0
	push iy		;49e2   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,04d6ah		;49e4   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;49e8   ; cuadros por escalon de ruido
	ld (iy+000h),a		;49eb   ; guarda espera del ruido
	ld a,(iy+004h)		;49ee   ; cuantos escalones de ruido
	ld (iy+002h),a		;49f1   ; guarda escalones del ruido que quedan
	inc iy		;49f4   ; IY al byte siguiente
	dec d			;49f6
	jr nz,arranca_el_ruido_1		;49f7   ; no: atras, a 0x49E8: cuadros por escalon de ruido
	pop iy		;49f9   ; IY otra vez, como en 0x49E2
	ret			;49fb   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;49fc   ; BC, uno mas
	ld a,(bc)			;49fd
	ld (ix+009h),a		;49fe   ; guarda el volumen
	inc bc			;4a01   ; BC, uno mas
	jp lee_la_partitura		;4a02   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;4a05   ; BC, uno mas
	ld a,(bc)			;4a06
	ld de,(04cd4h)		;4a07   ; el tempo
	ld d,000h		;4a0b
	call multiplica		;4a0d   ; HL = A por DE
	ld (ix+006h),l		;4a10   ; guarda la duracion de las notas
	ld (ix+007h),h		;4a13   ; guarda la duracion, byte alto
	inc bc			;4a16   ; BC, uno mas
	jp lee_la_partitura		;4a17   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;4a1a   ; BC, uno mas
	ld a,(bc)			;4a1b
	and 009h		;4a1c   ; A: solo los bits de 9
	ld (ix+008h),a		;4a1e   ; guarda si hay tono o ruido
	inc bc			;4a21   ; BC, uno mas
	jp lee_la_partitura		;4a22   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;4a25   ; IX pasa a HL
	pop hl			;4a27   ; y ya esta en HL
	xor a			;4a28   ; A a cero, y sin acarreo
	ld b,02eh		;4a29   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;4a2b   ; lo guarda donde apunta HL
	inc hl			;4a2c   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;4a2d   ; repite desde 0x4A2B, 46 vueltas: que voz es
	ld a,(04cd3h)		;4a2f   ; que voz es
	ld hl,04d77h		;4a32   ; que voz lleva el ruido
	xor (hl)			;4a35   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;4a36   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,04d6ah		;4a39   ; las cuentas del ruido
	ld de,04d6bh		;4a3c
	ld bc,0000ah		;4a3f   ; 10 bytes
	ld (hl),a			;4a42   ; lo guarda en las cuentas del ruido
	ldir		;4a43   ; copia las cuentas del ruido
	inc de			;4a45   ; DE al byte siguiente, que es el que toca
	ld (de),a			;4a46   ; lo guarda donde apunta DE
	jp saca_la_voz		;4a47   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;4a4a   ; BC, uno mas
	ld a,(bc)			;4a4b
	push bc			;4a4c   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;4a4d
	call multiplica		;4a50   ; HL = A por DE
	ld bc,00bb8h		;4a53
	push hl			;4a56   ; HL pasa a DE
	pop de			;4a57   ; y ya esta en DE
	call divide		;4a58   ; BC entre DE
	ld a,c			;4a5b
	ld (04cd4h),a		;4a5c   ; guarda el tempo
	pop bc			;4a5f   ; BC otra vez, como en 0x4A4C
	inc bc			;4a60   ; BC, uno mas
	jp lee_la_partitura		;4a61   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;4a64   ; BC, uno mas
	ld a,(bc)			;4a65
	push af			;4a66   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;4a67   ; A: solo los bits de 0x1F
	ld (04d75h),a		;4a69   ; guarda el ruido de base
	call arranca_el_ruido		;4a6c   ; carga las dos partes de la envolvente del ruido
	pop af			;4a6f   ; A y banderas otra vez: salta
	inc bc			;4a70   ; BC, uno mas
	or a			;4a71   ; sin acarreo
	jp m,lee_la_partitura		;4a72   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;4a75   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;4a78   ; BC, uno mas
	jp deja_la_partitura		;4a79   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; La partitura otra vez desde el comienzo
	ld c,(ix+000h)		;4a7c   ; el principio de la partitura
	ld b,(ix+001h)		;4a7f   ; el principio, byte alto
	ld (ix+002h),c		;4a82   ; guarda por donde va la partitura
	ld (ix+003h),b		;4a85   ; guarda por donde va, byte alto
	jp lee_la_partitura		;4a88   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;4a8b   ; BC, uno mas
	ld a,(bc)			;4a8c
	inc bc			;4a8d   ; BC, uno mas
	ld de,00000h		;4a8e
orden_ligadura_1:
	push af			;4a91   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;4a92
	push de			;4a93   ; guarda DE mientras llama a multiplica
	ld de,(04cd4h)		;4a94   ; el tempo
	ld d,000h		;4a98
	call multiplica		;4a9a   ; HL = A por DE
	pop de			;4a9d   ; DE otra vez, como en 0x4A93
	add hl,de			;4a9e   ; HL + DE
	ex de,hl			;4a9f   ; HL pasa a DE, y al reves
	inc bc			;4aa0   ; BC, uno mas
	pop af			;4aa1   ; A y banderas otra vez: la duracion de las notas
	dec a			;4aa2
	jr nz,orden_ligadura_1		;4aa3   ; no: atras, a 0x4A91: el tempo
	ld (ix+006h),l		;4aa5   ; guarda la duracion de las notas
	ld (ix+007h),h		;4aa8   ; guarda la duracion, byte alto
	jp lee_la_partitura		;4aab   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;4aae   ; BC, uno mas
	ld a,(bc)			;4aaf
	ld e,a			;4ab0
	or (ix+02dh)		;4ab1   ; que envolventes dan vueltas
	ld (ix+02dh),a		;4ab4   ; guarda que envolventes dan vueltas
	ld a,(04d74h)		;4ab7   ; que envolventes se repiten
	or e			;4aba   ; que envolventes se repiten, junto con E
	ld (04d74h),a		;4abb   ; guarda que envolventes se repiten
	inc bc			;4abe   ; BC, uno mas
	jp lee_la_partitura		;4abf   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;4ac2   ; BC, uno mas
	res 0,(ix+02dh)		;4ac3   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;4ac7   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;4acb
	ld de,0000fh		;4acc
	call multiplica		;4acf   ; HL = A por DE
	ld de,04d81h		;4ad2   ; seis, de quince bytes
	add hl,de			;4ad5   ; HL + seis, de quince bytes
	push ix		;4ad6   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;4ad8
orden_instrumento_1:
	ld a,(hl)			;4ada   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;4adb   ; guarda cuantos escalones de volumen
	inc hl			;4ade   ; HL al byte siguiente, para la proxima
	inc ix		;4adf   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;4ae1
	jp nz,orden_instrumento_1		;4ae2   ; no: atras, a 0x4ADA: cuantos escalones de volumen
	pop ix		;4ae5   ; IX otra vez: espera del volumen, a cero
	inc bc			;4ae7   ; BC, uno mas
	ld (ix+00ch),000h		;4ae8   ; espera del volumen, a cero
	ld (ix+00dh),000h		;4aec   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;4af0   ; espera del tono, a cero
	ld (ix+011h),000h		;4af4   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;4af8   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;4afc   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;4b00   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;4b04   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;4b08   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;4b0b   ; BC, uno mas
	ld a,(04d74h)		;4b0c   ; que envolventes se repiten
	res 2,a		;4b0f   ; quita el bit 2 de que envolventes se repiten
	ld (04d74h),a		;4b11   ; guarda que envolventes se repiten
	ld a,(bc)			;4b14
	ld de,00006h		;4b15
	call multiplica		;4b18   ; HL = A por DE
	ld de,04ddbh		;4b1b   ; dos, de seis bytes
	add hl,de			;4b1e   ; HL + dos, de seis bytes
	ld iy,04d6ah		;4b1f   ; las cuentas del ruido
	ld (iy+000h),000h		;4b23   ; espera del ruido, a cero
	ld (iy+001h),000h		;4b27   ; espera del ruido, parte 2, a cero
	ld d,006h		;4b2b
orden_instrumento_de_ruido_1:
	ld a,(hl)			;4b2d   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;4b2e   ; guarda cuantos escalones de ruido
	inc hl			;4b31   ; HL al byte siguiente, para la proxima
	inc iy		;4b32   ; IY al byte siguiente
	dec d			;4b34
	jr nz,orden_instrumento_de_ruido_1		;4b35   ; no: atras, a 0x4B2D: cuantos escalones de ruido
	xor a			;4b37   ; A a cero, para lo que suma su envolvente
	ld (04d76h),a		;4b38   ; guarda lo que suma su envolvente
	inc bc			;4b3b   ; BC, uno mas
	ld a,(04cd3h)		;4b3c   ; que voz es
	ld (04d77h),a		;4b3f   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;4b42   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;4b45   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;4b46
	ld e,a			;4b47
	ld d,009h		;4b48
	ld a,(04cd3h)		;4b4a   ; que voz es
mezcla_del_canal_1:
	dec a			;4b4d   ; que voz es - 1
	jp m,mezcla_del_canal_2		;4b4e   ; segun el signo, adelante
	scf			;4b51   ; acarreo: mezcla_del_canal dice que no
	rl e		;4b52   ; E: a la izquierda, con el acarreo
	sla d		;4b54   ; D: x 2
	jr mezcla_del_canal_1		;4b56   ; atras, a 0x4B4D
mezcla_del_canal_2:
	ld a,(04cdch)		;4b58   ; la mezcla de los canales
	or d			;4b5b   ; la mezcla de los canales, junto con D
	and e			;4b5c   ; la mezcla de los canales, solo lo comun con E
	ld (04cdch),a		;4b5d   ; guarda la mezcla de los canales
	pop de			;4b60   ; DE otra vez, como en 0x4B45
	ret			;4b61   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(04cd3h)		;4b62   ; que voz es
	inc bc			;4b65   ; BC, uno mas
	add a,a			;4b66   ; x 2: que voz es
	ld l,a			;4b67   ; que voz es + que voz es, a L
	ld h,000h		;4b68
	ld a,(bc)			;4b6a
	inc bc			;4b6b   ; BC, uno mas
	ld de,04d78h		;4b6c   ; por donde seguir en cada voz
	add hl,de			;4b6f   ; HL + por donde seguir en cada voz
	ld (hl),c			;4b70   ; guarda C en por donde seguir en cada voz
	inc hl			;4b71   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;4b72   ; guarda B en por donde seguir en cada voz
	ld hl,04de7h		;4b73   ; donde empieza cada una
	call elemento_de_la_tabla		;4b76   ; HL, la palabra A de la tabla HL
	ld b,h			;4b79
	ld c,l			;4b7a
	jp lee_la_partitura		;4b7b   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Sigue donde estaba antes de la frase
	ld a,(04cd3h)		;4b7e   ; que voz es
	add a,a			;4b81   ; x 2: que voz es
	ld l,a			;4b82   ; que voz es + que voz es, a L
	ld h,000h		;4b83
	ld de,04d78h		;4b85   ; por donde seguir en cada voz
	add hl,de			;4b88   ; HL + por donde seguir en cada voz
	ld c,(hl)			;4b89   ; C, byte bajo de la direccion leida
	inc hl			;4b8a   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;4b8b   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;4b8c   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;4b8f   ; BC, uno mas
	call transporte_de_la_voz		;4b90   ; HL, donde se guarda
	ld a,(bc)			;4b93
	inc bc			;4b94   ; BC, uno mas
	ld (hl),a			;4b95   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;4b96   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(04cd3h)		;4b99   ; que voz es
	ld l,a			;4b9c   ; que voz es, a L
	ld h,000h		;4b9d
	ld de,04d7eh		;4b9f   ; el transporte de cada voz
	add hl,de			;4ba2   ; HL + el transporte de cada voz
	ret			;4ba3   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;4ba4
	and a			;4ba7   ; mira si A es cero
	ret z			;4ba8   ; sale de multiplica si es cero
	push bc			;4ba9   ; guarda BC: el bucle lo gasta
	ld b,008h		;4baa   ; 8 vueltas
multiplica_1:
	srl a		;4bac   ; A: entre 2
	jr nc,multiplica_2		;4bae   ; no: adelante, a 0x4BB1
	add hl,de			;4bb0   ; HL + DE
multiplica_2:
	sla e		;4bb1   ; E: x 2
	rl d		;4bb3   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;4bb5   ; repite desde 0x4BAC, 8 vueltas
	pop bc			;4bb7   ; BC otra vez, como en 0x4BA9
	ret			;4bb8   ; fin de multiplica
divide:		; BC entre DE
	push af			;4bb9   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;4bba
	ld a,b			;4bbd
	ld b,010h		;4bbe   ; 16 vueltas
divide_1:
	rl c		;4bc0   ; C: a la izquierda, con el acarreo
	rla			;4bc2   ; A: a la izquierda, con el acarreo
	adc hl,hl		;4bc3   ; HL + HL
	sbc hl,de		;4bc5   ; HL - DE
	jr nc,divide_2		;4bc7   ; no: adelante, a 0x4BCA
	add hl,de			;4bc9   ; HL + DE
divide_2:
	ccf			;4bca   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;4bcb   ; repite desde 0x4BC0, 16 vueltas
	rl c		;4bcd   ; C: a la izquierda, con el acarreo
	rla			;4bcf   ; A: a la izquierda, con el acarreo
	ld b,a			;4bd0
	pop af			;4bd1   ; A y banderas otra vez, como en 0x4BB9
	ret			;4bd2   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;4bd3   ; guarda A y banderas: hace falta para otra cosa
	add a,a			;4bd4   ; de doble en doble, hasta por 2
	add a,l			;4bd5
	ld l,a			;4bd6
	jr nc,elemento_de_la_tabla_1		;4bd7   ; no: adelante, a 0x4BDA
	inc h			;4bd9
elemento_de_la_tabla_1:
	ld a,(hl)			;4bda   ; lee el byte que toca
	inc hl			;4bdb   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;4bdc
	ld l,a			;4bdd
	pop af			;4bde   ; A y banderas otra vez, como en 0x4BD3
	ret			;4bdf   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,04cd5h		;4be0   ; la copia de los registros del PSG
	ld a,000h		;4be3
	ld d,00bh		;4be5
manda_al_psg_1:
	push af			;4be7   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;4be8   ; C, de la copia de los registros del PSG
	out (0a0h),a		;4be9   ; elige el registro del PSG
	ld a,c			;4beb   ; la copia de los registros del PSG, a A
	out (0a1h),a		;4bec   ; su valor
	pop af			;4bee   ; A y banderas otra vez, como en 0x4BE7
	inc a			;4bef
	inc hl			;4bf0   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;4bf1
	jr nz,manda_al_psg_1		;4bf2   ; no: atras, a 0x4BE7: elige el registro del PSG
	ret			;4bf4   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x4bf5..0x4cb5  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; 4bf5  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; 4c05  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; 4c15  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; 4c25  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; 4c35  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; 4c45  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; 4c55  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; 4c65  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; 4c75  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; 4c85  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; 4c95  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; 4ca5  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x4cb5..0x4cd3  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 0fch,049h,01ah,04ah,07ch,04ah,005h,04ah,078h,04ah,04ah,04ah,08bh,04ah,0c2h,04ah	; 4cb5  .I.J|J.JxJJJ.J.J
	defb 064h,04ah,00bh,04bh,0aeh,04ah,025h,04ah,062h,04bh,07eh,04bh,08fh,04bh	; 4cc5  dJ.K.J%JbK~K.K

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG, las tres fichas de 46 bytes y las cuentas del ruido
;   0x4cd3..0x4d81  (174 bytes)
DATA_estado_de_la_musica:
	defb 0b9h,010h,000h,0bfh,0f4h,000h,001h,07fh,0e4h,000h,034h,0bfh,0f2h,001h,012h,0ffh	; 4cd3  ..........4.....
	defb 0b0h,040h,005h,0ffh,060h,000h,02bh,0ffh,0a0h,004h,017h,0ffh,060h,010h,02ah,0ffh	; 4ce3  .@..`.+.....`.*.
	defb 050h,000h,017h,0ffh,0d8h,000h,0afh,0ffh,080h,004h,05fh,0ffh,080h,00dh,02fh,0ffh	; 4cf3  P........._.../.
	defb 080h,080h,05fh,0ffh,000h,080h,0bfh,0ffh,000h,011h,07fh,0ffh,020h,002h,0bfh,0ffh	; 4d03  .._......... ...
	defb 000h,001h,07fh,0ffh,000h,004h,0ffh,0ffh,000h,041h,07fh,0ffh,000h,00ah,0ffh,0ffh	; 4d13  .........A......
	defb 004h,015h,0ffh,0ffh,000h,00bh,0ffh,0ffh,030h,038h,038h,038h,038h,038h,038h,078h	; 4d23  ........0888888x
	defb 038h,038h,038h,078h,038h,038h,078h,078h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d33  888x88xx........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d73  ..............

; ----------------------------------------------------------------------
; DATOS instrumentos: Seis, de quince bytes
;   0x4d81..0x4ddb  (90 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 4d81  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,001h,000h,000h,000h,000h,006h,000h	; 4d91  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; 4da1  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 4db1  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 4dc1  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h	; 4dd1  ..........

; ----------------------------------------------------------------------
; DATOS ruidos: Dos, de seis bytes
;   0x4ddb..0x4de7  (12 bytes)
DATA_ruidos:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 4ddb  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una; de la 14 en adelante, la
;   primera
;   0x4de7..0x4e11  (42 bytes)
DATA_frases_de_la_musica:
	defb 011h,04eh,04bh,04eh,098h,04eh,019h,04fh,0bbh,04fh,0f5h,04fh,014h,050h,03bh,050h	; 4de7  .NKN.N.O.O.O.P;P
	defb 064h,050h,09bh,050h,0b6h,050h,011h,04eh,025h,04eh,0d3h,050h,011h,04eh,011h,04eh	; 4df7  dP.P.P.N%N.P.N.N
	defb 011h,04eh,011h,04eh,011h,04eh,011h,04eh,011h,04eh	; 4e07  .N.N.N.N.N

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Las frases
;   0x4e11..0x50f2  (737 bytes)
DATA_notas_de_las_frases:
	defb 087h,000h,080h,00fh,081h,001h,083h,018h,000h,087h,001h,081h,008h,080h,00ch,089h	; 4e11  ................
	defb 000h,088h,000h,08dh,08eh,00ch,087h,002h,081h,001h,080h,00dh,083h,003h,081h,009h	; 4e21  ................
	defb 01ch,01ch,083h,006h,083h,006h,01ch,081h,001h,01ch,01ch,083h,00ch,081h,009h,013h	; 4e31  ................
	defb 081h,001h,083h,006h,013h,013h,08dh,08eh,000h,08dh,087h,001h,08ah,000h,081h,001h	; 4e41  ................
	defb 080h,00fh,083h,018h,015h,083h,012h,021h,083h,00ch,01fh,083h,006h,01fh,083h,00ch	; 4e51  .......!........
	defb 01ch,01ah,018h,083h,018h,011h,083h,012h,01dh,083h,00ch,01fh,083h,006h,01fh,083h	; 4e61  ................
	defb 00ch,01ch,01fh,021h,083h,018h,015h,083h,012h,021h,083h,00ch,01fh,083h,006h,01fh	; 4e71  ...!.....!......
	defb 083h,00ch,01ch,01ah,018h,011h,018h,01dh,083h,006h,024h,083h,00ch,013h,083h,006h	; 4e81  ..........$.....
	defb 013h,083h,00ch,01ah,01fh,026h,08dh,087h,001h,08ah,000h,081h,001h,080h,00eh,083h	; 4e91  .....&..........
	defb 001h,021h,024h,028h,083h,009h,084h,083h,001h,021h,024h,028h,083h,009h,084h,083h	; 4ea1  .!$(.....!$(....
	defb 001h,01fh,024h,028h,083h,00fh,084h,083h,001h,021h,024h,028h,083h,003h,084h,083h	; 4eb1  ..$(.....!$(....
	defb 001h,021h,024h,028h,083h,009h,084h,083h,001h,021h,024h,028h,083h,009h,084h,083h	; 4ec1  .!$(.....!$(....
	defb 001h,01fh,024h,028h,083h,015h,084h,083h,001h,021h,024h,029h,083h,009h,084h,083h	; 4ed1  ..$(.....!$)....
	defb 001h,021h,024h,029h,083h,009h,084h,083h,001h,021h,026h,029h,083h,003h,084h,083h	; 4ee1  .!$).....!&)....
	defb 001h,021h,026h,029h,083h,009h,084h,083h,001h,021h,024h,029h,083h,003h,084h,083h	; 4ef1  .!&).....!$)....
	defb 001h,023h,026h,02bh,083h,009h,084h,083h,001h,023h,026h,02bh,083h,009h,084h,083h	; 4f01  .#&+.....#&+....
	defb 001h,023h,028h,02bh,083h,015h,084h,08dh,080h,00ah,087h,004h,08ah,002h,081h,001h	; 4f11  .#(+............
	defb 083h,00ch,021h,087h,003h,08ah,000h,081h,001h,083h,006h,024h,084h,023h,084h,021h	; 4f21  ..!........$.#.!
	defb 087h,004h,08ah,002h,081h,001h,083h,00ch,01ch,083h,02ah,084h,083h,00ch,01dh,087h	; 4f31  ..........*.....
	defb 003h,08ah,000h,081h,001h,083h,006h,021h,084h,024h,084h,028h,083h,00ch,026h,083h	; 4f41  .......!.$.(..&.
	defb 006h,024h,084h,087h,004h,08ah,002h,081h,001h,083h,01eh,023h,087h,004h,08ah,002h	; 4f51  .$.........#....
	defb 081h,001h,083h,00ch,021h,087h,003h,08ah,000h,081h,001h,083h,006h,024h,084h,023h	; 4f61  ....!........$.#
	defb 084h,021h,087h,004h,08ah,002h,081h,001h,083h,00ch,01ch,083h,02ah,084h,083h,00ch	; 4f71  .!..........*...
	defb 01dh,087h,003h,08ah,000h,081h,001h,083h,006h,021h,084h,024h,084h,028h,087h,004h	; 4f81  .........!.$.(..
	defb 08ah,002h,081h,001h,083h,01eh,026h,087h,000h,080h,00ch,08ah,000h,081h,001h,083h	; 4f91  ......&.........
	defb 001h,02bh,02ah,029h,028h,027h,026h,025h,024h,023h,022h,021h,020h,01fh,01eh,01dh	; 4fa1  .+*)('&%$#"! ...
	defb 01ch,01bh,01ah,019h,018h,017h,016h,015h,014h,08dh,087h,003h,08ah,000h,081h,001h	; 4fb1  ................
	defb 080h,00ah,083h,006h,084h,084h,08eh,018h,02dh,084h,087h,004h,08ah,002h,081h,001h	; 4fc1  ........-.......
	defb 083h,012h,02dh,087h,003h,08ah,000h,081h,001h,083h,006h,02bh,02dh,02bh,028h,084h	; 4fd1  ..-........+-+(.
	defb 087h,004h,08ah,002h,081h,001h,083h,00ch,028h,087h,003h,08ah,000h,081h,001h,083h	; 4fe1  ........(.......
	defb 006h,024h,084h,08dh,087h,004h,08ah,002h,081h,001h,083h,012h,026h,087h,003h,08ah	; 4ff1  .$..........&...
	defb 000h,081h,001h,083h,006h,026h,084h,084h,024h,084h,026h,024h,021h,084h,026h,024h	; 5001  .....&..$.&$!.&$
	defb 021h,021h,08dh,087h,004h,08ah,002h,081h,001h,083h,012h,026h,087h,003h,08ah,000h	; 5011  !!.........&....
	defb 081h,001h,083h,006h,024h,084h,026h,084h,027h,087h,000h,08ah,000h,081h,001h,080h	; 5021  ....$.&.'.......
	defb 00fh,028h,084h,028h,084h,02bh,084h,028h,02dh,08dh,087h,003h,08ah,000h,081h,001h	; 5031  .(.(.+.(-.......
	defb 080h,00ah,083h,006h,084h,084h,024h,084h,023h,087h,004h,08ah,002h,081h,001h,083h	; 5041  ......$.#.......
	defb 012h,021h,087h,003h,08ah,000h,081h,001h,083h,006h,024h,084h,023h,021h,084h,084h	; 5051  .!........$.#!..
	defb 01fh,020h,08dh,087h,003h,08ah,000h,081h,001h,083h,006h,021h,084h,028h,084h,087h	; 5061  . .........!.(..
	defb 004h,08ah,002h,081h,001h,083h,00ch,026h,087h,003h,08ah,000h,081h,001h,083h,006h	; 5071  .......&........
	defb 024h,026h,084h,024h,084h,021h,087h,004h,08ah,002h,081h,001h,083h,00ch,026h,087h	; 5081  $&.$.!........&.
	defb 003h,08ah,000h,081h,001h,083h,006h,028h,084h,08dh,087h,000h,08ah,000h,081h,001h	; 5091  .......(........
	defb 080h,00fh,083h,006h,021h,026h,022h,027h,023h,028h,02bh,02dh,084h,084h,084h,084h	; 50a1  ....!&"'#(+-....
	defb 021h,084h,084h,084h,08dh,087h,005h,089h,001h,080h,00fh,08ah,000h,081h,008h,088h	; 50b1  !...............
	defb 050h,050h,050h,050h,088h,051h,051h,051h,051h,050h,084h,050h,084h,050h,050h,084h	; 50c1  PPPP.QQQQP.P.PP.
	defb 084h,08dh,087h,000h,080h,00fh,081h,001h,083h,006h,00ch,00ch,083h,00ch,00ch,087h	; 50d1  ................
	defb 001h,081h,008h,080h,00ch,089h,000h,088h,000h,087h,000h,080h,00fh,081h,001h,00ch	; 50e1  ................
	defb 08dh	; 50f1

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0x50f2..0x511d  (43 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,003h,083h,0c0h,084h,084h,08ch,001h,08ch,001h,08ch,001h,08ch,001h	; 50f2  .d..............
	defb 08eh,00fh,08ch,001h,08ch,002h,08ch,002h,08ch,001h,08ch,002h,08ch,002h,08ch,002h	; 5102  ................
	defb 08ch,002h,08eh,01bh,08ch,003h,08eh,027h,08ch,003h,082h	; 5112  .......'...

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0x511d..0x5132  (21 bytes)
DATA_musica_voz_2:
	defb 085h,064h,08eh,000h,08ch,000h,08ch,00dh,08ch,00dh,08ch,00dh,08ch,000h,08ch,00dh	; 511d  .d..............
	defb 08ch,000h,08ch,00ch,082h	; 512d

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz, y lo que queda detras
;   0x5132..0x525c  (298 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,00fh,083h,0c0h,084h,084h,084h,084h,08ch,001h,08eh,016h,08ch,001h	; 5132  .d..............
	defb 08eh,00fh,08ch,002h,08ch,002h,08ch,002h,08ch,002h,08eh,01bh,08ch,003h,08ch,003h	; 5142  ................
	defb 08ch,001h,08eh,016h,08ch,001h,08eh,00fh,08ch,003h,08eh,01bh,08ch,003h,082h,085h	; 5152  ................
	defb 064h,081h,008h,080h,00eh,087h,00dh,083h,001h,028h,080h,00fh,081h,001h,083h,014h	; 5162  d........(......
	defb 01eh,081h,008h,083h,001h,028h,08bh,085h,064h,083h,00ah,081h,001h,080h,007h,087h	; 5172  .....(..d.......
	defb 008h,04bh,08bh,085h,064h,083h,00ah,081h,008h,080h,00ah,089h,000h,088h,046h,08bh	; 5182  .K..d.........F.
	defb 085h,064h,081h,009h,087h,00dh,080h,00ch,083h,001h,019h,081h,001h,083h,002h,01eh	; 5192  .d..............
	defb 08bh,085h,064h,081h,001h,080h,006h,087h,00fh,08ah,002h,08eh,000h,083h,00ch,046h	; 51a2  ..d............F
	defb 082h,085h,064h,083h,001h,081h,008h,080h,00fh,088h,019h,083h,00ah,080h,00ah,087h	; 51b2  ..d.............
	defb 000h,088h,01fh,08eh,000h,085h,064h,083h,004h,081h,001h,080h,00eh,087h,00eh,018h	; 51c2  ......d.........
	defb 08bh,085h,064h,08eh,007h,08ch,00bh,08bh,085h,064h,08eh,000h,08ch,00bh,08bh,085h	; 51d2  ..d......d......
	defb 064h,08eh,000h,08ch,000h,08ch,00ch,08bh,085h,064h,081h,001h,080h,00dh,087h,000h	; 51e2  d........d......
	defb 083h,008h,08eh,030h,007h,083h,004h,004h,009h,083h,008h,007h,004h,083h,004h,007h	; 51f2  ...0............
	defb 007h,004h,009h,083h,008h,007h,004h,08bh,085h,064h,081h,001h,080h,00dh,087h,000h	; 5202  .........d......
	defb 083h,004h,08eh,00ch,00ch,013h,018h,010h,000h,007h,00ch,010h,000h,00ch,013h,007h	; 5212  ................
	defb 000h,007h,00ch,084h,08bh,085h,064h,081h,001h,087h,00ch,083h,00ah,080h,002h,03ch	; 5222  ......d........<
	defb 08bh,085h,064h,083h,001h,081h,001h,080h,00ch,087h,00dh,032h,03ch,046h,08bh,085h	; 5232  ..d........2<F..
	defb 064h,083h,002h,081h,001h,080h,00eh,087h,007h,023h,084h,028h,084h,02ch,084h,083h	; 5242  d........#.(.,..
	defb 008h,02fh,083h,002h,028h,084h,083h,010h,02fh,08bh	; 5252  ./..(.../.

; ======================================================================
; CODIGO 0x525c..0x527a  (30 bytes)
; ======================================================================


calla_las_voces:		; Las tres, a una partitura vacia, y espera cinco cuadros
	ld de,00000h		;525c
	xor a			;525f   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;5260   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;5263
	ld a,001h		;5266
	call prepara_la_voz		;5268   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;526b
	ld a,002h		;526e
	call prepara_la_voz		;5270   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;5273   ; vuelven las interrupciones, y con ellas la musica
	halt			;5274
	halt			;5275
	halt			;5276
	halt			;5277
	halt			;5278
	ret			;5279   ; fin de calla_las_voces

; ----------------------------------------------------------------------
; DATOS hueco_527A: A cero, hasta el final del bloque
;   0x527a..0x52cc  (82 bytes)
DATA_hueco_527A:
	defb 0fbh,0c9h,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh	; 527a  .........W......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 528a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 529a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52ba  ................
	defb 0ffh,038h	; 52ca
