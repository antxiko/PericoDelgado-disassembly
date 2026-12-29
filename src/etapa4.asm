; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - llegada a meta
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01060


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l1800h:	equ 0x01800

; ======================================================================
; CODIGO 0x1060..0x10bc  (92 bytes)
; ======================================================================


entra:		; Aqui salta el que lee la cinta
	jp prepara_la_etapa		;1060   ; la pantalla y la interrupcion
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
	jp c,entra		;10b7   ; si: aqui salta el que lee la cinta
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


pon_la_interrupcion:		; En 0x0038
	xor a			;10f9   ; A a cero, para si los relojes estan en marcha
	ld (0163bh),a		;10fa   ; guarda si los relojes estan en marcha
	ld a,0c3h		;10fd
	ld hl,interrupcion		;10ff   ; la rutina: los relojes, el pedaleo y la figura
	ld (00038h),a		;1102
	ld (00039h),hl		;1105
	im 1		;1108
	ei			;110a   ; vuelven las interrupciones, y con ellas los relojes
	ret			;110b   ; fin de pon_la_interrupcion
interrupcion:		; Los relojes, el pedaleo y la figura
	di			;110c   ; sin interrupciones mientras: al VDP
	push af			;110d   ; guarda A y banderas mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	in a,(099h)		;110e   ; al VDP
	and a			;1110   ; es cero? (al VDP)
	jp p,interrupcion_1		;1111   ; segun el signo, adelante
	push hl			;1114   ; guarda HL mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push de			;1115   ; guarda DE mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push bc			;1116   ; guarda BC mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	exx			;1117   ; cambia al otro juego de registros
	ex af,af'			;1118   ; guarda A en el otro juego
	push af			;1119   ; guarda A y banderas mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push hl			;111a   ; guarda HL mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push de			;111b   ; guarda DE mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push bc			;111c   ; guarda BC mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push ix		;111d   ; guarda IX mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	push iy		;111f   ; guarda IY mientras llama a cuenta_las_pulsaciones y ensenia_si_toca
	call cuenta_las_pulsaciones		;1121   ; del fuego
	call ensenia_si_toca		;1124   ; si la vista nueva esta lista, a la pantalla
	call mueve_los_relojes		;1127   ; el parcial y el total, si la carrera esta en marcha
	pop iy		;112a   ; IY otra vez, como en 0x111F
	pop ix		;112c   ; IX otra vez, como en 0x111D
	pop bc			;112e   ; BC otra vez, como en 0x111C
	pop de			;112f   ; DE otra vez, como en 0x111B
	pop hl			;1130   ; HL otra vez, como en 0x111A
	pop af			;1131   ; A y banderas otra vez, como en 0x1119
	ex af,af'			;1132   ; recupera el A guardado
	exx			;1133   ; vuelve a los de antes: al VDP
	pop bc			;1134   ; BC otra vez: al VDP
	pop de			;1135   ; DE otra vez: al VDP
	pop hl			;1136   ; HL otra vez: al VDP
	in a,(099h)		;1137   ; al VDP
	ld a,(01145h)		;1139   ; pantalla encendida, con interrupcion y sprites de 16 por 16
	out (099h),a		;113c   ; al VDP
	ld a,081h		;113e
	out (099h),a		;1140   ; al VDP
interrupcion_1:
	pop af			;1142   ; A y banderas otra vez, como en 0x110D
	ei			;1143   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1144   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS valor_del_registro_1: Pantalla encendida, con interrupcion y sprites
;   de 16 por 16
;   0x1145..0x1146  (1 bytes)
DATA_valor_del_registro_1:
	defb 0e2h	; 1145

; ======================================================================
; CODIGO 0x1146..0x114d  (7 bytes)
; ======================================================================


valor_al_registro_7:		; El color del borde
	out (099h),a		;1146   ; al VDP
	ld a,087h		;1148
	out (099h),a		;114a   ; al VDP
	ret			;114c   ; fin de valor_al_registro_7

; ----------------------------------------------------------------------
; DATOS sonidos_que_no_suenan: Se apuntan, y nadie los lee
;   0x114d..0x114f  (2 bytes)
DATA_sonidos_que_no_suenan:
	defb 000h,000h	; 114d

; ======================================================================
; CODIGO 0x114f..0x129c  (333 bytes)
; ======================================================================


ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(08e8eh)		;114f   ; lo pone a 1 la vuelta de la carrera cuando acaba de pintar
	ld b,a			;1152   ; si la vista esta hecha, a B
	xor a			;1153   ; A a cero, para si la vista esta hecha
	ld (08e8eh),a		;1154   ; guarda si la vista esta hecha
	inc a			;1157
	cp b			;1158   ; A, contra si la vista esta hecha
	jr nz,ensenia_si_toca_1		;1159   ; no: adelante, a 0x1161
	call vista_a_la_vram		;115b   ; tres tercios
	xor a			;115e   ; A a cero, y sin acarreo
	out (0ffh),a		;115f   ; un puerto que aqui no es nada: en el Spectrum, 0xFE es el borde
ensenia_si_toca_1:
	ret			;1161   ; fin de ensenia_si_toca
ensenia_si_toca_2:
	inc l			;1162
	ld a,l			;1163
	and 03fh		;1164   ; A: solo los bits de 0x3F
	ret nz			;1166   ; sale de ensenia_si_toca si no es cero
	ld a,l			;1167
	sub 040h		;1168   ; A - 0x40
	ld l,a			;116a
	ld a,h			;116b
	add a,008h		;116c   ; A + 8
	ld h,a			;116e
	ret			;116f   ; fin de ensenia_si_toca
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1170   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1171
	and 0f8h		;1172   ; A: solo los bits de 0xF8
	ld l,a			;1174
	ld h,000h		;1175   ; H a cero, para multiplicar solo L
	add hl,hl			;1177   ; HL x 2, y quedan 2
	add hl,hl			;1178   ; HL x 2, y quedan 1
	add hl,hl			;1179   ; HL x 2, y ya esta
	ld a,b			;117a
	and 03fh		;117b   ; A: solo los bits de 0x3F
	or l			;117d
	ld l,a			;117e
	ld a,b			;117f
	and 0c0h		;1180   ; A: solo los bits de 0xC0
	rrca			;1182   ; A: gira a la derecha
	rrca			;1183   ; A: gira a la derecha
	rrca			;1184   ; A: gira a la derecha
	or h			;1185   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1186
	pop af			;1187   ; A y banderas otra vez, como en 0x1170
	ret			;1188   ; fin de casilla_a_vram
sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ld a,c			;1189
	and 0f8h		;118a   ; A: solo los bits de 0xF8
	rrca			;118c   ; A: gira a la derecha
	rrca			;118d   ; A: gira a la derecha
	rrca			;118e   ; A: gira a la derecha
	ld l,b			;118f
	ld h,000h		;1190   ; H a cero, para multiplicar solo L
	add hl,hl			;1192   ; HL x 2, y quedan 1
	add hl,hl			;1193   ; HL x 2, y ya esta
	push hl			;1194   ; guarda HL, que saldra en BC
	add hl,hl			;1195   ; HL x 2, y ya esta
	push hl			;1196   ; guarda HL, que saldra en BC
	add hl,hl			;1197   ; HL x 2, y ya esta
	pop bc			;1198   ; BC, con lo que habia en HL
	add hl,bc			;1199   ; HL + BC
	pop bc			;119a   ; BC, con lo que habia en HL
	add hl,bc			;119b   ; HL + BC
	ld c,a			;119c
	ld a,(08e7fh)		;119d   ; la esquina de la vista
	and 003h		;11a0   ; la esquina de la vista: solo los bits de 3
	add a,c			;11a2   ; la esquina de la vista + C
	add a,l			;11a3
	ld l,a			;11a4
	ld a,h			;11a5
	adc a,093h		;11a6   ; A + 0x93, con el acarreo
	ld h,a			;11a8
	ret			;11a9   ; fin de sitio_en_la_vista
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	di			;11aa   ; sin interrupciones mientras: de la linea B y la columna C, en puntos, a HL
	push hl			;11ab   ; guarda HL, que saldra en DE
	call casilla_a_vram		;11ac   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;11af
	ld c,e			;11b0
	add a,a			;11b1   ; de doble en doble, hasta por 8
	add a,a			;11b2   ; de doble en doble, hasta por 8
	add a,a			;11b3   ; de doble en doble, hasta por 8
	ld b,a			;11b4
	pop de			;11b5   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;11b6   ; guarda BC mientras llama a un_byte_a_vram
	push hl			;11b7   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;11b8   ; 0 vueltas
ensenia_un_dibujo_2:
	push bc			;11ba   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;11bb   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;11bc   ; A, en HL
	ld c,040h		;11bf
	add hl,bc			;11c1   ; HL + BC
	inc de			;11c2   ; DE al byte siguiente, para la proxima
	pop bc			;11c3   ; BC otra vez, como en 0x11BA
	dec c			;11c4
	jp nz,ensenia_un_dibujo_2		;11c5   ; no: atras, a 0x11BA: A, en HL
	pop hl			;11c8   ; HL otra vez, como en 0x11B7
	call ensenia_si_toca_2		;11c9   ; atras, a 0x1162
	pop bc			;11cc   ; BC otra vez, como en 0x11B6
	djnz ensenia_un_dibujo_1		;11cd   ; repite desde 0x11B6, B vueltas: 0 vueltas
	ret			;11cf   ; fin de ensenia_un_dibujo
escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;11d0   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;11d3   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
escribe_en_grande_1:
	ld a,(ix+000h)		;11d4   ; la cifra, o el final
	inc ix		;11d7   ; IX al byte siguiente
	cp 0ffh		;11d9   ; es 0xFF? (la cifra, o el final)
	ret z			;11db   ; sale de escribe_en_grande si es igual (la cifra, o el final)
	push de			;11dc   ; guarda DE, que saldra en HL
	ld l,a			;11dd   ; la cifra, o el final, a L
	ld h,000h		;11de   ; H a cero, para multiplicar solo L
	ld bc,013cch		;11e0
	sub 010h		;11e3   ; la cifra, o el final - 0x10
	ld l,a			;11e5   ; la cifra, o el final, a L
	add hl,hl			;11e6   ; HL x 2, y quedan 3
	add hl,hl			;11e7   ; HL x 2, y quedan 2
	add hl,hl			;11e8   ; HL x 2, y quedan 1
	add hl,hl			;11e9   ; HL x 2, y ya esta
	dec h			;11ea   ; H a cero, para multiplicar solo L - 1
	dec h			;11eb   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;11ec   ; HL + del 0 al 9 y los dos puntos, de 8 por 16
	ld bc,00010h		;11ed
	call copia_a_vram		;11f0   ; BC bytes de HL a DE
	pop hl			;11f3   ; HL, con lo que habia en DE
	ld bc,00040h		;11f4   ; 64: para sumarlo
	add hl,bc			;11f7   ; HL + 64
	ex de,hl			;11f8   ; HL pasa a DE, y al reves
	jr escribe_en_grande_1		;11f9   ; atras, a 0x11D4: la cifra, o el final
mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;11fb   ; el mando, 0 teclado y 1 joystick
	and a			;11fe   ; es cero? (el mando, 0 teclado y 1 joystick)
	jr z,mira_el_teclado		;11ff   ; si: las cinco teclas elegidas
	jp mira_el_joystick		;1201   ; el registro 14 del PSG, con los bits en el mismo orden que las teclas
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;1204
	ld e,000h		;1208
	ld b,005h		;120a   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;120c   ; Z si esta pulsada
	jr nz,mira_las_cinco_1		;120f   ; no: adelante, a 0x1217
	scf			;1211   ; acarreo: mira_las_cinco dice que no
	rl e		;1212   ; E: a la izquierda, con el acarreo
	jp mira_las_cinco_2		;1214   ; adelante, a 0x121A: Z si esta pulsada
mira_las_cinco_1:
	and a			;1217   ; mira si A es cero
	rl e		;1218   ; E: a la izquierda, con el acarreo
mira_las_cinco_2:
	inc ix		;121a   ; IX al byte siguiente
	inc ix		;121c   ; IX al byte siguiente
	djnz mira_las_cinco		;121e   ; repite desde 0x120C, 5 vueltas: Z si esta pulsada
mira_la_pausa:		; La sexta tecla
	ld ix,0100ch		;1220
	call mira_una_tecla		;1224   ; Z si esta pulsada
	jr nz,mira_la_pausa_1		;1227   ; no: adelante, a 0x122B
	set 5,e		;1229   ; pone el bit 5 de E
mira_la_pausa_1:
	ld a,e			;122b
	ret			;122c   ; fin de mira_la_pausa
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;122d   ; la fila de la tecla
	out (0aah),a		;1230   ; que fila del teclado
	in a,(0a9h)		;1232   ; la fila del teclado
	and (ix+001h)		;1234   ; el bit de la tecla
	ret			;1237   ; fin de mira_una_tecla
mira_el_joystick:		; El registro 14 del PSG, con los bits en el mismo orden que las teclas
	ld a,007h		;1238
	out (0a0h),a		;123a   ; elige el registro del PSG
	in a,(0a2h)		;123c   ; lee del PSG
	or 0c0h		;123e   ; los dos bits altos a uno: el conector, de salida
	push af			;1240   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1241
	out (0a0h),a		;1243   ; elige el registro del PSG
	pop af			;1245   ; A y banderas otra vez: su valor
	out (0a1h),a		;1246   ; su valor
	ld a,00eh		;1248
	out (0a0h),a		;124a   ; elige el registro del PSG
	in a,(0a2h)		;124c   ; lee del PSG
	ld e,000h		;124e
	rra			;1250   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_1		;1251   ; si: adelante, a 0x1255
	set 3,e		;1253   ; pone el bit 3 de E
mira_el_joystick_1:
	rra			;1255   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_2		;1256   ; si: adelante, a 0x125A
	set 2,e		;1258   ; pone el bit 2 de E
mira_el_joystick_2:
	rra			;125a   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_3		;125b   ; si: adelante, a 0x125F
	set 1,e		;125d   ; pone el bit 1 de E
mira_el_joystick_3:
	rra			;125f   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_4		;1260   ; si: adelante, a 0x1264
	set 0,e		;1262   ; pone el bit 0 de E
mira_el_joystick_4:
	rra			;1264   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_5		;1265   ; si: adelante, a 0x1269
	set 4,e		;1267   ; pone el bit 4 de E
mira_el_joystick_5:
	ld a,e			;1269
	jr mira_la_pausa		;126a   ; la sexta tecla
espera_una_tecla:		; Cualquiera
	call hay_alguna_tecla		;126c   ; mira las nueve filas
	jr z,espera_una_tecla		;126f   ; si: cualquiera
	ret			;1271   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;1272   ; mira las nueve filas
	jr nz,espera_que_suelten		;1275   ; no: todas
	ret			;1277   ; fin de espera_que_suelten
una_fila_del_teclado:		; La fila A, entera
	push bc			;1278   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;1279
	di			;127a   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;127b   ; que fila del teclado
	and 0f0h		;127d   ; A: solo los bits de 0xF0
	add a,c			;127f
	out (0aah),a		;1280   ; que fila del teclado
	in a,(0a9h)		;1282   ; la fila del teclado
	ei			;1284   ; vuelven las interrupciones, y con ellas los relojes
	pop bc			;1285   ; BC otra vez, como en 0x1278
	ret			;1286   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1287
hay_alguna_tecla_1:
	in a,(0aah)		;1289   ; que fila del teclado
	and 0f0h		;128b   ; A: solo los bits de 0xF0
	add a,c			;128d
	out (0aah),a		;128e   ; que fila del teclado
	in a,(0a9h)		;1290   ; la fila del teclado
	cp 0ffh		;1292   ; es 0xFF? (la fila del teclado)
	ret nz			;1294   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;1295
	ld a,009h		;1296
	cp c			;1298
	ret z			;1299   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;129a   ; atras, a 0x1289: que fila del teclado

; ----------------------------------------------------------------------
; DATOS cifras: Del 0 al 9, ocho bytes cada una
;   0x129c..0x12ec  (80 bytes)
DATA_cifras:
	defb 000h,038h,044h,044h,000h,044h,044h,038h,000h,000h,010h,010h,000h,010h,010h,000h	; 129c  .8DD.DD8........
	defb 000h,038h,004h,004h,010h,040h,040h,038h,000h,038h,004h,004h,038h,004h,004h,038h	; 12ac  .8...@@8.8..8..8
	defb 000h,000h,044h,044h,038h,004h,004h,000h,000h,038h,040h,040h,038h,004h,004h,038h	; 12bc  ..DD8....8@@8..8
	defb 000h,038h,040h,040h,038h,044h,044h,038h,000h,038h,004h,004h,000h,004h,004h,000h	; 12cc  .8@@8DD8.8......
	defb 000h,038h,044h,044h,038h,044h,044h,038h,000h,038h,044h,044h,038h,004h,004h,038h	; 12dc  .8DD8DD8.8DD8..8

; ----------------------------------------------------------------------
; DATOS dos_puntos: El signo
;   0x12ec..0x12f4  (8 bytes)
DATA_dos_puntos:
	defb 000h,000h,000h,010h,000h,010h,000h,000h	; 12ec  ........

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, ocho bytes cada una
;   0x12f4..0x13c4  (208 bytes)
DATA_letras:
	defb 000h,00fh,01fh,036h,07eh,0fch,0cch,000h,000h,00fh,01bh,03eh,07eh,0ech,0fch,000h	; 12f4  ...6~......>~...
	defb 000h,00fh,01fh,038h,070h,0fch,0fch,000h,000h,00fh,01fh,03bh,076h,0feh,0fch,000h	; 1304  ...8p......;v...
	defb 000h,00fh,01fh,038h,07ch,0e0h,0fch,000h,000h,00fh,01fh,038h,07ch,0f0h,0e0h,000h	; 1314  ...8|......8|...
	defb 000h,00fh,01fh,038h,072h,0feh,0fch,000h,000h,00dh,01bh,03eh,07eh,0f4h,0ech,000h	; 1324  ...8r......>~...
	defb 000h,006h,00eh,01ch,03ch,078h,078h,000h,000h,003h,007h,04eh,0deh,0fch,07ch,000h	; 1334  ....<xx....N..|.
	defb 000h,00dh,01bh,03eh,07ch,0f4h,0c4h,000h,000h,00ch,01ch,038h,078h,0f0h,0fch,000h	; 1344  ...>|......8x...
	defb 000h,009h,01bh,03eh,07eh,0fch,0d4h,000h,000h,00dh,01fh,03eh,07eh,0ech,0dch,000h	; 1354  ...>~......>~...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fch,000h,000h,00fh,01dh,03ah,07ch,0f0h,0e0h,000h	; 1364  ...:v......:|...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fah,000h,000h,00fh,01dh,03ah,07ch,0f8h,0ech,000h	; 1374  ...:v......:|...
	defb 000h,007h,01ch,03eh,00eh,0fch,0f8h,000h,000h,07fh,07fh,03ch,078h,0f0h,0e0h,000h	; 1384  ...>.......<x...
	defb 000h,00dh,01bh,036h,07eh,0fch,0fch,000h,000h,00dh,01bh,016h,03ch,038h,070h,000h	; 1394  ...6~.......<8p.
	defb 000h,009h,015h,03eh,07eh,0fch,0ech,000h,000h,01bh,01eh,01ch,03ch,06ch,0cch,000h	; 13a4  ...>~.......<l..
	defb 000h,00dh,01bh,03eh,07ch,0f0h,0e0h,000h,000h,01fh,03fh,00ch,030h,0fch,0fch,000h	; 13b4  ...>|.....?.0...

; ----------------------------------------------------------------------
; DATOS suelto_13C4: Un signo que no se usa
;   0x13c4..0x13cc  (8 bytes)
DATA_suelto_13C4:
	defb 006h,000h,01dh,03fh,07eh,0ech,0dch,000h	; 13c4  ...?~...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Del 0 al 9 y los dos puntos, de 8 por 16; aqui no se
;   usan
;   0x13cc..0x147c  (176 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13cc  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 13dc  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 13ec  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13fc  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 140c  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 141c  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 142c  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 143c  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 144c  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 145c  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 146c  ................

; ----------------------------------------------------------------------
; DATOS hueco_147C: A cero
;   0x147c..0x148c  (16 bytes)
DATA_hueco_147C:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 147c  ................

; ======================================================================
; CODIGO 0x148c..0x14af  (35 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;148c   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;148f
	ld bc,01800h		;1492
	call llena_la_vram		;1495   ; BC bytes con el valor de A
	ld hl,00000h		;1498
	ld a,h			;149b
	ld bc,01800h		;149c
	call llena_la_vram		;149f   ; BC bytes con el valor de A
	ld hl,01b00h		;14a2
	call quita_los_sprites		;14a5   ; para el VDP en el primero que toque
	ret			;14a8   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;14a9
	call un_byte_a_vram		;14ab   ; A, en HL
	ret			;14ae   ; fin de quita_los_sprites

; ----------------------------------------------------------------------
; DATOS resto_14AF: Trozo sin uso: la copia corrida de la etapa 2
;   0x14af..0x14d5  (38 bytes)
DATA_resto_14AF:
	defb 0f5h,0d5h,0c5h,0edh,0b0h,0c1h,0d1h,0ebh,008h,0f5h,0f5h,0e5h,0c5h,004h,0a7h,0cbh	; 14af  ................
	defb 01eh,023h,00dh,020h,0fah,010h,0f8h,0c1h,0e1h,0f1h,03dh,020h,0edh,009h,0f1h,008h	; 14bf  .#. ......= ....
	defb 0ebh,0f1h,03dh,020h,0dbh,0c9h	; 14cf

; ======================================================================
; CODIGO 0x14d5..0x1595  (192 bytes)
; ======================================================================


pinta_uno_de_la_calle:		; Ciclista, moto o coche, cada uno de su tamanio
	ld a,b			;14d5
	res 0,a		;14d6   ; quita el bit 0 de A
	cp 006h		;14d8   ; 6?
	jr z,es_una_moto		;14da   ; si: 24 por 64 puntos
	jr nc,es_el_coche		;14dc   ; no: 32 por 40 puntos
	ld l,b			;14de
	ld h,000h		;14df   ; H a cero, para multiplicar solo L
	ld c,h			;14e1   ; H a cero, para multiplicar solo L, a C
	add hl,hl			;14e2   ; HL x 2, y quedan 3
	add hl,hl			;14e3   ; HL x 2, y quedan 2
	add hl,hl			;14e4   ; HL x 2, y quedan 1
	add hl,hl			;14e5   ; HL x 2, y ya esta
	push hl			;14e6   ; guarda HL, que saldra en BC
	add hl,hl			;14e7   ; HL x 2, y quedan 1
	add hl,hl			;14e8   ; HL x 2, y ya esta
	add hl,bc			;14e9   ; HL + BC
	pop bc			;14ea   ; BC, con lo que habia en HL
	add hl,bc			;14eb   ; HL + BC
	add hl,hl			;14ec   ; x 2: BC, con lo que habia en HL
	ld a,e			;14ed
	and 004h		;14ee   ; A: solo los bits de 4
	ld bc,04bd3h		;14f0
	jr z,pinta_uno_de_la_calle_1		;14f3   ; si: adelante, a 0x14F8
	ld bc,04d23h		;14f5   ; 19747: para sumarlo
pinta_uno_de_la_calle_1:
	add hl,bc			;14f8   ; HL + 19747
	ld b,038h		;14f9
	ld c,003h		;14fb
	jp pinta_una_figura		;14fd   ; de C bytes por B lineas, recortada en los bordes
es_una_moto:		; 24 por 64 puntos
	ld a,b			;1500
	sub 006h		;1501   ; A - 6
	ld hl,00000h		;1503
	jr z,es_una_moto_1		;1506   ; si: adelante, a 0x150B
	ld hl,00300h		;1508   ; 0x0300: a lo que se suma
es_una_moto_1:
	ld a,e			;150b
	and 004h		;150c   ; A: solo los bits de 4
	ld bc,05b93h		;150e
	jr z,es_una_moto_2		;1511   ; si: adelante, a 0x1516
	ld bc,05d13h		;1513   ; 23827: para sumarlo
es_una_moto_2:
	add hl,bc			;1516   ; 0x0300: a lo que se suma + 23827
	ld b,040h		;1517
	ld c,003h		;1519
	jp pinta_una_figura		;151b   ; de C bytes por B lineas, recortada en los bordes
es_el_coche:		; 32 por 40 puntos
	ld a,b			;151e
	sub 008h		;151f   ; A - 8
	ld hl,00000h		;1521   ; 0: a lo que se suma
	jr z,es_el_coche_1		;1524   ; si: adelante, a 0x1529
	ld hl,00140h		;1526   ; 0x0140: a lo que se suma
es_el_coche_1:
	ld bc,06193h		;1529
	add hl,bc			;152c   ; 0x0140: a lo que se suma + dos medios pasos, de 32 por 40 puntos
	ld b,028h		;152d
	ld c,004h		;152f
	jp pinta_una_figura		;1531   ; de C bytes por B lineas, recortada en los bordes
pinta_una_figura:		; De C bytes por B lineas, recortada en los bordes
	push bc			;1534   ; guarda BC mientras llama a sitio_en_la_vista
	ld b,d			;1535
	ld a,d			;1536
	exx			;1537   ; cambia al otro juego de registros
	ld b,a			;1538
	exx			;1539   ; vuelve a los de antes
	ld c,e			;153a
	ex de,hl			;153b   ; HL pasa a DE, y al reves
	ld hl,00000h		;153c
	ld a,b			;153f
	cp 0c0h		;1540   ; 0xC0?
	jp c,recorta_por_la_izquierda		;1542   ; si: si la columna es negativa
	ld b,000h		;1545   ; 0 vueltas
recorta_por_la_izquierda:		; Si la columna es negativa
	ld a,c			;1547
	cp 0d8h		;1548   ; 0xD8?
	jr c,recorta_por_la_izquierda_1		;154a   ; si: adelante, a 0x1557: de la linea B y la columna C a su byte
	sra a		;154c   ; A: entre 2, con signo
	sra a		;154e   ; A: entre 2, con signo
	sra a		;1550   ; A: entre 2, con signo
	ld l,a			;1552
	ld h,0ffh		;1553
	ld c,000h		;1555
recorta_por_la_izquierda_1:
	push hl			;1557   ; guarda HL, que saldra en BC
	call sitio_en_la_vista		;1558   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	pop bc			;155b   ; BC, con lo que habia en HL
	add hl,bc			;155c   ; HL + BC
	ex de,hl			;155d   ; HL pasa a DE, y al reves
	pop bc			;155e   ; BC otra vez, como en 0x1534
	ld a,c			;155f
	ex af,af'			;1560   ; guarda A en el otro juego
	ld a,01ch		;1561   ; 0x1C menos C
	sub c			;1563   ; 0x1C menos C - C
	exx			;1564   ; cambia al otro juego de registros
	ld c,a			;1565
	exx			;1566   ; vuelve a los de antes
	ex de,hl			;1567   ; HL pasa a DE, y al reves
recorta_por_la_izquierda_2:
	ex af,af'			;1568   ; recupera el A guardado
	ld c,a			;1569
	ex af,af'			;156a   ; guarda A en el otro juego
	exx			;156b   ; cambia al otro juego de registros
	ld a,b			;156c
	inc b			;156d
	exx			;156e   ; vuelve a los de antes
	cp 0c0h		;156f   ; 0xC0?
	jp nc,recorta_por_la_izquierda_5		;1571   ; no: adelante, a 0x158C
recorta_por_la_izquierda_3:
	ld a,(de)			;1574   ; lee el byte que toca
	and (hl)			;1575
	inc de			;1576   ; DE al byte siguiente, para la proxima
	ex de,hl			;1577   ; HL pasa a DE, y al reves
	or (hl)			;1578
	ex de,hl			;1579   ; HL pasa a DE, y al reves
	ld (hl),a			;157a   ; lo guarda donde apunta HL
	inc hl			;157b   ; HL al byte siguiente, para la proxima
	inc de			;157c   ; DE al byte siguiente, para la proxima
	dec c			;157d
	jp nz,recorta_por_la_izquierda_3		;157e   ; no: atras, a 0x1574
	exx			;1581   ; cambia al otro juego de registros
	ld a,c			;1582
	exx			;1583   ; vuelve a los de antes
	add a,l			;1584   ; HL + A, sin tocar otros registros
	ld l,a			;1585   ; L, ya sumado
	adc a,h			;1586   ; el acarreo pasa a H
	sub l			;1587   ; sin contar L dos veces
	ld h,a			;1588   ; H, ya sumado: HL listo
recorta_por_la_izquierda_4:
	djnz recorta_por_la_izquierda_2		;1589   ; repite desde 0x1568, B vueltas
	ret			;158b   ; fin de recorta_por_la_izquierda
recorta_por_la_izquierda_5:
	ld a,c			;158c
	add a,a			;158d   ; de doble en doble, hasta por 2
	add a,e			;158e   ; DE + A, sin tocar otros registros
	ld e,a			;158f   ; E, ya sumado
	adc a,d			;1590   ; el acarreo pasa a D
	sub e			;1591   ; sin contar E dos veces
	ld d,a			;1592   ; D, ya sumado: DE listo
	jr recorta_por_la_izquierda_4		;1593   ; atras, a 0x1589

; ----------------------------------------------------------------------
; DATOS hueco_1595: A cero
;   0x1595..0x1597  (2 bytes)
DATA_hueco_1595:
	defb 000h,000h	; 1595

; ======================================================================
; CODIGO 0x1597..0x1638  (161 bytes)
; ======================================================================


mueve_los_relojes:		; El parcial y el total, si la carrera esta en marcha
	ld a,(0163bh)		;1597   ; si los relojes estan en marcha
	and a			;159a   ; es cero? (si los relojes estan en marcha)
	ret z			;159b   ; sale de mueve_los_relojes si es cero: si los relojes estan en marcha
	ld ix,0163ch		;159c   ; el reloj parcial
	ld b,090h		;15a0
	ld c,0b0h		;15a2
	call un_reloj		;15a4   ; cincuenta cuadros, un segundo
	ld ix,01646h		;15a7   ; el reloj total
	ld b,0b0h		;15ab
	ld c,000h		;15ad
	call un_reloj		;15af   ; cincuenta cuadros, un segundo
	ret			;15b2   ; fin de mueve_los_relojes
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;15b3   ; cuadros, no centesimas: cincuenta por segundo
	ld a,(ix+000h)		;15b4   ; los cuadros del segundo
	inc a			;15b7   ; los cuadros del segundo + 1
	ld (ix+000h),a		;15b8   ; guarda los cuadros del segundo
	cp 032h		;15bb   ; cincuenta: ha pasado un segundo
	jr nz,un_reloj_3		;15bd   ; no: adelante, a 0x160F
	ld (ix+000h),000h		;15bf   ; los cuadros del segundo, a cero
	inc (ix+007h)		;15c3   ; los segundos en total, que nadie llega a comparar
	jr nz,un_reloj_1		;15c6   ; no: adelante, a 0x15CB: los segundos
	inc (ix+008h)		;15c8   ; los segundos en total, byte alto, uno mas
un_reloj_1:
	ld a,(ix+005h)		;15cb   ; los segundos
	inc a			;15ce   ; los segundos + 1
	ld (ix+005h),a		;15cf   ; guarda los segundos
	cp 03ah		;15d2   ; los segundos: 0x3A?
	jr c,un_reloj_2		;15d4   ; si: adelante, a 0x1607: cifras de 8 por 16, hasta
	ld (ix+005h),030h		;15d6   ; los segundos: 0x30
	ld a,(ix+004h)		;15da   ; las decenas de segundo
	inc a			;15dd   ; las decenas de segundo + 1
	ld (ix+004h),a		;15de   ; guarda las decenas de segundo
	cp 036h		;15e1   ; las decenas de segundo: 0x36?
	jr c,un_reloj_2		;15e3   ; si: adelante, a 0x1607: cifras de 8 por 16, hasta
	ld (ix+004h),030h		;15e5   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;15e9   ; los minutos
	inc a			;15ec   ; los minutos + 1
	ld (ix+002h),a		;15ed   ; guarda los minutos
	cp 03ah		;15f0   ; los minutos: 0x3A?
	jr c,un_reloj_2		;15f2   ; si: adelante, a 0x1607: cifras de 8 por 16, hasta
	ld (ix+002h),030h		;15f4   ; los minutos: 0x30
	ld a,(ix+001h)		;15f8   ; las decenas de minuto
	inc a			;15fb   ; las decenas de minuto + 1
	ld (ix+001h),a		;15fc   ; guarda las decenas de minuto
	cp 036h		;15ff   ; las decenas de minuto: 0x36?
	jr c,un_reloj_2		;1601   ; si: adelante, a 0x1607: cifras de 8 por 16, hasta
	ld (ix+001h),030h		;1603   ; las decenas de minuto: 0x30
un_reloj_2:
	inc ix		;1607   ; IX al byte siguiente
	ld a,c			;1609
	and a			;160a   ; mira si A es cero
	call nz,escribe_en_grande		;160b   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;160e   ; A a cero, y sin acarreo
un_reloj_3:
	pop bc			;160f   ; BC otra vez, como en 0x15B3
	bit 1,a		;1610   ; bit 1 de A?
	ret nz			;1612   ; sale de un_reloj si no es cero
	add a,a			;1613   ; de doble en doble, hasta por 2
	ld e,0ffh		;1614
un_reloj_4:
	inc e			;1616
	sub 00ah		;1617   ; A - 0x0A
	jr nc,un_reloj_4		;1619   ; no: atras, a 0x1616
	add a,00ah		;161b   ; A + 0x0A
	ld hl,0163ah		;161d
	add a,0b0h		;1620   ; A + 0xB0
	ld (hl),a			;1622   ; lo guarda donde apunta HL
	dec hl			;1623   ; HL, al byte de antes
	ld a,e			;1624
	add a,030h		;1625   ; A + 0x30
	ld (hl),a			;1627   ; lo guarda donde apunta HL
	dec hl			;1628   ; HL, al byte de antes
	ex de,hl			;1629   ; HL pasa a DE, y al reves
	ld a,b			;162a
	add a,008h		;162b   ; A + 8
	ld b,a			;162d
	ld a,c			;162e
	add a,028h		;162f   ; A + 0x28
	ld c,a			;1631
	cp 028h		;1632   ; 0x28?
	call nz,escribe_un_texto		;1634   ; el color, y letras hasta la que lleva el bit 7
	ret			;1637   ; fin de un_reloj

; ----------------------------------------------------------------------
; DATOS decimas_del_reloj: Color y dos cifras; y si los relojes estan en
;   marcha
;   0x1638..0x163c  (4 bytes)
DATA_decimas_del_reloj:
	defb 004h,041h,0c2h,000h	; 1638

; ----------------------------------------------------------------------
; DATOS reloj_parcial: Cuadros, las cinco letras, un 0xFF y los segundos en
;   total
;   0x163c..0x1645  (9 bytes)
DATA_reloj_parcial:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 163c  .00:00...

; ----------------------------------------------------------------------
; DATOS suelto_1645: Un byte que nadie usa
;   0x1645..0x1646  (1 bytes)
DATA_suelto_1645:
	defb 001h	; 1645

; ----------------------------------------------------------------------
; DATOS reloj_total: Lo mismo; aqui se cargan los tiempos de las etapas de
;   antes
;   0x1646..0x164f  (9 bytes)
DATA_reloj_total:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 1646  .00:00...

; ----------------------------------------------------------------------
; DATOS hueco_164F: A cero
;   0x164f..0x1650  (1 bytes)
DATA_hueco_164F:
	defb 000h	; 164f

; ======================================================================
; CODIGO 0x1650..0x16b5  (101 bytes)
; ======================================================================


deshace_la_pantalla:		; Apaga casillas al azar y luego las que queden
	exx			;1650   ; cambia al otro juego de registros
	ld d,0ffh		;1651
	exx			;1653   ; vuelve a los de antes
	ld bc,001e0h		;1654
deshace_la_pantalla_1:
	push bc			;1657   ; guarda BC, que saldra en A y banderas
deshace_la_pantalla_2:
	exx			;1658   ; cambia al otro juego de registros
	dec d			;1659
	exx			;165a   ; vuelve a los de antes
	jr nz,deshace_la_pantalla_3		;165b   ; no: adelante, a 0x1660: con el registro R
	pop af			;165d   ; A y banderas, con lo que habia en BC
	jr deshace_la_pantalla_6		;165e   ; adelante, a 0x16A1: negro sobre negro
deshace_la_pantalla_3:
	ex af,af'			;1660   ; guarda A en el otro juego: con el registro R
	call al_azar		;1661   ; con el registro R
	and 01fh		;1664   ; A: solo los bits de 0x1F
	cp 017h		;1666   ; 0x17?
	jr c,deshace_la_pantalla_4		;1668   ; si: adelante, a 0x166C
	sub 008h		;166a   ; A - 8
deshace_la_pantalla_4:
	ld b,a			;166c
	add a,a			;166d   ; de doble en doble, hasta por 16
	add a,a			;166e   ; de doble en doble, hasta por 16
	add a,a			;166f   ; de doble en doble, hasta por 16
	add a,a			;1670   ; de doble en doble, hasta por 16
	ld l,a			;1671
	ld h,000h		;1672   ; H a cero, para multiplicar solo L
	add hl,hl			;1674   ; HL x 2, y ya esta
	ex de,hl			;1675   ; HL pasa a DE, y al reves
	call al_azar		;1676   ; con el registro R
	and 01fh		;1679   ; A: solo los bits de 0x1F
	cp 013h		;167b   ; 0x13?
	jr c,deshace_la_pantalla_5		;167d   ; si: adelante, a 0x1681: el que tiene ahora en la VRAM
	sub 00ch		;167f   ; A - 0x0C
deshace_la_pantalla_5:
	add a,000h		;1681   ; A + 0
	ld c,a			;1683
	call color_de_una_casilla		;1684   ; el que tiene ahora en la VRAM
	cp 011h		;1687   ; 0x11?
	jr z,deshace_la_pantalla_2		;1689   ; si: atras, a 0x1658
	ld ix,016b5h		;168b   ; 5 bytes que nadie usa
	ld (ix+000h),c		;168f   ; guarda la columna de la casilla al azar
	ld (ix+001h),b		;1692   ; guarda su linea
	call apaga_una_casilla		;1695   ; negro sobre negro
	exx			;1698   ; cambia al otro juego de registros
	inc d			;1699
	exx			;169a   ; vuelve a los de antes
	pop bc			;169b   ; saca BC, que se guardo antes de llegar aqui
	dec bc			;169c   ; BC, una vuelta menos
	ld a,b			;169d   ; queda algo en BC?
	or c			;169e   ; cero si los dos bytes de BC lo son
	jr nz,deshace_la_pantalla_1		;169f   ; no: atras, a 0x1657
deshace_la_pantalla_6:
	ld b,017h		;16a1
deshace_la_pantalla_7:
	push bc			;16a3   ; guarda BC mientras llama a apaga_una_casilla
	ld c,013h		;16a4
deshace_la_pantalla_8:
	call apaga_una_casilla		;16a6   ; negro sobre negro
	dec c			;16a9
	bit 7,c		;16aa   ; bit 7 de C?
	jr z,deshace_la_pantalla_8		;16ac   ; no: atras, a 0x16A6: negro sobre negro
	pop bc			;16ae   ; BC otra vez, como en 0x16A3
	dec b			;16af
	bit 7,b		;16b0   ; bit 7 de B?
	jr z,deshace_la_pantalla_7		;16b2   ; no: atras, a 0x16A3: negro sobre negro
	ret			;16b4   ; fin de deshace_la_pantalla

; ----------------------------------------------------------------------
; DATOS suelto_16B5: 5 bytes que nadie usa
;   0x16b5..0x16ba  (5 bytes)
DATA_suelto_16B5:
	defb 008h,006h,011h,0a0h,0ffh	; 16b5

; ======================================================================
; CODIGO 0x16ba..0x1700  (70 bytes)
; ======================================================================


apaga_una_casilla:		; Negro sobre negro
	push bc			;16ba   ; guarda BC mientras llama a casilla_a_vram y llena_la_vram
	sla b		;16bb   ; B: x 2
	sla b		;16bd   ; B: x 2
	sla b		;16bf   ; B: x 2
	sla c		;16c1   ; C: x 2
	sla c		;16c3   ; C: x 2
	sla c		;16c5   ; C: x 2
	call casilla_a_vram		;16c7   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;16ca
	add a,020h		;16cb   ; A + 0x20
	ld h,a			;16cd
	ld a,011h		;16ce
	ld bc,00008h		;16d0
	call llena_la_vram		;16d3   ; BC bytes con el valor de A
	pop bc			;16d6   ; BC otra vez, como en 0x16BA
	ret			;16d7   ; fin de apaga_una_casilla
color_de_una_casilla:		; El que tiene ahora en la VRAM
	push bc			;16d8   ; guarda BC mientras llama a casilla_a_vram y un_byte_de_la_vram
	sla b		;16d9   ; B: x 2
	sla b		;16db   ; B: x 2
	sla b		;16dd   ; B: x 2
	sla c		;16df   ; C: x 2
	sla c		;16e1   ; C: x 2
	sla c		;16e3   ; C: x 2
	call casilla_a_vram		;16e5   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;16e8
	add a,020h		;16e9   ; A + 0x20
	ld h,a			;16eb
	call un_byte_de_la_vram		;16ec   ; el de HL
	pop bc			;16ef   ; BC otra vez, como en 0x16D8
	ret			;16f0   ; fin de color_de_una_casilla
al_azar:		; Con el registro R
	push hl			;16f1   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(01700h)		;16f2   ; la semilla del azar
	ld a,r		;16f5   ; un numero al azar: el registro R
	rrca			;16f7   ; un numero al azar: gira a la derecha
	adc a,l			;16f8   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;16f9   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;16fa   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (01700h),hl		;16fb   ; guarda la semilla del azar
	pop hl			;16fe   ; HL otra vez, como en 0x16F1
	ret			;16ff   ; fin de al_azar

; ----------------------------------------------------------------------
; DATOS var_1700: La semilla del azar
;   0x1700..0x1702  (2 bytes)
DATA_var_1700:
	defb 000h,093h	; 1700

; ======================================================================
; CODIGO 0x1702..0x17ce  (204 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;1702   ; guarda HL, que saldra en DE
	ld de,010ech		;1703
	cp 041h		;1706   ; 0x41?
	jr nc,una_letra_1		;1708   ; no: adelante, a 0x1714
	ld de,0137ch		;170a
	cp 020h		;170d   ; 0x20?
	jr z,una_letra_1		;170f   ; si: adelante, a 0x1714
	ld de,0111ch		;1711   ; 4380: para sumarlo
una_letra_1:
	ld l,a			;1714
	ld h,000h		;1715   ; H a cero, para multiplicar solo L
	add hl,hl			;1717   ; HL x 2, y quedan 2
	add hl,hl			;1718   ; HL x 2, y quedan 1
	add hl,hl			;1719   ; HL x 2, y ya esta
	add hl,de			;171a   ; HL + 4380
	pop de			;171b   ; DE, con lo que habia en HL
	push de			;171c   ; guarda DE, que saldra en HL
	ld bc,00008h		;171d
	call copia_a_vram		;1720   ; BC bytes de HL a DE
	exx			;1723   ; cambia al otro juego de registros
	push bc			;1724   ; guarda BC: hace falta para otra cosa
	exx			;1725   ; vuelve a los de antes
	pop bc			;1726   ; BC otra vez, como en 0x1724
	pop hl			;1727   ; HL, con lo que habia en DE
	ld a,h			;1728
	add a,020h		;1729   ; A + 0x20
	ld h,a			;172b
	ld a,c			;172c
	call color_del_msx		;172d   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1730
	call llena_la_vram		;1733   ; BC bytes con el valor de A
	ret			;1736   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;1737   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;173a   ; lee el byte que toca
	exx			;173b   ; cambia al otro juego de registros
	ld c,a			;173c
	exx			;173d   ; vuelve a los de antes
	inc de			;173e   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;173f   ; lee el byte que toca
	res 7,a		;1740   ; quita el bit 7 de A
	push hl			;1742   ; guarda HL mientras llama a una_letra
	push de			;1743   ; guarda DE mientras llama a una_letra
	call una_letra		;1744   ; sus ocho puntos y su color
	pop de			;1747   ; DE otra vez, como en 0x1743
	pop hl			;1748   ; HL otra vez, como en 0x1742
	ld bc,00040h		;1749   ; 64: para sumarlo
	ld a,h			;174c
	or 007h		;174d   ; A, con los bits de 7 puestos
	add hl,bc			;174f   ; HL + 64
	cp h			;1750   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;1751   ; no: adelante, a 0x175E
	res 6,l		;1753   ; quita el bit 6 de 64, byte bajo
	res 7,l		;1755   ; quita el bit 7 de 64, byte bajo
	and 018h		;1757   ; A: solo los bits de 0x18
	ld h,a			;1759
	ld a,008h		;175a
	add a,l			;175c
	ld l,a			;175d
escribe_un_texto_2:
	ld a,(de)			;175e   ; lee el byte que toca
	inc de			;175f   ; DE al byte siguiente, para la proxima
	bit 7,a		;1760   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1762   ; no: atras, a 0x173F: sus ocho puntos y su color
	ret			;1764   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;1765   ; la columna del texto, o el final
	cp 0ffh		;1768   ; es 0xFF? (la columna del texto, o el final)
	ret z			;176a   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;176b   ; x 8: la columna del texto, o el final
	add a,a			;176c   ; x 8: la columna del texto, o el final
	add a,a			;176d   ; x 8: la columna del texto, o el final
	ld c,a			;176e   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;176f   ; la linea del texto
	add a,a			;1772   ; x 8: la linea del texto
	add a,a			;1773   ; x 8: la linea del texto
	add a,a			;1774   ; x 8: la linea del texto
	ld b,a			;1775   ; sigue la cuenta del sitio en la tabla
	push ix		;1776   ; IX pasa a DE
	pop de			;1778   ; y ya esta en DE
	inc de			;1779   ; DE al byte siguiente, para la proxima
	inc de			;177a   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;177b   ; el color, y letras hasta la que lleva el bit 7
	push de			;177e   ; DE pasa a IX
	pop ix		;177f   ; y ya esta en IX
	jr escribe_los_textos		;1781   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1783   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;1784   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;1785   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;1786   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;1787   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;178a   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;178b
	call llena_la_vram		;178e   ; BC bytes con el valor de A
	ld bc,00040h		;1791   ; 64: para sumarlo
	add hl,bc			;1794   ; HL + 64
	ex de,hl			;1795   ; HL pasa a DE, y al reves
	inc hl			;1796   ; HL al byte siguiente, para la proxima
	pop bc			;1797   ; BC otra vez, como en 0x1785
	dec c			;1798
	jp nz,colores_de_un_dibujo_1		;1799   ; no: atras, a 0x1785: el color del Spectrum que hay en A
	pop de			;179c   ; DE otra vez, como en 0x1784
	ld bc,00007h		;179d   ; 7: para sumarlo
	ex de,hl			;17a0   ; HL pasa a DE, y al reves
	add hl,bc			;17a1   ; HL + 7
	call ensenia_si_toca_2		;17a2   ; atras, a 0x1162
	ex de,hl			;17a5   ; HL pasa a DE, y al reves
	pop bc			;17a6   ; BC otra vez, como en 0x1783
	djnz colores_de_un_dibujo		;17a7   ; repite desde 0x1783, B vueltas: el color del Spectrum que hay en A
	ret			;17a9   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;17aa   ; los ocho del VDP
	call borra_los_puntos		;17ad   ; los 16 KB
	call llena_los_nombres		;17b0   ; por columnas de ocho casillas
	ld b,0f1h		;17b3
	call llena_los_colores		;17b5   ; todos con el valor de B
	jp enciende_la_pantalla		;17b8   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;17bb
	ld hl,017ceh		;17bd   ; los ocho registros
	ld b,008h		;17c0
manda_los_registros_1:
	outi		;17c2
	ld a,b			;17c4
	or 080h		;17c5   ; A, con los bits de 0x80 puestos
	out (c),a		;17c7
	and 07fh		;17c9   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;17cb   ; no: atras, a 0x17C2
	ret			;17cd   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Los ocho registros
;   0x17ce..0x17d6  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 17ce  ..6.....

; ======================================================================
; CODIGO 0x17d6..0x184d  (119 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;17d6
	ld de,04000h		;17d9
	ld b,000h		;17dc   ; 0 vueltas
	jr llena_los_colores_1		;17de   ; adelante, a 0x17E6: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;17e0
	ld de,l1800h		;17e3
llena_los_colores_1:
	call apunta_para_escribir		;17e6   ; HL, la direccion de la VRAM
	ld c,098h		;17e9
llena_los_colores_2:
	out (c),b		;17eb
	dec de			;17ed   ; DE, una vuelta menos
	ld a,d			;17ee   ; queda algo en DE?
	or e			;17ef   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;17f0   ; no: atras, a 0x17EB
	ret			;17f2   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas: asi un dibujo se manda seguido de arriba abajo
	ld hl,l1800h		;17f3
	call apunta_para_escribir		;17f6   ; HL, la direccion de la VRAM
	ld a,098h		;17f9
	ld b,003h		;17fb   ; 3 vueltas
llena_los_nombres_1:
	xor a			;17fd   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;17fe
L_1800:
	add a,008h		;1800   ; A + 8
	jr nc,llena_los_nombres_2		;1802   ; no: atras, a 0x17FE
	inc a			;1804
	cp 008h		;1805   ; 8?
	jr nz,llena_los_nombres_2		;1807   ; no: atras, a 0x17FE
	djnz llena_los_nombres_1		;1809   ; repite desde 0x17FD, 3 vueltas
	ret			;180b   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;180c
	ld b,0e2h		;180e
	out (c),b		;1810
	ld b,081h		;1812
	out (c),b		;1814
	ret			;1816   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;1817   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1818   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1819   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;181c   ; recupera el A guardado: a la VRAM
	out (098h),a		;181d   ; a la VRAM
	ex af,af'			;181f   ; guarda A en el otro juego
	dec bc			;1820   ; BC, una vuelta menos
	ld a,b			;1821   ; queda algo en BC?
	or c			;1822   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;1823   ; no: atras, a 0x181C: a la VRAM
	ei			;1825   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1826   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	di			;1827   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1828   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;1829   ; HL, la direccion de la VRAM
	ex af,af'			;182c   ; recupera el A guardado: a la VRAM
	out (098h),a		;182d   ; a la VRAM
	ei			;182f   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1830   ; fin de un_byte_a_vram
un_byte_de_la_vram:		; El de HL
	di			;1831   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1832   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;1833   ; HL, la direccion de la VRAM
	ex af,af'			;1836   ; recupera el A guardado: a la VRAM
	in a,(098h)		;1837   ; a la VRAM
	ei			;1839   ; vuelven las interrupciones, y con ellas los relojes
	ret			;183a   ; fin de un_byte_de_la_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;183b   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;183c   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;183d   ; HL, la direccion de la VRAM
	ex de,hl			;1840   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_1:
	ld a,(hl)			;1841   ; lee el byte que toca: a la VRAM
	out (098h),a		;1842   ; a la VRAM
	inc hl			;1844   ; HL al byte siguiente, para la proxima
	dec bc			;1845   ; BC, una vuelta menos
	ld a,b			;1846   ; queda algo en BC?
	or c			;1847   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;1848   ; no: atras, a 0x1841: a la VRAM
	ei			;184b   ; vuelven las interrupciones, y con ellas los relojes
	ret			;184c   ; fin de copia_a_vram

; ----------------------------------------------------------------------
; DATOS resto_184D: Trozo sin uso: copiar a la VRAM
;   0x184d..0x185e  (17 bytes)
DATA_resto_184D:
	defb 0f3h,0ebh,0cdh,05eh,018h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,053h,018h	; 184d  ...^..~..#.x..S.
	defb 0c9h	; 185d

; ======================================================================
; CODIGO 0x185e..0x1876  (24 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;185e
	out (099h),a		;185f   ; al VDP
	ld a,h			;1861
	and 03fh		;1862   ; solo 14 bits de direccion
	or 040h		;1864   ; bit 6: es para escribir
	out (099h),a		;1866   ; al VDP
	ex (sp),hl			;1868   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1869   ; tiempo muerto: el VDP no va mas deprisa
	ret			;186a   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;186b
	out (099h),a		;186c   ; al VDP
	ld a,h			;186e
	and 03fh		;186f   ; solo 14 bits de direccion
	out (099h),a		;1871   ; al VDP
	ex (sp),hl			;1873   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1874   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1875   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS resto_1876: Trozo sin uso: apuntar a la VRAM
;   0x1876..0x1883  (13 bytes)
DATA_resto_1876:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 1876  {..z.?.@.....

; ======================================================================
; CODIGO 0x1883..0x188c  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;1883   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01900h		;1884   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;1887   ; A + el byte de color del MSX para cada uno
	ld l,a			;1888
	ld a,(hl)			;1889   ; lee el byte que toca
	pop hl			;188a   ; HL otra vez, como en 0x1883
	ret			;188b   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_188C: Trozo sin uso: es del menu, que se cargaba en este mismo
;   sitio
;   0x188c..0x1900  (116 bytes)
DATA_resto_188C:
	defb 019h,085h,06fh,07eh,0e1h,0c9h,06fh,08ch,095h,067h,011h,07ch,019h,001h,010h,000h	; 188c  ..o~..o..g.|....
	defb 0edh,0b0h,03ah,001h,010h,021h,057h,01ah,001h,033h,000h,0a7h,028h,004h,009h,03dh	; 189c  ..:..!W..3..(..=
	defb 018h,0f9h,011h,0abh,019h,001h,033h,000h,0edh,0b0h,0ddh,021h,05fh,019h,0cdh,005h	; 18ac  ......3....!_...
	defb 015h,0c9h,03eh,000h,0cdh,004h,014h,021h,0bch,021h,006h,040h,00eh,028h,016h,008h	; 18bc  ..>....!.!.@.(..
	defb 01eh,016h,0d5h,0cdh,01fh,011h,0c1h,021h,03ch,027h,011h,040h,029h,0cdh,023h,015h	; 18cc  .......!<'.@).#.
	defb 0ddh,021h,056h,01bh,0cdh,005h,015h,021h,00eh,010h,034h,0cdh,0f2h,011h,0cdh,0ech	; 18dc  .!V....!..4.....
	defb 011h,0cdh,05ch,052h,0ddh,021h,0bdh,01bh,0cdh,005h,015h,03ah,001h,010h,0a7h,0cah	; 18ec  ..\R.!.....:....
	defb 063h,010h,0f5h,03dh	; 18fc

; ----------------------------------------------------------------------
; DATOS colores_del_msx: El byte de color del MSX para cada uno de los 128 del
;   Spectrum
;   0x1900..0x1980  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 1900  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 1910  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 1920  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 1930  .Ii..y...Nn..~..
	defb 011h,041h,061h,081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h	; 1940  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h	; 1950  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h	; 1960  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh	; 1970  .Jj.*z...Oo./...

; ----------------------------------------------------------------------
; DATOS resto_1980: Trozo sin uso: poner un punto en la pantalla
;   0x1980..0x199b  (27 bytes)
DATA_resto_1980:
	defb 0cdh,070h,011h,0ebh,079h,0e6h,007h,021h,093h,019h,085h,06fh,07ch,0ceh,000h,067h	; 1980  .p..y..!...o|..g
	defb 07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 1990  ~...@ .....

; ======================================================================
; CODIGO 0x199b..0x19be  (35 bytes)
; ======================================================================


la_pausa:		; ESPACIO empieza la etapa otra vez; las demas teclas siguen
	xor a			;199b   ; A a cero, y sin acarreo
	ld hl,01c18h		;199c   ; la velocidad del corredor
	ld (019beh),hl		;199f   ; guarda que valor ensenia la barra
	ld b,007h		;19a2
	ld c,034h		;19a4
	ld (019c2h),bc		;19a6   ; guarda sus casillas y lo que vale la ultima
	ld b,070h		;19aa
	ld c,0e0h		;19ac
	ld (019c0h),bc		;19ae   ; guarda el sitio de la barra
	call pinta_una_barra		;19b2   ; siete casillas
	ret			;19b5   ; fin de la_pausa
pinta_una_barra:		; Siete casillas
	push hl			;19b6   ; guarda HL mientras llama a una_barra
	push bc			;19b7   ; guarda BC mientras llama a una_barra
	call una_barra		;19b8   ; de la ultima casilla a la primera
	pop bc			;19bb   ; BC otra vez, como en 0x19B7
	pop hl			;19bc   ; HL otra vez, como en 0x19B6
	ret			;19bd   ; fin de pinta_una_barra

; ----------------------------------------------------------------------
; DATOS variables_de_la_barra: Que valor ensenia, donde y cuantas casillas
;   0x19be..0x19c4  (6 bytes)
DATA_variables_de_la_barra:
	defb 000h,000h,000h,000h,000h,000h	; 19be

; ======================================================================
; CODIGO 0x19c4..0x1a13  (79 bytes)
; ======================================================================


una_barra:		; De la ultima casilla a la primera
	ld bc,(019c0h)		;19c4   ; el sitio de la barra
	call casilla_a_vram		;19c8   ; de la linea B y la columna C, en puntos, a HL
	ld ix,(019beh)		;19cb   ; que valor ensenia la barra
	ld d,(ix+000h)		;19cf   ; el valor que ensenia
	res 0,d		;19d2   ; quita el bit 0 del valor que ensenia
	ld bc,(019c2h)		;19d4   ; sus casillas y lo que vale la ultima
una_barra_1:
	ld a,d			;19d8   ; el valor que ensenia, a A
	sub c			;19d9   ; el valor que ensenia - sus casillas y lo que vale la ultima
	ld e,a			;19da   ; el valor que ensenia - sus casillas y lo que vale, a E
	ld a,000h		;19db
	jr c,una_barra_2		;19dd   ; si: adelante, a 0x19E7: una casilla, de vacia a llena en cinco pasos
	ld d,c			;19df   ; sus casillas y lo que vale la ultima, byte bajo, a D
	ld a,e			;19e0   ; el valor que ensenia - sus casillas y lo que vale, a A
	cp 008h		;19e1   ; el valor que ensenia - sus casillas y lo que vale: 8?
	jr c,una_barra_2		;19e3   ; si: adelante, a 0x19E7: una casilla, de vacia a llena en cinco pasos
	ld a,008h		;19e5
una_barra_2:
	srl a		;19e7   ; A: entre 2
	call trozo_de_la_barra		;19e9   ; una casilla, de vacia a llena en cinco pasos
	ld a,c			;19ec
	sub 008h		;19ed   ; A - 8
	ld c,a			;19ef
	djnz una_barra_1		;19f0   ; repite desde 0x19D8, B vueltas
	ret			;19f2   ; fin de una_barra
trozo_de_la_barra:		; Una casilla, de vacia a llena en cinco pasos
	push de			;19f3   ; guarda DE mientras llama a copia_a_vram
	push hl			;19f4   ; guarda HL mientras llama a copia_a_vram
	push bc			;19f5   ; guarda BC mientras llama a copia_a_vram
	add a,a			;19f6   ; de doble en doble, hasta por 8
	add a,a			;19f7   ; de doble en doble, hasta por 8
	add a,a			;19f8   ; de doble en doble, hasta por 8
	ld de,01a13h		;19f9   ; cinco, de vacio a lleno
	add a,e			;19fc   ; A + cinco, de vacio a lleno, byte bajo
	ld e,a			;19fd
	ld a,d			;19fe
	adc a,000h		;19ff   ; A + 0, con el acarreo
	ld d,a			;1a01
	ld bc,00006h		;1a02
	ex de,hl			;1a05   ; HL pasa a DE, y al reves
	call copia_a_vram		;1a06   ; BC bytes de HL a DE
	pop bc			;1a09   ; BC otra vez, como en 0x19F5
	pop hl			;1a0a   ; HL otra vez, como en 0x19F4
	ld de,00040h		;1a0b   ; 64: para restarlo
	and a			;1a0e   ; quita el acarreo antes de restar
	sbc hl,de		;1a0f   ; HL - 64: para restarlo
	pop de			;1a11   ; DE otra vez, como en 0x19F3
	ret			;1a12   ; fin de trozo_de_la_barra

; ----------------------------------------------------------------------
; DATOS trozos_de_las_barras: Cinco, de vacio a lleno
;   0x1a13..0x1a3b  (40 bytes)
DATA_trozos_de_las_barras:
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h	; 1a13  ................
	defb 0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech	; 1a23  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 1a33  ........

; ======================================================================
; CODIGO 0x1a3b..0x1a66  (43 bytes)
; ======================================================================


cuenta_las_pulsaciones:		; Del fuego; cada diez cuadros hace la media
	call mira_el_mando		;1a3b   ; un bit por direccion
	ld hl,01a6ah		;1a3e   ; el fuego en el cuadro anterior
	ld de,01a69h		;1a41   ; las pulsaciones de estos diez cuadros
	ld c,a			;1a44
	and 010h		;1a45   ; solo el boton de fuego
	cp (hl)			;1a47   ; A, contra el fuego en el cuadro anterior
	jr z,cuenta_las_pulsaciones_1		;1a48   ; si: adelante, a 0x1A4E: la cuenta de los diez cuadros
	ld (hl),a			;1a4a   ; lo guarda en el fuego en el cuadro anterior
	ex de,hl			;1a4b   ; HL pasa a DE: el fuego en el cuadro anterior
	inc (hl)			;1a4c   ; las pulsaciones de estos diez cuadros + 1
	ex de,hl			;1a4d   ; HL pasa a DE, y al reves
cuenta_las_pulsaciones_1:
	ld hl,01a6bh		;1a4e   ; la cuenta de los diez cuadros
	inc (hl)			;1a51   ; la cuenta de los diez cuadros + 1
	ld a,(hl)			;1a52   ; lee la cuenta de los diez cuadros
	cp 00ah		;1a53   ; cada diez cuadros
	jr c,cuenta_las_pulsaciones_2		;1a55   ; si: adelante, a 0x1A65: si los relojes estan en marcha
	ld (hl),000h		;1a57   ; 0, en la cuenta de los diez cuadros
	ex de,hl			;1a59   ; HL pasa a DE: la cuenta de los diez cuadros
	ld c,(hl)			;1a5a   ; C, de las pulsaciones de estos diez cuadros
	ld (hl),000h		;1a5b   ; 0, en las pulsaciones de estos diez cuadros
	ld hl,01a67h		;1a5d   ; el ritmo de las pulsaciones
	ld a,(hl)			;1a60   ; lee el ritmo de las pulsaciones
	add a,c			;1a61   ; el ritmo de las pulsaciones + las pulsaciones de estos diez cuadros
	srl a		;1a62   ; la media con el ritmo de antes
	ld (hl),a			;1a64   ; lo guarda en el ritmo de las pulsaciones
cuenta_las_pulsaciones_2:
	ret			;1a65   ; fin de cuenta_las_pulsaciones

; ----------------------------------------------------------------------
; DATOS variables_1A66: el ritmo de las pulsaciones; las pulsaciones de estos
;   diez cuadros; el fuego en el cuadro anterior; la cuenta de los diez
;   cuadros
;   0x1a66..0x1a6e  (8 bytes)
DATA_variables_1A66:
	defb 005h,000h,000h,000h,000h,000h,000h,000h	; 1a66  ........

; ======================================================================
; CODIGO 0x1a6e..0x1a96  (40 bytes)
; ======================================================================


cuenta_las_pulsaciones_3:
	xor a			;1a6e   ; A a cero, para si los relojes estan en marcha
	ld (0163bh),a		;1a6f   ; guarda si los relojes estan en marcha
	call deshace_la_pantalla		;1a72   ; apaga casillas al azar y luego las que queden
	ld ix,01a96h		;1a75   ; textos
	call escribe_los_textos		;1a79   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;1a7c   ; todas
	call espera_una_tecla		;1a7f   ; cualquiera
	ei			;1a82   ; vuelven las interrupciones, y con ellas los relojes
	ld a,008h		;1a83
	call una_fila_del_teclado		;1a85   ; la fila A, entera
	and 001h		;1a88   ; A: solo los bits de 1
	jp z,le_toca_a_uno		;1a8a   ; si: su nombre, el marcador y la carretera
	ld a,001h		;1a8d   ; 1, para si los relojes estan en marcha
	ld (0163bh),a		;1a8f   ; guarda si los relojes estan en marcha
	xor a			;1a92   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;1a93   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos
;   0x1a96..0x1ae0  (74 bytes)
DATA_textos_de_la_pausa:
	defb 002h,008h,004h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,002h,00ah,042h,045h,053h	; 1a96  ...PULSA: ...BES
	defb 050h,041h,043h,049h,04fh,0a0h,002h,00bh,002h,050h,041h,052h,041h,020h,052h,045h	; 1aa6  PACIO....PARA RE
	defb 049h,04eh,049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,002h,00dh,044h,04fh,054h	; 1ab6  INICIALIZA...DOT
	defb 052h,041h,020h,054h,045h,043h,04ch,0c1h,002h,00eh,004h,050h,041h,052h,041h,020h	; 1ac6  RA TECL....PARA 
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 1ad6  CONTINUA..

; ======================================================================
; CODIGO 0x1ae0..0x1b4a  (106 bytes)
; ======================================================================


prepara_la_etapa:		; La pantalla y la interrupcion
	call prepara_la_pantalla		;1ae0   ; SCREEN 2, con la VRAM limpia
	call pon_la_interrupcion		;1ae3   ; en 0x0038
	ld a,011h		;1ae6
	call valor_al_registro_7		;1ae8   ; el color del borde
desde_el_primer_jugador:		; Con los tiempos que traian
	ld a,001h		;1aeb   ; 1, para el jugador al que le toca
	ld (0100fh),a		;1aed   ; guarda el jugador al que le toca
	ld hl,01010h		;1af0   ; los tiempos que pasan de una etapa a otra
	ld de,023eah		;1af3   ; los tiempos de los cinco
	ld bc,0002dh		;1af6   ; 45 bytes
	ldir		;1af9   ; copia los tiempos que pasan de una etapa en: los tiempos de los cinco
le_toca_a_uno:		; Su nombre, el marcador y la carretera
	call dice_quien_corre		;1afb   ; PRIMER, SEGUNDO
	ld de,0163ch		;1afe   ; el reloj parcial
	ld hl,023e1h		;1b01   ; nueve bytes
	ld bc,00009h		;1b04   ; 9 bytes
	ldir		;1b07   ; copia nueve bytes en: el reloj parcial
	call pinta_el_marcador		;1b09   ; las montanias, los letreros, el perfil y los pedales
	call principio_de_la_llegada		;1b0c   ; los rivales y el corredor, a su sitio
	ld a,001h		;1b0f   ; 1, para si los relojes estan en marcha
	ld (0163bh),a		;1b11   ; guarda si los relojes estan en marcha
vuelta_de_la_llegada:		; Los mandos; con la sexta tecla, la pausa
	ei			;1b14   ; vuelven las interrupciones, y con ellas los relojes
	call mira_el_mando		;1b15   ; un bit por direccion
	bit 5,a		;1b18   ; bit 5 de A?
	jp nz,cuenta_las_pulsaciones_3		;1b1a   ; si: atras, a 0x1A6E: si los relojes estan en marcha
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1b1d   ; guarda A y banderas mientras llama a pinta_la_calle y mira_la_acera
	call pinta_la_calle		;1b1e   ; las casillas que se ven, en la copia de la memoria
	call mira_la_acera		;1b21   ; las cinco casillas de alrededor
	call mueve_a_los_rivales		;1b24   ; ciclistas, motos y coche
	pop af			;1b27   ; A y banderas otra vez: la velocidad sale de las pulsaciones menos
	call mueve_al_corredor		;1b28   ; la velocidad sale de las pulsaciones menos el rozamiento
	call figuras_y_lo_que_tapa		;1b2b   ; los ciclistas primero y las farolas y ramas despues
	call espera_a_la_pantalla		;1b2e   ; avisa de que la vista esta hecha y espera a que la interrupcion la ensenie
	ld hl,08e79h		;1b31   ; el lector se muda antes de leer: la etapa cae encima de este programa
	ld de,08e73h		;1b34   ; la columna, la linea y la esquina de la vista, ahora y en la vuelta siguiente
	ld bc,00006h		;1b37   ; 6 bytes
	ldir		;1b3a   ; copia el lector se muda antes de leer en: la columna
	call la_pausa		;1b3c   ; ESPACIO empieza la etapa otra vez
	call mapa_pequenio		;1b3f   ; los puntos del primero de los rivales y del corredor
	call la_posicion		;1b42   ; cuantos rivales van por delante, mas uno
	call mira_la_meta		;1b45   ; al llegar arriba para los relojes
	jr vuelta_de_la_llegada		;1b48   ; los mandos

; ----------------------------------------------------------------------
; DATOS suelto_1B4A: Un byte que nadie usa
;   0x1b4a..0x1b4b  (1 bytes)
DATA_suelto_1B4A:
	defb 0c9h	; 1b4a

; ======================================================================
; CODIGO 0x1b4b..0x1c16  (203 bytes)
; ======================================================================


principio_de_la_llegada:		; Los rivales y el corredor, a su sitio
	xor a			;1b4b   ; A a cero, para la velocidad del corredor
	ld (01c18h),a		;1b4c   ; guarda la velocidad del corredor
	ld (0324fh),a		;1b4f   ; guarda la cuenta del parpadeo del mapa
	ld hl,00008h		;1b52
	ld (08e74h),hl		;1b55   ; guarda la columna de la vista en el mapa
	ld (08e7ah),hl		;1b58   ; guarda la columna de la vista en la vuelta siguiente
	ld hl,00b7ch		;1b5b
	ld (08e77h),hl		;1b5e   ; guarda la linea del corredor en el mapa
	ld (08e7dh),hl		;1b61   ; guarda la linea en la vuelta siguiente
	ld a,048h		;1b64   ; 0x48, para la columna del corredor en la pantalla
	ld (01c17h),a		;1b66   ; guarda la columna del corredor en la pantalla
	ld hl,02f0fh		;1b69   ; veinticuatro, de diez bytes
	ld de,02fffh		;1b6c   ; veinticuatro, de diez bytes
	ld bc,000f0h		;1b6f   ; 240 bytes
	ldir		;1b72   ; copia veinticuatro, de diez bytes en: veinticuatro, de diez bytes
	ld hl,02f0fh		;1b74   ; veinticuatro, de diez bytes
	ld de,02fffh		;1b77   ; veinticuatro, de diez bytes
	ld bc,000f0h		;1b7a   ; 240 bytes
	ldir		;1b7d   ; copia veinticuatro, de diez bytes en: veinticuatro, de diez bytes
	ret			;1b7f   ; fin de principio_de_la_llegada
mueve_al_corredor:		; La velocidad sale de las pulsaciones menos el rozamiento
	ld e,a			;1b80
	ld a,(01c18h)		;1b81   ; la velocidad del corredor
	cp 00ah		;1b84   ; la velocidad del corredor: 0x0A?
	jr nc,mueve_al_corredor_1		;1b86   ; no: adelante, a 0x1B8C: que mandos valen, segun las aceras
	res 0,e		;1b88   ; quita el bit 0 de E
	res 1,e		;1b8a   ; quita el bit 1 de E
mueve_al_corredor_1:
	ld a,(01d88h)		;1b8c   ; que mandos valen, segun las aceras
	and e			;1b8f   ; que mandos valen, segun las aceras, solo lo comun con E
	ld e,a			;1b90   ; que mandos valen, segun las aceras, a E
	ld hl,01c17h		;1b91   ; la columna del corredor en la pantalla
	ld a,(08e74h)		;1b94   ; la columna de la vista en el mapa
	and 01fh		;1b97   ; la columna de la vista en el mapa: solo los bits de 0x1F
	ld c,a			;1b99   ; la columna de la vista en el mapa, a C
	ld d,(hl)			;1b9a   ; D, de la columna del corredor en la pantalla
	bit 0,e		;1b9b   ; bit 0 de que mandos valen, segun las aceras?
	jr z,mueve_al_corredor_3		;1b9d   ; no: adelante, a 0x1BB0
	ld a,d			;1b9f   ; la columna del corredor en la pantalla, a A
	cp 048h		;1ba0   ; la columna del corredor en la pantalla: 0x48?
	jr nz,mueve_al_corredor_2		;1ba2   ; no: adelante, a 0x1BAC
	ld a,c			;1ba4   ; la columna de la vista en el mapa, a A
	cp 00ch		;1ba5   ; la columna de la vista en el mapa: 0x0C?
	jr z,mueve_al_corredor_2		;1ba7   ; si: adelante, a 0x1BAC
	inc c			;1ba9   ; la columna de la vista en el mapa + 1
	jr mueve_al_corredor_3		;1baa   ; adelante, a 0x1BB0
mueve_al_corredor_2:
	ld a,d			;1bac   ; la columna del corredor en la pantalla, a A
	add a,008h		;1bad   ; la columna del corredor en la pantalla + 8
	ld d,a			;1baf   ; la columna del corredor en la pantalla, a D
mueve_al_corredor_3:
	bit 1,e		;1bb0   ; bit 1 de que mandos valen, segun las aceras?
	jr z,mueve_al_corredor_5		;1bb2   ; no: adelante, a 0x1BC5: la columna de la vista en la vuelta
	ld a,d			;1bb4   ; la columna del corredor en la pantalla, a A
	cp 048h		;1bb5   ; la columna del corredor en la pantalla: 0x48?
	jr nz,mueve_al_corredor_4		;1bb7   ; no: adelante, a 0x1BC1
	ld a,c			;1bb9   ; la columna de la vista en el mapa, a A
	cp 000h		;1bba   ; la columna de la vista en el mapa: 0?
	jr z,mueve_al_corredor_4		;1bbc   ; si: adelante, a 0x1BC1
	dec c			;1bbe   ; la columna de la vista en el mapa - 1
	jr mueve_al_corredor_5		;1bbf   ; adelante, a 0x1BC5: la columna de la vista en la vuelta
mueve_al_corredor_4:
	ld a,d			;1bc1   ; la columna del corredor en la pantalla, a A
	sub 008h		;1bc2   ; la columna del corredor en la pantalla - 8
	ld d,a			;1bc4   ; la columna del corredor en la pantalla, a D
mueve_al_corredor_5:
	ld (hl),d			;1bc5   ; guarda la columna del corredor en la pantalla en la columna del corredor en la pantalla
	ld a,c			;1bc6   ; la columna de la vista en el mapa, a A
	ld (08e7ah),a		;1bc7   ; guarda la columna de la vista en la vuelta siguiente
	ld c,003h		;1bca   ; el rozamiento
	bit 2,e		;1bcc   ; bit 2 de que mandos valen, segun las aceras?
	jr z,mueve_al_corredor_6		;1bce   ; no: adelante, a 0x1BD2: la velocidad del corredor
	ld c,00ah		;1bd0   ; frenando con abajo
mueve_al_corredor_6:
	ld hl,01c18h		;1bd2   ; la velocidad del corredor
	ld a,(01a67h)		;1bd5   ; el ritmo de las pulsaciones
	add a,a			;1bd8   ; el ritmo cuenta doble
	sub c			;1bd9   ; el ritmo de las pulsaciones + el ritmo - frenando con abajo
	add a,(hl)			;1bda   ; y se le suma ., para llegar al sitio
	jp p,mueve_al_corredor_7		;1bdb   ; segun el signo, adelante
	ld a,(hl)			;1bde   ; lee la velocidad del corredor
mueve_al_corredor_7:
	cp 040h		;1bdf   ; 0x3F es el tope
	jr c,mueve_al_corredor_8		;1be1   ; si: adelante, a 0x1BE5
	ld a,03fh		;1be3   ; 0x3F, para guardarlo en la velocidad del corredor
mueve_al_corredor_8:
	ld (hl),a			;1be5   ; lo guarda en la velocidad del corredor
	or 003h		;1be6   ; 0x3F, para guardarlo en la velocidad del corredor, con los bits de 3 puestos
	inc a			;1be8   ; 0x3F, para guardarlo en la velocidad del corredor + 1
	and 070h		;1be9   ; 0x3F, para guardarlo en la velocidad del corredor: solo los bits de 0x70
	ld l,a			;1beb   ; 0x3F, para guardarlo en la velocidad del corredor, a L
	ld h,000h		;1bec   ; H a cero, para multiplicar solo L
	add hl,hl			;1bee   ; x 8: lo guarda en la velocidad del corredor
	add hl,hl			;1bef   ; HL x 2, y quedan 1
	add hl,hl			;1bf0   ; HL x 2, y ya esta
	ld a,h			;1bf1   ; H a cero, para multiplicar solo L, a A
	ex de,hl			;1bf2   ; HL pasa a DE, y al reves
	ld hl,(08e76h)		;1bf3   ; la linea del corredor en el mapa, con decimales
	and a			;1bf6   ; quita el acarreo antes de restar
	sbc hl,de		;1bf7   ; la linea del corredor en el mapa - DE
	ld a,(08e78h)		;1bf9
	sbc a,000h		;1bfc   ; A - 0, con el acarreo
	ld (08e7eh),a		;1bfe
	ld (08e7ch),hl		;1c01
	ld a,(08e77h)		;1c04   ; la linea del corredor en el mapa
	and 006h		;1c07   ; la linea del corredor en el mapa: solo los bits de 6
	rrca			;1c09   ; la linea del corredor en el mapa: gira a la derecha
	ld b,a			;1c0a   ; la linea del corredor en el mapa, a B
	ld d,060h		;1c0b
	ld a,(01c17h)		;1c0d   ; la columna del corredor en la pantalla
	ld e,a			;1c10   ; la columna del corredor en la pantalla, a E
	call apunta_una_figura		;1c11   ; B, que figura
	ei			;1c14   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1c15   ; fin de mueve_al_corredor

; ----------------------------------------------------------------------
; DATOS variables_1C16: la columna del corredor en la pantalla; la velocidad
;   del corredor
;   0x1c16..0x1c1a  (4 bytes)
DATA_variables_1C16:
	defb 000h,048h,000h,000h	; 1c16

; ======================================================================
; CODIGO 0x1c1a..0x1c4d  (51 bytes)
; ======================================================================


apunta_una_figura:		; B, que figura; E y D, donde
	ld hl,01c4eh		;1c1a   ; cuantas figuras hay apuntadas
	ld a,(hl)			;1c1d   ; lee cuantas figuras hay apuntadas
	inc (hl)			;1c1e   ; cuantas figuras hay apuntadas + 1
	add a,a			;1c1f   ; x 4: cuantas figuras hay apuntadas
	add a,a			;1c20   ; dos bytes por etapa
	ld hl,01c4fh		;1c21   ; figura, columna, linea y un byte sin usar
	add a,l			;1c24   ; HL + A, sin tocar otros registros: figura, columna, linea y un byte sin usar
	ld l,a			;1c25   ; L, ya sumado
	adc a,h			;1c26   ; el acarreo pasa a H
	sub l			;1c27   ; sin contar L dos veces
	ld h,a			;1c28   ; H, ya sumado: HL listo
	ld (hl),b			;1c29
	inc hl			;1c2a   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;1c2b
	inc hl			;1c2c   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;1c2d
	ret			;1c2e   ; fin de apunta_una_figura
pinta_las_figuras:		; Las apuntadas en esta vuelta
	ld hl,01c4eh		;1c2f   ; cuantas figuras hay apuntadas
	ld a,(hl)			;1c32   ; lee cuantas figuras hay apuntadas
	and a			;1c33   ; mira si A es cero
	ret z			;1c34   ; sale de pinta_las_figuras si es cero
	ld (hl),000h		;1c35   ; 0, en cuantas figuras hay apuntadas
	di			;1c37   ; sin interrupciones mientras: figura, columna, linea y un byte sin usar
	ld hl,01c4fh		;1c38   ; figura, columna, linea y un byte sin usar
pinta_las_figuras_1:
	push af			;1c3b   ; guarda A y banderas mientras llama a pinta_uno_de_la_calle
	ld b,(hl)			;1c3c   ; B, de figura, columna, linea y un byte sin usar
	inc hl			;1c3d   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	ld e,(hl)			;1c3e   ; E, byte bajo de figura, columna, linea y un byte sin usar
	inc hl			;1c3f   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	ld d,(hl)			;1c40   ; D, byte alto de figura, columna, linea y un byte sin usar
	inc hl			;1c41   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	inc hl			;1c42   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	push hl			;1c43   ; guarda HL mientras llama a pinta_uno_de_la_calle
	call pinta_uno_de_la_calle		;1c44   ; ciclista, moto o coche, cada uno de su tamanio
	pop hl			;1c47   ; HL otra vez, como en 0x1C43
	pop af			;1c48   ; A y banderas otra vez, como en 0x1C3B
	dec a			;1c49
	jr nz,pinta_las_figuras_1		;1c4a   ; no: atras, a 0x1C3B
	ret			;1c4c   ; fin de pinta_las_figuras

; ----------------------------------------------------------------------
; DATOS var_1C4D: Cuantas figuras hay apuntadas
;   0x1c4d..0x1c4f  (2 bytes)
DATA_var_1C4D:
	defb 0c9h,000h	; 1c4d

; ----------------------------------------------------------------------
; DATOS figuras_apuntadas: Figura, columna, linea y un byte sin usar
;   0x1c4f..0x1c9f  (80 bytes)
DATA_figuras_apuntadas:
	defb 099h,06eh,026h,000h,0e5h,0e1h,0dbh,098h,0beh,0c2h,0cch,06ch,0ebh,00eh,008h,009h	; 1c4f  .n&........l....
	defb 0ebh,0e1h,00eh,020h,009h,008h,03dh,0c2h,0a8h,06ch,0c3h,08fh,06ch,0e1h,0c3h,053h	; 1c5f  ... ..=..l..l..S
	defb 06ch,0c5h,0d5h,0e5h,0ebh,0cdh,064h,018h,0ebh,001h,020h,000h,03eh,004h,008h,07eh	; 1c6f  l.....d... .>..~
	defb 0d3h,098h,009h,07eh,0d3h,098h,009h,07eh,0d3h,098h,009h,07eh,0d3h,098h,009h,07eh	; 1c7f  ...~...~...~...~
	defb 0d3h,098h,009h,07eh,0d3h,098h,009h,07eh,0d3h,098h,009h,07eh,0d3h,098h,009h,008h	; 1c8f  ...~...~...~....

; ======================================================================
; CODIGO 0x1c9f..0x1d87  (232 bytes)
; ======================================================================


corredor_de_amarillo:		; Casillas de alrededor, si eran blancas
	ld hl,(08e7fh)		;1c9f   ; la esquina de la vista
	ld a,l			;1ca2   ; la esquina de la vista, byte bajo, a A
	and 003h		;1ca3   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;1ca5   ; la esquina de la vista, byte bajo, a B
	ld a,h			;1ca6   ; la esquina de la vista, byte alto, a A
	and 003h		;1ca7   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;1ca9   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;1caa   ; y otra vez por dos
	ld c,a			;1cab   ; sigue la cuenta del sitio en la tabla
	add a,a			;1cac   ; por dos: es el calculo de un sitio en una tabla
	ld e,a			;1cad   ; sigue la cuenta del sitio en la tabla
	add a,a			;1cae   ; por dos: es el calculo de un sitio en una tabla
	add a,c			;1caf   ; y se le suma C, para llegar al sitio
	add a,e			;1cb0   ; y se le suma E, para llegar al sitio
	add a,b			;1cb1   ; y se le suma B, para llegar al sitio
	ld hl,08fb9h		;1cb2   ; lo que habia en la memoria al grabar la cinta
	add a,l			;1cb5   ; HL + A, sin tocar otros registros: lo que habia en la memoria al grabar la cinta
	ld l,a			;1cb6   ; L, ya sumado
	adc a,h			;1cb7   ; el acarreo pasa a H
	sub l			;1cb8   ; sin contar L dos veces
	ld h,a			;1cb9   ; H, ya sumado: HL listo
	ex de,hl			;1cba   ; HL pasa a DE, y al reves
	ld hl,00188h		;1cbb   ; 0x0188: a lo que se suma
	add hl,de			;1cbe   ; 0x0188: a lo que se suma + DE
	ld a,(01c17h)		;1cbf   ; la columna del corredor en la pantalla
	srl a		;1cc2   ; entre 8: la columna del corredor en la pantalla
	srl a		;1cc4   ; entre 8: la columna del corredor en la pantalla
	srl a		;1cc6   ; entre 8: la columna del corredor en la pantalla
	add a,l			;1cc8   ; HL + A, sin tocar otros registros
	ld l,a			;1cc9   ; L, ya sumado
	adc a,h			;1cca   ; el acarreo pasa a H
	sub l			;1ccb   ; sin contar L dos veces
	ld h,a			;1ccc   ; H, ya sumado: HL listo
	ld bc,0001ch		;1ccd   ; 28: para sumarlo
	inc hl			;1cd0   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;1cd1   ; lee el byte que toca
	cp 038h		;1cd2   ; 0x38?
	jr nz,corredor_de_amarillo_1		;1cd4   ; no: adelante, a 0x1CD8
	ld (hl),070h		;1cd6
corredor_de_amarillo_1:
	add hl,bc			;1cd8   ; HL + 28
	ld a,(hl)			;1cd9   ; lee el byte que toca
	cp 038h		;1cda   ; 28: 0x38?
	jr nz,corredor_de_amarillo_2		;1cdc   ; no: adelante, a 0x1CE0
	ld (hl),070h		;1cde   ; 0x70, en 28
corredor_de_amarillo_2:
	add hl,bc			;1ce0   ; 28 + 28
	ld a,(hl)			;1ce1   ; lee el byte que toca
	cp 038h		;1ce2   ; 28: 0x38?
	jr nz,corredor_de_amarillo_3		;1ce4   ; no: adelante, a 0x1CE8
	ld (hl),070h		;1ce6   ; 0x70, en 28
corredor_de_amarillo_3:
	add hl,bc			;1ce8   ; 28 + 28
	ret			;1ce9   ; fin de corredor_de_amarillo
mira_la_acera:		; Las cinco casillas de alrededor
	ld hl,(08e7fh)		;1cea   ; la esquina de la vista
	ld a,l			;1ced   ; la esquina de la vista, byte bajo, a A
	and 003h		;1cee   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;1cf0   ; la esquina de la vista, byte bajo, a B
	ld a,h			;1cf1   ; la esquina de la vista, byte alto, a A
	and 003h		;1cf2   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;1cf4   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;1cf5   ; y otra vez por dos
	ld c,a			;1cf6   ; sigue la cuenta del sitio en la tabla
	add a,a			;1cf7   ; por dos: es el calculo de un sitio en una tabla
	ld e,a			;1cf8   ; sigue la cuenta del sitio en la tabla
	add a,a			;1cf9   ; por dos: es el calculo de un sitio en una tabla
	add a,c			;1cfa   ; y se le suma C, para llegar al sitio
	add a,e			;1cfb   ; y se le suma E, para llegar al sitio
	add a,b			;1cfc   ; y se le suma B, para llegar al sitio
	ld hl,08ff1h		;1cfd
	add a,l			;1d00   ; HL + A, sin tocar otros registros
	ld l,a			;1d01   ; L, ya sumado
	adc a,h			;1d02   ; el acarreo pasa a H
	sub l			;1d03   ; sin contar L dos veces
	ld h,a			;1d04   ; H, ya sumado: HL listo
	ex de,hl			;1d05   ; HL pasa a DE, y al reves
	ld hl,00134h		;1d06   ; 0x0134: a lo que se suma
	add hl,de			;1d09   ; 0x0134: a lo que se suma + DE
	ld a,(01c17h)		;1d0a   ; la columna del corredor en la pantalla
	srl a		;1d0d   ; entre 8: la columna del corredor en la pantalla
	srl a		;1d0f   ; entre 8: la columna del corredor en la pantalla
	srl a		;1d11   ; entre 8: la columna del corredor en la pantalla
	inc a			;1d13   ; la columna del corredor en la pantalla + 1
	add a,l			;1d14   ; HL + A, sin tocar otros registros
	ld l,a			;1d15   ; L, ya sumado
	adc a,h			;1d16   ; el acarreo pasa a H
	sub l			;1d17   ; sin contar L dos veces
	ld h,a			;1d18   ; H, ya sumado: HL listo
	ld d,000h		;1d19
	bit 6,(hl)		;1d1b   ; bit 6 de lo que hay en HL?
	jr z,mira_la_acera_1		;1d1d   ; no: adelante, a 0x1D21
	set 3,d		;1d1f   ; pone el bit 3 de D
mira_la_acera_1:
	ld bc,0001ah		;1d21   ; 26: para sumarlo
	add hl,bc			;1d24   ; HL + 26
	push hl			;1d25   ; guarda HL: hace falta para otra cosa
	bit 6,(hl)		;1d26   ; mira el bit 6 de lo que hay ahi
	jr z,mira_la_acera_2		;1d28   ; no: adelante, a 0x1D2C
	set 1,d		;1d2a   ; pone el bit 1 de D
mira_la_acera_2:
	inc hl			;1d2c   ; HL al byte siguiente, para la proxima
	inc hl			;1d2d   ; HL al byte siguiente, para la proxima
	inc hl			;1d2e   ; HL al byte siguiente, para la proxima
	inc hl			;1d2f   ; HL al byte siguiente, para la proxima
	bit 6,(hl)		;1d30   ; mira el bit 6 de lo que hay ahi
	jr z,mira_la_acera_3		;1d32   ; no: adelante, a 0x1D36
	set 0,d		;1d34   ; pone el bit 0 de D
mira_la_acera_3:
	pop hl			;1d36   ; HL otra vez, como en 0x1D25
	ld bc,00070h		;1d37   ; 112: para sumarlo
	add hl,bc			;1d3a   ; HL + 112
	bit 6,(hl)		;1d3b   ; mira el bit 6 de lo que hay ahi
	jr z,mira_la_acera_4		;1d3d   ; no: adelante, a 0x1D41
	set 1,d		;1d3f   ; pone el bit 1 de D
mira_la_acera_4:
	inc hl			;1d41   ; HL al byte siguiente, para la proxima
	inc hl			;1d42   ; HL al byte siguiente, para la proxima
	inc hl			;1d43   ; HL al byte siguiente, para la proxima
	inc hl			;1d44   ; HL al byte siguiente, para la proxima
	bit 6,(hl)		;1d45   ; mira el bit 6 de lo que hay ahi
	jr z,mira_la_acera_5		;1d47   ; no: adelante, a 0x1D4B: la cuenta de la caida
	set 0,d		;1d49   ; pone el bit 0 de D
mira_la_acera_5:
	ld hl,01d87h		;1d4b   ; la cuenta de la caida
	ld a,(hl)			;1d4e   ; lee la cuenta de la caida
	and a			;1d4f   ; mira si A es cero
	jr z,no_se_puede_por_ahi		;1d50   ; si: quita los mandos de los lados que estan tapados
	dec (hl)			;1d52   ; la cuenta de la caida - 1
	jr z,se_ha_caido		;1d53   ; si: al centro de la calle, ocho lineas mas atras y parado
	ret			;1d55   ; fin de mira_la_acera
no_se_puede_por_ahi:		; Quita los mandos de los lados que estan tapados
	ld a,d			;1d56   ; un lado tapado es un mando que no vale
	cpl			;1d57
	ld (01d88h),a		;1d58   ; guarda que mandos valen, segun las aceras
	bit 3,d		;1d5b   ; bit 3 de D?
	jr z,se_ha_caido_1		;1d5d   ; no: adelante, a 0x1D86: borra los puntos y pone el color A
	ld (hl),002h		;1d5f   ; dos vueltas y se le da por caido
	ret			;1d61   ; fin de no_se_puede_por_ahi
se_ha_caido:		; Al centro de la calle, ocho lineas mas atras y parado
	xor a			;1d62   ; A a cero, para la velocidad del corredor
	ld (01c18h),a		;1d63   ; guarda la velocidad del corredor
	ld bc,00008h		;1d66   ; ocho lineas mas atras
	ld hl,(08e77h)		;1d69   ; la linea del corredor en el mapa
	add hl,bc			;1d6c   ; la linea del corredor en el mapa + ocho lineas mas atras
	ld (08e77h),hl		;1d6d   ; guarda la linea del corredor en el mapa
	ld (08e7dh),hl		;1d70   ; guarda la linea en la vuelta siguiente
	ld a,008h		;1d73   ; 8, para la columna de la vista en el mapa
	ld (08e74h),a		;1d75   ; guarda la columna de la vista en el mapa
	ld (08e7ah),a		;1d78   ; guarda la columna de la vista en la vuelta siguiente
	ld a,048h		;1d7b   ; 0x48, para la columna del corredor en la pantalla
	ld (01c17h),a		;1d7d   ; guarda la columna del corredor en la pantalla
	call deshace_la_pantalla		;1d80   ; apaga casillas al azar y luego las que queden
	call pinta_la_calle		;1d83   ; las casillas que se ven, en la copia de la memoria
se_ha_caido_1:
	ret			;1d86   ; fin de se_ha_caido

; ----------------------------------------------------------------------
; DATOS variables_1D87: la cuenta de la caida; que mandos valen, segun las
;   aceras
;   0x1d87..0x1d89  (2 bytes)
DATA_variables_1D87:
	defb 000h,000h	; 1d87

; ----------------------------------------------------------------------
; DATOS letrero_tiempo_parcial: 5 por 2 casillas
;   0x1d89..0x1dd9  (80 bytes)
DATA_letrero_tiempo_parcial:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 1d89  ................
	defb 0ebh,0d1h,071h,0c0h,000h,08ah,01bh,04ah,020h,000h,08bh,015h,07ah,020h,000h,000h	; 1d99  ..q....J ...z ..
	defb 000h,000h,000h,000h,08bh,0d1h,041h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 1da9  ......A.........
	defb 000h,000h,003h,08ch,0e3h,04ch,080h,000h,000h,000h,000h,000h,003h,09eh,0e4h,05eh	; 1db9  .....L.........^
	defb 080h,002h,012h,094h,052h,080h,002h,012h,093h,052h,0e0h,000h,000h,000h,000h,000h	; 1dc9  ....R....R......

; ----------------------------------------------------------------------
; DATOS letrero_posicion: 6 por 2 casillas
;   0x1dd9..0x1e39  (96 bytes)
DATA_letrero_posicion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dd9  ................
	defb 000h,000h,003h,08eh,034h,0e9h,0c9h,000h,002h,051h,045h,00ah,02dh,000h,003h,091h	; 1de9  ....4....QE.-...
	defb 075h,00ah,02bh,000h,000h,000h,000h,000h,000h,000h,002h,00eh,064h,0e9h,0c9h,000h	; 1df9  u.+.........d...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ah,043h,099h,0ceh	; 1e09  ............:C..
	defb 077h,018h,000h,000h,000h,000h,000h,000h,032h,0c4h,03dh,0ceh,067h,03ch,022h,044h	; 1e19  w.......2.=.g<"D
	defb 025h,029h,044h,0a4h,03ah,043h,0a5h,029h,074h,0a4h,000h,000h,000h,000h,000h,000h	; 1e29  %)D.:C.)t.......

; ----------------------------------------------------------------------
; DATOS letrero_en_blanco: Para que parpadeen los demas
;   0x1e39..0x1e61  (40 bytes)
DATA_letrero_en_blanco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e39  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e49  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 1e59  ........

; ----------------------------------------------------------------------
; DATOS letrero_velocidad: 6 casillas
;   0x1e61..0x1e91  (48 bytes)
DATA_letrero_velocidad:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,08bh,0d0h,0e3h,02eh	; 1e61  ................
	defb 033h,080h,08ah,011h,014h,029h,04ah,040h,08bh,011h,014h,029h,07ah,040h,000h,000h	; 1e71  3....)J@...)z@..
	defb 000h,000h,000h,000h,073h,0dch,0e3h,02eh,04bh,080h,000h,000h,000h,000h,000h,000h	; 1e81  ....s...K.......

; ----------------------------------------------------------------------
; DATOS colores_del_marcador: 7 por 24, del Spectrum
;   0x1e91..0x1f39  (168 bytes)
DATA_colores_del_marcador:
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1e91  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1ea1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1eb1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1ec1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1ed1  ................
	defb 004h,004h,004h,004h,044h,044h,044h,046h,046h,047h,047h,045h,005h,046h,047h,047h	; 1ee1  ....DDDFFGGE.FGG
	defb 047h,047h,046h,006h,044h,004h,043h,042h,002h,047h,047h,047h,047h,047h,047h,047h	; 1ef1  GGF.D.CB.GGGGGGG
	defb 005h,045h,045h,045h,005h,047h,047h,006h,046h,046h,046h,006h,047h,047h,044h,044h	; 1f01  .EEE.GG.FFF.GGDD
	defb 044h,044h,044h,047h,047h,044h,044h,044h,044h,044h,044h,044h,005h,005h,045h,045h	; 1f11  DDDGGDDDDDDD..EE
	defb 005h,047h,047h,047h,006h,046h,046h,006h,047h,047h,044h,044h,044h,044h,044h,047h	; 1f21  .GGG.FF.GGDDDDDG
	defb 047h,044h,044h,044h,044h,044h,044h,044h	; 1f31  GDDDDDDD

; ----------------------------------------------------------------------
; DATOS mapa_pequenio_dibujo: 4 por 12 casillas
;   0x1f39..0x20b9  (384 bytes)
DATA_mapa_pequenio_dibujo:
	defb 0d0h,0dbh,0b6h,02fh,081h,040h,005h,001h,080h,0c0h,006h,001h,085h,040h,006h,001h	; 1f39  .../.@.......@..
	defb 080h,0c0h,006h,001h,001h,040h,005h,000h,0e0h,0c0h,006h,007h,000h,0c0h,006h,000h	; 1f49  .....@..........
	defb 081h,040h,005h,001h,000h,0c0h,006h,080h,082h,0c0h,005h,001h,080h,0c0h,006h,001h	; 1f59  .@..............
	defb 081h,040h,006h,001h,080h,040h,005h,001h,080h,0c0h,006h,001h,001h,040h,004h,000h	; 1f69  .@...@.......@..
	defb 080h,0c0h,005h,001h,000h,0c0h,006h,000h,0e1h,040h,005h,007h,002h,0c0h,004h,000h	; 1f79  .........@......
	defb 081h,040h,004h,081h,000h,0c0h,006h,000h,081h,040h,006h,001h,080h,0c0h,005h,001h	; 1f89  .@.......@......
	defb 080h,0c0h,006h,001h,081h,040h,005h,001h,080h,0c0h,006h,001h,000h,040h,006h,080h	; 1f99  .....@.......@..
	defb 081h,040h,004h,001h,000h,0c0h,005h,000h,0e0h,0c0h,006h,007h,000h,040h,005h,000h	; 1fa9  .@...........@..
	defb 081h,040h,004h,001h,000h,040h,006h,000h,080h,0c0h,005h,001h,081h,040h,006h,001h	; 1fb9  .@...@.......@..
	defb 080h,0c0h,005h,001h,000h,040h,004h,000h,081h,040h,006h,001h,000h,0c0h,005h,000h	; 1fc9  .....@...@......
	defb 0e0h,040h,006h,007h,000h,040h,005h,000h,080h,0c0h,006h,001h,001h,040h,004h,000h	; 1fd9  .@...@.......@..
	defb 080h,040h,005h,001h,080h,0c0h,006h,001h,080h,0c0h,006h,001h,002h,040h,004h,080h	; 1fe9  .@...........@..
	defb 080h,040h,005h,001h,001h,040h,006h,080h,0e0h,0c0h,004h,007h,001h,040h,005h,000h	; 1ff9  .@...@.......@..
	defb 080h,040h,006h,001h,000h,0c0h,006h,000h,080h,040h,004h,081h,081h,040h,004h,001h	; 2009  .@.......@...@..
	defb 080h,040h,006h,001h,000h,040h,005h,000h,080h,0c0h,006h,001h,001h,040h,005h,000h	; 2019  .@...@.......@..
	defb 0e0h,0c0h,006h,007h,000h,040h,004h,000h,081h,040h,004h,081h,000h,040h,006h,000h	; 2029  .....@...@...@..
	defb 080h,0c0h,005h,001h,080h,040h,006h,001h,081h,040h,004h,001h,000h,0c0h,005h,000h	; 2039  .....@...@......
	defb 081h,040h,006h,001h,000h,0c0h,006h,000h,0e0h,040h,004h,007h,000h,040h,005h,000h	; 2049  .@.......@...@..
	defb 080h,0c0h,006h,001h,001h,040h,005h,000h,080h,040h,006h,041h,080h,040h,004h,001h	; 2059  .....@...@.A.@..
	defb 080h,0c0h,006h,001h,001h,040h,004h,000h,080h,0c0h,005h,001h,000h,040h,006h,000h	; 2069  .....@.......@..
	defb 0e0h,0c0h,006h,007h,000h,040h,004h,080h,081h,040h,004h,001h,000h,040h,006h,000h	; 2079  .....@...@...@..
	defb 080h,0c0h,004h,001h,080h,040h,004h,001h,081h,040h,006h,001h,000h,040h,005h,000h	; 2089  .....@...@...@..
	defb 080h,0c0h,006h,001h,000h,040h,004h,000h,0e2h,040h,006h,007h,000h,0c0h,004h,080h	; 2099  .....@...@......
	defb 081h,040h,004h,001h,000h,0c0h,006h,001h,080h,0c0h,004h,001h,0e9h,0c0h,007h,02fh	; 20a9  .@............./

; ======================================================================
; CODIGO 0x20b9..0x216f  (182 bytes)
; ======================================================================


pinta_el_marcador:		; Las montanias, los letreros, el perfil y los pedales
	ld a,047h		;20b9
	call pantalla_de_un_color		;20bb   ; borra los puntos y pone el color A
	ld hl,01e91h		;20be   ; 7 por 24, del Spectrum
	ld de,02580h		;20c1
	ld b,018h		;20c4   ; 24 vueltas
	ld c,007h		;20c6
	call colores_de_un_dibujo		;20c8   ; los del Spectrum, pasados a los del MSX
	ld hl,01d89h		;20cb   ; 5 por 2 casillas
	ld b,080h		;20ce   ; 128 vueltas
	ld c,0b0h		;20d0
	ld d,002h		;20d2
	ld e,005h		;20d4
	call ensenia_un_dibujo		;20d6   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,01dd9h		;20d9   ; 6 por 2 casillas
	ld b,0a0h		;20dc   ; 160 vueltas
	ld c,0b0h		;20de
	ld d,002h		;20e0
	ld e,006h		;20e2
	call ensenia_un_dibujo		;20e4   ; D filas de E casillas, de la memoria a la VRAM
	ld ix,023e2h		;20e7
	ld b,090h		;20eb   ; 144 vueltas
	ld c,0b0h		;20ed
	call escribe_en_grande		;20ef   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,01e61h		;20f2   ; 6 casillas
	ld b,068h		;20f5   ; 104 vueltas
	ld c,0b0h		;20f7
	ld d,001h		;20f9
	ld e,006h		;20fb
	call ensenia_un_dibujo		;20fd   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,01f39h		;2100   ; 4 por 12 casillas
	ld b,000h		;2103   ; 0 vueltas
	ld c,0b8h		;2105
	ld d,00ch		;2107
	ld e,004h		;2109
	call ensenia_un_dibujo		;210b   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,031efh		;210e   ; tres, de 16 por 16
	ld de,03800h		;2111
	ld bc,00060h		;2114
	call copia_a_vram		;2117   ; BC bytes de HL a DE
	ret			;211a   ; fin de pinta_el_marcador
acaba_la_etapa:		; Guarda el tiempo y pasa al jugador siguiente
	call deshace_la_pantalla		;211b   ; apaga casillas al azar y luego las que queden
	ld b,064h		;211e   ; 100 vueltas
	ei			;2120   ; vuelven las interrupciones, y con ellas los relojes
acaba_la_etapa_1:
	halt			;2121
	djnz acaba_la_etapa_1		;2122   ; repite desde 0x2121, 100 vueltas: el tiempo y los letreros
	call parpadea_hasta_una_tecla		;2124   ; el tiempo y los letreros
	ld a,(0100eh)		;2127   ; cuantos juegan de verdad
	ld hl,0100fh		;212a   ; el jugador al que le toca
	cp (hl)			;212d   ; cuantos jugadores hay, contra el jugador al que le toca
	push af			;212e   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	ld a,(hl)			;212f   ; lee el jugador al que le toca
	inc (hl)			;2130   ; el jugador al que le toca + 1
	call tiempo_de_un_jugador		;2131   ; DE, donde esta el del jugador A
	ld hl,01646h		;2134   ; el reloj total
	ld bc,00009h		;2137   ; 9 bytes
	ldir		;213a   ; copia el reloj total
	pop af			;213c   ; A y banderas otra vez: cuantos jugadores hay
	jp nz,le_toca_a_uno		;213d   ; no: su nombre, el marcador y la carretera
	ld a,(0100eh)		;2140   ; cuantos jugadores hay
acaba_la_etapa_2:
	cp 005h		;2143   ; cinco renglones: cuatro jugadores y COMPUTER
	jp z,tabla_de_tiempos		;2145   ; si: los cinco
	inc a			;2148   ; cuantos jugadores hay + 1
	push af			;2149   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	call tiempo_de_un_jugador		;214a   ; DE, donde esta el del jugador A
	pop af			;214d   ; A y banderas otra vez: el quinto es COMPUTER
	push af			;214e   ; guarda A y banderas: el bucle lo gasta
	cp 005h		;214f   ; el quinto es COMPUTER
	ld a,000h		;2151   ; y se lleva siempre el primer tiempo de la tabla, que es el del primer rival
	jr z,acaba_la_etapa_3		;2153   ; si: adelante, a 0x2159: por nueve bytes
	ld a,r		;2155   ; a los que no juegan les toca uno cualquiera
	and 007h		;2157   ; uno de ocho
acaba_la_etapa_3:
	ld h,a			;2159   ; un numero al azar, a H
	add a,a			;215a   ; un numero al azar + un numero al azar
	add a,a			;215b   ; y otra vez por dos
	add a,a			;215c   ; y otra vez por dos
	add a,h			;215d   ; por nueve bytes
	ld hl,0216fh		;215e   ; ocho
	add a,l			;2161   ; y se le suma L, para llegar al sitio
	ld l,a			;2162   ; sigue la cuenta del sitio en la tabla
	ld a,h			;2163
	adc a,000h		;2164   ; A + 0, con el acarreo
	ld h,a			;2166
	ld bc,00009h		;2167   ; 9 bytes
	ldir		;216a   ; copia BC bytes de HL a DE
	pop af			;216c   ; A y banderas otra vez, como en 0x214E
	jr acaba_la_etapa_2		;216d   ; atras, a 0x2143: cinco renglones: cuatro jugadores y COMPUTER

; ----------------------------------------------------------------------
; DATOS tiempos_inventados: Ocho: el primero es el de COMPUTER, que se cambia
;   por el del primer rival si llega; los demas, al azar para los jugadores
;   que faltan
;   0x216f..0x21b7  (72 bytes)
DATA_tiempos_inventados:
	defb 000h,031h,031h,03ah,031h,031h,0ffh,09fh,002h,000h,031h,031h,03ah,031h,033h,0ffh	; 216f  .11:11....11:13.
	defb 0a1h,002h,000h,031h,031h,03ah,031h,035h,0ffh,0a3h,002h,000h,031h,031h,03ah,032h	; 217f  ...11:15....11:2
	defb 030h,0ffh,0a8h,002h,000h,031h,031h,03ah,032h,031h,0ffh,0a9h,002h,000h,031h,031h	; 218f  0....11:21....11
	defb 03ah,032h,034h,0ffh,0ach,002h,000h,031h,031h,03ah,032h,038h,0ffh,0b0h,002h,000h	; 219f  :24....11:28....
	defb 031h,031h,03ah,033h,033h,0ffh,0b5h,002h	; 21af  11:33...

; ----------------------------------------------------------------------
; DATOS textos_de_la_tabla: Textos
;   0x21b7..0x2227  (112 bytes)
DATA_textos_de_la_tabla:
	defb 000h,006h,044h,054h,049h,045h,04dh,050h,04fh,053h,0a0h,000h,009h,007h,050h,052h	; 21b7  ..DTIEMPOS....PR
	defb 049h,04dh,045h,052h,020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,0a0h,000h	; 21c7  IMER  JUGADOR ..
	defb 00ch,006h,053h,045h,047h,055h,04eh,044h,04fh,020h,04ah,055h,047h,041h,044h,04fh	; 21d7  ..SEGUNDO JUGADO
	defb 052h,020h,0a0h,000h,00fh,005h,054h,045h,052h,043h,045h,052h,020h,020h,04ah,055h	; 21e7  R ....TERCER  JU
	defb 047h,041h,044h,04fh,052h,020h,0a0h,000h,012h,004h,043h,055h,041h,052h,054h,04fh	; 21f7  GADOR ....CUARTO
	defb 020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,0a0h,000h,015h,003h,043h,04fh	; 2207    JUGADOR ....CO
	defb 04dh,050h,055h,054h,045h,052h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh	; 2217  MPUTER        ..

; ======================================================================
; CODIGO 0x2227..0x22a8  (129 bytes)
; ======================================================================


tabla_de_tiempos:		; Los cinco: cuatro jugadores y COMPUTER
	ld a,(01001h)		;2227   ; la prueba elegida, 0 la etapa completa
	and a			;222a   ; es cero? (la prueba elegida, 0 la etapa completa)
	jp nz,repite_o_sigue		;222b   ; no: la S o la N
	ld a,004h		;222e
	call pantalla_de_un_color		;2230   ; borra los puntos y pone el color A
	ld ix,021b7h		;2233   ; textos
	call escribe_los_textos		;2237   ; columna, linea y texto, hasta un 0xFF
	ld ix,023ebh		;223a
	ld b,040h		;223e
	ld c,0d0h		;2240
	call escribe_en_grande		;2242   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,023f4h		;2245
	ld b,058h		;2249
	ld c,0d0h		;224b
	call escribe_en_grande		;224d   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,023fdh		;2250
	ld b,070h		;2254
	ld c,0d0h		;2256
	call escribe_en_grande		;2258   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,02406h		;225b
	ld b,088h		;225f
	ld c,0d0h		;2261
	call escribe_en_grande		;2263   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,0240fh		;2266
	ld b,0a0h		;226a
	ld c,0d0h		;226c
	call escribe_en_grande		;226e   ; cifras de 8 por 16, hasta un 0xFF
	call espera_que_suelten		;2271   ; todas
	call espera_una_tecla		;2274   ; cualquiera
repite_o_sigue:		; La S o la N
	xor a			;2277   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;2278   ; borra los puntos y pone el color A
	ld ix,022aah		;227b   ; textos
	call escribe_los_textos		;227f   ; columna, linea y texto, hasta un 0xFF
repite_o_sigue_1:
	ld a,005h		;2282
	call una_fila_del_teclado		;2284   ; la fila A, entera
	and 001h		;2287   ; A: solo los bits de 1
	jp z,desde_el_primer_jugador		;2289   ; si: con los tiempos que traian
	ld a,004h		;228c
	call una_fila_del_teclado		;228e   ; la fila A, entera
	and 008h		;2291   ; A: solo los bits de 8
	jp z,a_la_etapa_siguiente		;2293   ; si: guarda los tiempos donde la cinta no los pisa
	jr repite_o_sigue_1		;2296   ; atras, a 0x2282: la fila A, entera
tiempo_de_un_jugador:		; DE, donde esta el del jugador A
	dec a			;2298
	ld d,a			;2299
	add a,a			;229a   ; de doble en doble, hasta por 8
	add a,a			;229b   ; de doble en doble, hasta por 8
	add a,a			;229c   ; de doble en doble, hasta por 8
	add a,d			;229d
	ld de,023eah		;229e   ; los tiempos de los cinco
	add a,e			;22a1   ; A + los tiempos de los cinco, byte bajo
	ld e,a			;22a2
	ld a,d			;22a3
	adc a,000h		;22a4   ; A + 0, con el acarreo
	ld d,a			;22a6
	ret			;22a7   ; fin de tiempo_de_un_jugador

; ----------------------------------------------------------------------
; DATOS hueco_22A8: A cero
;   0x22a8..0x22aa  (2 bytes)
DATA_hueco_22A8:
	defb 000h,000h	; 22a8

; ----------------------------------------------------------------------
; DATOS textos_para_seguir: Textos
;   0x22aa..0x22e9  (63 bytes)
DATA_textos_para_seguir:
	defb 000h,002h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,005h,044h,020h,053h,020h	; 22aa  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h,007h	; 22ba  REPITE LA FAS...
	defb 042h,020h,04eh,020h,043h,04fh,04dh,049h,045h,04eh,05ah,041h,020h,055h,04eh,041h	; 22ca  B N COMIENZA UNA
	defb 020h,04eh,055h,045h,056h,041h,020h,045h,054h,041h,050h,041h,020h,0a0h,0ffh	; 22da   NUEVA ETAPA ..

; ======================================================================
; CODIGO 0x22e9..0x2345  (92 bytes)
; ======================================================================


parpadea_hasta_una_tecla:		; El tiempo y los letreros
	ld hl,01d89h		;22e9   ; 5 por 2 casillas
	ld b,080h		;22ec
	ld c,0b0h		;22ee
	ld d,002h		;22f0
	ld e,005h		;22f2
	call ensenia_un_dibujo		;22f4   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,01dd9h		;22f7   ; 6 por 2 casillas
	ld b,0a0h		;22fa
	ld c,0b0h		;22fc
	ld d,002h		;22fe
	ld e,006h		;2300
	call ensenia_un_dibujo		;2302   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;2305   ; medio segundo
	ld hl,01e39h		;2308   ; para que parpadeen los demas
	ld b,080h		;230b
	ld c,0b0h		;230d
	ld d,001h		;230f
	ld e,005h		;2311
	call ensenia_un_dibujo		;2313   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,01e39h		;2316   ; para que parpadeen los demas
	ld b,088h		;2319
	ld c,0b0h		;231b
	ld d,001h		;231d
	ld e,005h		;231f
	call ensenia_un_dibujo		;2321   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,01e39h		;2324   ; para que parpadeen los demas
	ld b,0a0h		;2327
	ld c,0b0h		;2329
	ld d,001h		;232b
	ld e,006h		;232d
	call ensenia_un_dibujo		;232f   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,01e39h		;2332   ; para que parpadeen los demas
	ld b,0a8h		;2335
	ld c,0b0h		;2337
	ld d,001h		;2339
	ld e,006h		;233b
	call ensenia_un_dibujo		;233d   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;2340   ; medio segundo
	jr parpadea_hasta_una_tecla		;2343   ; el tiempo y los letreros

; ----------------------------------------------------------------------
; DATOS suelto_2345: Un byte que nadie usa
;   0x2345..0x2346  (1 bytes)
DATA_suelto_2345:
	defb 0c9h	; 2345

; ======================================================================
; CODIGO 0x2346..0x23a9  (99 bytes)
; ======================================================================


espera_o_tecla:		; Medio segundo; con una tecla, sale tambien de la que llama
	ld b,019h		;2346   ; 25 vueltas
espera_o_tecla_1:
	halt			;2348
	push bc			;2349   ; guarda BC mientras llama a hay_alguna_tecla
	call hay_alguna_tecla		;234a   ; mira las nueve filas
	pop bc			;234d   ; BC otra vez, como en 0x2349
	jr nz,espera_o_tecla_2		;234e   ; no: adelante, a 0x2353
	djnz espera_o_tecla_1		;2350   ; repite desde 0x2348, 25 vueltas: mira las nueve filas
	ret			;2352   ; fin de espera_o_tecla
espera_o_tecla_2:
	pop hl			;2353   ; saca HL, que se guardo antes de llegar aqui
	ret			;2354   ; fin de espera_o_tecla
a_la_etapa_siguiente:		; Guarda los tiempos donde la cinta no los pisa
	ld hl,023eah		;2355   ; los tiempos de los cinco
	ld de,01010h		;2358   ; los tiempos que pasan de una etapa a otra
	ld bc,0002dh		;235b   ; 45 bytes
	ldir		;235e   ; copia los tiempos de los cinco en: los tiempos que pasan de una etapa
	jp pide_la_cinta		;2360   ; pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo
dice_quien_corre:		; PRIMER, SEGUNDO... y carga su tiempo total
	ld a,(0100fh)		;2363   ; el jugador al que le toca
	push af			;2366   ; guarda A y banderas mientras llama a pantalla_de_un_color
	dec a			;2367   ; el jugador al que le toca - 1
	ld d,a			;2368   ; el jugador al que le toca, a D
	add a,a			;2369   ; el jugador al que le toca + el jugador al que le toca
	add a,a			;236a   ; y otra vez por dos
	add a,a			;236b   ; y otra vez por dos
	add a,d			;236c   ; y se le suma D, para llegar al sitio
	ld hl,01010h		;236d   ; los tiempos que pasan de una etapa a otra
	add a,l			;2370   ; y se le suma L, para llegar al sitio
	ld l,a			;2371   ; sigue la cuenta del sitio en la tabla
	ld a,h			;2372
	adc a,000h		;2373   ; A + 0, con el acarreo
	ld h,a			;2375
	ld de,01646h		;2376   ; el reloj total
	ld bc,00009h		;2379   ; 9 bytes
	ldir		;237c   ; copia BC bytes de HL a DE en: el reloj total
	xor a			;237e   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;237f   ; borra los puntos y pone el color A
	pop af			;2382   ; A y banderas otra vez, como en 0x2366
	dec a			;2383
	add a,a			;2384   ; de doble en doble, hasta por 8
	add a,a			;2385   ; de doble en doble, hasta por 8
	add a,a			;2386   ; de doble en doble, hasta por 8
	ld hl,023c1h		;2387
	add a,l			;238a
	ld l,a			;238b
	ld a,h			;238c
	adc a,000h		;238d   ; A + 0, con el acarreo
	ld h,a			;238f
	ld de,023ach		;2390   ; el nombre del que corre
	ld bc,00008h		;2393   ; 8 bytes
	ldir		;2396   ; copia BC bytes de HL a DE en: el nombre del que corre
	ld a,(0100eh)		;2398   ; cuantos jugadores hay
	ld ix,023a9h		;239b   ; PRIMER, SEGUNDO, TERCER y CUARTO
	call escribe_los_textos		;239f   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;23a2   ; todas
	call espera_una_tecla		;23a5   ; cualquiera
	ret			;23a8   ; fin de dice_quien_corre

; ----------------------------------------------------------------------
; DATOS textos_de_quien_corre: PRIMER, SEGUNDO, TERCER y CUARTO
;   0x23a9..0x23e1  (56 bytes)
DATA_textos_de_quien_corre:
	defb 006h,006h,045h,020h,020h,050h,052h,049h,04dh,045h,052h,020h,04ah,055h,047h,041h	; 23a9  ..E  PRIMER JUGA
	defb 044h,04fh,052h,020h,020h,020h,0a0h,0ffh,020h,020h,050h,052h,049h,04dh,045h,052h	; 23b9  DOR   ..  PRIMER
	defb 020h,053h,045h,047h,055h,04eh,044h,04fh,020h,020h,054h,045h,052h,043h,045h,052h	; 23c9   SEGUNDO  TERCER
	defb 020h,020h,043h,055h,041h,052h,054h,04fh	; 23d9    CUARTO

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Nueve bytes
;   0x23e1..0x23ea  (9 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 23e1  .00:00...

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_tabla: Los cinco, de nueve bytes
;   0x23ea..0x2417  (45 bytes)
DATA_tiempos_de_la_tabla:
	defb 02eh,04bh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23ea  .K..............
	defb 000h,000h,000h,000h,000h,0f4h,05eh,0e3h,0a6h,000h,000h,000h,000h,000h,000h,000h	; 23fa  ......^.........
	defb 000h,0c5h,058h,095h,0afh,000h,000h,084h,0d0h,0e4h,0a9h,000h,000h	; 240a  ..X..........

; ======================================================================
; CODIGO 0x2417..0x253f  (296 bytes)
; ======================================================================


mueve_a_los_rivales:		; Ciclistas, motos y coche; cada uno sigue una lista escrita
	ld iy,02fffh		;2417   ; veinticuatro, de diez bytes
	ld a,018h		;241b
mueve_a_los_rivales_1:
	push af			;241d   ; guarda A y banderas mientras llama a pinta_un_rival
	bit 7,(iy+007h)		;241e   ; ha llegado al final de su recorrido?
	jp nz,siguiente_rival		;2422   ; si: diez bytes mas alla
	ld l,(iy+004h)		;2425   ; por donde va su recorrido
	ld h,(iy+005h)		;2428   ; su recorrido, byte alto
	push hl			;242b   ; HL pasa a IX
	pop ix		;242c   ; y ya esta en IX
	inc (iy+006h)		;242e   ; las vueltas que lleva con ese mando, uno mas
	ld a,(iy+006h)		;2431   ; las vueltas que lleva con ese mando
	cp (ix+000h)		;2434   ; las vueltas de este tramo de su recorrido
	ld a,(ix+001h)		;2437   ; los mandos de este tramo
	jr c,mueve_a_los_rivales_2		;243a   ; si: adelante, a 0x2450: pone la marca
	inc ix		;243c   ; IX al byte siguiente: las vueltas que lleva con ese mando, a cero
	inc ix		;243e   ; IX al byte siguiente: las vueltas que lleva con ese mando, a cero
	ld (iy+006h),000h		;2440   ; las vueltas que lleva con ese mando, a cero
	ld a,(ix+001h)		;2444   ; los mandos de este tramo
	push ix		;2447   ; IX pasa a HL
	pop hl			;2449   ; y ya esta en HL
	ld (iy+004h),l		;244a   ; guarda por donde va su recorrido
	ld (iy+005h),h		;244d   ; guarda su recorrido, byte alto
mueve_a_los_rivales_2:
	cp 0ffh		;2450   ; es 0xFF?
	jr nz,mueve_a_los_rivales_3		;2452   ; no: adelante, a 0x245B: su rumbo y su velocidad
	set 7,(iy+007h)		;2454   ; pone la marca: ha llegado al final de su recorrido
	jp siguiente_rival		;2458   ; diez bytes mas alla
mueve_a_los_rivales_3:
	ld e,a			;245b   ; los mandos de este tramo, a E
	ld a,(iy+007h)		;245c   ; su rumbo y su velocidad
	and 00fh		;245f   ; su rumbo y su velocidad: solo los bits de 0x0F
	ld d,a			;2461   ; su rumbo y su velocidad, a D
	ld h,(iy+000h)		;2462   ; la columna del rival
	ld l,(iy+008h)		;2465   ; la columna, decimales
	ld bc,00040h		;2468   ; 64: para sumarlo
	bit 0,e		;246b   ; bit 0 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_4		;246d   ; no: adelante, a 0x2470: la columna del rival
	add hl,bc			;246f   ; HL + 64
mueve_a_los_rivales_4:
	bit 1,e		;2470   ; bit 1 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_5		;2472   ; no: adelante, a 0x2477: la columna del rival
	and a			;2474   ; quita el acarreo antes de restar
	sbc hl,bc		;2475   ; 64 - 64
mueve_a_los_rivales_5:
	ld (iy+000h),h		;2477   ; guarda la columna del rival
	ld (iy+008h),l		;247a   ; guarda la columna, decimales
	ld a,(iy+007h)		;247d   ; su rumbo y su velocidad
	and 0f0h		;2480   ; su rumbo y su velocidad: solo los bits de 0xF0
	ld d,a			;2482   ; su rumbo y su velocidad, a D
	and 030h		;2483   ; su rumbo y su velocidad: solo los bits de 0x30
	bit 2,e		;2485   ; bit 2 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_6		;2487   ; no: adelante, a 0x248B
	ld a,010h		;2489
mueve_a_los_rivales_6:
	bit 3,e		;248b   ; bit 3 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_7		;248d   ; no: adelante, a 0x2491: su rumbo y su velocidad
	ld a,020h		;248f   ; 0x20, para su rumbo y su velocidad
mueve_a_los_rivales_7:
	ld b,a			;2491   ; 0x20, para su rumbo y su velocidad, a B
	ld a,d			;2492   ; su rumbo y su velocidad, a A
	and 0cfh		;2493   ; su rumbo y su velocidad: solo los bits de 0xCF
	or b			;2495   ; su rumbo y su velocidad, junto con 0x20, para su rumbo y su velocidad
	ld (iy+007h),a		;2496   ; guarda su rumbo y su velocidad
	ld a,b			;2499   ; 0x20, para su rumbo y su velocidad, a A
	and 030h		;249a   ; 0x20, para su rumbo y su velocidad: solo los bits de 0x30
	jr z,mueve_a_los_rivales_10		;249c   ; si: adelante, a 0x24D6: si se ve
	ld de,0fe40h		;249e
	cp 020h		;24a1   ; 0x20, para su rumbo y su velocidad: 0x20?
	jr z,mueve_a_los_rivales_8		;24a3   ; si: adelante, a 0x24A8: la columna, byte alto
	ld de,0fe80h		;24a5
mueve_a_los_rivales_8:
	ld a,(iy+001h)		;24a8   ; la columna, byte alto
	cp 001h		;24ab   ; la columna, byte alto: 1?
	jr c,mueve_a_los_rivales_9		;24ad   ; si: adelante, a 0x24BE: la linea, decimales
	ld a,b			;24af   ; 0x20, para su rumbo y su velocidad, a A
	and 030h		;24b0   ; 0x20, para su rumbo y su velocidad: solo los bits de 0x30
	jr z,mueve_a_los_rivales_10		;24b2   ; si: adelante, a 0x24D6: si se ve
	ld de,0fd00h		;24b4
	cp 020h		;24b7   ; 0x20, para su rumbo y su velocidad: 0x20?
	jr z,mueve_a_los_rivales_9		;24b9   ; si: adelante, a 0x24BE: la linea, decimales
	ld de,0ff00h		;24bb   ; la rutina: lo que acaba de copiar ahi
mueve_a_los_rivales_9:
	ld l,(iy+009h)		;24be   ; la linea, decimales
	ld h,(iy+002h)		;24c1   ; la linea del rival
	ld a,(iy+003h)		;24c4   ; la linea, byte alto
	add hl,de			;24c7   ; HL + la rutina: lo que acaba de copiar ahi
	adc a,0ffh		;24c8   ; la linea, byte alto + 0xFF, con el acarreo
	jp m,mueve_a_los_rivales_10		;24ca   ; segun el signo, adelante
	ld (iy+009h),l		;24cd   ; guarda la linea, decimales
	ld (iy+002h),h		;24d0   ; guarda la linea del rival
	ld (iy+003h),a		;24d3   ; guarda la linea, byte alto
mueve_a_los_rivales_10:
	call pinta_un_rival		;24d6   ; si se ve
siguiente_rival:		; Diez bytes mas alla
	ld bc,0000ah		;24d9   ; 10: para sumarlo
	add iy,bc		;24dc   ; IY, 10 mas: a lo que sigue
	pop af			;24de   ; A y banderas otra vez, como en 0x241D
	dec a			;24df
	jp nz,mueve_a_los_rivales_1		;24e0   ; no: atras, a 0x241D: ha llegado al final de su recorrido
	ret			;24e3   ; fin de siguiente_rival
pinta_un_rival:		; Si se ve
	call esta_a_la_vista		;24e4   ; con acarreo si no se ve
	ret c			;24e7   ; sale de pinta_un_rival si esta_a_la_vista vuelve con C
	ld d,(iy+009h)		;24e8   ; la linea, decimales
	rl d		;24eb   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;24ed   ; A: a la izquierda, con el acarreo
	rl d		;24ef   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;24f1   ; A: a la izquierda, con el acarreo
	rl d		;24f3   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;24f5   ; A: a la izquierda, con el acarreo
	ld d,a			;24f7
	ex af,af'			;24f8   ; guarda A en el otro juego: la columna, decimales
	ld e,(iy+008h)		;24f9   ; la columna, decimales
	rl e		;24fc   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;24fe   ; A: a la izquierda, con el acarreo
	rl e		;2500   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2502   ; A: a la izquierda, con el acarreo
	rl e		;2504   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2506   ; A: a la izquierda, con el acarreo
	ld e,a			;2508
	ld a,(iy+001h)		;2509   ; la columna, byte alto
	and a			;250c   ; es cero? (la columna, byte alto)
	jr z,pinta_un_rival_3		;250d   ; si: adelante, a 0x252F: la linea del rival
	cp 002h		;250f   ; 2?
	ld a,(iy+002h)		;2511   ; la linea del rival
	jr z,pinta_un_rival_1		;2514   ; si: adelante, a 0x251F
	jr nc,pinta_un_rival_2		;2516   ; no: adelante, a 0x2527
	and 001h		;2518   ; la linea del rival: solo los bits de 1
	add a,004h		;251a   ; la linea del rival + 4
	ld b,a			;251c   ; la linea del rival, a B
	jr pinta_un_rival_4		;251d   ; adelante, a 0x2536: B, que figura
pinta_un_rival_1:
	and 002h		;251f   ; la linea del rival: solo los bits de 2
	rrca			;2521   ; la linea del rival: gira a la derecha
	add a,006h		;2522   ; la linea del rival + 6
	ld b,a			;2524   ; la linea del rival, a B
	jr pinta_un_rival_4		;2525   ; adelante, a 0x2536: B, que figura
pinta_un_rival_2:
	and 002h		;2527   ; la linea del rival: solo los bits de 2
	rrca			;2529   ; la linea del rival: gira a la derecha
	add a,008h		;252a   ; la linea del rival + 8
	ld b,a			;252c   ; la linea del rival, a B
	jr pinta_un_rival_4		;252d   ; adelante, a 0x2536: B, que figura
pinta_un_rival_3:
	ld a,(iy+002h)		;252f   ; la linea del rival
	and 006h		;2532   ; la linea del rival: solo los bits de 6
	rrca			;2534   ; la linea del rival: gira a la derecha
	ld b,a			;2535   ; la linea del rival, a B
pinta_un_rival_4:
	push de			;2536   ; guarda DE mientras llama a apunta_una_figura
	call apunta_una_figura		;2537   ; B, que figura
	pop de			;253a   ; DE otra vez: frena
	call choca_con_el_corredor		;253b   ; frena
	ret			;253e   ; fin de pinta_un_rival

; ----------------------------------------------------------------------
; DATOS recorridos_de_los_rivales: Parejas: cuantas vueltas y que mandos;
;   0xFF, se para
;   0x253f..0x2f0f  (2512 bytes)
DATA_recorridos_de_los_rivales:
	defb 040h,000h,005h,004h,01ah,005h,00bh,009h,010h,008h,001h,00ch,002h,004h,009h,005h	; 253f  @...............
	defb 003h,009h,004h,008h,002h,00ah,003h,006h,002h,002h,003h,00ah,003h,008h,002h,00ah	; 254f  ................
	defb 004h,008h,001h,009h,002h,008h,001h,00ah,001h,000h,006h,004h,001h,005h,002h,004h	; 255f  ................
	defb 001h,006h,003h,002h,003h,00ah,004h,002h,002h,00ah,00eh,008h,00ah,00ah,009h,002h	; 256f  ................
	defb 001h,000h,009h,001h,005h,005h,00fh,001h,007h,009h,003h,008h,009h,00ah,029h,002h	; 257f  ..............).
	defb 00ch,000h,002h,001h,006h,005h,005h,001h,006h,000h,00dh,001h,03ah,000h,01fh,001h	; 258f  ............:...
	defb 021h,000h,001h,002h,001h,000h,00bh,002h,037h,000h,00ah,001h,018h,000h,011h,002h	; 259f  !.......7.......
	defb 002h,000h,015h,002h,00dh,000h,017h,002h,015h,000h,01dh,001h,01eh,000h,01ah,002h	; 25af  ................
	defb 008h,000h,00ah,008h,011h,005h,001h,00dh,017h,009h,004h,00ah,003h,008h,001h,00ah	; 25bf  ................
	defb 003h,008h,001h,00ah,006h,008h,011h,00ah,003h,006h,007h,002h,003h,00ah,001h,008h	; 25cf  ................
	defb 003h,000h,001h,001h,007h,000h,008h,001h,006h,005h,023h,001h,003h,000h,006h,008h	; 25df  ..........#.....
	defb 002h,000h,003h,004h,002h,000h,003h,001h,004h,009h,001h,000h,006h,004h,001h,000h	; 25ef  ................
	defb 00bh,002h,003h,000h,003h,002h,001h,000h,020h,002h,001h,00ah,006h,008h,002h,000h	; 25ff  ........ .......
	defb 001h,002h,004h,000h,025h,001h,001h,005h,003h,004h,002h,000h,003h,008h,015h,002h	; 260f  ....%...........
	defb 006h,000h,013h,001h,00bh,000h,05bh,004h,00ch,006h,005h,00ah,006h,002h,008h,006h	; 261f  ......[.........
	defb 00fh,002h,011h,000h,002h,001h,005h,000h,009h,001h,012h,000h,008h,002h,002h,000h	; 262f  ................
	defb 00bh,001h,002h,000h,00eh,001h,002h,009h,002h,001h,002h,005h,006h,001h,030h,000h	; 263f  ..............0.
	defb 00dh,002h,005h,000h,006h,002h,007h,000h,002h,002h,001h,000h,007h,002h,006h,000h	; 264f  ................
	defb 012h,002h,01bh,000h,004h,008h,01ah,000h,006h,001h,006h,000h,010h,001h,003h,000h	; 265f  ................
	defb 00ah,001h,007h,000h,004h,002h,003h,006h,011h,002h,004h,000h,007h,001h,003h,009h	; 266f  ................
	defb 025h,001h,005h,000h,011h,002h,00bh,000h,006h,004h,046h,000h,019h,002h,015h,000h	; 267f  %.........F.....
	defb 013h,001h,012h,000h,001h,002h,002h,00ah,005h,002h,006h,000h,008h,001h,003h,000h	; 268f  ................
	defb 0ffh,0ffh,040h,000h,008h,004h,005h,005h,004h,009h,001h,00ah,002h,002h,003h,006h	; 269f  ..@.............
	defb 00ah,002h,00bh,000h,014h,002h,001h,000h,002h,008h,008h,000h,001h,004h,00bh,005h	; 26af  ................
	defb 003h,001h,007h,000h,002h,008h,01eh,000h,008h,002h,002h,006h,004h,002h,002h,000h	; 26bf  ................
	defb 003h,001h,001h,000h,002h,008h,002h,001h,002h,005h,004h,001h,001h,009h,001h,008h	; 26cf  ................
	defb 003h,001h,001h,005h,003h,004h,007h,000h,002h,008h,001h,001h,001h,005h,003h,001h	; 26df  ................
	defb 004h,009h,003h,008h,006h,000h,006h,001h,003h,005h,013h,001h,005h,000h,004h,002h	; 26ef  ................
	defb 002h,008h,001h,000h,002h,004h,001h,000h,001h,002h,001h,008h,001h,00ah,00fh,002h	; 26ff  ................
	defb 003h,000h,001h,002h,001h,000h,001h,002h,004h,000h,005h,002h,003h,006h,00dh,002h	; 270f  ................
	defb 001h,00ah,007h,002h,004h,006h,002h,004h,001h,006h,006h,004h,004h,005h,006h,001h	; 271f  ................
	defb 002h,009h,01eh,001h,001h,000h,001h,006h,007h,002h,00eh,008h,001h,000h,002h,004h	; 272f  ................
	defb 002h,000h,001h,008h,001h,000h,005h,004h,003h,000h,001h,002h,026h,000h,002h,008h	; 273f  ............&...
	defb 003h,000h,003h,004h,00ch,000h,002h,001h,001h,009h,007h,001h,00eh,000h,001h,002h	; 274f  ................
	defb 002h,006h,00bh,002h,001h,00ah,017h,002h,002h,000h,001h,001h,003h,000h,006h,001h	; 275f  ................
	defb 00dh,000h,00ah,001h,007h,000h,003h,001h,004h,005h,006h,004h,02fh,000h,009h,002h	; 276f  ............/...
	defb 01dh,000h,00dh,001h,010h,000h,008h,002h,00ah,000h,003h,008h,007h,002h,003h,006h	; 277f  ................
	defb 006h,002h,002h,00ah,009h,008h,002h,00ah,003h,008h,001h,00ah,012h,008h,007h,009h	; 278f  ................
	defb 015h,001h,002h,000h,009h,002h,02bh,004h,00ch,006h,003h,004h,004h,005h,005h,004h	; 279f  ......+.........
	defb 00bh,006h,009h,004h,00ch,005h,001h,001h,003h,009h,001h,001h,001h,004h,009h,005h	; 27af  ................
	defb 006h,000h,004h,001h,009h,000h,003h,001h,005h,000h,00ch,001h,031h,000h,010h,002h	; 27bf  ............1...
	defb 004h,000h,002h,002h,035h,000h,001h,008h,001h,009h,002h,001h,006h,005h,00ch,001h	; 27cf  ....5...........
	defb 010h,000h,00dh,001h,007h,000h,004h,002h,004h,000h,007h,001h,009h,000h,01fh,002h	; 27df  ................
	defb 003h,000h,00dh,001h,014h,000h,002h,001h,001h,000h,002h,001h,004h,000h,001h,001h	; 27ef  ................
	defb 010h,000h,004h,008h,003h,00ah,00dh,008h,002h,00ah,002h,002h,003h,006h,016h,002h	; 27ff  ................
	defb 00bh,000h,006h,002h,075h,000h,010h,002h,02eh,000h,016h,001h,001h,009h,02fh,008h	; 280f  ....u........./.
	defb 00ah,009h,005h,008h,002h,004h,001h,005h,002h,001h,005h,009h,003h,005h,001h,001h	; 281f  ................
	defb 011h,000h,01fh,008h,009h,009h,016h,008h,001h,004h,001h,006h,00eh,002h,001h,00ah	; 282f  ................
	defb 00ch,008h,005h,00ah,009h,008h,00ah,00ah,003h,006h,021h,002h,009h,000h,003h,008h	; 283f  ..........!.....
	defb 001h,000h,003h,004h,001h,000h,00dh,001h,001h,009h,002h,001h,001h,005h,003h,001h	; 284f  ................
	defb 002h,000h,009h,001h,001h,009h,009h,001h,027h,000h,0ffh,0ffh,040h,000h,015h,004h	; 285f  ........'...@...
	defb 004h,008h,003h,004h,002h,008h,003h,00ah,002h,002h,001h,006h,003h,002h,004h,00ah	; 286f  ................
	defb 003h,002h,002h,004h,011h,000h,008h,008h,001h,000h,004h,004h,005h,008h,00ch,004h	; 287f  ................
	defb 002h,008h,001h,002h,002h,006h,003h,002h,003h,001h,001h,009h,002h,001h,001h,005h	; 288f  ................
	defb 002h,001h,004h,009h,002h,008h,009h,000h,004h,002h,00dh,000h,001h,002h,002h,000h	; 289f  ................
	defb 01bh,004h,00ch,005h,005h,009h,003h,001h,009h,005h,001h,001h,002h,009h,002h,008h	; 28af  ................
	defb 005h,002h,001h,000h,006h,004h,003h,006h,021h,002h,003h,000h,002h,001h,003h,000h	; 28bf  ........!.......
	defb 003h,008h,002h,009h,003h,001h,002h,005h,00ah,001h,02ah,000h,007h,001h,00fh,009h	; 28cf  ..........*.....
	defb 001h,001h,003h,005h,002h,004h,001h,006h,005h,002h,004h,00ah,007h,000h,002h,004h	; 28df  ................
	defb 001h,006h,00fh,002h,002h,008h,002h,000h,00ah,004h,004h,006h,005h,004h,001h,005h	; 28ef  ................
	defb 009h,001h,001h,004h,001h,005h,002h,001h,005h,005h,002h,004h,002h,006h,005h,004h	; 28ff  ................
	defb 00dh,005h,001h,001h,002h,000h,002h,001h,001h,000h,006h,008h,002h,00ah,002h,008h	; 290f  ................
	defb 016h,000h,002h,004h,002h,000h,039h,002h,006h,000h,006h,001h,004h,009h,019h,001h	; 291f  ......9.........
	defb 009h,005h,001h,004h,04eh,000h,005h,002h,003h,000h,003h,008h,002h,009h,002h,000h	; 292f  ....N...........
	defb 009h,001h,004h,000h,009h,002h,006h,006h,014h,002h,002h,000h,003h,002h,001h,000h	; 293f  ................
	defb 00eh,008h,002h,009h,003h,001h,027h,005h,001h,004h,02eh,000h,008h,002h,001h,00ah	; 294f  ......'.........
	defb 003h,002h,002h,006h,002h,00ah,018h,002h,008h,001h,00eh,005h,008h,001h,008h,000h	; 295f  ................
	defb 011h,008h,004h,000h,008h,001h,008h,000h,013h,004h,00ch,000h,006h,001h,051h,000h	; 296f  ..............Q.
	defb 003h,008h,010h,000h,002h,004h,00ch,000h,004h,008h,001h,00ah,005h,002h,003h,006h	; 297f  ................
	defb 029h,002h,002h,00ah,004h,008h,007h,00ah,007h,008h,001h,009h,00dh,001h,004h,005h	; 298f  )...............
	defb 022h,001h,016h,000h,00ah,002h,002h,000h,018h,008h,006h,00ah,00ch,002h,016h,006h	; 299f  "...............
	defb 007h,000h,003h,001h,00ch,009h,007h,001h,024h,005h,00dh,000h,002h,008h,002h,00ah	; 29af  ........$.......
	defb 012h,002h,007h,006h,034h,004h,001h,006h,002h,00ah,004h,002h,013h,006h,001h,004h	; 29bf  ....4...........
	defb 004h,005h,002h,009h,004h,001h,02ch,005h,011h,004h,005h,006h,007h,002h,001h,00ah	; 29cf  ......,.........
	defb 003h,008h,002h,004h,002h,000h,002h,008h,002h,001h,002h,005h,002h,001h,002h,005h	; 29df  ................
	defb 002h,000h,003h,002h,001h,00ah,001h,002h,002h,006h,001h,002h,011h,00ah,003h,008h	; 29ef  ................
	defb 001h,009h,00ah,001h,002h,005h,00ch,001h,006h,009h,004h,008h,00ah,00ah,00ch,002h	; 29ff  ................
	defb 003h,006h,038h,004h,00fh,000h,0ffh,0ffh,040h,000h,003h,004h,00bh,006h,00dh,004h	; 2a0f  ..8.....@.......
	defb 001h,008h,002h,00ah,002h,002h,002h,006h,004h,002h,002h,00ah,004h,002h,001h,006h	; 2a1f  ................
	defb 009h,004h,003h,005h,00bh,001h,005h,009h,016h,001h,002h,005h,00ah,001h,00dh,000h	; 2a2f  ................
	defb 002h,008h,004h,000h,002h,004h,033h,006h,015h,008h,01ah,004h,024h,009h,001h,005h	; 2a3f  ......3.....$...
	defb 02fh,004h,001h,006h,003h,00ah,003h,002h,010h,000h,009h,004h,007h,005h,002h,004h	; 2a4f  /...............
	defb 002h,005h,006h,004h,004h,005h,002h,004h,003h,006h,001h,004h,001h,006h,002h,004h	; 2a5f  ................
	defb 023h,006h,022h,005h,016h,008h,00bh,00ah,009h,004h,001h,006h,004h,004h,007h,006h	; 2a6f  #.".............
	defb 00ch,004h,007h,005h,001h,00dh,00eh,009h,00ah,005h,018h,004h,004h,006h,00dh,002h	; 2a7f  ................
	defb 006h,00ah,002h,002h,001h,000h,005h,001h,004h,000h,014h,002h,008h,001h,007h,002h	; 2a8f  ................
	defb 009h,000h,001h,002h,001h,000h,008h,002h,008h,000h,01ah,001h,004h,002h,00ah,004h	; 2a9f  ................
	defb 00fh,000h,017h,002h,001h,003h,00dh,001h,001h,000h,003h,002h,003h,000h,017h,002h	; 2aaf  ................
	defb 009h,000h,007h,001h,001h,009h,001h,001h,001h,005h,036h,001h,001h,000h,007h,008h	; 2abf  ..........6.....
	defb 00dh,004h,002h,005h,005h,004h,002h,005h,00ch,004h,001h,005h,013h,004h,013h,006h	; 2acf  ................
	defb 003h,004h,001h,005h,021h,004h,02ch,006h,001h,004h,013h,005h,001h,00dh,007h,009h	; 2adf  ....!.,.........
	defb 012h,005h,011h,006h,006h,00ah,020h,008h,005h,009h,00bh,008h,006h,00ah,004h,006h	; 2aef  ...... .........
	defb 016h,002h,003h,00ah,002h,002h,002h,006h,001h,000h,015h,001h,002h,009h,003h,008h	; 2aff  ................
	defb 002h,009h,001h,008h,001h,009h,010h,008h,002h,009h,00fh,001h,001h,002h,002h,006h	; 2b0f  ................
	defb 004h,002h,003h,00ah,002h,002h,001h,001h,004h,000h,003h,002h,003h,006h,002h,001h	; 2b1f  ................
	defb 001h,009h,001h,001h,001h,005h,002h,001h,002h,009h,006h,001h,005h,002h,002h,000h	; 2b2f  ................
	defb 002h,001h,004h,000h,008h,004h,006h,002h,001h,00ah,018h,002h,001h,000h,003h,001h	; 2b3f  ................
	defb 006h,005h,00ch,001h,005h,009h,007h,008h,001h,00ah,002h,008h,010h,009h,001h,008h	; 2b4f  ................
	defb 010h,00ah,003h,002h,006h,006h,035h,004h,011h,006h,031h,004h,004h,008h,001h,009h	; 2b5f  ......5...1.....
	defb 001h,001h,003h,005h,005h,001h,001h,009h,003h,006h,003h,004h,003h,005h,001h,004h	; 2b6f  ................
	defb 002h,005h,003h,004h,006h,005h,002h,009h,002h,001h,002h,005h,003h,001h,002h,005h	; 2b7f  ................
	defb 002h,001h,004h,004h,003h,005h,009h,008h,001h,000h,006h,004h,001h,005h,00eh,001h	; 2b8f  ................
	defb 006h,009h,007h,008h,01eh,004h,006h,005h,003h,004h,006h,008h,002h,002h,001h,006h	; 2b9f  ................
	defb 005h,002h,001h,00ah,001h,002h,001h,006h,004h,002h,003h,00ah,001h,009h,001h,008h	; 2baf  ................
	defb 002h,009h,006h,008h,001h,00ah,001h,002h,002h,006h,002h,004h,009h,005h,009h,004h	; 2bbf  ................
	defb 001h,001h,002h,008h,001h,00ah,008h,002h,002h,006h,021h,002h,002h,00ah,002h,002h	; 2bcf  ..........!.....
	defb 002h,006h,00ah,002h,022h,000h,0ffh,0ffh,060h,000h,025h,004h,00fh,005h,075h,000h	; 2bdf  ...."...`.%...u.
	defb 00dh,001h,031h,000h,008h,002h,02fh,000h,00eh,002h,069h,000h,014h,001h,06bh,000h	; 2bef  ..1.../...i...k.
	defb 011h,002h,077h,000h,01bh,001h,0fch,000h,006h,002h,08dh,000h,01eh,002h,019h,001h	; 2bff  ..w.............
	defb 09ah,000h,017h,002h,050h,000h,010h,001h,0bfh,000h,00dh,002h,00bh,000h,01bh,001h	; 2c0f  ....P...........
	defb 0aeh,000h,016h,008h,022h,004h,020h,000h,01dh,002h,06ah,000h,011h,001h,080h,000h	; 2c1f  ....". ...j.....
	defb 00ch,002h,040h,000h,005h,002h,075h,000h,011h,001h,0a4h,000h,00dh,001h,0dah,000h	; 2c2f  ..@...u.........
	defb 004h,002h,06ch,000h,00fh,002h,028h,000h,0ffh,0ffh,040h,000h,006h,008h,022h,009h	; 2c3f  ..l...(...@...".
	defb 027h,008h,02fh,00ah,001h,008h,01ah,000h,03dh,001h,009h,000h,03dh,002h,044h,001h	; 2c4f  './.....=...=.D.
	defb 027h,002h,009h,000h,01fh,001h,001h,000h,03ch,002h,001h,003h,032h,001h,003h,000h	; 2c5f  '.......<...2...
	defb 023h,002h,008h,000h,01ah,001h,007h,000h,009h,001h,00ah,000h,02bh,002h,00bh,000h	; 2c6f  #...........+...
	defb 009h,002h,00ch,000h,042h,001h,008h,000h,040h,002h,006h,000h,03bh,001h,004h,000h	; 2c7f  ....B...@...;...
	defb 01ch,002h,00fh,000h,01eh,001h,010h,000h,02ch,002h,04ah,000h,031h,001h,002h,000h	; 2c8f  ........,.J.1...
	defb 043h,002h,007h,000h,01dh,001h,01dh,000h,01bh,002h,009h,000h,032h,001h,009h,000h	; 2c9f  C...........2...
	defb 015h,002h,01bh,000h,01dh,001h,00ah,000h,016h,002h,026h,000h,01bh,002h,00fh,000h	; 2caf  ..........&.....
	defb 019h,001h,027h,000h,0ffh,0ffh,040h,000h,013h,008h,009h,009h,00bh,008h,01bh,009h	; 2cbf  ..'...@.........
	defb 009h,008h,033h,00ah,016h,008h,03eh,009h,016h,000h,03ah,006h,01dh,000h,021h,001h	; 2ccf  ..3...>...:...!.
	defb 073h,000h,01ch,001h,031h,000h,00ch,002h,038h,000h,00ch,002h,00ah,000h,012h,002h	; 2cdf  s...1...8.......
	defb 003h,000h,002h,002h,001h,000h,004h,002h,005h,000h,007h,001h,018h,000h,006h,002h	; 2cef  ................
	defb 01bh,000h,00eh,002h,002h,000h,008h,001h,001h,000h,009h,002h,014h,000h,002h,002h	; 2cff  ................
	defb 01fh,000h,002h,002h,003h,000h,035h,001h,008h,002h,006h,000h,029h,002h,01ch,000h	; 2d0f  ......5.....)...
	defb 00eh,001h,004h,000h,031h,001h,030h,000h,00bh,002h,009h,000h,009h,001h,002h,000h	; 2d1f  ....1.0.........
	defb 007h,002h,001h,000h,00ah,001h,010h,000h,01fh,002h,024h,000h,00eh,001h,005h,000h	; 2d2f  ..........$.....
	defb 014h,002h,001h,000h,018h,001h,003h,000h,003h,001h,010h,000h,002h,002h,002h,000h	; 2d3f  ................
	defb 004h,002h,005h,000h,004h,002h,002h,000h,015h,001h,00ch,000h,028h,002h,00eh,000h	; 2d4f  ............(...
	defb 00fh,001h,001h,000h,006h,002h,018h,000h,020h,002h,009h,000h,004h,002h,01ch,000h	; 2d5f  ........ .......
	defb 032h,004h,01dh,005h,01ah,006h,003h,004h,040h,005h,00eh,004h,019h,006h,02dh,004h	; 2d6f  2.......@.....-.
	defb 017h,005h,008h,004h,002h,006h,002h,004h,043h,006h,01fh,004h,0ffh,0ffh,040h,000h	; 2d7f  ........C.....@.
	defb 006h,008h,00bh,009h,01eh,008h,00eh,009h,017h,008h,002h,00ah,00ch,006h,00eh,002h	; 2d8f  ................
	defb 014h,00ah,018h,008h,00ch,00ah,004h,008h,027h,009h,007h,005h,013h,001h,019h,002h	; 2d9f  ........'.......
	defb 007h,001h,001h,003h,010h,002h,006h,001h,01ch,000h,019h,008h,00ch,00ah,002h,006h	; 2daf  ................
	defb 00ch,004h,00ah,005h,004h,001h,003h,009h,007h,008h,00eh,009h,009h,001h,004h,004h	; 2dbf  ................
	defb 004h,000h,01bh,002h,00bh,000h,007h,002h,00ch,000h,00bh,008h,004h,000h,028h,002h	; 2dcf  ..............(.
	defb 005h,000h,005h,002h,002h,000h,023h,001h,010h,005h,00dh,001h,010h,000h,002h,002h	; 2ddf  ......#.........
	defb 021h,00ah,009h,008h,025h,009h,019h,008h,001h,000h,002h,004h,028h,006h,010h,004h	; 2def  !...%.......(...
	defb 00fh,006h,005h,004h,024h,005h,002h,001h,014h,009h,01fh,00ah,014h,008h,013h,00ah	; 2dff  ....$...........
	defb 001h,008h,00dh,009h,00dh,005h,023h,001h,00ch,000h,021h,002h,033h,000h,00bh,001h	; 2e0f  ......#...!.3...
	defb 00dh,009h,00ah,008h,001h,009h,00ch,008h,029h,00ah,01ah,009h,00dh,008h,01ch,00ah	; 2e1f  ........).......
	defb 010h,008h,00fh,009h,01fh,008h,01dh,00ah,013h,008h,001h,00ch,005h,004h,042h,005h	; 2e2f  ..............B.
	defb 001h,004h,014h,006h,024h,004h,030h,006h,00ch,004h,02ch,005h,013h,004h,008h,005h	; 2e3f  ....$.0...,.....
	defb 00dh,009h,012h,00ah,010h,009h,00fh,00ah,043h,000h,019h,002h,019h,000h,0ffh,0ffh	; 2e4f  ........C.......
	defb 040h,000h,009h,008h,00bh,00ah,025h,008h,009h,004h,020h,005h,021h,004h,032h,006h	; 2e5f  @.....%... .!.2.
	defb 00ah,004h,031h,008h,019h,009h,025h,008h,003h,004h,014h,005h,011h,004h,00eh,006h	; 2e6f  ..1...%.........
	defb 023h,004h,023h,005h,005h,004h,00dh,006h,00bh,004h,014h,006h,00dh,004h,006h,005h	; 2e7f  #.#.............
	defb 019h,004h,001h,00ch,017h,008h,01dh,00ah,014h,008h,001h,00ch,002h,004h,00bh,006h	; 2e8f  ................
	defb 014h,004h,041h,005h,00bh,004h,00eh,006h,017h,004h,01dh,00ah,018h,008h,00bh,00ah	; 2e9f  ..A.............
	defb 012h,008h,01dh,009h,018h,005h,008h,004h,01bh,006h,00eh,004h,01ch,006h,010h,004h	; 2eaf  ................
	defb 017h,005h,010h,004h,039h,008h,010h,009h,015h,008h,022h,00ah,001h,00eh,001h,006h	; 2ebf  ....9.....".....
	defb 026h,004h,009h,006h,00fh,004h,02eh,005h,00bh,004h,00eh,006h,020h,004h,014h,006h	; 2ecf  &........... ...
	defb 04eh,004h,012h,005h,027h,004h,01bh,005h,002h,004h,007h,006h,001h,00eh,014h,00ah	; 2edf  N...'...........
	defb 01ah,008h,00bh,009h,00ch,008h,017h,00ah,00fh,008h,00bh,009h,01bh,008h,022h,009h	; 2eef  ..............".
	defb 005h,008h,020h,00ah,00bh,008h,022h,00ah,01fh,008h,014h,009h,00fh,00fh,0ffh,0ffh	; 2eff  .. ...".........

; ----------------------------------------------------------------------
; DATOS rivales_al_principio: Veinticuatro, de diez bytes; el byte alto de la
;   columna dice si es ciclista, moto o coche
;   0x2f0f..0x2fff  (240 bytes)
DATA_rivales_al_principio:
	defb 010h,000h,040h,00bh,049h,02ch,03fh,000h,000h,000h,010h,000h,040h,00bh,049h,02ch	; 2f0f  ..@.I,?.....@.I,
	defb 034h,000h,000h,000h,010h,000h,040h,00bh,049h,02ch,02fh,000h,000h,000h,010h,000h	; 2f1f  4.....@.I,/.....
	defb 040h,00bh,049h,02ch,025h,000h,000h,000h,010h,000h,040h,00bh,049h,02ch,01ah,000h	; 2f2f  @.I,%.....@.I,..
	defb 000h,000h,016h,000h,070h,00bh,08dh,02dh,03fh,000h,000h,000h,016h,000h,070h,00bh	; 2f3f  ....p..-?.....p.
	defb 08dh,02dh,03ah,000h,000h,000h,016h,000h,070h,00bh,08dh,02dh,030h,000h,000h,000h	; 2f4f  .-:.....p..-0...
	defb 014h,000h,060h,00bh,05fh,02eh,03fh,000h,000h,000h,014h,000h,060h,00bh,05fh,02eh	; 2f5f  ..`._.?.....`._.
	defb 030h,000h,000h,000h,014h,000h,060h,00bh,05fh,02eh,025h,000h,000h,000h,014h,000h	; 2f6f  0.....`._.%.....
	defb 060h,00bh,05fh,02eh,020h,000h,000h,000h,014h,000h,060h,00bh,05fh,02eh,01ah,000h	; 2f7f  `._. .....`._...
	defb 000h,000h,010h,000h,050h,00bh,0c5h,02ch,03fh,000h,000h,000h,010h,000h,050h,00bh	; 2f8f  ....P..,?.....P.
	defb 0c5h,02ch,03ah,000h,000h,000h,010h,000h,050h,00bh,0c5h,02ch,035h,000h,000h,000h	; 2f9f  .,:.....P..,5...
	defb 010h,000h,050h,00bh,0c5h,02ch,02fh,000h,000h,000h,010h,000h,050h,00bh,0c5h,02ch	; 2faf  ..P..,/.....P..,
	defb 010h,000h,000h,000h,010h,000h,050h,00bh,0c5h,02ch,01ah,000h,000h,000h,010h,001h	; 2fbf  ......P..,......
	defb 0a0h,00bh,03fh,025h,03fh,000h,000h,000h,014h,001h,0a0h,00bh,0a1h,026h,03fh,000h	; 2fcf  ..?%?........&?.
	defb 000h,000h,016h,002h,040h,00bh,06bh,028h,03fh,000h,000h,000h,016h,002h,0b0h,00bh	; 2fdf  ....@.k(?.......
	defb 017h,02ah,03fh,000h,000h,000h,010h,003h,0c0h,00bh,0e7h,02bh,020h,000h,000h,000h	; 2fef  .*?........+ ...

; ----------------------------------------------------------------------
; DATOS rivales: Veinticuatro, de diez bytes
;   0x2fff..0x30ef  (240 bytes)
DATA_rivales:
	defb 0cbh,03ch,01fh,0cbh,03ch,01fh,0cbh,03ch,01fh,0d6h,008h,047h,016h,002h,0cdh,045h	; 2fff  .<..<..<...G...E
	defb 030h,02ah,08bh,06bh,07dh,0cbh,03ch,01fh,0cbh,03ch,01fh,0cbh,03ch,01fh,0c6h,0d4h	; 300f  0*.k}.<..<..<...
	defb 04fh,02ah,08eh,06bh,07dh,0cbh,03ch,01fh,0cbh,03ch,01fh,0cbh,03ch,01fh,0cbh,03ch	; 301f  O*.k}.<..<..<..<
	defb 01fh,03dh,03dh,047h,0d6h,006h,047h,016h,000h,01eh,00ah,0cdh,045h,030h,016h,001h	; 302f  .==G..G.....E0..
	defb 01eh,004h,0cdh,045h,030h,0c9h,021h,000h,01bh,07ah,087h,087h,06fh,078h,0cdh,02dh	; 303f  ...E0.!..z..ox.-
	defb 018h,023h,079h,0cdh,02dh,018h,023h,07ah,087h,087h,0cdh,02dh,018h,023h,07bh,0cdh	; 304f  .#y.-.#z...-.#{.
	defb 02dh,018h,021h,00ch,01bh,0c3h,0abh,014h,000h,000h,000h,004h,00ch,013h,020h,040h	; 305f  -.!........... @
	defb 020h,013h,00ch,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h	; 306f   ...............
	defb 080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,00ch,01fh,03fh,07fh	; 307f  ..............?.
	defb 03fh,01fh,00ch,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,080h	; 308f  ?...............
	defb 080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h	; 309f  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30af  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,0c6h,010h,0feh,038h,0d8h,07ah	; 30cf  .........z...8.z
	defb 0feh,048h,030h,00dh,07bh,0c6h,00ch,0feh,058h,0d8h,07bh,0feh,064h,030h,002h,0a7h	; 30df  .H0.{...X.{.d0..

; ======================================================================
; CODIGO 0x30ef..0x31ef  (256 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;30ef   ; la columna del rival
	ld d,000h		;30f2
	ld hl,(08e74h)		;30f4   ; la columna de la vista en el mapa
	push hl			;30f7   ; guarda HL: hace falta para otra cosa
	push de			;30f8   ; guarda DE: hace falta para otra cosa
	ld bc,00004h		;30f9   ; 4: para sumarlo
	add hl,bc			;30fc   ; la columna de la vista en el mapa + 4
	ex de,hl			;30fd   ; HL pasa a DE: la columna de la vista en el mapa
	add hl,bc			;30fe   ; HL + 4
	and a			;30ff   ; quita el acarreo antes de restar
	sbc hl,de		;3100   ; 4 - la columna de la vista en el mapa
	ld a,l			;3102   ; 4, byte bajo, a A
	pop de			;3103   ; DE otra vez, como en 0x30F8
	pop hl			;3104   ; HL otra vez, como en 0x30F7
	ret c			;3105   ; sale de esta_a_la_vista si hay acarreo
	ld bc,00018h		;3106   ; 24: para sumarlo
	add hl,bc			;3109   ; HL + 24
	and a			;310a   ; quita el acarreo antes de restar
	sbc hl,de		;310b   ; 24 - DE
	ret c			;310d   ; sale de esta_a_la_vista si hay acarreo
	sub 004h		;310e   ; A - 4
	ex af,af'			;3110   ; guarda A en el otro juego: la linea del corredor en el mapa
	ld hl,(08e77h)		;3111   ; la linea del corredor en el mapa
	push hl			;3114   ; guarda HL: hace falta para otra cosa
	ld de,00007h		;3115   ; 7: para restarlo
	inc d			;3118   ; 7: para restarlo, byte alto + 1
	inc h			;3119   ; la linea del corredor en el mapa, byte alto + 1
	and a			;311a   ; quita el acarreo antes de restar
	sbc hl,de		;311b   ; la linea del corredor en el mapa - 7: para restarlo
	ld e,(iy+002h)		;311d   ; la linea del rival
	ld d,(iy+003h)		;3120   ; la linea, byte alto
	push de			;3123   ; guarda DE: hace falta para otra cosa
	ex de,hl			;3124   ; HL pasa a DE: la linea del corredor en el mapa
	and a			;3125   ; quita el acarreo antes de restar
	sbc hl,de		;3126   ; HL - la linea del corredor en el mapa
	ld a,l			;3128
	pop de			;3129   ; DE otra vez, como en 0x3123
	pop hl			;312a   ; HL otra vez, como en 0x3114
	ret c			;312b   ; sale de esta_a_la_vista si hay acarreo
	sub 007h		;312c   ; A - 7
	ld bc,00018h		;312e   ; 24: para sumarlo
	add hl,bc			;3131   ; HL + 24
	and a			;3132   ; quita el acarreo antes de restar
	sbc hl,de		;3133   ; 24 - DE
	ret c			;3135   ; sale de esta_a_la_vista si hay acarreo
	and a			;3136   ; sale sin acarreo, y con Z si A es cero
	ret			;3137   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista
choca_con_el_corredor:		; Frena
	ld a,(01c17h)		;3138   ; la columna del corredor en la pantalla
	ld h,a			;313b   ; la columna del corredor en la pantalla, a H
	add a,00ch		;313c   ; la columna del corredor en la pantalla + 0x0C
	ld l,a			;313e   ; la columna del corredor en la pantalla, a L
	ld a,d			;313f
	add a,028h		;3140   ; A + 0x28
	cp 060h		;3142   ; 0x60?
	ret c			;3144   ; sale de choca_con_el_corredor si es menor
	ld a,d			;3145
	cp 088h		;3146   ; 0x88?
	ret nc			;3148   ; sale de choca_con_el_corredor si es mayor o igual
	ld a,e			;3149
	add a,00eh		;314a   ; A + 0x0E
	cp h			;314c   ; A, contra la columna del corredor en la pantalla
	ret c			;314d   ; sale de choca_con_el_corredor si es menor
	ld a,e			;314e
	cp l			;314f   ; A, contra la columna del corredor en la pantalla
	ret nc			;3150   ; sale de choca_con_el_corredor si es mayor o igual
	ld a,007h		;3151   ; 7, para un sonido que nadie toca
	ld (0114dh),a		;3153   ; guarda un sonido que nadie toca
	ld a,001h		;3156   ; 1, para un sonido que nadie toca
	ld (0114eh),a		;3158   ; guarda un sonido que nadie toca
	push af			;315b   ; guarda A y banderas: hace falta para otra cosa (la velocidad del corredor)
	ld a,(01c18h)		;315c   ; la velocidad del corredor
	srl a		;315f   ; entre 2: la velocidad del corredor
	cp 010h		;3161   ; la velocidad del corredor: 0x10?
	jr nc,choca_con_el_corredor_1		;3163   ; no: adelante, a 0x3167: la velocidad del corredor
	ld a,010h		;3165   ; 0x10, para la velocidad del corredor
choca_con_el_corredor_1:
	ld (01c18h),a		;3167   ; guarda la velocidad del corredor
	pop af			;316a   ; A y banderas otra vez, como en 0x315B
	ret			;316b   ; fin de choca_con_el_corredor
mapa_pequenio:		; Los puntos del primero de los rivales y del corredor
	ld hl,0324fh		;316c   ; la cuenta del parpadeo del mapa
	inc (hl)			;316f   ; la cuenta del parpadeo del mapa + 1
	ld a,(hl)			;3170   ; lee la cuenta del parpadeo del mapa
	and 004h		;3171   ; la cuenta del parpadeo del mapa: solo los bits de 4
	ld e,00fh		;3173
	jr z,mapa_pequenio_1		;3175   ; si: adelante, a 0x3179
	ld e,004h		;3177
mapa_pequenio_1:
	ld c,0c8h		;3179
	ld hl,(03001h)		;317b
	ld a,l			;317e
	srl h		;317f   ; H: entre 2
	rra			;3181   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;3182   ; H: entre 2
	rra			;3184   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;3185   ; H: entre 2
	rra			;3187   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;3188   ; H: entre 2
	rra			;318a   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;318b   ; H: entre 2
	rra			;318d   ; A: a la derecha: el bit 0 sale al acarreo
	sub 008h		;318e   ; A - 8
	ld b,a			;3190
	ld d,002h		;3191
	call pon_un_sprite		;3193   ; uno solo, y corta la lista detras
	ld hl,(08e74h)		;3196   ; la columna de la vista en el mapa
	ld a,l			;3199   ; la columna de la vista en el mapa, byte bajo, a A
	srl h		;319a   ; entre 2: la columna de la vista en el mapa
	rra			;319c   ; la columna de la vista en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;319d   ; entre 2: la columna de la vista en el mapa
	rra			;319f   ; la columna de la vista en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;31a0   ; entre 2: la columna de la vista en el mapa
	rra			;31a2   ; la columna de la vista en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0d4h		;31a3   ; la columna de la vista en el mapa, byte bajo + 0xD4
	ld c,a			;31a5   ; la columna de la vista en el mapa, byte bajo, a C
	ld c,0c8h		;31a6
	ld hl,(08e77h)		;31a8   ; la linea del corredor en el mapa
	ld a,l			;31ab   ; la linea del corredor en el mapa, byte bajo, a A
	srl h		;31ac   ; entre 2: la linea del corredor en el mapa
	rra			;31ae   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;31af   ; entre 2: la linea del corredor en el mapa
	rra			;31b1   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;31b2   ; entre 2: la linea del corredor en el mapa
	rra			;31b4   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;31b5   ; la linea del corredor en el mapa, byte alto: entre 2
	rra			;31b7   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;31b8   ; la linea del corredor en el mapa, byte alto: entre 2
	rra			;31ba   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	sub 006h		;31bb   ; la linea del corredor en el mapa, byte bajo - 6
	ld b,a			;31bd   ; la linea del corredor en el mapa, byte bajo, a B
	ld d,000h		;31be
	ld e,00ah		;31c0
	call pon_un_sprite		;31c2   ; uno solo, y corta la lista detras
	ld d,001h		;31c5
	ld e,004h		;31c7
	call pon_un_sprite		;31c9   ; uno solo, y corta la lista detras
	ret			;31cc   ; fin de mapa_pequenio
pon_un_sprite:		; Uno solo, y corta la lista detras
	ld hl,01b00h		;31cd
	ld a,d			;31d0
	add a,a			;31d1   ; de doble en doble, hasta por 4
	add a,a			;31d2   ; de doble en doble, hasta por 4
	ld l,a			;31d3
	ld a,b			;31d4
	call un_byte_a_vram		;31d5   ; A, en HL
	inc hl			;31d8   ; HL al byte siguiente, para la proxima
	ld a,c			;31d9
	call un_byte_a_vram		;31da   ; A, en HL
	inc hl			;31dd   ; HL al byte siguiente, para la proxima
	ld a,d			;31de
	add a,a			;31df   ; de doble en doble, hasta por 4
	add a,a			;31e0   ; de doble en doble, hasta por 4
	call un_byte_a_vram		;31e1   ; A, en HL
	inc hl			;31e4   ; HL al byte siguiente, para la proxima
	ld a,e			;31e5
	call un_byte_a_vram		;31e6   ; A, en HL
	ld hl,01b0ch		;31e9
	jp quita_los_sprites		;31ec   ; para el VDP en el primero que toque

; ----------------------------------------------------------------------
; DATOS sprites_del_mapa: Tres, de 16 por 16
;   0x31ef..0x324f  (96 bytes)
DATA_sprites_del_mapa:
	defb 000h,000h,000h,004h,00ch,013h,020h,040h,020h,013h,00ch,004h,000h,000h,000h,000h	; 31ef  ...... @ .......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 31ff  ................
	defb 000h,000h,000h,004h,00ch,01fh,03fh,07fh,03fh,01fh,00ch,004h,000h,000h,000h,000h	; 320f  ......?.?.......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 321f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 322f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 323f  ................

; ----------------------------------------------------------------------
; DATOS var_324F: La cuenta del parpadeo del mapa
;   0x324f..0x325e  (15 bytes)
DATA_var_324F:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 324f  ...............

; ======================================================================
; CODIGO 0x325e..0x3264  (6 bytes)
; ======================================================================


figuras_y_lo_que_tapa:		; Los ciclistas primero y las farolas y ramas despues
	call pinta_las_figuras		;325e   ; las apuntadas en esta vuelta
	jp lo_que_tapa_la_calle		;3261   ; farolas y copas de arbol, segun la casilla del mapa

; ----------------------------------------------------------------------
; DATOS resto_3264: Trozo sin uso: lo que tapa a los ciclistas de la etapa 3,
;   con cinco sitios
;   0x3264..0x32b6  (82 bytes)
DATA_resto_3264:
	defb 0fdh,021h,0a2h,032h,006h,005h,0c5h,0cdh,0efh,030h,038h,021h,087h,087h,087h,057h	; 3264  .!.2.....08!...W
	defb 008h,087h,087h,087h,05fh,021h,09ah,032h,0fdh,07eh,001h,087h,087h,085h,06fh,08ch	; 3274  ...._!.2.~....o.
	defb 095h,067h,04eh,023h,046h,023h,07eh,023h,066h,06fh,0cdh,034h,015h,001h,004h,000h	; 3284  .gN#F#~#fo.4....
	defb 0fdh,009h,0c1h,010h,0d1h,0c9h,004h,018h,013h,064h,002h,030h,093h,065h,010h,000h	; 3294  .........d.0.e..
	defb 080h,003h,010h,001h,01dh,003h,010h,001h,01dh,003h,010h,000h,01dh,003h,010h,000h	; 32a4  ................
	defb 01dh,003h	; 32b4

; ======================================================================
; CODIGO 0x32b6..0x33b9  (259 bytes)
; ======================================================================


lo_que_tapa_la_calle:		; Farolas y copas de arbol, segun la casilla del mapa
	ld hl,(08e77h)		;32b6   ; la linea del corredor en el mapa
	res 0,l		;32b9   ; quita el bit 0 de la linea del corredor en el mapa, byte bajo
	res 1,l		;32bb   ; quita el bit 1 de la linea del corredor en el mapa, byte bajo
	add hl,hl			;32bd   ; x 2: la linea del corredor en el mapa
	ld bc,0348bh		;32be
	add hl,bc			;32c1   ; la linea del corredor en el mapa + 745 filas de ocho casillas
	ld b,040h		;32c2   ; 64 vueltas
lo_que_tapa_la_calle_1:
	push bc			;32c4   ; guarda BC: hace falta para otra cosa
	push hl			;32c5   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;32c6   ; lee la linea del corredor en el mapa
	cp 017h		;32c7   ; la linea del corredor en el mapa: 0x17?
	jr z,brazo_de_farola		;32c9   ; si: 32 por 24 puntos
	cp 016h		;32cb   ; la linea del corredor en el mapa: 0x16?
	jr z,punta_de_farola		;32cd   ; si: 32 por 24 puntos
	cp 033h		;32cf   ; la linea del corredor en el mapa: 0x33?
	jr z,rama_izquierda		;32d1   ; si: 16 por 48 puntos
	cp 030h		;32d3   ; la linea del corredor en el mapa: 0x30?
	jr z,rama_derecha		;32d5   ; si: 16 por 48 puntos
lo_que_tapa_la_calle_2:
	pop hl			;32d7   ; HL otra vez, como en 0x32C5
	pop bc			;32d8   ; BC otra vez, como en 0x32C4
	inc hl			;32d9   ; HL al byte siguiente, para la proxima
	djnz lo_que_tapa_la_calle_1		;32da   ; repite desde 0x32C4, 64 vueltas
	ret			;32dc   ; fin de lo_que_tapa_la_calle
brazo_de_farola:		; 32 por 24 puntos
	ld c,004h		;32dd
	call casilla_a_la_vista		;32df   ; donde cae en la pantalla
	jr c,lo_que_tapa_la_calle_2		;32e2   ; si: atras, a 0x32D7
	add a,a			;32e4   ; x 8: donde cae en la pantalla
	add a,a			;32e5   ; x 8: donde cae en la pantalla
	add a,a			;32e6   ; x 8: donde cae en la pantalla
	ld d,a			;32e7
	ex af,af'			;32e8   ; guarda A en el otro juego
	add a,a			;32e9   ; x 8: donde cae en la pantalla
	add a,a			;32ea   ; x 8: donde cae en la pantalla
	add a,a			;32eb   ; x 8: donde cae en la pantalla
	ld e,a			;32ec
	ld b,018h		;32ed
	ld c,004h		;32ef
	ld hl,06413h		;32f1   ; 32 por 24 puntos
	call pinta_una_figura		;32f4   ; de C bytes por B lineas, recortada en los bordes
	jr lo_que_tapa_la_calle_2		;32f7   ; atras, a 0x32D7
punta_de_farola:		; 32 por 24 puntos
	ld c,0fch		;32f9
	call casilla_a_la_vista		;32fb   ; donde cae en la pantalla
	jr c,lo_que_tapa_la_calle_2		;32fe   ; si: atras, a 0x32D7
	add a,a			;3300   ; x 8: donde cae en la pantalla
	add a,a			;3301   ; x 8: donde cae en la pantalla
	add a,a			;3302   ; x 8: donde cae en la pantalla
	add a,006h		;3303   ; A + 6
	ld d,a			;3305
	ex af,af'			;3306   ; guarda A en el otro juego
	add a,a			;3307   ; de doble en doble, hasta por 8
	add a,a			;3308   ; de doble en doble, hasta por 8
	add a,a			;3309   ; de doble en doble, hasta por 8
	ld e,a			;330a
	ld b,018h		;330b
	ld c,004h		;330d
	ld hl,064d3h		;330f   ; 32 por 24 puntos
	call pinta_una_figura		;3312   ; de C bytes por B lineas, recortada en los bordes
	jr lo_que_tapa_la_calle_2		;3315   ; atras, a 0x32D7
rama_izquierda:		; 16 por 48 puntos
	ld c,000h		;3317
	call casilla_a_la_vista		;3319   ; donde cae en la pantalla
	jr c,lo_que_tapa_la_calle_2		;331c   ; si: atras, a 0x32D7
	add a,a			;331e   ; x 8: donde cae en la pantalla
	add a,a			;331f   ; x 8: donde cae en la pantalla
	add a,a			;3320   ; x 8: donde cae en la pantalla
	add a,0f8h		;3321   ; A + 0xF8
	ld d,a			;3323
	ex af,af'			;3324   ; guarda A en el otro juego
	add a,a			;3325   ; de doble en doble, hasta por 8
	add a,a			;3326   ; de doble en doble, hasta por 8
	add a,a			;3327   ; de doble en doble, hasta por 8
	ld e,a			;3328
	ld b,030h		;3329
	ld c,002h		;332b
	ld hl,06593h		;332d   ; 16 por 48 puntos
	call pinta_una_figura		;3330   ; de C bytes por B lineas, recortada en los bordes
	jr lo_que_tapa_la_calle_2		;3333   ; atras, a 0x32D7
rama_derecha:		; 16 por 48 puntos
	ld c,002h		;3335
	call casilla_a_la_vista		;3337   ; donde cae en la pantalla
	jr c,lo_que_tapa_la_calle_2		;333a   ; si: atras, a 0x32D7
	add a,a			;333c   ; x 8: donde cae en la pantalla
	add a,a			;333d   ; x 8: donde cae en la pantalla
	add a,a			;333e   ; x 8: donde cae en la pantalla
	add a,0d8h		;333f   ; A + 0xD8
	ld d,a			;3341
	ex af,af'			;3342   ; guarda A en el otro juego
	add a,a			;3343   ; de doble en doble, hasta por 8
	add a,a			;3344   ; de doble en doble, hasta por 8
	add a,a			;3345   ; de doble en doble, hasta por 8
	ld e,a			;3346
	ld b,030h		;3347
	ld c,002h		;3349
	ld hl,06653h		;334b   ; 16 por 48 puntos
	call pinta_una_figura		;334e   ; de C bytes por B lineas, recortada en los bordes
	jr lo_que_tapa_la_calle_2		;3351   ; atras, a 0x32D7
casilla_a_la_vista:		; Donde cae en la pantalla; con acarreo si no se ve
	ld iy,033b9h		;3353   ; columna y linea en el mapa
	ld de,0348bh		;3357   ; 745 filas de ocho casillas
	and a			;335a   ; quita el acarreo antes de restar
	sbc hl,de		;335b   ; HL - 745 filas de ocho casillas
	ld a,l			;335d
	and 007h		;335e   ; A: solo los bits de 7
	add a,a			;3360   ; de doble en doble, hasta por 4
	add a,a			;3361   ; de doble en doble, hasta por 4
	add a,c			;3362
	ld (iy+000h),a		;3363   ; guarda la columna
	ld a,l			;3366
	and 0f8h		;3367   ; A: solo los bits de 0xF8
	ld l,a			;3369
	srl h		;336a   ; entre 2: la columna
	rr l		;336c   ; L: a la derecha, con el acarreo
	ld a,b			;336e
	ld (iy+002h),l		;336f   ; guarda la linea
	ld (iy+003h),h		;3372   ; guarda la linea, byte alto
	ld e,(iy+000h)		;3375   ; la columna
	ld d,000h		;3378
	ld hl,(08e74h)		;337a   ; la columna de la vista en el mapa
	push hl			;337d   ; guarda HL: hace falta para otra cosa
	push de			;337e   ; guarda DE: hace falta para otra cosa
	ld bc,00004h		;337f   ; 4: para sumarlo
	ex de,hl			;3382   ; HL pasa a DE: la columna de la vista en el mapa
	add hl,bc			;3383   ; HL + 4
	and a			;3384   ; quita el acarreo antes de restar
	sbc hl,de		;3385   ; 4 - la columna de la vista en el mapa
	ld a,l			;3387   ; 4, byte bajo, a A
	pop de			;3388   ; DE otra vez, como en 0x337E
	pop hl			;3389   ; HL otra vez, como en 0x337D
	ret c			;338a   ; sale de casilla_a_la_vista si hay acarreo
	ld bc,00018h		;338b   ; 24: para sumarlo
	add hl,bc			;338e   ; HL + 24
	and a			;338f   ; quita el acarreo antes de restar
	sbc hl,de		;3390   ; 24 - DE
	ret c			;3392   ; sale de casilla_a_la_vista si hay acarreo
	sub 004h		;3393   ; A - 4
	ex af,af'			;3395   ; guarda A en el otro juego: la linea del corredor en el mapa
	ld hl,(08e77h)		;3396   ; la linea del corredor en el mapa
	push hl			;3399   ; guarda HL: hace falta para otra cosa (la linea)
	ld de,0fff9h		;339a   ; 7 menos, al sumarlo
	add hl,de			;339d   ; la linea del corredor en el mapa + 7 menos, al sumarlo
	ld e,(iy+002h)		;339e   ; la linea
	ld d,(iy+003h)		;33a1   ; la linea, byte alto
	push de			;33a4   ; guarda DE: hace falta para otra cosa
	ex de,hl			;33a5   ; HL pasa a DE: la linea del corredor en el mapa
	and a			;33a6   ; quita el acarreo antes de restar
	sbc hl,de		;33a7   ; HL - la linea del corredor en el mapa
	ld a,l			;33a9
	pop de			;33aa   ; DE otra vez, como en 0x33A4
	pop hl			;33ab   ; HL otra vez, como en 0x3399
	ret c			;33ac   ; sale de casilla_a_la_vista si hay acarreo
	sub 007h		;33ad   ; A - 7
	ld bc,0001ch		;33af   ; 28: para sumarlo
	add hl,bc			;33b2   ; HL + 28
	and a			;33b3   ; quita el acarreo antes de restar
	sbc hl,de		;33b4   ; 28 - DE
	ret c			;33b6   ; sale de casilla_a_la_vista si hay acarreo
	and a			;33b7   ; sale sin acarreo, y con Z si A es cero
	ret			;33b8   ; sale con Z si A es cero, y sin acarreo de casilla_a_la_vista

; ----------------------------------------------------------------------
; DATOS sitio_de_lo_que_tapa: Columna y linea en el mapa
;   0x33b9..0x33bd  (4 bytes)
DATA_sitio_de_lo_que_tapa:
	defb 004h,000h,000h,000h	; 33b9

; ----------------------------------------------------------------------
; DATOS resto_33BD: Trozo sin uso: chocar con las bolsas de la etapa 1
;   0x33bd..0x33d8  (27 bytes)
DATA_resto_33BD:
	defb 07ah,0c6h,010h,0feh,060h,0d8h,07ah,0feh,070h,030h,00dh,07bh,0c6h,00ch,0feh,046h	; 33bd  z...`.z.p0.{...F
	defb 0d8h,07bh,0feh,052h,030h,002h,0a7h,0c9h,037h,0c9h,0c9h	; 33cd  .{.R0...7..

; ======================================================================
; CODIGO 0x33d8..0x341d  (69 bytes)
; ======================================================================


mira_la_meta:		; Al llegar arriba para los relojes
	ld ix,02fffh		;33d8   ; veinticuatro, de diez bytes
	ld l,(ix+002h)		;33dc   ; la linea del rival
	ld h,(ix+003h)		;33df   ; la linea, byte alto
	res 0,l		;33e2   ; los rivales van de dos en dos lineas
	ld bc,00010h		;33e4   ; la linea 16 del mapa es la meta
	and a			;33e7   ; quita el acarreo antes de restar
	sbc hl,bc		;33e8   ; HL - la linea 16 del mapa es la meta
	jr nz,mira_la_meta_1		;33ea   ; no: adelante, a 0x33F5: la cuenta de la meta
	ld hl,0163ch		;33ec   ; como en las otras etapas, el reloj de ese momento
	ld de,0216fh		;33ef   ; seria el tiempo de COMPUTER
	ld bc,00009h		;33f2   ; pero aqui falta el LDIR: no se copia nada, y COMPUTER se queda siempre en 11:11
mira_la_meta_1:
	ld a,(0341dh)		;33f5   ; la cuenta de la meta
	and a			;33f8   ; es cero? (la cuenta de la meta)
	jr nz,mira_la_meta_2		;33f9   ; no: adelante, a 0x3410: la cuenta de la meta
	ld hl,(08e77h)		;33fb   ; la linea del corredor en el mapa
	ld bc,00003h		;33fe   ; la meta del corredor, en la linea 3
	and a			;3401   ; quita el acarreo antes de restar
	sbc hl,bc		;3402   ; la linea del corredor en el mapa - la meta del corredor, en la linea 3
	ret nc			;3404   ; sale de mira_la_meta si no hay acarreo
	xor a			;3405   ; A a cero, para los relojes se paran
	ld (0163bh),a		;3406   ; los relojes se paran
	ld a,004h		;3409   ; 4, para un sonido que nadie toca
	ld (0114dh),a		;340b   ; guarda un sonido que nadie toca
	ld a,00ah		;340e   ; diez vueltas mas antes de cerrar
mira_la_meta_2:
	dec a			;3410   ; diez vueltas mas antes de cerrar - 1
	ld (0341dh),a		;3411   ; guarda la cuenta de la meta
	ret nz			;3414   ; sale de mira_la_meta si no es cero: la cuenta de la meta
	ld a,005h		;3415   ; 5, para un sonido que nadie toca
	ld (0114dh),a		;3417   ; guarda un sonido que nadie toca
	jp acaba_la_etapa		;341a   ; guarda el tiempo y pasa al jugador siguiente

; ----------------------------------------------------------------------
; DATOS var_341D: La cuenta de la meta
;   0x341d..0x341e  (1 bytes)
DATA_var_341D:
	defb 000h	; 341d

; ======================================================================
; CODIGO 0x341e..0x3469  (75 bytes)
; ======================================================================


la_posicion:		; Cuantos rivales van por delante, mas uno
	ld ix,02fffh		;341e   ; veinticuatro, de diez bytes
	ld hl,(08e77h)		;3422   ; desde aqui, la posicion; antes, el reloj del primero
	ld bc,0000ch		;3425   ; 12: para sumarlo
	add hl,bc			;3428   ; la linea del corredor en el mapa + 12
	push hl			;3429   ; guarda HL: hace falta para otra cosa (antes de esa linea la carretera)
	ld bc,00119h		;342a   ; antes de esa linea la carretera se dobla y no se puede saber quien va delante
	sbc hl,bc		;342d   ; la linea del corredor en el mapa - antes de esa linea la carretera se
	pop hl			;342f   ; HL otra vez, como en 0x3429
	jr nc,la_posicion_1		;3430   ; no: adelante, a 0x343A: la linea del rival
	push hl			;3432   ; guarda HL: hace falta para otra cosa
	ld bc,000e0h		;3433   ; 224: para restarlo
	sbc hl,bc		;3436   ; HL - 224: para restarlo
	pop hl			;3438   ; HL otra vez, como en 0x3432
	ret nc			;3439   ; sale de la_posicion si no hay acarreo
la_posicion_1:
	ld a,001h		;343a
la_posicion_2:
	ex af,af'			;343c   ; guarda A en el otro juego: la linea del rival
	push hl			;343d   ; guarda HL: hace falta para otra cosa (la linea del rival)
	ld c,(ix+002h)		;343e   ; la linea del rival
	ld b,(ix+003h)		;3441   ; la linea, byte alto
	and a			;3444   ; quita el acarreo antes de restar
	sbc hl,bc		;3445   ; HL - BC
	pop hl			;3447   ; HL otra vez, como en 0x343D
	jr c,la_posicion_3		;3448   ; si: adelante, a 0x3457: la cifra de la posicion
	ld bc,0000ah		;344a   ; 10: para sumarlo
	add ix,bc		;344d   ; IX, 10 mas: a lo que sigue
	ex af,af'			;344f   ; recupera el A guardado
	inc a			;3450
	cp 00ah		;3451   ; 0x0A?
	jr nz,la_posicion_2		;3453   ; no: atras, a 0x343C: la linea del rival
	inc a			;3455
	ex af,af'			;3456   ; guarda A en el otro juego: la cifra de la posicion
la_posicion_3:
	ex af,af'			;3457   ; recupera el A guardado: la cifra de la posicion
	add a,030h		;3458   ; A + 0x30
	ld ix,03469h		;345a   ; la cifra de la posicion
	ld (ix+000h),a		;345e   ; guarda la columna del rival
	ld b,0b0h		;3461
	ld c,0c1h		;3463
	call escribe_en_grande		;3465   ; cifras de 8 por 16, hasta un 0xFF
	ret			;3468   ; fin de la_posicion

; ----------------------------------------------------------------------
; DATOS resto_3469: Trozo sin uso: el final de contar la posicion
;   0x3469..0x348b  (34 bytes)
DATA_resto_3469:
	defb 030h,0ffh,007h,000h,000h,00dh,000h,000h,006h,008h,00ch,000h,000h,000h,000h,000h	; 3469  0...............
	defb 02eh,008h,007h,000h,000h,00dh,000h,000h,006h,008h,00ch,000h,000h,000h,000h,000h	; 3479  ................
	defb 02eh,008h	; 3489

; ----------------------------------------------------------------------
; DATOS mapa: 745 filas de ocho casillas
;   0x348b..0x4bd3  (5960 bytes)
DATA_mapa:
	defb 007h,000h,000h,00dh,000h,000h,006h,008h,00ch,000h,000h,000h,000h,000h,02eh,008h	; 348b  ................
	defb 00ch,005h,005h,005h,005h,005h,010h,008h,02ch,001h,03dh,03eh,001h,000h,03bh,008h	; 349b  ........,.=>..;.
	defb 02ch,085h,085h,085h,085h,085h,089h,08bh,02fh,000h,000h,000h,000h,000h,011h,014h	; 34ab  ,......./.......
	defb 08ah,02bh,02dh,00dh,03fh,00eh,092h,01fh,031h,000h,02bh,02dh,000h,000h,092h,018h	; 34bb  .+-.?...1.+-....
	defb 031h,000h,000h,00dh,000h,000h,092h,015h,00ah,000h,000h,000h,000h,000h,091h,094h	; 34cb  1...............
	defb 01dh,000h,000h,00dh,000h,000h,000h,031h,01fh,000h,02bh,02dh,000h,000h,000h,031h	; 34db  .......1..+-...1
	defb 023h,000h,000h,00dh,02bh,02dh,000h,009h,017h,032h,02bh,02dh,000h,000h,000h,010h	; 34eb  #...+-...2+-....
	defb 02ch,002h,002h,002h,002h,002h,002h,006h,02ch,002h,002h,002h,002h,002h,002h,006h	; 34fb  ,.......,.......
	defb 02ch,000h,000h,00dh,000h,004h,005h,010h,08ah,000h,000h,000h,000h,003h,00eh,02eh	; 350b  ,...............
	defb 031h,000h,000h,00dh,000h,003h,000h,010h,031h,040h,000h,000h,000h,003h,000h,01ah	; 351b  1.......1@......
	defb 031h,000h,000h,00dh,000h,003h,000h,03bh,00ah,000h,000h,000h,000h,003h,000h,010h	; 352b  1......;........
	defb 017h,032h,000h,00dh,000h,003h,000h,010h,02fh,000h,000h,000h,000h,000h,000h,089h	; 353b  .2....../.......
	defb 01dh,000h,000h,00dh,000h,00dh,000h,031h,020h,033h,000h,000h,000h,000h,000h,031h	; 354b  .......1 3.....1
	defb 020h,033h,000h,00dh,000h,00dh,000h,009h,023h,000h,000h,000h,000h,000h,034h,016h	; 355b   3......#.....4.
	defb 02ch,000h,000h,00dh,000h,036h,035h,01bh,01dh,000h,000h,000h,038h,037h,024h,01eh	; 356b  ,....65.....87$.
	defb 01fh,033h,000h,00dh,000h,00dh,026h,01eh,01fh,033h,000h,000h,000h,000h,026h,021h	; 357b  .3....&..3....&!
	defb 020h,033h,000h,00dh,000h,00dh,027h,02ah,023h,000h,000h,000h,000h,000h,000h,01bh	; 358b   3....'*#.......
	defb 00ch,000h,000h,00dh,000h,00dh,024h,01eh,01dh,000h,000h,000h,000h,000h,026h,021h	; 359b  ......$.......&!
	defb 020h,000h,000h,00dh,000h,00dh,027h,02ah,023h,000h,000h,000h,000h,000h,000h,089h	; 35ab   .....'*#.......
	defb 017h,032h,000h,02bh,02dh,00dh,000h,031h,008h,00ah,000h,000h,02bh,02dh,000h,031h	; 35bb  .2.+-..1....+-.1
	defb 008h,008h,00ah,000h,000h,00dh,000h,031h,089h,008h,008h,00ah,000h,000h,000h,009h	; 35cb  .......1........
	defb 000h,01bh,01ch,01dh,000h,00dh,000h,01bh,000h,01eh,01fh,01fh,000h,000h,024h,021h	; 35db  ..............$!
	defb 000h,022h,022h,023h,000h,00dh,026h,01bh,000h,029h,02ah,02fh,000h,000h,026h,021h	; 35eb  .""#..&..)*/..&!
	defb 000h,01bh,01ch,01dh,000h,00dh,026h,01bh,000h,01eh,01fh,020h,033h,024h,025h,01eh	; 35fb  ......&.... 3$%.
	defb 000h,021h,022h,023h,000h,026h,030h,021h,000h,029h,02ah,02ch,000h,027h,028h,02ah	; 360b  .!"#.&0!.)*,.'(*
	defb 000h,089h,08bh,08ah,000h,00dh,000h,089h,000h,00fh,08fh,031h,000h,000h,000h,031h	; 361b  ...........1...1
	defb 000h,00fh,08fh,031h,000h,000h,000h,031h,000h,009h,00bh,00ah,000h,000h,000h,009h	; 362b  ...1...1........
	defb 000h,006h,008h,00ch,02bh,02dh,024h,01bh,000h,01bh,01ch,01dh,000h,024h,025h,01eh	; 363b  ....+-$......$%.
	defb 000h,021h,022h,023h,000h,026h,030h,01eh,000h,029h,02ah,017h,032h,026h,030h,021h	; 364b  .!"#.&0..)*.2&0!
	defb 000h,01bh,01ch,01dh,000h,027h,028h,02ah,000h,01eh,01fh,020h,033h,00dh,024h,01bh	; 365b  .....'(*... 3.$.
	defb 000h,01eh,020h,020h,033h,000h,026h,021h,000h,021h,022h,023h,000h,00dh,027h,02ah	; 366b  ..  3.&!.!"#..'*
	defb 000h,029h,02ah,02fh,000h,000h,000h,01bh,000h,089h,08bh,08ah,000h,00dh,024h,01eh	; 367b  .)*/..........$.
	defb 000h,000h,000h,031h,000h,000h,026h,021h,000h,011h,015h,014h,000h,00dh,027h,02ah	; 368b  ...1..&!......'*
	defb 000h,012h,015h,013h,000h,000h,034h,016h,000h,012h,015h,013h,000h,036h,035h,01ah	; 369b  ......4......65.
	defb 000h,012h,015h,013h,038h,037h,000h,010h,000h,012h,015h,013h,000h,00dh,000h,01ah	; 36ab  ....87..........
	defb 000h,012h,015h,013h,000h,000h,000h,01ah,000h,012h,015h,013h,000h,00dh,000h,010h	; 36bb  ................
	defb 000h,012h,015h,013h,000h,000h,000h,006h,000h,00bh,00bh,00bh,002h,002h,002h,006h	; 36cb  ................
	defb 000h,08bh,08bh,08bh,002h,002h,002h,006h,000h,015h,015h,013h,02bh,02dh,034h,016h	; 36db  ............+-4.
	defb 000h,00ah,015h,013h,000h,036h,035h,010h,000h,008h,00ah,094h,038h,037h,000h,01ah	; 36eb  .....65.....87..
	defb 000h,00fh,00fh,031h,000h,00dh,000h,01ah,000h,00fh,00fh,031h,000h,000h,000h,010h	; 36fb  ...1.......1....
	defb 000h,00fh,00fh,031h,000h,00dh,000h,006h,011h,010h,00ch,014h,000h,000h,034h,016h	; 370b  ...1..........4.
	defb 015h,006h,007h,013h,000h,036h,035h,010h,015h,010h,00ch,013h,038h,037h,000h,03bh	; 371b  .....65.....87.;
	defb 015h,006h,007h,013h,000h,000h,000h,006h,091h,010h,00ch,094h,000h,000h,000h,010h	; 372b  ................
	defb 000h,00fh,00fh,031h,000h,000h,000h,01ah,000h,00fh,00fh,031h,000h,000h,034h,016h	; 373b  ...1.......1..4.
	defb 000h,00fh,00fh,031h,000h,036h,035h,010h,011h,010h,00ch,000h,038h,037h,000h,006h	; 374b  ...1.65.....87..
	defb 015h,008h,03ch,002h,002h,002h,002h,09ah,015h,008h,0ach,002h,002h,002h,002h,03bh	; 375b  ..<............;
	defb 015h,006h,02ch,000h,000h,000h,000h,0bbh,091h,089h,08ah,000h,000h,000h,000h,03bh	; 376b  ..,............;
	defb 000h,031h,000h,000h,040h,000h,000h,010h,000h,031h,000h,000h,000h,000h,000h,01ah	; 377b  .1..@....1......
	defb 000h,031h,000h,000h,000h,000h,034h,016h,00bh,00ah,000h,000h,000h,036h,035h,010h	; 378b  .1....4......65.
	defb 008h,017h,032h,000h,038h,037h,009h,008h,01ch,01dh,004h,004h,004h,004h,01bh,01ch	; 379b  ..2.87..........
	defb 020h,020h,033h,001h,000h,024h,01eh,01fh,022h,023h,000h,001h,024h,025h,09ch,020h	; 37ab    3..$.."#..$%. 
	defb 02ah,017h,032h,001h,026h,030h,01eh,020h,01ch,01dh,000h,001h,027h,028h,021h,022h	; 37bb  *.2.&0. ....'(!"
	defb 020h,01fh,033h,001h,000h,000h,029h,02ah,022h,023h,000h,001h,000h,000h,01bh,01ch	; 37cb   .3...)*"#......
	defb 02ah,017h,032h,001h,000h,024h,021h,022h,01ch,01dh,000h,001h,000h,026h,029h,02ah	; 37db  *.2..$!".....&)*
	defb 01fh,020h,033h,001h,024h,025h,01bh,01ch,022h,023h,000h,001h,026h,030h,01eh,01fh	; 37eb  . 3.$%.."#..&0..
	defb 02ah,017h,032h,001h,027h,030h,01eh,020h,01ch,01dh,000h,001h,000h,027h,021h,022h	; 37fb  *.2.'0. .....'!"
	defb 020h,01fh,033h,001h,000h,024h,01bh,01ch,022h,023h,000h,001h,024h,030h,01eh,01fh	; 380b   .3..$.."#..$0..
	defb 02ah,017h,032h,001h,027h,028h,021h,022h,01ch,01dh,000h,001h,000h,000h,02ah,008h	; 381b  *.2.'(!"......*.
	defb 09ch,023h,004h,004h,004h,034h,016h,008h,02ah,08ah,004h,004h,036h,035h,010h,008h	; 382b  .#...4..*...65..
	defb 011h,014h,000h,038h,037h,005h,0aeh,008h,012h,013h,000h,000h,001h,00eh,02eh,008h	; 383b  ...87...........
	defb 012h,013h,000h,000h,001h,000h,012h,093h,012h,013h,000h,000h,001h,000h,012h,093h	; 384b  ................
	defb 00bh,017h,032h,000h,001h,000h,012h,093h,039h,02ch,000h,000h,001h,000h,012h,015h	; 385b  ..2.....9,......
	defb 008h,08ah,000h,000h,001h,000h,091h,015h,00fh,031h,000h,000h,000h,000h,000h,091h	; 386b  .........1......
	defb 00fh,031h,000h,00dh,000h,000h,000h,031h,00fh,031h,000h,000h,000h,03fh,000h,031h	; 387b  .1.....1.1...?.1
	defb 00fh,031h,000h,00dh,000h,000h,000h,031h,00bh,00ah,000h,000h,000h,000h,000h,009h	; 388b  .1.....1........
	defb 014h,00ch,000h,00dh,000h,000h,000h,010h,013h,02ch,000h,000h,000h,000h,000h,01ah	; 389b  .........,......
	defb 013h,00ch,000h,00dh,000h,000h,000h,01ah,094h,03ch,000h,000h,000h,000h,000h,010h	; 38ab  .........<......
	defb 008h,02ch,002h,002h,002h,002h,002h,008h,008h,008h,002h,002h,002h,002h,002h,008h	; 38bb  .,..............
	defb 008h,02ch,000h,000h,000h,000h,000h,01ah,08bh,08ah,000h,00dh,000h,000h,000h,01ah	; 38cb  .,..............
	defb 000h,031h,000h,000h,000h,004h,005h,02eh,000h,031h,000h,00dh,000h,003h,00eh,02eh	; 38db  .1.......1......
	defb 000h,031h,000h,000h,000h,003h,000h,01ah,00bh,00ah,000h,00dh,000h,003h,000h,03bh	; 38eb  .1.............;
	defb 008h,02ch,000h,000h,000h,003h,000h,010h,008h,02ch,000h,00dh,000h,003h,000h,010h	; 38fb  .,.......,......
	defb 008h,00ch,000h,000h,000h,003h,000h,010h,008h,017h,032h,00dh,000h,003h,000h,010h	; 390b  ..........2.....
	defb 039h,03ah,000h,000h,000h,003h,034h,016h,008h,00ch,000h,00dh,000h,036h,035h,010h	; 391b  9:....4......65.
	defb 008h,00ch,000h,000h,038h,037h,000h,03bh,008h,00ch,000h,00dh,000h,00dh,000h,010h	; 392b  ....87.;........
	defb 008h,017h,032h,000h,000h,000h,000h,006h,039h,008h,002h,002h,002h,002h,002h,008h	; 393b  ..2.....9.......
	defb 008h,008h,002h,002h,002h,002h,002h,008h,008h,007h,000h,00dh,000h,00dh,000h,010h	; 394b  ................
	defb 008h,00ch,000h,000h,000h,000h,000h,03bh,008h,00ch,000h,00dh,000h,00dh,034h,016h	; 395b  .......;......4.
	defb 008h,017h,032h,000h,000h,036h,035h,089h,039h,08ah,000h,00dh,038h,037h,000h,031h	; 396b  ..2..65.9...87.1
	defb 000h,031h,000h,000h,000h,000h,000h,031h,000h,031h,000h,00dh,000h,000h,000h,031h	; 397b  .1.....1.1.....1
	defb 000h,031h,000h,000h,000h,000h,000h,031h,00bh,00ah,000h,00dh,000h,000h,009h,00bh	; 398b  .1.....1........
	defb 01ch,01dh,000h,000h,000h,009h,008h,008h,01fh,020h,033h,00dh,034h,016h,008h,008h	; 399b  ......... 3.4...
	defb 01fh,020h,033h,036h,035h,02eh,008h,008h,022h,023h,038h,037h,000h,01bh,01ch,01ch	; 39ab  . 365..."#87....
	defb 01ch,01dh,000h,024h,025h,01eh,01fh,020h,01fh,01fh,033h,026h,030h,021h,022h,023h	; 39bb  ...$%.. ..3&0!"#
	defb 022h,023h,000h,027h,028h,029h,01bh,0a2h,02ah,00ch,000h,00dh,000h,01bh,09eh,020h	; 39cb  "#.'()..*...... 
	defb 08bh,08ah,000h,000h,024h,021h,01eh,020h,000h,031h,000h,00dh,026h,01bh,01fh,020h	; 39db  ....$!. .1..&.. 
	defb 000h,031h,000h,024h,025h,01eh,020h,020h,00bh,00ah,000h,026h,030h,021h,022h,022h	; 39eb  .1.$%.  ...&0!""
	defb 00ah,017h,032h,027h,028h,029h,029h,02ah,01dh,02ch,000h,00dh,000h,089h,08bh,08bh	; 39fb  ..2'())*.,......
	defb 020h,02ch,000h,000h,000h,000h,031h,000h,023h,02fh,000h,000h,000h,000h,009h,00bh	; 3a0b   ,....1.#/......
	defb 007h,008h,002h,002h,002h,002h,01ah,008h,01dh,008h,002h,002h,002h,002h,01ah,008h	; 3a1b  ................
	defb 023h,017h,032h,000h,000h,000h,02eh,008h,01ch,01dh,000h,00dh,000h,000h,03bh,008h	; 3a2b  #.2...........;.
	defb 020h,023h,000h,000h,000h,034h,016h,008h,023h,017h,032h,00dh,036h,035h,010h,008h	; 3a3b   #...4..#.2.65..
	defb 01ch,01dh,000h,038h,037h,000h,089h,08bh,020h,01fh,033h,00dh,000h,000h,031h,00fh	; 3a4b  ...87... .3...1.
	defb 022h,023h,000h,000h,000h,000h,031h,00fh,02ah,02fh,000h,00dh,000h,000h,009h,00bh	; 3a5b  "#....1.*/......
	defb 008h,017h,032h,000h,000h,000h,03bh,011h,039h,02ch,002h,002h,002h,002h,01ah,012h	; 3a6b  ..2...;.9,......
	defb 008h,02fh,002h,002h,002h,002h,008h,012h,08bh,08ah,000h,000h,000h,034h,016h,012h	; 3a7b  ./...........4..
	defb 000h,031h,000h,000h,036h,035h,010h,012h,000h,031h,000h,038h,037h,000h,006h,012h	; 3a8b  .1..65...1.87...
	defb 00bh,00bh,00ah,000h,000h,024h,01bh,01ch,014h,008h,017h,032h,024h,025h,01eh,020h	; 3a9b  .....$.....2$%. 
	defb 013h,039h,00ch,000h,026h,030h,01eh,020h,013h,008h,007h,000h,026h,030h,021h,022h	; 3aab  .9..&0. ....&0!"
	defb 094h,008h,00ch,000h,027h,028h,029h,029h,008h,008h,02ch,000h,000h,000h,089h,008h	; 3abb  ....'())..,.....
	defb 014h,008h,00ch,000h,000h,000h,000h,010h,013h,008h,008h,002h,002h,002h,002h,008h	; 3acb  ................
	defb 013h,008h,02ch,002h,002h,002h,002h,008h,013h,008h,017h,032h,000h,004h,005h,010h	; 3adb  ..,........2....
	defb 01bh,01ch,01dh,000h,000h,003h,00eh,02eh,01eh,020h,01fh,033h,000h,003h,000h,01bh	; 3aeb  ......... .3....
	defb 01eh,020h,020h,033h,000h,003h,024h,01eh,021h,022h,023h,000h,000h,003h,026h,021h	; 3afb  .  3..$.!"#...&!
	defb 029h,02ah,00ch,000h,000h,003h,027h,029h,02ah,008h,007h,000h,000h,003h,024h,01bh	; 3b0b  )*....')*.....$.
	defb 008h,008h,00ch,000h,000h,024h,025h,01eh,08bh,08bh,08ah,000h,000h,027h,030h,021h	; 3b1b  .....$%......'0!
	defb 000h,000h,031h,000h,000h,000h,026h,01bh,000h,000h,031h,000h,000h,024h,025h,01eh	; 3b2b  ..1...&...1..$%.
	defb 000h,000h,031h,000h,000h,019h,030h,01eh,000h,011h,014h,000h,000h,027h,028h,021h	; 3b3b  ..1...0......'(!
	defb 000h,012h,013h,000h,000h,000h,000h,029h,000h,012h,013h,000h,000h,000h,024h,01bh	; 3b4b  .......)......$.
	defb 000h,012h,013h,000h,000h,000h,026h,021h,000h,012h,013h,000h,000h,000h,027h,02ah	; 3b5b  ......&!......'*
	defb 000h,012h,013h,000h,000h,000h,000h,010h,000h,091h,094h,000h,000h,000h,000h,089h	; 3b6b  ................
	defb 031h,000h,000h,000h,000h,000h,031h,00fh,031h,000h,000h,000h,000h,000h,031h,00fh	; 3b7b  1.....1.1.....1.
	defb 031h,000h,000h,000h,000h,000h,031h,00fh,031h,000h,000h,000h,000h,000h,009h,00bh	; 3b8b  1.....1.1.......
	defb 00bh,00ah,000h,000h,000h,000h,010h,008h,008h,017h,032h,000h,000h,000h,006h,008h	; 3b9b  ..........2.....
	defb 039h,02ch,002h,002h,002h,002h,03bh,008h,008h,03ch,002h,002h,002h,002h,03bh,008h	; 3bab  9,....;..<....;.
	defb 008h,00ch,000h,000h,000h,000h,010h,008h,008h,02ch,000h,02bh,02dh,000h,01ah,008h	; 3bbb  .........,.+-...
	defb 008h,017h,032h,000h,000h,034h,016h,008h,039h,08ah,000h,00dh,036h,035h,02eh,008h	; 3bcb  ..2..4..9...65..
	defb 00fh,031h,000h,038h,037h,000h,010h,008h,00fh,031h,000h,00dh,000h,000h,089h,08bh	; 3bdb  .1.87....1......
	defb 00fh,031h,000h,000h,000h,000h,000h,031h,00bh,00ah,000h,00dh,000h,03fh,000h,031h	; 3beb  .1.....1.....?.1
	defb 008h,017h,032h,000h,000h,000h,000h,031h,039h,00ch,000h,00dh,000h,000h,000h,011h	; 3bfb  ..2....19.......
	defb 008h,007h,000h,000h,000h,000h,011h,015h,008h,00ch,000h,00dh,000h,000h,012h,015h	; 3c0b  ................
	defb 008h,017h,032h,000h,000h,000h,012h,015h,039h,03ah,002h,002h,002h,002h,00bh,00bh	; 3c1b  ..2.....9:......
	defb 008h,03ch,002h,002h,002h,002h,08bh,08bh,008h,02ch,000h,000h,000h,000h,012h,015h	; 3c2b  .<.......,......
	defb 008h,017h,032h,00dh,000h,000h,012h,015h,039h,00ch,000h,000h,000h,000h,012h,015h	; 3c3b  ..2.....9.......
	defb 008h,03ch,000h,00dh,000h,000h,012h,015h,008h,017h,032h,000h,000h,000h,012h,01fh	; 3c4b  .<........2.....
	defb 039h,08ah,000h,00dh,000h,000h,012h,020h,03ah,000h,000h,000h,000h,000h,012h,01fh	; 3c5b  9...... :.......
	defb 08ah,000h,000h,00dh,000h,000h,012h,015h,031h,000h,02bh,02dh,000h,000h,092h,018h	; 3c6b  ........1.+-....
	defb 031h,000h,000h,00dh,000h,000h,092h,015h,00ah,000h,000h,000h,000h,000h,091h,094h	; 3c7b  1...............
	defb 01dh,000h,000h,00dh,000h,000h,000h,031h,01fh,000h,02bh,02dh,000h,000h,000h,031h	; 3c8b  .......1..+-...1
	defb 023h,000h,000h,00dh,02bh,02dh,000h,009h,017h,032h,02bh,02dh,000h,000h,000h,010h	; 3c9b  #...+-...2+-....
	defb 02ch,002h,002h,002h,002h,002h,002h,006h,02ch,002h,002h,002h,002h,002h,002h,006h	; 3cab  ,.......,.......
	defb 02ch,000h,000h,00dh,000h,004h,005h,010h,08ah,000h,000h,000h,000h,003h,00eh,02eh	; 3cbb  ,...............
	defb 031h,000h,000h,00dh,000h,003h,000h,010h,031h,040h,000h,000h,000h,003h,000h,01ah	; 3ccb  1.......1@......
	defb 031h,000h,000h,00dh,000h,003h,000h,03bh,00ah,000h,000h,000h,000h,003h,000h,010h	; 3cdb  1......;........
	defb 017h,032h,000h,00dh,000h,003h,000h,010h,02fh,000h,000h,000h,000h,000h,000h,089h	; 3ceb  .2....../.......
	defb 01dh,000h,000h,00dh,000h,00dh,000h,031h,020h,033h,000h,000h,000h,000h,000h,031h	; 3cfb  .......1 3.....1
	defb 020h,033h,000h,00dh,000h,00dh,000h,009h,023h,000h,000h,000h,000h,000h,034h,016h	; 3d0b   3......#.....4.
	defb 02ch,000h,000h,00dh,000h,036h,035h,01bh,01dh,000h,000h,000h,038h,037h,024h,01eh	; 3d1b  ,....65.....87$.
	defb 01fh,033h,000h,00dh,000h,00dh,026h,01eh,01fh,033h,000h,000h,000h,000h,026h,021h	; 3d2b  .3....&..3....&!
	defb 020h,033h,000h,00dh,000h,00dh,027h,02ah,023h,000h,000h,000h,000h,000h,000h,01bh	; 3d3b   3....'*#.......
	defb 00ch,000h,000h,00dh,000h,00dh,024h,01eh,01dh,000h,000h,000h,000h,000h,026h,021h	; 3d4b  ......$.......&!
	defb 020h,000h,000h,00dh,000h,00dh,027h,02ah,023h,000h,000h,000h,000h,000h,000h,089h	; 3d5b   .....'*#.......
	defb 017h,032h,000h,02bh,02dh,00dh,000h,031h,008h,00ah,000h,000h,02bh,02dh,000h,031h	; 3d6b  .2.+-..1....+-.1
	defb 008h,008h,00ah,000h,000h,00dh,000h,031h,089h,008h,008h,00ah,000h,000h,000h,009h	; 3d7b  .......1........
	defb 000h,01bh,01ch,01dh,000h,00dh,000h,01bh,000h,01eh,01fh,01fh,000h,000h,024h,021h	; 3d8b  ..............$!
	defb 000h,022h,022h,023h,000h,00dh,026h,01bh,000h,029h,02ah,02fh,000h,000h,026h,021h	; 3d9b  .""#..&..)*/..&!
	defb 000h,01bh,01ch,01dh,000h,00dh,026h,01bh,000h,01eh,01fh,020h,033h,024h,025h,01eh	; 3dab  ......&.... 3$%.
	defb 000h,021h,022h,023h,000h,026h,030h,021h,000h,029h,02ah,02ch,000h,027h,028h,02ah	; 3dbb  .!"#.&0!.)*,.'(*
	defb 000h,089h,08bh,08ah,000h,00dh,000h,089h,000h,00fh,08fh,031h,000h,000h,000h,031h	; 3dcb  ...........1...1
	defb 000h,00fh,08fh,031h,000h,000h,000h,031h,000h,009h,00bh,00ah,000h,000h,000h,009h	; 3ddb  ...1...1........
	defb 000h,006h,008h,00ch,02bh,02dh,024h,01bh,000h,01bh,01ch,01dh,000h,024h,025h,01eh	; 3deb  ....+-$......$%.
	defb 000h,021h,022h,023h,000h,026h,030h,01eh,000h,029h,02ah,017h,032h,026h,030h,021h	; 3dfb  .!"#.&0..)*.2&0!
	defb 000h,01bh,01ch,01dh,000h,027h,028h,02ah,000h,01eh,01fh,020h,033h,00dh,024h,01bh	; 3e0b  .....'(*... 3.$.
	defb 000h,01eh,020h,020h,033h,000h,026h,021h,000h,021h,022h,023h,000h,00dh,027h,02ah	; 3e1b  ..  3.&!.!"#..'*
	defb 000h,029h,02ah,02fh,000h,000h,000h,01bh,000h,089h,08bh,08ah,000h,00dh,024h,01eh	; 3e2b  .)*/..........$.
	defb 000h,000h,000h,031h,000h,000h,026h,021h,000h,011h,015h,014h,000h,00dh,027h,02ah	; 3e3b  ...1..&!......'*
	defb 000h,012h,015h,013h,000h,000h,034h,016h,000h,012h,015h,013h,000h,036h,035h,01ah	; 3e4b  ......4......65.
	defb 000h,012h,015h,013h,038h,037h,000h,010h,000h,012h,015h,013h,000h,00dh,000h,01ah	; 3e5b  ....87..........
	defb 000h,012h,015h,013h,000h,000h,000h,01ah,000h,012h,015h,013h,000h,00dh,000h,010h	; 3e6b  ................
	defb 000h,012h,015h,013h,000h,000h,000h,006h,000h,00bh,00bh,00bh,002h,002h,002h,006h	; 3e7b  ................
	defb 000h,08bh,08bh,08bh,002h,002h,002h,006h,000h,015h,015h,013h,02bh,02dh,034h,016h	; 3e8b  ............+-4.
	defb 000h,00ah,015h,013h,000h,036h,035h,010h,000h,008h,00ah,094h,038h,037h,000h,01ah	; 3e9b  .....65.....87..
	defb 000h,00fh,00fh,031h,000h,00dh,000h,01ah,000h,00fh,00fh,031h,000h,000h,000h,010h	; 3eab  ...1.......1....
	defb 000h,00fh,00fh,031h,000h,00dh,000h,006h,011h,010h,00ch,014h,000h,000h,034h,016h	; 3ebb  ...1..........4.
	defb 015h,006h,007h,013h,000h,036h,035h,010h,015h,010h,00ch,013h,038h,037h,000h,03bh	; 3ecb  .....65.....87.;
	defb 015h,006h,007h,013h,000h,000h,000h,006h,091h,010h,00ch,094h,000h,000h,000h,010h	; 3edb  ................
	defb 000h,00fh,00fh,031h,000h,000h,000h,01ah,000h,00fh,00fh,031h,000h,000h,034h,016h	; 3eeb  ...1.......1..4.
	defb 000h,00fh,00fh,031h,000h,036h,035h,010h,011h,010h,00ch,000h,038h,037h,000h,006h	; 3efb  ...1.65.....87..
	defb 015h,008h,03ch,002h,002h,002h,002h,09ah,015h,008h,0ach,002h,002h,002h,002h,03bh	; 3f0b  ..<............;
	defb 015h,006h,02ch,000h,000h,000h,000h,0bbh,091h,089h,08ah,000h,000h,000h,000h,03bh	; 3f1b  ..,............;
	defb 000h,031h,000h,000h,040h,000h,000h,010h,000h,031h,000h,000h,000h,000h,000h,01ah	; 3f2b  .1..@....1......
	defb 000h,031h,000h,000h,000h,000h,034h,016h,00bh,00ah,000h,000h,000h,036h,035h,010h	; 3f3b  .1....4......65.
	defb 008h,017h,032h,000h,038h,037h,009h,008h,01ch,01dh,004h,004h,004h,004h,01bh,01ch	; 3f4b  ..2.87..........
	defb 020h,020h,033h,001h,000h,024h,01eh,01fh,022h,023h,000h,001h,024h,025h,09ch,020h	; 3f5b    3..$.."#..$%. 
	defb 02ah,017h,032h,001h,026h,030h,01eh,020h,01ch,01dh,000h,001h,027h,028h,021h,022h	; 3f6b  *.2.&0. ....'(!"
	defb 020h,01fh,033h,001h,000h,000h,029h,02ah,022h,023h,000h,001h,000h,000h,01bh,01ch	; 3f7b   .3...)*"#......
	defb 02ah,017h,032h,001h,000h,024h,021h,022h,01ch,01dh,000h,001h,000h,026h,029h,02ah	; 3f8b  *.2..$!".....&)*
	defb 01fh,020h,033h,001h,024h,025h,01bh,01ch,022h,023h,000h,001h,026h,030h,01eh,01fh	; 3f9b  . 3.$%.."#..&0..
	defb 02ah,017h,032h,001h,027h,030h,01eh,020h,01ch,01dh,000h,001h,000h,027h,021h,022h	; 3fab  *.2.'0. .....'!"
	defb 020h,01fh,033h,001h,000h,024h,01bh,01ch,022h,023h,000h,001h,024h,030h,01eh,01fh	; 3fbb   .3..$.."#..$0..
	defb 02ah,017h,032h,001h,027h,028h,021h,022h,01ch,01dh,000h,001h,000h,000h,02ah,008h	; 3fcb  *.2.'(!"......*.
	defb 09ch,023h,004h,004h,004h,034h,016h,008h,02ah,08ah,004h,004h,036h,035h,010h,008h	; 3fdb  .#...4..*...65..
	defb 011h,014h,000h,038h,037h,005h,0aeh,008h,012h,013h,000h,000h,001h,00eh,02eh,008h	; 3feb  ...87...........
	defb 012h,013h,000h,000h,001h,000h,012h,093h,012h,013h,000h,000h,001h,000h,012h,093h	; 3ffb  ................
	defb 00bh,017h,032h,000h,001h,000h,012h,093h,039h,02ch,000h,000h,001h,000h,012h,015h	; 400b  ..2.....9,......
	defb 008h,08ah,000h,000h,001h,000h,091h,015h,00fh,031h,000h,000h,000h,000h,000h,091h	; 401b  .........1......
	defb 00fh,031h,000h,00dh,000h,000h,000h,031h,00fh,031h,000h,000h,000h,03fh,000h,031h	; 402b  .1.....1.1...?.1
	defb 00fh,031h,000h,00dh,000h,000h,000h,031h,00bh,00ah,000h,000h,000h,000h,000h,009h	; 403b  .1.....1........
	defb 014h,00ch,000h,00dh,000h,000h,000h,010h,013h,02ch,000h,000h,000h,000h,000h,01ah	; 404b  .........,......
	defb 013h,00ch,000h,00dh,000h,000h,000h,01ah,094h,03ch,000h,000h,000h,000h,000h,010h	; 405b  .........<......
	defb 008h,02ch,002h,002h,002h,002h,002h,008h,008h,008h,002h,002h,002h,002h,002h,008h	; 406b  .,..............
	defb 008h,02ch,000h,000h,000h,000h,000h,01ah,08bh,08ah,000h,00dh,000h,000h,000h,01ah	; 407b  .,..............
	defb 000h,031h,000h,000h,000h,004h,005h,02eh,000h,031h,000h,00dh,000h,003h,00eh,02eh	; 408b  .1.......1......
	defb 000h,031h,000h,000h,000h,003h,000h,01ah,00bh,00ah,000h,00dh,000h,003h,000h,03bh	; 409b  .1.............;
	defb 008h,02ch,000h,000h,000h,003h,000h,010h,008h,02ch,000h,00dh,000h,003h,000h,010h	; 40ab  .,.......,......
	defb 008h,00ch,000h,000h,000h,003h,000h,010h,008h,017h,032h,00dh,000h,003h,000h,010h	; 40bb  ..........2.....
	defb 039h,03ah,000h,000h,000h,003h,034h,016h,008h,00ch,000h,00dh,000h,036h,035h,010h	; 40cb  9:....4......65.
	defb 008h,00ch,000h,000h,038h,037h,000h,03bh,008h,00ch,000h,00dh,000h,00dh,000h,010h	; 40db  ....87.;........
	defb 008h,017h,032h,000h,000h,000h,000h,006h,039h,008h,002h,002h,002h,002h,002h,008h	; 40eb  ..2.....9.......
	defb 008h,008h,002h,002h,002h,002h,002h,008h,008h,007h,000h,00dh,000h,00dh,000h,010h	; 40fb  ................
	defb 008h,00ch,000h,000h,000h,000h,000h,03bh,008h,00ch,000h,00dh,000h,00dh,034h,016h	; 410b  .......;......4.
	defb 008h,017h,032h,000h,000h,036h,035h,089h,039h,08ah,000h,00dh,038h,037h,000h,031h	; 411b  ..2..65.9...87.1
	defb 000h,031h,000h,000h,000h,000h,000h,031h,000h,031h,000h,00dh,000h,000h,000h,031h	; 412b  .1.....1.1.....1
	defb 000h,031h,000h,000h,000h,000h,000h,031h,00bh,00ah,000h,00dh,000h,000h,009h,00bh	; 413b  .1.....1........
	defb 01ch,01dh,000h,000h,000h,009h,008h,008h,01fh,020h,033h,00dh,034h,016h,008h,008h	; 414b  ......... 3.4...
	defb 01fh,020h,033h,036h,035h,02eh,008h,008h,022h,023h,038h,037h,000h,01bh,01ch,01ch	; 415b  . 365..."#87....
	defb 01ch,01dh,000h,024h,025h,01eh,01fh,020h,01fh,01fh,033h,026h,030h,021h,022h,023h	; 416b  ...$%.. ..3&0!"#
	defb 022h,023h,000h,027h,028h,029h,01bh,0a2h,02ah,00ch,000h,00dh,000h,01bh,09eh,020h	; 417b  "#.'()..*...... 
	defb 08bh,08ah,000h,000h,024h,021h,01eh,020h,000h,031h,000h,00dh,026h,01bh,01fh,020h	; 418b  ....$!. .1..&.. 
	defb 000h,031h,000h,024h,025h,01eh,020h,020h,00bh,00ah,000h,026h,030h,021h,022h,022h	; 419b  .1.$%.  ...&0!""
	defb 00ah,017h,032h,027h,028h,029h,029h,02ah,01dh,02ch,000h,00dh,000h,089h,08bh,08bh	; 41ab  ..2'())*.,......
	defb 020h,02ch,000h,000h,000h,000h,031h,000h,023h,02fh,000h,000h,000h,000h,009h,00bh	; 41bb   ,....1.#/......
	defb 007h,008h,002h,002h,002h,002h,01ah,008h,01dh,008h,002h,002h,002h,002h,01ah,008h	; 41cb  ................
	defb 023h,017h,032h,000h,000h,000h,02eh,008h,01ch,01dh,000h,00dh,000h,000h,03bh,008h	; 41db  #.2...........;.
	defb 020h,023h,000h,000h,000h,034h,016h,008h,023h,017h,032h,00dh,036h,035h,010h,008h	; 41eb   #...4..#.2.65..
	defb 01ch,01dh,000h,038h,037h,000h,089h,08bh,020h,01fh,033h,00dh,000h,000h,031h,00fh	; 41fb  ...87... .3...1.
	defb 022h,023h,000h,000h,000h,000h,031h,00fh,02ah,02fh,000h,00dh,000h,000h,009h,00bh	; 420b  "#....1.*/......
	defb 008h,017h,032h,000h,000h,000h,03bh,011h,039h,02ch,002h,002h,002h,002h,01ah,012h	; 421b  ..2...;.9,......
	defb 008h,02fh,002h,002h,002h,002h,008h,012h,08bh,08ah,000h,000h,000h,034h,016h,012h	; 422b  ./...........4..
	defb 000h,031h,000h,000h,036h,035h,010h,012h,000h,031h,000h,038h,037h,000h,006h,012h	; 423b  .1..65...1.87...
	defb 00bh,00bh,00ah,000h,000h,024h,01bh,01ch,014h,008h,017h,032h,024h,025h,01eh,020h	; 424b  .....$.....2$%. 
	defb 013h,039h,00ch,000h,026h,030h,01eh,020h,013h,008h,007h,000h,026h,030h,021h,022h	; 425b  .9..&0. ....&0!"
	defb 094h,008h,00ch,000h,027h,028h,029h,029h,008h,008h,02ch,000h,000h,000h,089h,008h	; 426b  ....'())..,.....
	defb 014h,008h,00ch,000h,000h,000h,000h,010h,013h,008h,008h,002h,002h,002h,002h,008h	; 427b  ................
	defb 013h,008h,02ch,002h,002h,002h,002h,008h,013h,008h,017h,032h,000h,004h,005h,010h	; 428b  ..,........2....
	defb 01bh,01ch,01dh,000h,000h,003h,00eh,02eh,01eh,020h,01fh,033h,000h,003h,000h,01bh	; 429b  ......... .3....
	defb 01eh,020h,020h,033h,000h,003h,024h,01eh,021h,022h,023h,000h,000h,003h,026h,021h	; 42ab  .  3..$.!"#...&!
	defb 029h,02ah,00ch,000h,000h,003h,027h,029h,02ah,008h,007h,000h,000h,003h,024h,01bh	; 42bb  )*....')*.....$.
	defb 008h,008h,00ch,000h,000h,024h,025h,01eh,08bh,08bh,08ah,000h,000h,027h,030h,021h	; 42cb  .....$%......'0!
	defb 000h,000h,031h,000h,000h,000h,026h,01bh,000h,000h,031h,000h,000h,024h,025h,01eh	; 42db  ..1...&...1..$%.
	defb 000h,000h,031h,000h,000h,019h,030h,01eh,000h,011h,014h,000h,000h,027h,028h,021h	; 42eb  ..1...0......'(!
	defb 000h,012h,013h,000h,000h,000h,000h,029h,000h,012h,013h,000h,000h,000h,024h,01bh	; 42fb  .......)......$.
	defb 000h,012h,013h,000h,000h,000h,026h,021h,000h,012h,013h,000h,000h,000h,027h,02ah	; 430b  ......&!......'*
	defb 000h,012h,013h,000h,000h,000h,000h,010h,000h,091h,094h,000h,000h,000h,000h,089h	; 431b  ................
	defb 031h,000h,000h,000h,000h,000h,031h,00fh,031h,000h,000h,000h,000h,000h,031h,00fh	; 432b  1.....1.1.....1.
	defb 031h,000h,000h,000h,000h,000h,031h,00fh,031h,000h,000h,000h,000h,000h,009h,00bh	; 433b  1.....1.1.......
	defb 00bh,00ah,000h,000h,000h,000h,010h,008h,008h,017h,032h,000h,000h,000h,006h,008h	; 434b  ..........2.....
	defb 039h,02ch,002h,002h,002h,002h,03bh,008h,008h,03ch,002h,002h,002h,002h,03bh,008h	; 435b  9,....;..<....;.
	defb 008h,00ch,000h,000h,000h,000h,010h,008h,008h,02ch,000h,02bh,02dh,000h,01ah,008h	; 436b  .........,.+-...
	defb 008h,017h,032h,000h,000h,034h,016h,008h,039h,08ah,000h,00dh,036h,035h,02eh,008h	; 437b  ..2..4..9...65..
	defb 00fh,031h,000h,038h,037h,000h,010h,008h,00fh,031h,000h,00dh,000h,000h,089h,08bh	; 438b  .1.87....1......
	defb 00fh,031h,000h,000h,000h,000h,000h,031h,00bh,00ah,000h,00dh,000h,03fh,000h,031h	; 439b  .1.....1.....?.1
	defb 008h,017h,032h,000h,000h,000h,000h,031h,039h,00ch,000h,00dh,000h,000h,000h,011h	; 43ab  ..2....19.......
	defb 008h,007h,000h,000h,000h,000h,011h,015h,008h,00ch,000h,00dh,000h,000h,012h,015h	; 43bb  ................
	defb 008h,017h,032h,000h,000h,000h,012h,015h,039h,03ah,002h,002h,002h,002h,00bh,00bh	; 43cb  ..2.....9:......
	defb 008h,03ch,002h,002h,002h,002h,08bh,08bh,008h,02ch,000h,000h,000h,000h,012h,015h	; 43db  .<.......,......
	defb 008h,017h,032h,00dh,000h,000h,012h,015h,039h,00ch,000h,000h,000h,000h,012h,015h	; 43eb  ..2.....9.......
	defb 008h,03ch,000h,00dh,000h,000h,012h,015h,008h,017h,032h,000h,000h,000h,012h,01fh	; 43fb  .<........2.....
	defb 039h,08ah,000h,00dh,000h,000h,012h,020h,03ah,000h,000h,000h,000h,000h,012h,01fh	; 440b  9...... :.......
	defb 08ah,000h,000h,00dh,000h,000h,012h,015h,031h,000h,02bh,02dh,000h,000h,092h,018h	; 441b  ........1.+-....
	defb 031h,000h,000h,00dh,000h,000h,092h,015h,00ah,000h,000h,000h,000h,000h,091h,094h	; 442b  1...............
	defb 01dh,000h,000h,00dh,000h,000h,000h,031h,01fh,000h,02bh,02dh,000h,000h,000h,031h	; 443b  .......1..+-...1
	defb 023h,000h,000h,00dh,02bh,02dh,000h,009h,017h,032h,02bh,02dh,000h,000h,000h,010h	; 444b  #...+-...2+-....
	defb 02ch,002h,002h,002h,002h,002h,002h,006h,02ch,002h,002h,002h,002h,002h,002h,006h	; 445b  ,.......,.......
	defb 02ch,000h,000h,00dh,000h,004h,005h,010h,08ah,000h,000h,000h,000h,003h,00eh,02eh	; 446b  ,...............
	defb 031h,000h,000h,00dh,000h,003h,000h,010h,031h,040h,000h,000h,000h,003h,000h,01ah	; 447b  1.......1@......
	defb 031h,000h,000h,00dh,000h,003h,000h,03bh,00ah,000h,000h,000h,000h,003h,000h,010h	; 448b  1......;........
	defb 017h,032h,000h,00dh,000h,003h,000h,010h,02fh,000h,000h,000h,000h,000h,000h,089h	; 449b  .2....../.......
	defb 01dh,000h,000h,00dh,000h,00dh,000h,031h,020h,033h,000h,000h,000h,000h,000h,031h	; 44ab  .......1 3.....1
	defb 020h,033h,000h,00dh,000h,00dh,000h,009h,023h,000h,000h,000h,000h,000h,034h,016h	; 44bb   3......#.....4.
	defb 02ch,000h,000h,00dh,000h,036h,035h,01bh,01dh,000h,000h,000h,038h,037h,024h,01eh	; 44cb  ,....65.....87$.
	defb 01fh,033h,000h,00dh,000h,00dh,026h,01eh,01fh,033h,000h,000h,000h,000h,026h,021h	; 44db  .3....&..3....&!
	defb 020h,033h,000h,00dh,000h,00dh,027h,02ah,023h,000h,000h,000h,000h,000h,000h,01bh	; 44eb   3....'*#.......
	defb 00ch,000h,000h,00dh,000h,00dh,024h,01eh,01dh,000h,000h,000h,000h,000h,026h,021h	; 44fb  ......$.......&!
	defb 020h,000h,000h,00dh,000h,00dh,027h,02ah,023h,000h,000h,000h,000h,000h,000h,089h	; 450b   .....'*#.......
	defb 017h,032h,000h,02bh,02dh,00dh,000h,031h,008h,00ah,000h,000h,02bh,02dh,000h,031h	; 451b  .2.+-..1....+-.1
	defb 008h,008h,00ah,000h,000h,00dh,000h,031h,089h,008h,008h,00ah,000h,000h,000h,009h	; 452b  .......1........
	defb 000h,01bh,01ch,01dh,000h,00dh,000h,01bh,000h,01eh,01fh,01fh,000h,000h,024h,021h	; 453b  ..............$!
	defb 000h,022h,022h,023h,000h,00dh,026h,01bh,000h,029h,02ah,02fh,000h,000h,026h,021h	; 454b  .""#..&..)*/..&!
	defb 000h,01bh,01ch,01dh,000h,00dh,026h,01bh,000h,01eh,01fh,020h,033h,024h,025h,01eh	; 455b  ......&.... 3$%.
	defb 000h,021h,022h,023h,000h,026h,030h,021h,000h,029h,02ah,02ch,000h,027h,028h,02ah	; 456b  .!"#.&0!.)*,.'(*
	defb 000h,089h,08bh,08ah,000h,00dh,000h,089h,000h,00fh,08fh,031h,000h,000h,000h,031h	; 457b  ...........1...1
	defb 000h,00fh,08fh,031h,000h,000h,000h,031h,000h,009h,00bh,00ah,000h,000h,000h,009h	; 458b  ...1...1........
	defb 000h,006h,008h,00ch,02bh,02dh,024h,01bh,000h,01bh,01ch,01dh,000h,024h,025h,01eh	; 459b  ....+-$......$%.
	defb 000h,021h,022h,023h,000h,026h,030h,01eh,000h,029h,02ah,017h,032h,026h,030h,021h	; 45ab  .!"#.&0..)*.2&0!
	defb 000h,01bh,01ch,01dh,000h,027h,028h,02ah,000h,01eh,01fh,020h,033h,00dh,024h,01bh	; 45bb  .....'(*... 3.$.
	defb 000h,01eh,020h,020h,033h,000h,026h,021h,000h,021h,022h,023h,000h,00dh,027h,02ah	; 45cb  ..  3.&!.!"#..'*
	defb 000h,029h,02ah,02fh,000h,000h,000h,01bh,000h,089h,08bh,08ah,000h,00dh,024h,01eh	; 45db  .)*/..........$.
	defb 000h,000h,000h,031h,000h,000h,026h,021h,000h,011h,015h,014h,000h,00dh,027h,02ah	; 45eb  ...1..&!......'*
	defb 000h,012h,015h,013h,000h,000h,034h,016h,000h,012h,015h,013h,000h,036h,035h,01ah	; 45fb  ......4......65.
	defb 000h,012h,015h,013h,038h,037h,000h,010h,000h,012h,015h,013h,000h,00dh,000h,01ah	; 460b  ....87..........
	defb 000h,012h,015h,013h,000h,000h,000h,01ah,000h,012h,015h,013h,000h,00dh,000h,010h	; 461b  ................
	defb 000h,012h,015h,013h,000h,000h,000h,006h,000h,00bh,00bh,00bh,002h,002h,002h,006h	; 462b  ................
	defb 000h,08bh,08bh,08bh,002h,002h,002h,006h,000h,015h,015h,013h,02bh,02dh,034h,016h	; 463b  ............+-4.
	defb 000h,00ah,015h,013h,000h,036h,035h,010h,000h,008h,00ah,094h,038h,037h,000h,01ah	; 464b  .....65.....87..
	defb 000h,00fh,00fh,031h,000h,00dh,000h,01ah,000h,00fh,00fh,031h,000h,000h,000h,010h	; 465b  ...1.......1....
	defb 000h,00fh,00fh,031h,000h,00dh,000h,006h,011h,010h,00ch,014h,000h,000h,034h,016h	; 466b  ...1..........4.
	defb 015h,006h,007h,013h,000h,036h,035h,010h,015h,010h,00ch,013h,038h,037h,000h,03bh	; 467b  .....65.....87.;
	defb 015h,006h,007h,013h,000h,000h,000h,006h,091h,010h,00ch,094h,000h,000h,000h,010h	; 468b  ................
	defb 000h,00fh,00fh,031h,000h,000h,000h,01ah,000h,00fh,00fh,031h,000h,000h,034h,016h	; 469b  ...1.......1..4.
	defb 000h,00fh,00fh,031h,000h,036h,035h,010h,011h,010h,00ch,000h,038h,037h,000h,006h	; 46ab  ...1.65.....87..
	defb 015h,008h,03ch,002h,002h,002h,002h,09ah,015h,008h,0ach,002h,002h,002h,002h,03bh	; 46bb  ..<............;
	defb 015h,006h,02ch,000h,000h,000h,000h,0bbh,091h,089h,08ah,000h,000h,000h,000h,03bh	; 46cb  ..,............;
	defb 000h,031h,000h,000h,040h,000h,000h,010h,000h,031h,000h,000h,000h,000h,000h,01ah	; 46db  .1..@....1......
	defb 000h,031h,000h,000h,000h,000h,034h,016h,00bh,00ah,000h,000h,000h,036h,035h,010h	; 46eb  .1....4......65.
	defb 008h,017h,032h,000h,038h,037h,009h,008h,01ch,01dh,004h,004h,004h,004h,01bh,01ch	; 46fb  ..2.87..........
	defb 020h,020h,033h,001h,000h,024h,01eh,01fh,022h,023h,000h,001h,024h,025h,09ch,020h	; 470b    3..$.."#..$%. 
	defb 02ah,017h,032h,001h,026h,030h,01eh,020h,01ch,01dh,000h,001h,027h,028h,021h,022h	; 471b  *.2.&0. ....'(!"
	defb 020h,01fh,033h,001h,000h,000h,029h,02ah,022h,023h,000h,001h,000h,000h,01bh,01ch	; 472b   .3...)*"#......
	defb 02ah,017h,032h,001h,000h,024h,021h,022h,01ch,01dh,000h,001h,000h,026h,029h,02ah	; 473b  *.2..$!".....&)*
	defb 01fh,020h,033h,001h,024h,025h,01bh,01ch,022h,023h,000h,001h,026h,030h,01eh,01fh	; 474b  . 3.$%.."#..&0..
	defb 02ah,017h,032h,001h,027h,030h,01eh,020h,01ch,01dh,000h,001h,000h,027h,021h,022h	; 475b  *.2.'0. .....'!"
	defb 020h,01fh,033h,001h,000h,024h,01bh,01ch,022h,023h,000h,001h,024h,030h,01eh,01fh	; 476b   .3..$.."#..$0..
	defb 02ah,017h,032h,001h,027h,028h,021h,022h,01ch,01dh,000h,001h,000h,000h,02ah,008h	; 477b  *.2.'(!"......*.
	defb 09ch,023h,004h,004h,004h,034h,016h,008h,02ah,08ah,004h,004h,036h,035h,010h,008h	; 478b  .#...4..*...65..
	defb 011h,014h,000h,038h,037h,005h,0aeh,008h,012h,013h,000h,000h,001h,00eh,02eh,008h	; 479b  ...87...........
	defb 012h,013h,000h,000h,001h,000h,012h,093h,012h,013h,000h,000h,001h,000h,012h,093h	; 47ab  ................
	defb 00bh,017h,032h,000h,001h,000h,012h,093h,039h,02ch,000h,000h,001h,000h,012h,015h	; 47bb  ..2.....9,......
	defb 008h,08ah,000h,000h,001h,000h,091h,015h,00fh,031h,000h,000h,000h,000h,000h,091h	; 47cb  .........1......
	defb 00fh,031h,000h,00dh,000h,000h,000h,031h,00fh,031h,000h,000h,000h,03fh,000h,031h	; 47db  .1.....1.1...?.1
	defb 00fh,031h,000h,00dh,000h,000h,000h,031h,00bh,00ah,000h,000h,000h,000h,000h,009h	; 47eb  .1.....1........
	defb 014h,00ch,000h,00dh,000h,000h,000h,010h,013h,02ch,000h,000h,000h,000h,000h,01ah	; 47fb  .........,......
	defb 013h,00ch,000h,00dh,000h,000h,000h,01ah,094h,03ch,000h,000h,000h,000h,000h,010h	; 480b  .........<......
	defb 008h,02ch,002h,002h,002h,002h,002h,008h,008h,008h,002h,002h,002h,002h,002h,008h	; 481b  .,..............
	defb 008h,02ch,000h,000h,000h,000h,000h,01ah,08bh,08ah,000h,00dh,000h,000h,000h,01ah	; 482b  .,..............
	defb 000h,031h,000h,000h,000h,004h,005h,02eh,000h,031h,000h,00dh,000h,003h,00eh,02eh	; 483b  .1.......1......
	defb 000h,031h,000h,000h,000h,003h,000h,01ah,00bh,00ah,000h,00dh,000h,003h,000h,03bh	; 484b  .1.............;
	defb 008h,02ch,000h,000h,000h,003h,000h,010h,008h,02ch,000h,00dh,000h,003h,000h,010h	; 485b  .,.......,......
	defb 008h,00ch,000h,000h,000h,003h,000h,010h,008h,017h,032h,00dh,000h,003h,000h,010h	; 486b  ..........2.....
	defb 039h,03ah,000h,000h,000h,003h,034h,016h,008h,00ch,000h,00dh,000h,036h,035h,010h	; 487b  9:....4......65.
	defb 008h,00ch,000h,000h,038h,037h,000h,03bh,008h,00ch,000h,00dh,000h,00dh,000h,010h	; 488b  ....87.;........
	defb 008h,017h,032h,000h,000h,000h,000h,006h,039h,008h,002h,002h,002h,002h,002h,008h	; 489b  ..2.....9.......
	defb 008h,008h,002h,002h,002h,002h,002h,008h,008h,007h,000h,00dh,000h,00dh,000h,010h	; 48ab  ................
	defb 008h,00ch,000h,000h,000h,000h,000h,03bh,008h,00ch,000h,00dh,000h,00dh,034h,016h	; 48bb  .......;......4.
	defb 008h,017h,032h,000h,000h,036h,035h,089h,039h,08ah,000h,00dh,038h,037h,000h,031h	; 48cb  ..2..65.9...87.1
	defb 000h,031h,000h,000h,000h,000h,000h,031h,000h,031h,000h,00dh,000h,000h,000h,031h	; 48db  .1.....1.1.....1
	defb 000h,031h,000h,000h,000h,000h,000h,031h,00bh,00ah,000h,00dh,000h,000h,009h,00bh	; 48eb  .1.....1........
	defb 01ch,01dh,000h,000h,000h,009h,008h,008h,01fh,020h,033h,00dh,034h,016h,008h,008h	; 48fb  ......... 3.4...
	defb 01fh,020h,033h,036h,035h,02eh,008h,008h,022h,023h,038h,037h,000h,01bh,01ch,01ch	; 490b  . 365..."#87....
	defb 01ch,01dh,000h,024h,025h,01eh,01fh,020h,01fh,01fh,033h,026h,030h,021h,022h,023h	; 491b  ...$%.. ..3&0!"#
	defb 022h,023h,000h,027h,028h,029h,01bh,0a2h,02ah,00ch,000h,00dh,000h,01bh,09eh,020h	; 492b  "#.'()..*...... 
	defb 08bh,08ah,000h,000h,024h,021h,01eh,020h,000h,031h,000h,00dh,026h,01bh,01fh,020h	; 493b  ....$!. .1..&.. 
	defb 000h,031h,000h,024h,025h,01eh,020h,020h,00bh,00ah,000h,026h,030h,021h,022h,022h	; 494b  .1.$%.  ...&0!""
	defb 00ah,017h,032h,027h,028h,029h,029h,02ah,01dh,02ch,000h,00dh,000h,089h,08bh,08bh	; 495b  ..2'())*.,......
	defb 020h,02ch,000h,000h,000h,000h,031h,000h,023h,02fh,000h,000h,000h,000h,009h,00bh	; 496b   ,....1.#/......
	defb 007h,008h,002h,002h,002h,002h,01ah,008h,01dh,008h,002h,002h,002h,002h,01ah,008h	; 497b  ................
	defb 023h,017h,032h,000h,000h,000h,02eh,008h,01ch,01dh,000h,00dh,000h,000h,03bh,008h	; 498b  #.2...........;.
	defb 020h,023h,000h,000h,000h,034h,016h,008h,023h,017h,032h,00dh,036h,035h,010h,008h	; 499b   #...4..#.2.65..
	defb 01ch,01dh,000h,038h,037h,000h,089h,08bh,020h,01fh,033h,00dh,000h,000h,031h,00fh	; 49ab  ...87... .3...1.
	defb 022h,023h,000h,000h,000h,000h,031h,00fh,02ah,02fh,000h,00dh,000h,000h,009h,00bh	; 49bb  "#....1.*/......
	defb 008h,017h,032h,000h,000h,000h,03bh,011h,039h,02ch,002h,002h,002h,002h,01ah,012h	; 49cb  ..2...;.9,......
	defb 008h,02fh,002h,002h,002h,002h,008h,012h,08bh,08ah,000h,000h,000h,034h,016h,012h	; 49db  ./...........4..
	defb 000h,031h,000h,000h,036h,035h,010h,012h,000h,031h,000h,038h,037h,000h,006h,012h	; 49eb  .1..65...1.87...
	defb 00bh,00bh,00ah,000h,000h,024h,01bh,01ch,014h,008h,017h,032h,024h,025h,01eh,020h	; 49fb  .....$.....2$%. 
	defb 013h,039h,00ch,000h,026h,030h,01eh,020h,013h,008h,007h,000h,026h,030h,021h,022h	; 4a0b  .9..&0. ....&0!"
	defb 094h,008h,00ch,000h,027h,028h,029h,029h,008h,008h,02ch,000h,000h,000h,089h,008h	; 4a1b  ....'())..,.....
	defb 014h,008h,00ch,000h,000h,000h,000h,010h,013h,008h,008h,002h,002h,002h,002h,008h	; 4a2b  ................
	defb 013h,008h,02ch,002h,002h,002h,002h,008h,013h,008h,017h,032h,000h,004h,005h,010h	; 4a3b  ..,........2....
	defb 01bh,01ch,01dh,000h,000h,003h,00eh,02eh,01eh,020h,01fh,033h,000h,003h,000h,01bh	; 4a4b  ......... .3....
	defb 01eh,020h,020h,033h,000h,003h,024h,01eh,021h,022h,023h,000h,000h,003h,026h,021h	; 4a5b  .  3..$.!"#...&!
	defb 029h,02ah,00ch,000h,000h,003h,027h,029h,02ah,008h,007h,000h,000h,003h,024h,01bh	; 4a6b  )*....')*.....$.
	defb 008h,008h,00ch,000h,000h,024h,025h,01eh,08bh,08bh,08ah,000h,000h,027h,030h,021h	; 4a7b  .....$%......'0!
	defb 000h,000h,031h,000h,000h,000h,026h,01bh,000h,000h,031h,000h,000h,024h,025h,01eh	; 4a8b  ..1...&...1..$%.
	defb 000h,000h,031h,000h,000h,019h,030h,01eh,000h,011h,014h,000h,000h,027h,028h,021h	; 4a9b  ..1...0......'(!
	defb 000h,012h,013h,000h,000h,000h,000h,029h,000h,012h,013h,000h,000h,000h,024h,01bh	; 4aab  .......)......$.
	defb 000h,012h,013h,000h,000h,000h,026h,021h,000h,012h,013h,000h,000h,000h,027h,02ah	; 4abb  ......&!......'*
	defb 000h,012h,013h,000h,000h,000h,000h,010h,000h,091h,094h,000h,000h,000h,000h,089h	; 4acb  ................
	defb 031h,000h,000h,000h,000h,000h,031h,00fh,031h,000h,000h,000h,000h,000h,031h,00fh	; 4adb  1.....1.1.....1.
	defb 031h,000h,000h,000h,000h,000h,031h,00fh,031h,000h,000h,000h,000h,000h,009h,00bh	; 4aeb  1.....1.1.......
	defb 00bh,00ah,000h,000h,000h,000h,010h,008h,008h,017h,032h,000h,000h,000h,006h,008h	; 4afb  ..........2.....
	defb 039h,02ch,002h,002h,002h,002h,03bh,008h,008h,03ch,002h,002h,002h,002h,03bh,008h	; 4b0b  9,....;..<....;.
	defb 008h,00ch,000h,000h,000h,000h,010h,008h,008h,02ch,000h,02bh,02dh,000h,01ah,008h	; 4b1b  .........,.+-...
	defb 008h,017h,032h,000h,000h,034h,016h,008h,039h,08ah,000h,00dh,036h,035h,02eh,008h	; 4b2b  ..2..4..9...65..
	defb 00fh,031h,000h,038h,037h,000h,010h,008h,00fh,031h,000h,00dh,000h,000h,089h,08bh	; 4b3b  .1.87....1......
	defb 00fh,031h,000h,000h,000h,000h,000h,031h,00bh,00ah,000h,00dh,000h,03fh,000h,031h	; 4b4b  .1.....1.....?.1
	defb 008h,017h,032h,000h,000h,000h,000h,031h,039h,00ch,000h,00dh,000h,000h,000h,011h	; 4b5b  ..2....19.......
	defb 008h,007h,000h,000h,000h,000h,011h,015h,008h,00ch,000h,00dh,000h,000h,012h,015h	; 4b6b  ................
	defb 008h,017h,032h,000h,000h,000h,012h,015h,039h,03ah,002h,002h,002h,002h,00bh,00bh	; 4b7b  ..2.....9:......
	defb 008h,03ch,002h,002h,002h,002h,08bh,08bh,008h,02ch,000h,000h,000h,000h,012h,015h	; 4b8b  .<.......,......
	defb 008h,017h,032h,00dh,000h,000h,012h,015h,039h,00ch,000h,000h,000h,000h,012h,015h	; 4b9b  ..2.....9.......
	defb 008h,03ch,000h,00dh,000h,000h,012h,015h,008h,017h,032h,000h,000h,000h,012h,01fh	; 4bab  .<........2.....
	defb 039h,08ah,000h,00dh,000h,000h,012h,020h,03ah,000h,000h,000h,000h,000h,012h,01fh	; 4bbb  9...... :.......
	defb 08ah,000h,000h,00dh,000h,000h,012h,015h	; 4bcb  ........

; ----------------------------------------------------------------------
; DATOS ciclistas_y_motoristas: Seis, de 24 por 56 puntos en dos medios pasos:
;   mascara y dibujo
;   0x4bd3..0x5b93  (4032 bytes)
DATA_ciclistas_y_motoristas:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 4bd3  .........`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 4be3  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 4bf3  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 4c03  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,002h	; 4c13  .....`.....`....
	defb 0ffh,0f4h,0ffh,000h,0fdh,005h,01bh,01ah,0ffh,000h,0fdh,005h,0cfh,0ceh,0ffh,000h	; 4c23  ................
	defb 0feh,006h,009h,009h,0ffh,000h,0feh,006h,00dh,00dh,0ffh,000h,0fah,00ah,08fh,08fh	; 4c33  ................
	defb 0ffh,000h,0fbh,00bh,01ch,01ch,0ffh,080h,0f7h,017h,0feh,0feh,0ffh,080h,0f9h,019h	; 4c43  ................
	defb 011h,011h,07fh,040h,0f0h,010h,0e0h,0e0h,0ffh,0c0h,0f0h,010h,000h,000h,07fh,040h	; 4c53  ...@...........@
	defb 0f8h,018h,000h,000h,07fh,040h,0fah,01ah,05ah,05ah,0ffh,0c0h,0fch,00ch,0bbh,0bbh	; 4c63  .....@..ZZ......
	defb 0ffh,080h,0fch,004h,003h,003h,0ffh,000h,0fch,004h,079h,079h,0ffh,000h,0fch,004h	; 4c73  ..........yy....
	defb 0fbh,0fbh,0ffh,080h,0feh,002h,051h,051h,0ffh,080h,0feh,002h,0fbh,0fbh,0ffh,000h	; 4c83  ......QQ........
	defb 0feh,002h,0f2h,0f2h,0ffh,080h,0feh,006h,007h,007h,0ffh,080h,0fdh,00dh,01eh,01eh	; 4c93  ................
	defb 0ffh,080h,0fbh,00bh,0ffh,0ffh,0ffh,000h,0fah,00ah,0fdh,0fdh,0ffh,000h,0ffh,00fh	; 4ca3  ................
	defb 0fdh,0fdh,0ffh,000h,0fbh,00bh,0fbh,0fah,0ffh,000h,0f9h,009h,0efh,0eeh,0ffh,000h	; 4cb3  ................
	defb 0fch,004h,0ffh,0f8h,0ffh,000h,0fdh,005h,0ffh,0e0h,0ffh,000h,0feh,006h,0ffh,0e0h	; 4cc3  ................
	defb 0ffh,000h,0fch,004h,0ffh,0e0h,0ffh,000h,0ffh,003h,0ffh,060h,0ffh,000h,0ffh,000h	; 4cd3  ...........`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 4ce3  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 4cf3  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 4d03  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4d13  .`.....`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 4d23  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 4d33  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 4d43  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 4d53  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 4d63  ................
	defb 0ffh,02fh,0ffh,040h,0ffh,000h,0d1h,051h,0bfh,0a0h,0ffh,000h,0dch,05ch,0ffh,0e0h	; 4d73  ./.@...Q.....\..
	defb 0ffh,000h,0e0h,060h,09fh,090h,0ffh,000h,0e0h,060h,0dfh,0d0h,0ffh,000h,0a8h,0a8h	; 4d83  ...`.....`......
	defb 0ffh,0f0h,0ffh,000h,0b1h,0b1h,0cfh,0c8h,0ffh,001h,07fh,07fh,0efh,0e8h,0ffh,001h	; 4d93  ................
	defb 091h,091h,017h,014h,0ffh,001h,00eh,00eh,00fh,00ch,0ffh,001h,000h,000h,007h,004h	; 4da3  ................
	defb 0ffh,001h,080h,080h,007h,004h,0ffh,001h,0a5h,0a5h,0afh,0ach,0ffh,000h,0cbh,0cbh	; 4db3  ................
	defb 0bfh,0b8h,0ffh,000h,0c0h,040h,03fh,030h,0ffh,000h,0c7h,047h,09fh,090h,0ffh,000h	; 4dc3  .....@?0...G....
	defb 0cfh,04fh,0bfh,0b8h,0ffh,000h,0e5h,025h,01fh,018h,0ffh,000h,0efh,02fh,0bfh,0b0h	; 4dd3  .O.....%...../..
	defb 0ffh,000h,0efh,02fh,02fh,028h,0ffh,000h,0e0h,060h,07fh,078h,0ffh,000h,0d1h,0d1h	; 4de3  ...//(...`.x....
	defb 0efh,0e8h,0ffh,000h,0bfh,0bfh,0ffh,0f0h,0ffh,000h,0afh,0afh,0dfh,0d0h,0ffh,000h	; 4df3  ................
	defb 0ffh,0ffh,0dfh,0d0h,0ffh,000h,0bfh,0bfh,0bfh,0a0h,0ffh,000h,09eh,09eh,0ffh,0e0h	; 4e03  ................
	defb 0ffh,000h,0cfh,04fh,0ffh,080h,0ffh,000h,0dfh,05eh,0ffh,000h,0ffh,000h,0efh,06eh	; 4e13  ...O.....^.....n
	defb 0ffh,000h,0ffh,000h,0cfh,04eh,0ffh,000h,0ffh,000h,0ffh,036h,0ffh,000h,0ffh,000h	; 4e23  .....N.....6....
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 4e33  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 4e43  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 4e53  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e63  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 4e73  .........`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 4e83  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 4e93  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 4ea3  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,002h	; 4eb3  .....`.....`....
	defb 0ffh,0f4h,0ffh,000h,0fdh,005h,0fbh,01ah,0ffh,000h,0ffh,007h,01fh,0ceh,0ffh,000h	; 4ec3  ................
	defb 0fah,00ah,089h,009h,0ffh,000h,0feh,00eh,00dh,00dh,0ffh,000h,0fah,00ah,00eh,08eh	; 4ed3  ................
	defb 0ffh,080h,0f9h,009h,01eh,01eh,0ffh,080h,0f7h,017h,0ffh,0ffh,07fh,040h,0f9h,019h	; 4ee3  .............@..
	defb 019h,019h,0ffh,0c0h,0f0h,010h,0e0h,0e0h,07fh,040h,0f0h,010h,000h,000h,07fh,040h	; 4ef3  .........@.....@
	defb 0f0h,010h,000h,000h,07fh,040h,0fah,01ah,05ah,05ah,07fh,040h,0f4h,014h,0bbh,0bbh	; 4f03  .....@..ZZ.@....
	defb 0ffh,080h,0fch,00ch,001h,001h,0ffh,000h,0fch,004h,079h,079h,0ffh,000h,0fch,004h	; 4f13  ..........yy....
	defb 0f9h,0f9h,0ffh,000h,0feh,002h,053h,053h,0ffh,000h,0feh,002h,0f9h,0f9h,0ffh,080h	; 4f23  ......SS........
	defb 0feh,002h,0f3h,0f3h,0ffh,080h,0feh,006h,002h,002h,0ffh,080h,0ffh,00fh,08fh,08fh	; 4f33  ................
	defb 0ffh,080h,0fdh,00dh,0feh,0feh,0ffh,080h,0ffh,00fh,0ffh,0ffh,0ffh,080h,0fdh,005h	; 4f43  ................
	defb 0ffh,0ffh,0ffh,000h,0ffh,007h,0fbh,0fbh,0ffh,000h,0feh,006h,0f7h,0f6h,0ffh,000h	; 4f53  ................
	defb 0fdh,005h,0ffh,0f8h,0ffh,000h,0feh,006h,0ffh,0e0h,0ffh,000h,0ffh,003h,0ffh,060h	; 4f63  ...............`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 4f73  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 4f83  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 4f93  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 4fa3  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4fb3  .`.....`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 4fc3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 4fd3  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 4fe3  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 4ff3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5003  ................
	defb 0ffh,02fh,0ffh,040h,0ffh,000h,0dfh,051h,0bfh,0a0h,0ffh,000h,0f1h,07ch,0ffh,0e0h	; 5013  ./.@...Q.....|..
	defb 0ffh,000h,0a8h,0a0h,09fh,090h,0ffh,000h,0e0h,0e0h,0dfh,0d0h,0ffh,000h,0a0h,0a8h	; 5023  ................
	defb 0efh,0e8h,0ffh,000h,091h,091h,0efh,0e8h,0ffh,001h,07fh,07fh,0f7h,0f4h,0ffh,001h	; 5033  ................
	defb 091h,091h,09fh,09ch,0ffh,001h,00eh,00eh,007h,004h,0ffh,001h,000h,000h,007h,004h	; 5043  ................
	defb 0ffh,001h,000h,000h,007h,004h,0ffh,001h,0a5h,0a5h,0a7h,0a4h,0ffh,001h,04bh,04bh	; 5053  ..............KK
	defb 0bfh,0b8h,0ffh,000h,0c0h,0c0h,01fh,010h,0ffh,000h,0c7h,047h,09fh,090h,0ffh,000h	; 5063  ...........G....
	defb 0cfh,04fh,09fh,090h,0ffh,000h,0e5h,025h,03fh,030h,0ffh,000h,0efh,02fh,09fh,098h	; 5073  .O.....%?0.../..
	defb 0ffh,000h,0efh,02fh,03fh,038h,0ffh,000h,0e0h,060h,02fh,028h,0ffh,000h,0f8h,0f8h	; 5083  .../?8...`/(....
	defb 0ffh,0f8h,0ffh,000h,0dfh,0dfh,0efh,0e8h,0ffh,000h,0ffh,0ffh,0ffh,0f8h,0ffh,000h	; 5093  ................
	defb 0dfh,05fh,0ffh,0f0h,0ffh,000h,0ffh,07fh,0bfh,0b0h,0ffh,000h,0efh,06fh,07fh,060h	; 50a3  ._...........o.`
	defb 0ffh,000h,0dfh,05fh,0ffh,080h,0ffh,000h,0efh,06eh,0ffh,000h,0ffh,000h,0ffh,036h	; 50b3  ..._.....n.....6
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 50c3  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 50d3  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 50e3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 50f3  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5103  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 5113  .........`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 5123  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 5133  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 5143  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,002h	; 5153  .....`.....`....
	defb 0ffh,0f4h,0ffh,000h,0fdh,005h,01bh,01ah,0ffh,000h,0ffh,007h,0cfh,0ceh,0ffh,000h	; 5163  ................
	defb 0fah,00ah,00bh,00ah,0ffh,000h,0fah,00ah,00fh,00fh,0ffh,000h,0f2h,012h,08dh,08dh	; 5173  ................
	defb 0ffh,000h,0f3h,013h,01dh,01dh,0ffh,000h,0efh,02fh,0feh,0feh,0ffh,080h,0f3h,033h	; 5183  ........./.....3
	defb 011h,011h,0ffh,080h,0e0h,020h,0e0h,0e0h,0ffh,080h,0e0h,020h,000h,000h,0ffh,080h	; 5193  ..... ..... ....
	defb 0e0h,020h,000h,000h,0ffh,080h,0f4h,014h,0b3h,0b3h,0ffh,080h,0f9h,019h,072h,072h	; 51a3  . ............rr
	defb 0ffh,080h,0f8h,008h,003h,003h,0ffh,000h,0f8h,018h,0f3h,0f2h,0ffh,000h,0f9h,019h	; 51b3  ................
	defb 0f3h,0f2h,0ffh,000h,0f8h,008h,0a7h,0a4h,0ffh,000h,0fdh,01dh,0f7h,0f4h,0ffh,000h	; 51c3  ................
	defb 0fdh,01dh,0e7h,0e4h,0ffh,000h,0f4h,014h,007h,006h,0ffh,000h,0ffh,01fh,01fh,01fh	; 51d3  ................
	defb 0ffh,000h,0f7h,017h,0fbh,0fbh,0ffh,000h,0ffh,01fh,0ffh,0ffh,0ffh,000h,0fbh,00bh	; 51e3  ................
	defb 0fbh,0fah,0ffh,000h,0fdh,00dh,0ffh,0feh,0ffh,000h,0ffh,007h,0f7h,0f4h,0ffh,000h	; 51f3  ................
	defb 0ffh,001h,0fbh,0fah,0ffh,000h,0ffh,000h,0f7h,076h,0ffh,000h,0ffh,000h,0ffh,06ch	; 5203  .........v.....l
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 5213  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 5223  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 5233  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 5243  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5253  .`.....`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 5263  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5273  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 5283  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 5293  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 52a3  ................
	defb 0ffh,02fh,0ffh,040h,0ffh,000h,0d1h,051h,0bfh,0a0h,0ffh,000h,0fch,07ch,0ffh,0e0h	; 52b3  ./.@...Q.....|..
	defb 0ffh,000h,0a0h,0a0h,0bfh,0a0h,0ffh,000h,0a0h,0a0h,0ffh,0f0h,0ffh,001h,028h,028h	; 52c3  ..............((
	defb 0dfh,0d0h,0ffh,001h,031h,031h,0dfh,0d0h,0feh,002h,0ffh,0ffh,0efh,0e8h,0ffh,003h	; 52d3  ....11..........
	defb 031h,031h,01fh,018h,0feh,002h,00eh,00eh,00fh,008h,0feh,002h,000h,000h,00fh,008h	; 52e3  11..............
	defb 0feh,002h,000h,000h,00fh,008h,0ffh,001h,04bh,04bh,03fh,038h,0ffh,001h,097h,097h	; 52f3  ........KK?8....
	defb 02fh,028h,0ffh,000h,080h,080h,03fh,030h,0ffh,001h,08fh,08fh,03fh,020h,0ffh,001h	; 5303  /(....?0....? ..
	defb 09fh,09fh,03fh,020h,0ffh,000h,08ah,08ah,07fh,040h,0ffh,001h,0dfh,0dfh,07fh,040h	; 5313  ..? .....@.....@
	defb 0ffh,001h,0deh,0deh,07fh,040h,0ffh,001h,040h,040h,07fh,060h,0ffh,001h,0f1h,0f1h	; 5323  .....@..@@.`....
	defb 0ffh,0f0h,0ffh,001h,07fh,07fh,0bfh,0b0h,0ffh,001h,0ffh,0ffh,0ffh,0f0h,0ffh,000h	; 5333  ................
	defb 0bfh,0bfh,0bfh,0a0h,0ffh,000h,0dfh,0dfh,0ffh,0e0h,0ffh,000h,0ffh,07fh,07fh,040h	; 5343  ...............@
	defb 0ffh,000h,0ffh,01fh,0bfh,0a0h,0ffh,000h,0ffh,007h,07fh,060h,0ffh,000h,0ffh,006h	; 5353  ...........`....
	defb 0ffh,0c0h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5363  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 5373  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 5383  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5393  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 53a3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 53b3  .........`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 53c3  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 53d3  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 53e3  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,002h	; 53f3  .....`.....`....
	defb 0ffh,0f4h,0ffh,000h,0fdh,005h,0fbh,01ah,0ffh,000h,0ffh,007h,01fh,0ceh,0ffh,000h	; 5403  ................
	defb 0f8h,008h,08fh,00eh,0ffh,000h,0fah,00ah,00bh,00ah,0ffh,000h,0f2h,012h,009h,089h	; 5413  ................
	defb 0ffh,000h,0f7h,017h,01dh,01dh,0ffh,000h,0edh,02dh,0feh,0feh,0ffh,080h,0f3h,033h	; 5423  .........-.....3
	defb 011h,011h,0ffh,080h,0e0h,020h,0e0h,0e0h,0ffh,080h,0e0h,020h,000h,000h,0ffh,080h	; 5433  ..... ..... ....
	defb 0e2h,022h,000h,000h,0ffh,080h,0e4h,024h,0b2h,0b2h,0ffh,080h,0fdh,01dh,073h,073h	; 5443  .".....$......ss
	defb 0ffh,000h,0f8h,008h,003h,002h,0ffh,000h,0f8h,008h,0f3h,0f2h,0ffh,000h,0f9h,019h	; 5453  ................
	defb 0f3h,0f2h,0ffh,000h,0fch,01ch,0a7h,0a4h,0ffh,000h,0f9h,009h,0f7h,0f4h,0ffh,000h	; 5463  ................
	defb 0f5h,015h,0e7h,0e4h,0ffh,000h,0fch,01ch,007h,006h,0ffh,000h,0f7h,017h,00bh,00bh	; 5473  ................
	defb 0ffh,000h,0ffh,00fh,0ffh,0ffh,0ffh,000h,0fbh,00bh,0f7h,0f7h,0ffh,000h,0fbh,00bh	; 5483  ................
	defb 0ffh,0ffh,0ffh,000h,0fdh,005h,0fdh,0fdh,0ffh,000h,0feh,006h,079h,0f9h,0ffh,000h	; 5493  ............y...
	defb 0ffh,001h,0f3h,0f2h,0ffh,000h,0ffh,000h,0fbh,07ah,0ffh,000h,0ffh,000h,0f7h,076h	; 54a3  .........z.....v
	defb 0ffh,000h,0ffh,000h,0f3h,072h,0ffh,000h,0ffh,000h,0ffh,06ch,0ffh,000h,0ffh,000h	; 54b3  .....r.....l....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 54c3  .`.....`.....`..
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h	; 54d3  ...`.....`.....`
	defb 0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 54e3  .....`.....`....
	defb 0ffh,060h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54f3  .`.....`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 5503  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5513  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 5523  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 5533  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5543  ................
	defb 0ffh,02fh,0ffh,040h,0ffh,000h,0dfh,051h,0bfh,0a0h,0ffh,000h,0f1h,07ch,0ffh,0e0h	; 5553  ./.@...Q.....|..
	defb 0ffh,000h,088h,080h,0ffh,0e0h,0ffh,000h,0a0h,0a0h,0bfh,0a0h,0ffh,001h,020h,028h	; 5563  .............. (
	defb 09fh,090h,0ffh,001h,071h,071h,0dfh,0d0h,0feh,002h,0dfh,0dfh,0efh,0e8h,0ffh,003h	; 5573  ....qq..........
	defb 031h,031h,01fh,018h,0feh,002h,00eh,00eh,00fh,008h,0feh,002h,000h,000h,00fh,008h	; 5583  11..............
	defb 0feh,002h,020h,020h,00fh,008h,0feh,002h,04bh,04bh,02fh,028h,0ffh,001h,0d7h,0d7h	; 5593  ..  ....KK/(....
	defb 03fh,030h,0ffh,000h,080h,080h,03fh,020h,0ffh,000h,08fh,08fh,03fh,020h,0ffh,001h	; 55a3  ?0....? ....? ..
	defb 09fh,09fh,03fh,020h,0ffh,001h,0cah,0cah,07fh,040h,0ffh,000h,09fh,09fh,07fh,040h	; 55b3  ..? .....@.....@
	defb 0ffh,001h,05eh,05eh,07fh,040h,0ffh,001h,0c0h,0c0h,07fh,060h,0ffh,001h,070h,070h	; 55c3  ..^^.@.....`..pp
	defb 0bfh,0b0h,0ffh,000h,0ffh,0ffh,0ffh,0f0h,0ffh,000h,0bfh,0bfh,07fh,070h,0ffh,000h	; 55d3  .............p..
	defb 0bfh,0bfh,0ffh,0f0h,0ffh,000h,0dfh,05fh,0dfh,0d0h,0ffh,000h,0e7h,06fh,09fh,090h	; 55e3  ......._.....o..
	defb 0ffh,000h,0ffh,01fh,03fh,020h,0ffh,000h,0ffh,007h,0bfh,0a0h,0ffh,000h,0ffh,007h	; 55f3  ....? ..........
	defb 07fh,060h,0ffh,000h,0ffh,007h,03fh,020h,0ffh,000h,0ffh,006h,0ffh,0c0h,0ffh,000h	; 5603  .`....? ........
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 5613  ................
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h	; 5623  ................
	defb 0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 5633  ................
	defb 0ffh,006h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5643  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 5653  ...............`
	defb 0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,001h	; 5663  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,001h,0ffh,0f0h,0ffh,000h,0ffh,001h,0ffh,0f0h,0ffh,000h	; 5673  ................
	defb 0ffh,001h,09fh,098h,0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0ffh,005h,08fh,088h	; 5683  ........OH......
	defb 0ffh,000h,0ffh,007h,04fh,048h,0ffh,000h,0ffh,007h,0ffh,0f8h,0ffh,000h,0ffh,00fh	; 5693  ....OH..........
	defb 00fh,00ch,0ffh,000h,0fch,00ch,0f3h,0f2h,0ffh,000h,0fdh,00dh,04bh,04ah,0ffh,000h	; 56a3  ............KJ..
	defb 0ffh,01fh,087h,087h,0ffh,000h,0f6h,016h,0c5h,0c5h,0ffh,080h,0f6h,076h,0a5h,0a5h	; 56b3  .............v..
	defb 0ffh,0c0h,0deh,05eh,0c7h,0c7h,07fh,060h,0fbh,0fbh,06eh,06eh,0bfh,0a0h,0d7h,0d7h	; 56c3  ...^...`..nn....
	defb 0feh,0feh,07fh,040h,0dch,0dch,08bh,08bh,07fh,040h,0e8h,0e8h,07eh,07eh,0bfh,0a0h	; 56d3  ...@.....@..~~..
	defb 0e0h,0e0h,014h,014h,03fh,020h,0e2h,0e2h,014h,014h,03fh,020h,0f6h,0f6h,02ah,02ah	; 56e3  ....? ....? ..**
	defb 07fh,040h,0fch,0fch,029h,029h,0ffh,080h,0fch,07ch,051h,051h,0ffh,000h,0fch,03ch	; 56f3  .@..))...|QQ...<
	defb 0a3h,0a3h,0ffh,000h,0fdh,03dh,0c3h,0c3h,0ffh,080h,0feh,01eh,085h,085h,0ffh,080h	; 5703  .....=..........
	defb 0fbh,01bh,00eh,00eh,0ffh,080h,0fah,01ah,0f2h,0f2h,0ffh,080h,0fdh,01dh,0cdh,0cdh	; 5713  ................
	defb 0ffh,0c0h,0ech,02ch,071h,071h,0bfh,0a0h,0f7h,077h,001h,001h,0bfh,0a0h,0feh,0feh	; 5723  ...,qq...w......
	defb 0a3h,0a3h,03fh,020h,0efh,0efh,047h,047h,03fh,020h,0fbh,0fbh,0feh,0feh,0bfh,0a0h	; 5733  ..? ..GG? ......
	defb 0f7h,0f7h,0adh,0adh,03fh,020h,0efh,0efh,046h,046h,03fh,020h,0f7h,0f7h,0fdh,0fdh	; 5743  ....? ..FF? ....
	defb 03fh,020h,0fbh,0fbh,026h,026h,0bfh,0a0h,0f7h,0f7h,055h,055h,03fh,020h,0ffh,0ffh	; 5753  ? ..&&....UU? ..
	defb 007h,007h,0ffh,0e0h,0f3h,0f3h,0ffh,0ffh,07fh,040h,0fbh,0fbh,08fh,08bh,07fh,040h	; 5763  .........@.....@
	defb 0f3h,073h,0feh,0fah,07fh,040h,0ffh,07fh,0efh,0ebh,0ffh,080h,0ffh,07fh,0ffh,0f8h	; 5773  .s...@..........
	defb 0ffh,000h,0ffh,07bh,0efh,0e8h,0ffh,000h,0ffh,03bh,0ffh,0f8h,0ffh,000h,0ffh,003h	; 5783  ...{.....;......
	defb 07fh,070h,0ffh,000h,0ffh,003h,0ffh,0c0h,0ffh,000h,0ffh,001h,0ffh,0e0h,0ffh,000h	; 5793  .p..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h	; 57a3  ................
	defb 0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 57b3  ................
	defb 0ffh,01fh,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h	; 57c3  ................
	defb 0ffh,000h,0f9h,019h,0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0f8h,058h	; 57d3  ...............X
	defb 0ffh,080h,0ffh,000h,0f4h,074h,0ffh,080h,0ffh,000h,0ffh,07fh,0ffh,080h,0ffh,000h	; 57e3  .....t..........
	defb 0f0h,0f0h,0ffh,0c0h,0ffh,000h,0cfh,0cfh,03fh,020h,0ffh,000h,0d4h,0d4h,0bfh,0a0h	; 57f3  ........? ......
	defb 0ffh,001h,0f8h,0f8h,07fh,070h,0ffh,001h,06ch,06ch,05fh,058h,0ffh,007h,06ah,06ah	; 5803  .....p..ll_X..jj
	defb 05fh,05ch,0fdh,005h,0ech,0ech,077h,076h,0ffh,00fh,0b6h,0b6h,0ebh,0eah,0fdh,00dh	; 5813  _\....wv........
	defb 07fh,07fh,0e7h,0e4h,0fdh,00dh,0c8h,0c8h,0b7h,0b4h,0feh,00eh,087h,087h,0ebh,0eah	; 5823  ................
	defb 0feh,00eh,001h,001h,043h,042h,0feh,00eh,021h,021h,043h,042h,0ffh,00fh,062h,062h	; 5833  ....CB..!!CB..bb
	defb 0a7h,0a4h,0ffh,00fh,0c2h,0c2h,09fh,098h,0ffh,007h,0c5h,0c5h,01fh,010h,0ffh,003h	; 5843  ................
	defb 0cah,0cah,03fh,030h,0ffh,003h,0dch,0dch,03fh,038h,0ffh,001h,0e8h,0e8h,05fh,058h	; 5853  ..?0....?8...._X
	defb 0ffh,001h,0b0h,0b0h,0efh,0e8h,0ffh,001h,0afh,0afh,02fh,028h,0ffh,001h,0dch,0dch	; 5863  ........../(....
	defb 0dfh,0dch,0feh,002h,0c7h,0c7h,01bh,01ah,0ffh,007h,070h,070h,01bh,01ah,0ffh,00fh	; 5873  ..........pp....
	defb 0eah,0eah,033h,032h,0feh,00eh,0f4h,0f4h,073h,072h,0ffh,00fh,0bfh,0bfh,0ebh,0eah	; 5883  ..32....sr......
	defb 0ffh,00fh,07ah,07ah,0d3h,0d2h,0feh,00eh,0f4h,0f4h,063h,062h,0ffh,00fh,07fh,07fh	; 5893  ..zz......cb....
	defb 0d3h,0d2h,0ffh,00fh,0b2h,0b2h,06bh,06ah,0ffh,00fh,075h,075h,053h,052h,0ffh,00fh	; 58a3  ......kj..uuSR..
	defb 0f0h,0f0h,07fh,07eh,0ffh,00fh,03fh,03fh,0f7h,0f4h,0ffh,00fh,0b8h,0b8h,0f7h,0b4h	; 58b3  ...~..??........
	defb 0ffh,007h,03fh,03fh,0e7h,0a4h,0ffh,007h,0feh,0feh,0ffh,0b8h,0ffh,007h,0ffh,0ffh	; 58c3  ..??............
	defb 0ffh,080h,0ffh,007h,0feh,0beh,0ffh,080h,0ffh,003h,0ffh,0bfh,0ffh,080h,0ffh,000h	; 58d3  ................
	defb 0f7h,037h,0ffh,000h,0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 58e3  .7.....<........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 58f3  ...............`
	defb 0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,001h	; 5903  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,001h,0dfh,0d0h,0ffh,000h,0ffh,001h,0ffh,0f0h,0ffh,000h	; 5913  ................
	defb 0ffh,001h,09fh,098h,0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0ffh,005h,08fh,088h	; 5923  ........OH......
	defb 0ffh,000h,0ffh,007h,04fh,048h,0ffh,000h,0ffh,007h,0ffh,0f8h,0ffh,000h,0ffh,00fh	; 5933  ....OH..........
	defb 00fh,00ch,0ffh,000h,0fch,00ch,0f3h,0f2h,0ffh,000h,0fdh,00dh,04bh,04ah,0ffh,000h	; 5943  ............KJ..
	defb 0ffh,01fh,087h,087h,0ffh,000h,0f6h,016h,0c5h,0c5h,0ffh,080h,0f6h,076h,0a5h,0a5h	; 5953  .............v..
	defb 0ffh,0c0h,0deh,05eh,0c7h,0c7h,07fh,060h,0fbh,0fbh,06eh,06eh,0bfh,0a0h,0d7h,0d7h	; 5963  ...^...`..nn....
	defb 0feh,0feh,07fh,040h,0dch,0dch,08bh,08bh,07fh,040h,0e8h,0e8h,07eh,07eh,0bfh,0a0h	; 5973  ...@.....@..~~..
	defb 0e0h,0e0h,014h,014h,03fh,020h,0e2h,0e2h,014h,014h,03fh,020h,0f6h,0f6h,02ah,02ah	; 5983  ....? ....? ..**
	defb 07fh,040h,0fch,0fch,029h,029h,0ffh,080h,0fch,07ch,051h,051h,0ffh,000h,0fch,03ch	; 5993  .@..))...|QQ...<
	defb 0a3h,0a3h,0ffh,000h,0fdh,03dh,0c3h,0c3h,0ffh,080h,0feh,01eh,085h,085h,0ffh,080h	; 59a3  .....=..........
	defb 0fbh,01bh,00eh,00eh,0ffh,080h,0fah,01ah,0f2h,0f2h,0ffh,080h,0fdh,01dh,0cdh,0cdh	; 59b3  ................
	defb 0ffh,0c0h,0ech,02ch,071h,071h,0bfh,0a0h,0f7h,077h,001h,001h,0bfh,0a0h,0feh,0feh	; 59c3  ...,qq...w......
	defb 0a3h,0a3h,03fh,020h,0efh,0efh,047h,047h,03fh,020h,0fbh,0fbh,0feh,0feh,0bfh,0a0h	; 59d3  ..? ..GG? ......
	defb 0f7h,0f7h,0adh,0adh,03fh,020h,0efh,0efh,046h,046h,03fh,020h,0f7h,0f7h,0fdh,0fdh	; 59e3  ....? ..FF? ....
	defb 03fh,020h,0fbh,0fbh,026h,026h,0bfh,0a0h,0f7h,0f7h,055h,055h,03fh,020h,0ffh,0ffh	; 59f3  ? ..&&....UU? ..
	defb 007h,007h,0ffh,0e0h,0f3h,0f3h,0ffh,0ffh,07fh,040h,0fbh,0fbh,08fh,08bh,07fh,040h	; 5a03  .........@.....@
	defb 0f3h,073h,0feh,0fah,07fh,040h,0ffh,07fh,0ffh,0fbh,0ffh,080h,0ffh,07fh,0ffh,0f8h	; 5a13  .s...@..........
	defb 0ffh,000h,0ffh,07bh,0efh,0e8h,0ffh,000h,0ffh,03bh,0efh,0e8h,0ffh,000h,0ffh,003h	; 5a23  ...{.....;......
	defb 07fh,070h,0ffh,000h,0ffh,003h,0ffh,0c0h,0ffh,000h,0ffh,001h,0ffh,0e0h,0ffh,000h	; 5a33  .p..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h	; 5a43  ................
	defb 0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 5a53  ................
	defb 0ffh,01fh,0ffh,000h,0ffh,000h,0fdh,01dh,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h	; 5a63  ................
	defb 0ffh,000h,0f9h,019h,0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0f8h,058h	; 5a73  ...............X
	defb 0ffh,080h,0ffh,000h,0f4h,074h,0ffh,080h,0ffh,000h,0ffh,07fh,0ffh,080h,0ffh,000h	; 5a83  .....t..........
	defb 0f0h,0f0h,0ffh,0c0h,0ffh,000h,0cfh,0cfh,03fh,020h,0ffh,000h,0d4h,0d4h,0bfh,0a0h	; 5a93  ........? ......
	defb 0ffh,001h,0f8h,0f8h,07fh,070h,0ffh,001h,06ch,06ch,05fh,058h,0ffh,007h,06ah,06ah	; 5aa3  .....p..ll_X..jj
	defb 05fh,05ch,0fdh,005h,0ech,0ech,077h,076h,0ffh,00fh,0b6h,0b6h,0ebh,0eah,0fdh,00dh	; 5ab3  _\....wv........
	defb 07fh,07fh,0e7h,0e4h,0fdh,00dh,0c8h,0c8h,0b7h,0b4h,0feh,00eh,087h,087h,0ebh,0eah	; 5ac3  ................
	defb 0feh,00eh,001h,001h,043h,042h,0feh,00eh,021h,021h,043h,042h,0ffh,00fh,062h,062h	; 5ad3  ....CB..!!CB..bb
	defb 0a7h,0a4h,0ffh,00fh,0c2h,0c2h,09fh,098h,0ffh,007h,0c5h,0c5h,01fh,010h,0ffh,003h	; 5ae3  ................
	defb 0cah,0cah,03fh,030h,0ffh,003h,0dch,0dch,03fh,038h,0ffh,001h,0e8h,0e8h,05fh,058h	; 5af3  ..?0....?8...._X
	defb 0ffh,001h,0b0h,0b0h,0efh,0e8h,0ffh,001h,0afh,0afh,02fh,028h,0ffh,001h,0dch,0dch	; 5b03  ........../(....
	defb 0dfh,0dch,0feh,002h,0c7h,0c7h,01bh,01ah,0ffh,007h,070h,070h,01bh,01ah,0ffh,00fh	; 5b13  ..........pp....
	defb 0eah,0eah,033h,032h,0feh,00eh,0f4h,0f4h,073h,072h,0ffh,00fh,0bfh,0bfh,0ebh,0eah	; 5b23  ..32....sr......
	defb 0ffh,00fh,07ah,07ah,0d3h,0d2h,0feh,00eh,0f4h,0f4h,063h,062h,0ffh,00fh,07fh,07fh	; 5b33  ..zz......cb....
	defb 0d3h,0d2h,0ffh,00fh,0b2h,0b2h,06bh,06ah,0ffh,00fh,075h,075h,053h,052h,0ffh,00fh	; 5b43  ......kj..uuSR..
	defb 0f0h,0f0h,07fh,07eh,0ffh,00fh,03fh,03fh,0f7h,0f4h,0ffh,00fh,0b8h,0b8h,0f7h,0b4h	; 5b53  ...~..??........
	defb 0ffh,007h,03fh,03fh,0e7h,0a4h,0ffh,007h,0ffh,0ffh,0ffh,0b8h,0ffh,007h,0ffh,0ffh	; 5b63  ..??............
	defb 0ffh,080h,0ffh,007h,0feh,0beh,0ffh,080h,0ffh,003h,0feh,0beh,0ffh,080h,0ffh,000h	; 5b73  ................
	defb 0f7h,037h,0ffh,000h,0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 5b83  .7.....<........

; ----------------------------------------------------------------------
; DATOS motos: Dos, de 24 por 64 puntos en dos medios pasos
;   0x5b93..0x6193  (1536 bytes)
DATA_motos:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 5b93  ...............`
	defb 0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,001h	; 5ba3  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,001h,0ffh,0f0h,0ffh,000h,0ffh,001h,0ffh,0f0h,0ffh,000h	; 5bb3  ................
	defb 0ffh,001h,09fh,098h,0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0ffh,005h,08fh,088h	; 5bc3  ........OH......
	defb 0ffh,000h,0ffh,007h,04fh,048h,0ffh,000h,0ffh,007h,0ffh,0f8h,0ffh,000h,0ffh,00fh	; 5bd3  ....OH..........
	defb 00fh,00ch,0ffh,000h,0fch,00ch,0f3h,0f2h,0ffh,000h,0fdh,00dh,04bh,04ah,0ffh,000h	; 5be3  ............KJ..
	defb 0ffh,01fh,087h,086h,0ffh,000h,0feh,03eh,0c7h,0c6h,0ffh,000h,0fah,03ah,0a7h,0a7h	; 5bf3  .......>.....:..
	defb 0ffh,000h,0f6h,076h,0c6h,0c6h,0ffh,080h,0fbh,07bh,075h,075h,0ffh,080h,0f9h,079h	; 5c03  ...v.....{uu...y
	defb 0feh,0feh,07fh,040h,0f0h,070h,0f9h,0f9h,07fh,040h,0f8h,078h,028h,028h,07fh,040h	; 5c13  ...@.p...@.x((.@
	defb 0beh,0beh,050h,050h,0ffh,080h,027h,027h,0f9h,0f9h,0ffh,080h,041h,041h,04dh,04dh	; 5c23  ..PP..''....AAMM
	defb 0ffh,000h,0f2h,0f2h,077h,077h,0ffh,000h,0eeh,0eeh,0adh,0adh,0ffh,000h,0e6h,0e6h	; 5c33  ....ww..........
	defb 0dch,0dch,0ffh,080h,0f9h,0f9h,074h,074h,0ffh,0c0h,0f8h,0f8h,0dch,0dch,07fh,040h	; 5c43  ......tt.......@
	defb 0feh,0feh,07ah,07ah,0ffh,080h,0feh,0feh,039h,039h,0ffh,080h,0fah,07ah,051h,051h	; 5c53  ..zz....99...zQQ
	defb 0ffh,000h,0feh,07eh,0a3h,0a3h,0ffh,000h,0f5h,075h,0c3h,0c3h,0ffh,000h,0f2h,072h	; 5c63  ...~.....u.....r
	defb 08eh,08eh,0ffh,080h,0f1h,031h,07ah,07ah,0ffh,080h,0f9h,039h,0cfh,0cfh,0ffh,080h	; 5c73  .....1zz...9....
	defb 0feh,03eh,0f9h,0f9h,0ffh,0c0h,0eeh,02eh,003h,003h,0ffh,0c0h,0f7h,077h,007h,007h	; 5c83  .>...........w..
	defb 07fh,040h,0ffh,0ffh,0feh,0feh,07fh,040h,0efh,0efh,0ffh,0ffh,03fh,020h,0fbh,0fbh	; 5c93  .@.....@....? ..
	defb 056h,056h,0bfh,0a0h,0f7h,0f7h,0edh,0edh,03fh,020h,0efh,0efh,046h,046h,03fh,020h	; 5ca3  VV......? ..FF? 
	defb 0f7h,0f7h,0fdh,0fdh,03fh,020h,0fbh,0fbh,026h,026h,0bfh,0a0h,0f7h,0f7h,055h,055h	; 5cb3  ....? ..&&....UU
	defb 03fh,020h,0ffh,0ffh,007h,007h,0ffh,0e0h,0f3h,0f3h,0ffh,0ffh,07fh,040h,0fbh,0fbh	; 5cc3  ? ...........@..
	defb 08fh,08bh,07fh,040h,0f3h,073h,0feh,0fah,07fh,040h,0ffh,07fh,0efh,0ebh,0ffh,080h	; 5cd3  ...@.s...@......
	defb 0ffh,07fh,0ffh,0f8h,0ffh,000h,0ffh,07fh,0efh,0e8h,0ffh,000h,0ffh,03fh,0ffh,0f8h	; 5ce3  .............?..
	defb 0ffh,000h,0ffh,007h,0ffh,0f0h,0ffh,000h,0ffh,007h,0ffh,0e0h,0ffh,000h,0ffh,003h	; 5cf3  ................
	defb 0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5d03  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h	; 5d13  ................
	defb 0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 5d23  ................
	defb 0ffh,01fh,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h	; 5d33  ................
	defb 0ffh,000h,0f9h,019h,0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0f8h,058h	; 5d43  ...............X
	defb 0ffh,080h,0ffh,000h,0f4h,074h,0ffh,080h,0ffh,000h,0ffh,07fh,0ffh,080h,0ffh,000h	; 5d53  .....t..........
	defb 0f0h,0f0h,0ffh,0c0h,0ffh,000h,0cfh,0cfh,03fh,020h,0ffh,000h,0d4h,0d4h,0bfh,0a0h	; 5d63  ........? ......
	defb 0ffh,001h,0f8h,0f8h,07fh,060h,0ffh,003h,0ech,0ech,07fh,060h,0ffh,003h,0aah,0aah	; 5d73  .....`.....`....
	defb 07fh,070h,0ffh,007h,06ch,06ch,06fh,068h,0ffh,007h,0b7h,0b7h,05fh,058h,0ffh,007h	; 5d83  .p..lloh...._X..
	defb 09fh,09fh,0e7h,0e4h,0ffh,007h,00fh,00fh,097h,094h,0ffh,007h,082h,082h,087h,084h	; 5d93  ................
	defb 0fbh,00bh,0e5h,0e5h,00fh,008h,0f2h,002h,07fh,07fh,09fh,098h,0f4h,004h,014h,014h	; 5da3  ................
	defb 0dfh,0d0h,0ffh,00fh,027h,027h,07fh,070h,0feh,00eh,0eah,0eah,0dfh,0d0h,0feh,00eh	; 5db3  ....''.p........
	defb 06dh,06dh,0cfh,0c8h,0ffh,00fh,097h,097h,04fh,04ch,0ffh,00fh,08dh,08dh,0c7h,0c4h	; 5dc3  mm......OL......
	defb 0ffh,00fh,0e7h,0e7h,0afh,0a8h,0ffh,00fh,0e3h,0e3h,09fh,098h,0ffh,007h,0a5h,0a5h	; 5dd3  ................
	defb 01fh,010h,0ffh,007h,0eah,0eah,03fh,030h,0ffh,007h,05ch,05ch,03fh,030h,0ffh,007h	; 5de3  ......?0..\\?0..
	defb 028h,028h,0efh,0e8h,0ffh,003h,017h,017h,0afh,0a8h,0ffh,003h,09ch,09ch,0ffh,0f8h	; 5df3  ((..............
	defb 0ffh,003h,0efh,0efh,09fh,09ch,0feh,002h,0e0h,0e0h,03fh,03ch,0ffh,007h,070h,070h	; 5e03  ..........?<..pp
	defb 077h,074h,0ffh,00fh,0ffh,0ffh,0e7h,0e4h,0feh,00eh,0ffh,0ffh,0f3h,0f2h,0ffh,00fh	; 5e13  wt..............
	defb 0b5h,0b5h,06bh,06ah,0ffh,00fh,07eh,07eh,0d3h,0d2h,0feh,00eh,0f4h,0f4h,063h,062h	; 5e23  ..kj..~~......cb
	defb 0ffh,00fh,07fh,07fh,0d3h,0d2h,0ffh,00fh,0b2h,0b2h,06bh,06ah,0ffh,00fh,075h,075h	; 5e33  ..........kj..uu
	defb 053h,052h,0ffh,00fh,0f0h,0f0h,07fh,07eh,0ffh,00fh,03fh,03fh,0f7h,0f4h,0ffh,00fh	; 5e43  SR.....~..??....
	defb 0b8h,0b8h,0f7h,0b4h,0ffh,007h,03fh,03fh,0e7h,0a4h,0ffh,007h,0feh,0feh,0ffh,0b8h	; 5e53  ......??........
	defb 0ffh,007h,0ffh,0ffh,0ffh,080h,0ffh,007h,0feh,0feh,0ffh,080h,0ffh,003h,0ffh,0ffh	; 5e63  ................
	defb 0ffh,080h,0ffh,000h,0ffh,07fh,0ffh,000h,0ffh,000h,0ffh,07eh,0ffh,000h,0ffh,000h	; 5e73  ...........~....
	defb 0ffh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5e83  .8..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 5e93  ...............`
	defb 0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,001h	; 5ea3  ................
	defb 0ffh,0f0h,0ffh,000h,0ffh,001h,0dfh,0d0h,0ffh,000h,0ffh,001h,0ffh,0f0h,0ffh,000h	; 5eb3  ................
	defb 0ffh,001h,09fh,098h,0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0ffh,005h,08fh,088h	; 5ec3  ........OH......
	defb 0ffh,000h,0ffh,007h,04fh,048h,0ffh,000h,0ffh,007h,0ffh,0f8h,0ffh,000h,0ffh,00fh	; 5ed3  ....OH..........
	defb 00fh,00ch,0ffh,000h,0fch,00ch,0f3h,0f2h,0ffh,000h,0fdh,00dh,04bh,04ah,0ffh,000h	; 5ee3  ............KJ..
	defb 0ffh,01fh,087h,086h,0ffh,000h,0feh,03eh,0c7h,0c6h,0ffh,000h,0fah,03ah,0a7h,0a7h	; 5ef3  .......>.....:..
	defb 0ffh,000h,0f6h,076h,0c6h,0c6h,0ffh,080h,0fbh,07bh,075h,075h,0ffh,080h,0f9h,079h	; 5f03  ...v.....{uu...y
	defb 0feh,0feh,07fh,040h,0f0h,070h,0f9h,0f9h,07fh,040h,0f8h,078h,028h,028h,07fh,040h	; 5f13  ...@.p...@.x((.@
	defb 0beh,0beh,050h,050h,0ffh,080h,027h,027h,0f9h,0f9h,0ffh,080h,041h,041h,04dh,04dh	; 5f23  ..PP..''....AAMM
	defb 0ffh,000h,0f2h,0f2h,077h,077h,0ffh,000h,0eeh,0eeh,0adh,0adh,0ffh,000h,0e6h,0e6h	; 5f33  ....ww..........
	defb 0dch,0dch,0ffh,080h,0f9h,0f9h,074h,074h,0ffh,0c0h,0f8h,0f8h,0dch,0dch,07fh,040h	; 5f43  ......tt.......@
	defb 0feh,0feh,07ah,07ah,0ffh,080h,0feh,0feh,039h,039h,0ffh,080h,0fah,07ah,051h,051h	; 5f53  ..zz....99...zQQ
	defb 0ffh,000h,0feh,07eh,0a3h,0a3h,0ffh,000h,0f5h,075h,0c3h,0c3h,0ffh,000h,0f2h,072h	; 5f63  ...~.....u.....r
	defb 08eh,08eh,0ffh,080h,0f1h,031h,07ah,07ah,0ffh,080h,0f9h,039h,0cfh,0cfh,0ffh,080h	; 5f73  .....1zz...9....
	defb 0feh,03eh,0f9h,0f9h,0ffh,0c0h,0eeh,02eh,003h,003h,0ffh,0c0h,0f7h,077h,007h,007h	; 5f83  .>...........w..
	defb 07fh,040h,0ffh,0ffh,0feh,0feh,07fh,040h,0efh,0efh,0ffh,0ffh,03fh,020h,0fbh,0fbh	; 5f93  .@.....@....? ..
	defb 056h,056h,0bfh,0a0h,0f7h,0f7h,0edh,0edh,03fh,020h,0efh,0efh,046h,046h,03fh,020h	; 5fa3  VV......? ..FF? 
	defb 0f7h,0f7h,0fdh,0fdh,03fh,020h,0fbh,0fbh,026h,026h,0bfh,0a0h,0f7h,0f7h,055h,055h	; 5fb3  ....? ..&&....UU
	defb 03fh,020h,0ffh,0ffh,007h,007h,0ffh,0e0h,0f3h,0f3h,0ffh,0ffh,07fh,040h,0fbh,0fbh	; 5fc3  ? ...........@..
	defb 08fh,08bh,07fh,040h,0f3h,073h,0feh,0fah,07fh,040h,0ffh,07fh,0ffh,0fbh,0ffh,080h	; 5fd3  ...@.s...@......
	defb 0ffh,07fh,0ffh,0f8h,0ffh,000h,0ffh,07fh,0efh,0e8h,0ffh,000h,0ffh,03fh,0cfh,0c8h	; 5fe3  .............?..
	defb 0ffh,000h,0ffh,007h,0ffh,0f0h,0ffh,000h,0ffh,007h,0ffh,0e0h,0ffh,000h,0ffh,003h	; 5ff3  ................
	defb 0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6003  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h	; 6013  ................
	defb 0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 6023  ................
	defb 0ffh,01fh,0ffh,000h,0ffh,000h,0fdh,01dh,0ffh,000h,0ffh,000h,0ffh,01fh,0ffh,000h	; 6033  ................
	defb 0ffh,000h,0f9h,019h,0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0f8h,058h	; 6043  ...............X
	defb 0ffh,080h,0ffh,000h,0f4h,074h,0ffh,080h,0ffh,000h,0ffh,07fh,0ffh,080h,0ffh,000h	; 6053  .....t..........
	defb 0f0h,0f0h,0ffh,0c0h,0ffh,000h,0cfh,0cfh,03fh,020h,0ffh,000h,0d4h,0d4h,0bfh,0a0h	; 6063  ........? ......
	defb 0ffh,001h,0f8h,0f8h,07fh,060h,0ffh,003h,0ech,0ech,07fh,060h,0ffh,003h,0aah,0aah	; 6073  .....`.....`....
	defb 07fh,070h,0ffh,007h,06ch,06ch,06fh,068h,0ffh,007h,0b7h,0b7h,05fh,058h,0ffh,007h	; 6083  .p..lloh...._X..
	defb 09fh,09fh,0e7h,0e4h,0ffh,007h,00fh,00fh,097h,094h,0ffh,007h,082h,082h,087h,084h	; 6093  ................
	defb 0fbh,00bh,0e5h,0e5h,00fh,008h,0f2h,002h,07fh,07fh,09fh,098h,0f4h,004h,014h,014h	; 60a3  ................
	defb 0dfh,0d0h,0ffh,00fh,027h,027h,07fh,070h,0feh,00eh,0eah,0eah,0dfh,0d0h,0feh,00eh	; 60b3  ....''.p........
	defb 06dh,06dh,0cfh,0c8h,0ffh,00fh,097h,097h,04fh,04ch,0ffh,00fh,08dh,08dh,0c7h,0c4h	; 60c3  mm......OL......
	defb 0ffh,00fh,0e7h,0e7h,0afh,0a8h,0ffh,00fh,0e3h,0e3h,09fh,098h,0ffh,007h,0a5h,0a5h	; 60d3  ................
	defb 01fh,010h,0ffh,007h,0eah,0eah,03fh,030h,0ffh,007h,05ch,05ch,03fh,030h,0ffh,007h	; 60e3  ......?0..\\?0..
	defb 028h,028h,0efh,0e8h,0ffh,003h,017h,017h,0afh,0a8h,0ffh,003h,09ch,09ch,0ffh,0f8h	; 60f3  ((..............
	defb 0ffh,003h,0efh,0efh,09fh,09ch,0feh,002h,0e0h,0e0h,03fh,03ch,0ffh,007h,070h,070h	; 6103  ..........?<..pp
	defb 077h,074h,0ffh,00fh,0ffh,0ffh,0e7h,0e4h,0feh,00eh,0ffh,0ffh,0f3h,0f2h,0ffh,00fh	; 6113  wt..............
	defb 0b5h,0b5h,06bh,06ah,0ffh,00fh,07eh,07eh,0d3h,0d2h,0feh,00eh,0f4h,0f4h,063h,062h	; 6123  ..kj..~~......cb
	defb 0ffh,00fh,07fh,07fh,0d3h,0d2h,0ffh,00fh,0b2h,0b2h,06bh,06ah,0ffh,00fh,075h,075h	; 6133  ..........kj..uu
	defb 053h,052h,0ffh,00fh,0f0h,0f0h,07fh,07eh,0ffh,00fh,03fh,03fh,0f7h,0f4h,0ffh,00fh	; 6143  SR.....~..??....
	defb 0b8h,0b8h,0f7h,0b4h,0ffh,007h,03fh,03fh,0e7h,0a4h,0ffh,007h,0ffh,0ffh,0ffh,0b8h	; 6153  ......??........
	defb 0ffh,007h,0ffh,0ffh,0ffh,080h,0ffh,007h,0feh,0feh,0ffh,080h,0ffh,003h,0fch,0fch	; 6163  ................
	defb 0ffh,080h,0ffh,000h,0ffh,07fh,0ffh,000h,0ffh,000h,0ffh,07eh,0ffh,000h,0ffh,000h	; 6173  ...........~....
	defb 0ffh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6183  .8..............

; ----------------------------------------------------------------------
; DATOS coche: Dos medios pasos, de 32 por 40 puntos
;   0x6193..0x6413  (640 bytes)
DATA_coche:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6193  ................
	defb 0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h,0ffh,000h,0ffh,07fh,0efh,0eeh,0ffh,000h	; 61a3  ................
	defb 0ffh,001h,0dbh,0dbh,065h,065h,0ffh,000h,0ffh,003h,0b9h,0b9h,0a5h,0a5h,0ffh,000h	; 61b3  ....ee..........
	defb 0ffh,003h,0d1h,0d1h,07dh,07dh,0ffh,000h,0ffh,003h,0ffh,0ffh,0cfh,0cfh,0ffh,000h	; 61c3  ....}}..........
	defb 0ffh,003h,0d9h,0d9h,087h,084h,0ffh,000h,0ffh,001h,0f0h,0f0h,0c7h,0c4h,0ffh,000h	; 61d3  ................
	defb 0ffh,003h,0b4h,0b4h,0a7h,0a5h,0ffh,0c0h,0fdh,005h,0e8h,0e8h,0c3h,0c3h,03fh,020h	; 61e3  ..............? 
	defb 0fch,004h,0e3h,0e3h,0e2h,0e2h,0bfh,0a0h,0ffh,007h,06eh,06eh,01ah,01ah,07fh,040h	; 61f3  ..........nn...@
	defb 0fch,004h,07bh,07bh,0c6h,0c6h,03fh,020h,0fch,004h,07dh,07dh,03fh,03fh,03fh,020h	; 6203  ..{{..? ..}}??? 
	defb 0feh,00eh,0a7h,0a7h,0e2h,0e2h,07fh,060h,0feh,00eh,004h,004h,020h,020h,07fh,060h	; 6213  .......`....  .`
	defb 0ffh,00fh,00ah,00ah,010h,010h,07fh,060h,0ffh,01fh,08ch,08ch,010h,010h,0ffh,0e0h	; 6223  .......`........
	defb 0ffh,01fh,0eah,0eah,017h,017h,0ffh,0f0h,0ffh,01fh,0fdh,0fdh,05fh,05fh,0ffh,0e0h	; 6233  ............__..
	defb 0ffh,01fh,08fh,08fh,0b7h,0b7h,0ffh,0f0h,0feh,01eh,0d7h,0d7h,0e5h,0e5h,07fh,070h	; 6243  ...............p
	defb 0ffh,01fh,0a4h,0a4h,0abh,0abh,0ffh,0e0h,0ffh,01fh,0c0h,0c0h,005h,005h,0ffh,0e0h	; 6253  ................
	defb 0feh,01eh,0a4h,0a4h,023h,023h,07fh,060h,0feh,01eh,0d6h,0d6h,0a5h,0a5h,07fh,060h	; 6263  ....##.`.......`
	defb 0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0feh,07eh,0ffh,0ffh,0ffh,0ffh,07fh,060h	; 6273  .?.......~.....`
	defb 0ffh,07fh,0b5h,0b5h,057h,057h,0ffh,0e0h,0ffh,07fh,0b7h,0b7h,0cbh,0cbh,0ffh,060h	; 6283  ....WW.........`
	defb 0ffh,07fh,0fch,0fch,017h,017h,0ffh,040h,0ffh,07fh,0aah,0aah,0abh,0abh,0ffh,000h	; 6293  .......@........
	defb 0ffh,03fh,0d5h,0d5h,055h,055h,0ffh,000h,0ffh,003h,0ffh,0ffh,0ffh,0feh,0ffh,000h	; 62a3  .?..UU..........
	defb 0ffh,001h,0ffh,0ffh,0ffh,0fch,0ffh,000h,0ffh,001h,0ffh,0ffh,0ffh,0fch,0ffh,000h	; 62b3  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 62c3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 62d3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h,0ffh,000h,0ffh,07fh,0efh,0eeh,0ffh,000h	; 62e3  ................
	defb 0ffh,001h,0dbh,0dbh,065h,065h,0ffh,000h,0ffh,003h,0b9h,0b9h,0a5h,0a5h,0ffh,000h	; 62f3  ....ee..........
	defb 0ffh,003h,0d1h,0d1h,07dh,07dh,0ffh,000h,0ffh,003h,0ffh,0ffh,0cfh,0cfh,0ffh,000h	; 6303  ....}}..........
	defb 0ffh,003h,0d9h,0d9h,087h,086h,0ffh,000h,0ffh,001h,0f0h,0f0h,0c7h,0c6h,0ffh,000h	; 6313  ................
	defb 0ffh,001h,0f4h,0f4h,0a7h,0a6h,0ffh,000h,0ffh,001h,0e8h,0e8h,0c3h,0c3h,0ffh,000h	; 6323  ................
	defb 0ffh,003h,0e3h,0e3h,0e3h,0e3h,0ffh,040h,0ffh,007h,0eeh,0eeh,093h,093h,0ffh,060h	; 6333  .......@.......`
	defb 0ffh,007h,0fbh,0fbh,067h,067h,0ffh,060h,0ffh,007h,0ffh,0ffh,0dfh,0dfh,0ffh,0e0h	; 6343  ....gg.`........
	defb 0ffh,007h,0f5h,0f5h,027h,027h,0ffh,0e0h,0ffh,00fh,0c7h,0c7h,0e5h,0e5h,03fh,020h	; 6353  ....''........? 
	defb 0fah,00ah,04ch,04ch,020h,020h,0bfh,0b0h,0fah,00ah,00ah,00ah,010h,010h,0bfh,0a0h	; 6363  ..LL  ..........
	defb 0feh,00eh,02ch,02ch,017h,017h,0ffh,0f0h,0ffh,00fh,0fah,0fah,01fh,01fh,0ffh,0f0h	; 6373  ..,,............
	defb 0ffh,01fh,08dh,08dh,057h,057h,0ffh,0f0h,0feh,01eh,0d7h,0d7h,0a5h,0a5h,07fh,070h	; 6383  ....WW.........p
	defb 0ffh,01fh,0afh,0afh,0d3h,0d3h,0ffh,0e0h,0ffh,01fh,0c0h,0c0h,085h,085h,0ffh,0f0h	; 6393  ................
	defb 0feh,01eh,0a4h,0a4h,023h,023h,07fh,060h,0feh,01eh,0d6h,0d6h,0a5h,0a5h,07fh,060h	; 63a3  ....##.`.......`
	defb 0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0feh,07eh,0ffh,0ffh,0ffh,0ffh,07fh,060h	; 63b3  .?.......~.....`
	defb 0ffh,07fh,0b5h,0b5h,057h,057h,0ffh,0e0h,0ffh,07fh,0b7h,0b7h,0cbh,0cbh,0ffh,060h	; 63c3  ....WW.........`
	defb 0ffh,07fh,0fch,0fch,017h,017h,0ffh,040h,0ffh,07fh,0aah,0aah,0abh,0abh,0ffh,000h	; 63d3  .......@........
	defb 0ffh,03fh,0d5h,0d5h,055h,055h,0ffh,000h,0ffh,003h,0ffh,0ffh,0ffh,0feh,0ffh,000h	; 63e3  .?..UU..........
	defb 0ffh,001h,0ffh,0ffh,0ffh,0fch,0ffh,000h,0ffh,001h,0ffh,0ffh,0ffh,0fch,0ffh,000h	; 63f3  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6403  ................

; ----------------------------------------------------------------------
; DATOS brazo_de_farola_dibujo: 32 por 24 puntos
;   0x6413..0x64d3  (192 bytes)
DATA_brazo_de_farola_dibujo:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6413  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6423  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,0f8h,0ffh,000h,0ffh,000h	; 6433  ................
	defb 0feh,006h,007h,007h,0ffh,0f0h,0ffh,000h,0fch,00ch,020h,020h,00fh,00fh,0ffh,0f0h	; 6443  ..........  ....
	defb 0fah,0fah,010h,010h,001h,001h,00fh,00ch,00dh,00dh,000h,000h,000h,000h,003h,002h	; 6453  ................
	defb 005h,005h,000h,000h,000h,000h,003h,002h,002h,002h,080h,080h,000h,000h,001h,001h	; 6463  ................
	defb 083h,083h,080h,080h,000h,000h,005h,005h,0d2h,0d2h,080h,080h,000h,000h,0abh,0abh	; 6473  ................
	defb 0e7h,0e7h,005h,005h,055h,055h,07fh,07eh,00dh,00dh,0aah,0aah,0ffh,0ffh,0fbh,0fah	; 6483  ....UU.~........
	defb 0fbh,0fbh,0ffh,0ffh,0fdh,0fdh,00fh,00ch,0ffh,00fh,0feh,0feh,007h,007h,0ffh,0f8h	; 6493  ................
	defb 0ffh,007h,00bh,00bh,0ffh,0fch,0ffh,000h,0ffh,001h,0ffh,0fch,0ffh,000h,0ffh,000h	; 64a3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64b3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64c3  ................

; ----------------------------------------------------------------------
; DATOS punta_de_farola_dibujo: 32 por 24 puntos
;   0x64d3..0x6593  (192 bytes)
DATA_punta_de_farola_dibujo:
	defb 0ffh,000h,0ffh,00fh,0e0h,0e0h,07fh,060h,0ffh,00fh,0f0h,0f0h,000h,000h,03fh,030h	; 64d3  .......`......?0
	defb 0f0h,030h,000h,000h,000h,000h,05fh,05fh,0c0h,040h,000h,000h,080h,080h,0b0h,0b0h	; 64e3  .0....__.@......
	defb 0c0h,040h,000h,000h,040h,040h,0a0h,0a0h,080h,080h,000h,000h,001h,001h,040h,040h	; 64f3  .@..@@........@@
	defb 0a0h,0a0h,000h,000h,001h,001h,0c1h,0c1h,0d5h,0d5h,010h,010h,001h,001h,04bh,04bh	; 6503  ..............KK
	defb 0feh,07eh,0aah,0aah,0a0h,0a0h,0e7h,0e7h,0dfh,05fh,0ffh,0ffh,055h,055h,0b0h,0b0h	; 6513  .~......._..UU..
	defb 0f0h,030h,0bfh,0bfh,0ffh,0ffh,0dfh,0dfh,0ffh,01fh,0e0h,0e0h,07fh,07fh,0ffh,0f0h	; 6523  .0..............
	defb 0ffh,000h,0ffh,03fh,0d0h,0d0h,0ffh,0e0h,0ffh,000h,0ffh,000h,0ffh,03fh,0ffh,080h	; 6533  ...?.........?..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6543  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6553  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6563  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6573  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6583  ................

; ----------------------------------------------------------------------
; DATOS rama_izquierda_dibujo: 16 por 48 puntos
;   0x6593..0x6653  (192 bytes)
DATA_rama_izquierda_dibujo:
	defb 0ffh,0d0h,0ffh,000h,07fh,078h,0ffh,000h,0bfh,0b8h,0ffh,000h,0afh,0aah,0ffh,000h	; 6593  .....x..........
	defb 05fh,05fh,0ffh,000h,0abh,0abh,0ffh,000h,0dfh,0dfh,0ffh,000h,0beh,0beh,0ffh,0a0h	; 65a3  __..............
	defb 0ffh,0ffh,0ffh,0f0h,057h,057h,0ffh,0c0h,0bfh,0bfh,0ffh,080h,05fh,05eh,0ffh,000h	; 65b3  ....WW......_^..
	defb 0afh,0afh,0ffh,000h,057h,057h,0ffh,080h,0afh,0afh,0ffh,0c0h,057h,057h,0ffh,080h	; 65c3  ....WW......WW..
	defb 0adh,0adh,0ffh,0e0h,076h,076h,0ffh,0e0h,02fh,02fh,0ffh,0f0h,05bh,05bh,0ffh,0e0h	; 65d3  ....vv..//..[[..
	defb 0afh,0afh,0dfh,0d0h,017h,017h,07fh,070h,02dh,02dh,0ffh,0f0h,017h,017h,0ffh,0e0h	; 65e3  .......p--......
	defb 08ah,08ah,0ffh,0e0h,017h,017h,0ffh,0f0h,04bh,04bh,0ffh,0e0h,015h,015h,0ffh,0c0h	; 65f3  ........KK......
	defb 002h,002h,0ffh,080h,055h,055h,0ffh,080h,02fh,02fh,0ffh,000h,05dh,05dh,0ffh,080h	; 6603  ....UU..//..]]..
	defb 0bbh,0bbh,0ffh,080h,056h,056h,0ffh,080h,08bh,08bh,0ffh,080h,056h,056h,0ffh,0c0h	; 6613  ....VV......VV..
	defb 0abh,0abh,0ffh,060h,0d7h,0d7h,0ffh,040h,0bfh,0beh,0ffh,000h,0ffh,0fch,0ffh,000h	; 6623  ...`...@........
	defb 0dfh,0d8h,0ffh,000h,0bfh,0bch,0ffh,000h,0dfh,0dch,0ffh,000h,0ffh,0fch,0ffh,000h	; 6633  ................
	defb 0bfh,0b8h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 6643  ................

; ----------------------------------------------------------------------
; DATOS rama_derecha_dibujo: 16 por 48 puntos
;   0x6653..0x6713  (192 bytes)
DATA_rama_derecha_dibujo:
	defb 0ffh,000h,0ffh,007h,0ffh,000h,0fdh,005h,0ffh,000h,0fdh,01dh,0ffh,000h,0ebh,02bh	; 6653  ...............+
	defb 0ffh,000h,0f7h,037h,0ffh,000h,0fbh,01bh,0ffh,000h,0eeh,02eh,0ffh,000h,0ffh,03fh	; 6663  ...7...........?
	defb 0ffh,000h,0f6h,0f6h,0ffh,001h,0bdh,0bdh,0ffh,001h,05fh,05fh,0feh,002h,0fbh,0fbh	; 6673  ..........__....
	defb 0ffh,003h,06eh,06eh,0feh,002h,0f7h,0f7h,0fdh,005h,0dfh,0dfh,0fah,00ah,0f7h,0f7h	; 6683  ..nn............
	defb 0fdh,005h,07fh,07fh,0ffh,00fh,0fbh,0fbh,0f6h,016h,0ffh,0ffh,0f5h,015h,0efh,0efh	; 6693  ................
	defb 0ffh,01fh,0f5h,0f5h,0fah,03ah,0ffh,0ffh,0dbh,05bh,0fah,0fah,0efh,02fh,0fdh,0fdh	; 66a3  .....:...[.../..
	defb 0dbh,05bh,0f6h,0f6h,0ffh,07fh,0bdh,0bdh,0f7h,017h,0fbh,0fbh,0ffh,03fh,0fdh,0fdh	; 66b3  .[...........?..
	defb 0eeh,02eh,0efh,0efh,0fbh,03bh,0ffh,0ffh,0f5h,015h,0dbh,0dbh,0fbh,01bh,06dh,06dh	; 66c3  .....;........mm
	defb 0ffh,00fh,0fah,0fah,0ffh,00fh,0bfh,0bfh,0f5h,015h,0deh,0deh,0ffh,01fh,0f7h,0f7h	; 66d3  ................
	defb 0fdh,00dh,0bfh,0bfh,0fah,00ah,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,0efh,02fh,06fh,06fh	; 66e3  ............./oo
	defb 0f2h,012h,07fh,07fh,0fdh,01dh,0dfh,0dfh,0fbh,00bh,0f6h,0f6h,0ffh,007h,0efh,0efh	; 66f3  ................
	defb 0ffh,002h,0b7h,0b7h,0ffh,001h,0edh,06dh,0ffh,000h,0feh,03eh,0ffh,000h,0ffh,003h	; 6703  .......m...>....

; ----------------------------------------------------------------------
; DATOS casillas: Sesenta y cinco, de 32 por 32 puntos y 4 por 4 colores
;   0x6713..0x8ba3  (9360 bytes)
DATA_casillas:
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6713  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6723  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6733  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6743  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6753  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6763  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6773  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6783  ....UUUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 6793  8888888888888888
	defb 0aah,0a8h,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 67a3  ..*.UT.U..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 67b3  ..*.UT.U..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 67c3  ..*.UT.U..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,054h,055h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 67d3  ..*.UTUU..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 67e3  ..*.UT.U..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 67f3  ..*.UT.U..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 6803  ..*.UT.U..*.UT.U
	defb 0aah,0aah,02ah,0aah,055h,054h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 6813  ..*.UT.U..*.UT.U
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 6823  8888888888888888
	defb 0a0h,042h,0a0h,002h,040h,005h,040h,005h,0a0h,002h,0a0h,002h,040h,005h,040h,005h	; 6833  .B..@.@.....@.@.
	defb 0a0h,002h,0a0h,002h,050h,005h,040h,005h,0a0h,00ah,0a0h,002h,040h,005h,040h,005h	; 6843  ....P.@.....@.@.
	defb 0a0h,00ah,0a0h,002h,040h,005h,040h,005h,0a0h,00ah,0a0h,00ah,040h,005h,040h,005h	; 6853  ....@.@.....@.@.
	defb 0a0h,002h,0a0h,002h,040h,005h,040h,085h,0a0h,002h,0a0h,002h,040h,005h,040h,005h	; 6863  ....@.@.....@.@.
	defb 0a0h,00ah,0a0h,002h,040h,005h,040h,005h,0a0h,002h,0a0h,002h,050h,005h,050h,005h	; 6873  ....@.@.....P.P.
	defb 0a0h,002h,0a0h,002h,050h,005h,050h,005h,0a0h,002h,0a0h,002h,040h,005h,040h,005h	; 6883  ....P.P.....@.@.
	defb 0a0h,002h,0a0h,002h,040h,005h,040h,005h,0a0h,002h,0a0h,002h,040h,005h,040h,005h	; 6893  ....@.@.....@.@.
	defb 0a0h,002h,0a0h,002h,040h,005h,040h,005h,0a0h,00ah,0a0h,00ah,040h,005h,040h,005h	; 68a3  ....@.@.....@.@.
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 68b3  8888888888888888
	defb 0aah,0a8h,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 68c3  ..".UD.U..".UD.U
	defb 0aah,0a8h,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 68d3  ..".UD.U..".UD.U
	defb 0aah,0a8h,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 68e3  ..".UD.U..".UD.U
	defb 0aah,0a8h,022h,0aah,055h,044h,055h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 68f3  ..".UDUU..".UD.U
	defb 0aah,0a8h,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 6903  ..".UD.U..".UD.U
	defb 0aah,0a8h,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 6913  ..".UD.U..".UD.U
	defb 0aah,0a8h,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 6923  ..".UD.U..".UD.U
	defb 0aah,0aah,022h,0aah,055h,044h,015h,055h,0aah,0a8h,022h,0aah,055h,044h,015h,055h	; 6933  ..".UD.U..".UD.U
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 6943  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6953  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6963  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6973  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6983  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6993  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,054h,004h,000h	; 69a3  ....UUUU....UT..
	defb 0aah,0a8h,000h,000h,055h,054h,000h,000h,0aah,0a8h,000h,000h,055h,054h,000h,000h	; 69b3  ....UT......UT..
	defb 0aah,0aah,000h,000h,055h,054h,000h,000h,0aah,0a8h,000h,000h,055h,054h,000h,010h	; 69c3  ....UT......UT..
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 69d3  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 69e3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 69f3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6a03  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6a13  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6a23  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,004h,000h,000h,000h	; 6a33  ....UUUU........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6a43  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,080h	; 6a53  ................
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 6a63  8888888888888888
	defb 084h,000h,008h,000h,0c6h,000h,000h,000h,084h,000h,008h,000h,0c4h,000h,000h,000h	; 6a73  ................
	defb 0a4h,000h,008h,000h,0fch,000h,008h,000h,0feh,000h,000h,000h,0d4h,05dh,088h,0deh	; 6a83  .............]..
	defb 084h,088h,049h,008h,0c7h,000h,03ah,008h,0a4h,008h,000h,000h,0c4h,000h,000h,008h	; 6a93  ..I...:.........
	defb 0c4h,008h,000h,000h,0c4h,000h,000h,008h,0a4h,008h,000h,008h,0c4h,000h,000h,008h	; 6aa3  ................
	defb 0ach,008h,000h,000h,0c4h,008h,000h,008h,0c4h,000h,000h,000h,084h,008h,000h,008h	; 6ab3  ................
	defb 084h,008h,000h,008h,0c4h,000h,000h,008h,0a4h,008h,000h,000h,0ffh,008h,01eh,008h	; 6ac3  ................
	defb 0fch,088h,049h,008h,0d4h,05dh,080h,0ddh,084h,000h,008h,000h,0c4h,000h,008h,000h	; 6ad3  ..I..]..........
	defb 08ch,000h,000h,000h,084h,000h,008h,000h,084h,000h,000h,000h,0d4h,000h,008h,000h	; 6ae3  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6af3  xxxxxxxxxxxxxxxx
	defb 008h,000h,000h,029h,008h,000h,008h,031h,000h,000h,008h,021h,008h,000h,000h,031h	; 6b03  ...)...1...!...1
	defb 000h,000h,008h,029h,008h,000h,000h,03fh,008h,000h,008h,03fh,000h,05dh,000h,075h	; 6b13  ...)...?...?.].u
	defb 088h,088h,088h,0a1h,05dh,008h,03dh,031h,000h,000h,000h,02bh,000h,008h,000h,031h	; 6b23  ....].=1...+...1
	defb 000h,008h,000h,039h,000h,000h,000h,031h,000h,000h,000h,021h,000h,008h,000h,031h	; 6b33  ...9...1...!...1
	defb 000h,000h,000h,021h,000h,008h,000h,031h,000h,008h,000h,035h,000h,000h,000h,021h	; 6b43  ...!...1...5...!
	defb 000h,008h,000h,029h,000h,008h,000h,031h,000h,008h,000h,029h,05fh,000h,05dh,07fh	; 6b53  ...)...1...)_.].
	defb 088h,088h,088h,03fh,008h,03eh,008h,035h,008h,000h,000h,021h,000h,000h,008h,031h	; 6b63  ...?.>.5...!...1
	defb 008h,000h,008h,03bh,000h,000h,000h,031h,008h,000h,008h,029h,000h,000h,000h,031h	; 6b73  ...;...1...)...1
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6b83  xxxxxxxxxxxxxxxx
	defb 008h,000h,008h,000h,008h,000h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h	; 6b93  ................
	defb 000h,000h,008h,000h,008h,000h,008h,000h,008h,000h,000h,000h,000h,05dh,088h,0deh	; 6ba3  .............]..
	defb 088h,088h,049h,008h,05dh,008h,03ah,008h,000h,000h,000h,000h,000h,008h,000h,008h	; 6bb3  ..I.].:.........
	defb 000h,008h,000h,000h,000h,000h,000h,008h,000h,000h,000h,008h,000h,008h,000h,008h	; 6bc3  ................
	defb 000h,000h,000h,000h,000h,008h,000h,008h,000h,008h,000h,000h,000h,000h,000h,008h	; 6bd3  ................
	defb 000h,008h,000h,008h,000h,008h,000h,008h,000h,008h,000h,000h,05fh,000h,01eh,008h	; 6be3  ............_...
	defb 088h,088h,049h,008h,008h,03fh,080h,0ddh,008h,000h,008h,000h,000h,000h,008h,000h	; 6bf3  ..I..?..........
	defb 008h,000h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; 6c03  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6c13  xxxxxxxxxxxxxxxx
	defb 0aah,0aah,0aah,0abh,055h,055h,057h,0ffh,02ah,0abh,0f8h,000h,055h,05ch,030h,001h	; 6c23  ....UUW.*...U\0.
	defb 0abh,0c0h,010h,000h,055h,000h,01ah,0cah,0aah,001h,05fh,0ffh,054h,00bh,0e8h,0edh	; 6c33  ....U....._.T...
	defb 0b8h,05ch,0a9h,008h,051h,07ch,01ch,000h,0b0h,0c8h,000h,008h,061h,088h,000h,008h	; 6c43  .\..Q|......a...
	defb 0a3h,008h,000h,000h,065h,000h,000h,008h,0c3h,000h,000h,008h,062h,008h,000h,008h	; 6c53  ....e.......b...
	defb 0c6h,000h,000h,000h,046h,008h,000h,008h,086h,008h,000h,020h,084h,000h,000h,008h	; 6c63  ....F...... ....
	defb 086h,008h,000h,008h,0f4h,008h,000h,008h,0cch,008h,000h,000h,086h,000h,01eh,008h	; 6c73  ................
	defb 0cdh,008h,049h,008h,084h,0dfh,080h,0ddh,084h,000h,008h,000h,084h,000h,008h,000h	; 6c83  ..I.............
	defb 0c4h,000h,000h,000h,0c4h,004h,008h,000h,084h,000h,000h,000h,084h,000h,008h,000h	; 6c93  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6ca3  xxxxxxxxxxxxxxxx
	defb 0aah,0aah,0aah,0a2h,0ffh,0f5h,055h,055h,000h,01fh,0eah,0aah,000h,00ch,03dh,055h	; 6cb3  ......UU......=U
	defb 088h,008h,006h,0aah,054h,0dch,001h,0d5h,0ffh,0fah,080h,0aah,091h,0dfh,0d0h,075h	; 6cc3  ....T..........u
	defb 0d2h,008h,038h,03bh,078h,018h,00eh,015h,000h,000h,003h,00ah,000h,008h,001h,01dh	; 6cd3  ..8;x...........
	defb 000h,008h,001h,086h,000h,000h,000h,085h,000h,000h,000h,086h,000h,008h,000h,043h	; 6ce3  ...............C
	defb 000h,000h,000h,062h,000h,008h,000h,043h,000h,008h,000h,0e2h,000h,000h,000h,043h	; 6cf3  ...b...C.......C
	defb 000h,008h,000h,06ah,000h,008h,000h,03fh,000h,008h,000h,022h,05fh,000h,01eh,061h	; 6d03  ...j...?..."_..a
	defb 088h,088h,049h,0f1h,008h,03fh,080h,063h,008h,000h,008h,021h,000h,000h,008h,061h	; 6d13  ..I..?.c...!...a
	defb 008h,000h,000h,071h,000h,000h,008h,021h,008h,000h,000h,035h,000h,000h,008h,069h	; 6d23  ...q...!...5...i
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6d33  xxxxxxxxxxxxxxxx
	defb 0aah,0aah,0aah,0aah,0ffh,0ffh,0ffh,0ffh,000h,003h,080h,004h,000h,001h,040h,000h	; 6d43  ..............@.
	defb 080h,003h,088h,002h,055h,095h,0d5h,095h,0ffh,0ffh,0ffh,0ffh,05ah,05dh,0bah,0deh	; 6d53  ....U.......Z]..
	defb 088h,088h,051h,008h,05dh,008h,01ah,008h,000h,000h,000h,000h,000h,008h,000h,008h	; 6d63  ..Q.]...........
	defb 000h,008h,000h,000h,000h,000h,000h,008h,000h,000h,000h,008h,000h,008h,000h,008h	; 6d73  ................
	defb 000h,000h,000h,000h,000h,008h,000h,008h,000h,008h,000h,000h,000h,000h,000h,008h	; 6d83  ................
	defb 000h,008h,000h,008h,000h,008h,000h,008h,000h,008h,000h,000h,05fh,000h,01eh,008h	; 6d93  ............_...
	defb 088h,088h,049h,008h,008h,03fh,080h,0ddh,008h,000h,008h,000h,000h,000h,008h,000h	; 6da3  ..I..?..........
	defb 008h,000h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; 6db3  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 6dc3  xxxxxxxxxxxxxxxx
	defb 008h,00fh,0ffh,0e9h,008h,018h,000h,0f1h,000h,0abh,0ffh,061h,008h,05bh,0c5h,071h	; 6dd3  ...........a.[.q
	defb 000h,0aah,0a3h,069h,009h,05bh,051h,07fh,008h,0bbh,021h,07fh,001h,05eh,083h,075h	; 6de3  ...i.[Q...!..^.u
	defb 088h,0fbh,0c5h,061h,05dh,05bh,0abh,071h,000h,0bbh,041h,06bh,000h,05ah,081h,071h	; 6df3  ...a][.q..Ak.Z.q
	defb 001h,02bh,041h,079h,002h,05bh,0a5h,071h,000h,0abh,04bh,061h,001h,05bh,085h,071h	; 6e03  .+Ay.[.q..Ka.[.q
	defb 000h,0bbh,0cbh,061h,000h,05bh,0a3h,071h,000h,0aah,041h,075h,001h,05bh,00dh,061h	; 6e13  ...a.[.q..Au.[.a
	defb 000h,0abh,089h,069h,002h,05bh,055h,0f1h,000h,0aah,081h,069h,05fh,05bh,013h,0ffh	; 6e23  ...i.[U....i_[..
	defb 088h,0fbh,0ffh,07fh,009h,028h,000h,075h,008h,05fh,0ffh,0e1h,000h,0aah,0aah,031h	; 6e33  .....(.u._.....1
	defb 008h,055h,058h,03bh,000h,0a2h,020h,031h,008h,000h,008h,029h,000h,000h,000h,031h	; 6e43  .UX;.. 1...)...1
	defb 078h,038h,060h,078h,078h,038h,060h,078h,078h,078h,060h,078h,078h,078h,078h,078h	; 6e53  x8`xx8`xxx`xxxxx
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0a8h,02ah,0aah,055h,050h,015h,055h	; 6e63  ....UUUU..*.UP.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0a8h,02ah,0aah,055h,050h,015h,055h	; 6e73  ..*.UP.U..*.UP.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0a8h,02ah,0aah,055h,050h,015h,055h	; 6e83  ..*.UP.U..*.UP.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0a8h,02ah,0aah,055h,054h,015h,055h	; 6e93  ..*.UP.U..*.UT.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0a8h,02ah,0aah,055h,050h,015h,055h	; 6ea3  ..*.UP.U..*.UP.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0a8h,02ah,0aah,055h,050h,015h,055h	; 6eb3  ..*.UP.U..*.UP.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0a8h,02ah,0aah,055h,050h,015h,055h	; 6ec3  ..*.UP.U..*.UP.U
	defb 0aah,0a8h,02ah,0aah,055h,050h,015h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 6ed3  ..*.UP.U....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 6ee3  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,002h,0a2h,08ah,0aah,001h,045h,045h,005h	; 6ef3  ....UUUU.....EE.
	defb 028h,0a2h,08ah,002h,014h,045h,044h,051h,02ah,022h,088h,0a8h,014h,045h,044h,051h	; 6f03  (....EDQ*"...EDQ
	defb 02ah,022h,088h,0a8h,014h,045h,044h,051h,02ah,022h,088h,0aah,014h,045h,044h,055h	; 6f13  *"...EDQ*"...EDU
	defb 02ah,022h,088h,02ah,014h,045h,044h,055h,028h,0a2h,088h,02ah,001h,045h,044h,015h	; 6f23  *".*.EDU(..*.ED.
	defb 000h,0a2h,08ah,00ah,028h,045h,045h,005h,014h,0a2h,08ah,082h,02ah,045h,045h,041h	; 6f33  ....(EE.....*EEA
	defb 014h,022h,08ah,0a2h,02ah,045h,045h,051h,014h,022h,08ah,0a8h,02ah,045h,044h,051h	; 6f43  ."..*EEQ."..*EDQ
	defb 014h,022h,088h,0a8h,02ah,045h,044h,051h,014h,022h,088h,0a8h,028h,051h,014h,051h	; 6f53  ."..*EDQ."..(Q.Q
	defb 010h,0a0h,00ah,002h,001h,050h,015h,005h,002h,0aah,0aah,0aah,055h,055h,055h,055h	; 6f63  .....P......UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 6f73  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,010h,000h,004h,001h	; 6f83  ....UUUU........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f93  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fa3  ................
	defb 000h,001h,000h,000h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 6fb3  ........UUUU....
	defb 055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,002h,000h,080h,002h	; 6fc3  UUUU....UUUU....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 6fd3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe3  ................
	defb 004h,000h,010h,000h,0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah	; 6ff3  ........UUUU....
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 7003  8888888888888888
	defb 087h,0ffh,0c8h,000h,0aeh,000h,060h,000h,0d5h,0ffh,0a8h,000h,0adh,0aah,0a0h,000h	; 7013  ......`.........
	defb 097h,055h,0a8h,000h,0fdh,0e0h,0a8h,000h,0fdh,050h,0a0h,000h,0adh,085h,0a8h,0deh	; 7023  .U.......P......
	defb 095h,040h,0a9h,008h,0adh,0a1h,0bah,008h,0d5h,0c1h,0a0h,000h,0adh,042h,0a0h,008h	; 7033  .@...........B..
	defb 09dh,0e1h,0a0h,000h,0adh,092h,0e0h,008h,0d7h,080h,0a0h,008h,0adh,051h,0e0h,008h	; 7043  .............Q..
	defb 0d5h,0aah,0a0h,000h,0adh,019h,0a0h,008h,0ddh,094h,0a0h,000h,0adh,049h,0a0h,008h	; 7053  .............I..
	defb 0ddh,0a2h,0a0h,008h,0adh,0c1h,0a0h,008h,097h,08ah,0a0h,000h,0fdh,059h,0beh,008h	; 7063  .............Y..
	defb 0fdh,0fbh,0a9h,008h,0ach,000h,020h,0ddh,097h,0ffh,0c8h,000h,0adh,055h,008h,000h	; 7073  ...... ......U..
	defb 086h,0aah,000h,000h,08dh,050h,008h,000h,084h,000h,000h,000h,0d4h,000h,008h,000h	; 7083  .....P..........
	defb 078h,060h,078h,078h,078h,060h,078h,078h,078h,060h,078h,078h,078h,078h,078h,078h	; 7093  x`xxx`xxx`xxxxxx
	defb 0aah,0aah,0afh,0ffh,055h,057h,0f0h,090h,0aah,0bch,030h,000h,055h,0e0h,020h,000h	; 70a3  ....UW....0.U. .
	defb 0abh,080h,022h,000h,056h,000h,025h,035h,0ach,005h,0bfh,0ffh,058h,02fh,0ffh,0ffh	; 70b3  ..".V.%5....X/..
	defb 0b0h,05fh,0bbh,0dah,070h,03dh,070h,00dh,0a1h,072h,080h,014h,060h,0f5h,00ah,008h	; 70c3  ._..p=p..r..`...
	defb 0c0h,0e2h,00dh,014h,041h,0d5h,002h,080h,0c1h,0a0h,007h,008h,049h,054h,042h,014h	; 70d3  ....A.......ITB.
	defb 0ffh,0a0h,001h,028h,04bh,080h,020h,010h,087h,048h,050h,004h,0c3h,0dch,020h,0aah	; 70e3  ...(K. ..HP... .
	defb 087h,084h,049h,044h,08fh,040h,000h,0a0h,087h,080h,014h,004h,083h,041h,002h,08eh	; 70f3  ..ID.@.......A..
	defb 0c7h,0a8h,035h,015h,0cbh,080h,01ah,00ah,087h,044h,025h,004h,086h,081h,002h,049h	; 7103  ..5......D%....I
	defb 083h,042h,088h,000h,083h,0a1h,040h,080h,0c3h,042h,0a0h,058h,0feh,080h,040h,084h	; 7113  .B....@..B.X..@.
	defb 078h,078h,078h,078h,078h,060h,060h,060h,078h,060h,060h,060h,078h,060h,060h,060h	; 7123  xxxxx```x```x```
	defb 082h,030h,020h,010h,0c2h,060h,040h,068h,087h,002h,002h,0b5h,0c2h,080h,001h,040h	; 7133  .0 ..`@h.......@
	defb 0a3h,000h,00ah,0a0h,0feh,089h,041h,008h,0ffh,040h,082h,084h,0d3h,0a0h,000h,008h	; 7143  ......A..@......
	defb 083h,0c0h,090h,000h,0c3h,084h,028h,080h,0a3h,048h,000h,042h,0c3h,084h,000h,044h	; 7153  ......(..H.B...D
	defb 0c3h,008h,050h,000h,0c7h,080h,0a0h,000h,0a3h,000h,041h,000h,0c6h,080h,0a0h,0a4h	; 7163  ..P.......A.....
	defb 0a7h,090h,008h,042h,0c3h,002h,004h,0a4h,0c3h,040h,008h,000h,083h,000h,001h,000h	; 7173  ...B.....@......
	defb 082h,082h,080h,0a1h,0c3h,045h,001h,062h,0a7h,006h,090h,0c5h,0feh,08eh,018h,000h	; 7183  .....E.b........
	defb 0ffh,044h,034h,044h,0d2h,092h,008h,022h,083h,040h,014h,005h,0c7h,000h,008h,002h	; 7193  .D4D...".@......
	defb 08bh,081h,024h,010h,087h,008h,000h,040h,082h,084h,000h,0a0h,0d3h,008h,020h,040h	; 71a3  ..$....@...... @
	defb 078h,060h,060h,060h,078h,060h,060h,060h,078h,060h,060h,060h,078h,060h,060h,060h	; 71b3  x```x```x```x```
	defb 004h,000h,008h,0d1h,00ah,090h,011h,061h,007h,060h,08ah,0c1h,002h,091h,041h,0e1h	; 71c3  .......a.`....A.
	defb 015h,042h,081h,049h,002h,001h,04ah,0ffh,001h,010h,005h,0ffh,000h,000h,08ah,0e5h	; 71d3  .B.I..J.........
	defb 028h,009h,045h,0c1h,011h,014h,0e0h,0c1h,008h,089h,041h,063h,000h,090h,084h,0d1h	; 71e3  (.E.......Ac....
	defb 020h,000h,010h,0e1h,000h,004h,001h,0d1h,002h,009h,00ah,0e1h,001h,040h,001h,0e1h	; 71f3   ............@..
	defb 010h,080h,042h,041h,009h,04ah,000h,0e1h,040h,005h,001h,0e1h,002h,082h,00ah,0c3h	; 7203  ..BA.J..@.......
	defb 047h,015h,015h,063h,00ah,080h,02ah,0c1h,005h,020h,014h,0c9h,000h,008h,001h,07fh	; 7213  G..c..*.. ......
	defb 000h,000h,000h,0ffh,021h,002h,082h,0c5h,050h,085h,041h,061h,024h,012h,092h,0c1h	; 7223  ....!...P.Aa$...
	defb 042h,01dh,009h,0f3h,000h,040h,000h,0e1h,010h,000h,041h,0d1h,000h,000h,000h,061h	; 7233  B....@....A....a
	defb 060h,060h,060h,078h,060h,060h,060h,078h,060h,060h,060h,078h,060h,060h,060h,078h	; 7243  ```x```x```x```x
	defb 0ffh,0f2h,0aah,0aah,009h,00fh,0f5h,055h,000h,00ch,03ah,0aah,000h,004h,007h,055h	; 7253  .......U..:....U
	defb 000h,044h,001h,0aah,0ach,0a4h,000h,075h,0ffh,0fdh,0a0h,02ah,0ffh,0ffh,0f4h,015h	; 7263  .D.....u...*....
	defb 05bh,0ddh,0fah,00eh,0b0h,00eh,0bch,00dh,004h,0a4h,05eh,086h,011h,042h,03fh,007h	; 7273  [.........^..B?.
	defb 000h,084h,047h,002h,001h,040h,00bh,083h,049h,002h,025h,082h,010h,015h,00ah,093h	; 7283  ..G..@..I.%.....
	defb 00ah,00ah,045h,0ffh,010h,044h,011h,0d2h,000h,00ah,002h,0e1h,001h,044h,01bh,0c3h	; 7293  ..E..D.......D..
	defb 002h,080h,051h,0e1h,020h,022h,002h,0f1h,050h,008h,041h,0e1h,002h,010h,022h,0c1h	; 72a3  ..Q. "..P.A...".
	defb 004h,028h,045h,0e3h,020h,091h,021h,0d3h,001h,000h,002h,0e1h,008h,000h,051h,061h	; 72b3  .(E. .!.......Qa
	defb 040h,020h,0a2h,0c1h,020h,051h,045h,0c1h,051h,020h,0a2h,0c3h,020h,001h,001h,07fh	; 72c3  @ .. QE.Q .. ...
	defb 078h,078h,078h,078h,060h,060h,060h,078h,060h,060h,060h,078h,060h,060h,060h,078h	; 72d3  xxxx```x```x```x
	defb 000h,000h,000h,000h,005h,000h,010h,000h,00ah,018h,008h,040h,040h,021h,014h,022h	; 72e3  ...........@@!."
	defb 000h,010h,000h,040h,008h,004h,000h,0a0h,000h,00ah,000h,050h,000h,014h,028h,020h	; 72f3  ...@.......P..( 
	defb 024h,008h,034h,050h,018h,014h,00ah,000h,034h,080h,01ch,001h,058h,011h,008h,001h	; 7303  $.4P....4...X...
	defb 020h,000h,004h,020h,010h,000h,080h,048h,000h,021h,040h,010h,000h,030h,082h,028h	; 7313   .. ...H.!@..0.(
	defb 002h,011h,006h,010h,010h,000h,000h,001h,040h,000h,010h,010h,020h,044h,02ah,038h	; 7323  ........@... D*8
	defb 050h,020h,0d4h,054h,0a2h,040h,068h,028h,040h,010h,094h,002h,000h,000h,009h,004h	; 7333  P .T.@h(@.......
	defb 000h,000h,021h,002h,00ah,000h,000h,000h,005h,042h,000h,060h,010h,088h,010h,010h	; 7343  ..!......B.`....
	defb 081h,044h,080h,020h,02ah,088h,040h,000h,001h,000h,082h,004h,004h,081h,0c0h,000h	; 7353  .D. *.@.........
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 7363  ````````````````
	defb 094h,000h,008h,000h,08ch,000h,000h,000h,084h,000h,008h,000h,08ch,000h,000h,000h	; 7373  ................
	defb 094h,000h,008h,000h,0fch,000h,008h,000h,0fch,000h,000h,000h,094h,000h,008h,0deh	; 7383  ................
	defb 0e4h,07ch,0c9h,008h,01fh,093h,03ah,008h,000h,0e9h,000h,000h,020h,035h,080h,008h	; 7393  .|....:..... 5..
	defb 058h,054h,080h,000h,0feh,01ch,080h,008h,0f0h,0edh,000h,008h,01fh,0d9h,000h,008h	; 73a3  XT..............
	defb 0ffh,0f2h,000h,000h,0eeh,0bch,000h,008h,0dfh,078h,000h,000h,0aeh,0a8h,000h,008h	; 73b3  .........x......
	defb 0d7h,0c0h,000h,008h,0aeh,088h,000h,008h,0d7h,008h,000h,000h,0feh,000h,01eh,008h	; 73c3  ................
	defb 0fch,048h,049h,008h,0ach,03ah,080h,0ddh,0d4h,000h,008h,000h,0ach,000h,008h,000h	; 73d3  .HI..:..........
	defb 0cch,000h,000h,000h,08ch,000h,008h,000h,094h,000h,000h,000h,08ch,000h,008h,000h	; 73e3  ................
	defb 078h,078h,078h,078h,068h,068h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 73f3  xxxxhhxxxxxxxxxx
	defb 008h,000h,000h,029h,008h,000h,008h,031h,000h,000h,008h,021h,008h,000h,000h,031h	; 7403  ...)...1...!...1
	defb 000h,000h,008h,029h,008h,000h,000h,03fh,008h,000h,008h,03fh,000h,05eh,008h,029h	; 7413  ...)...?...?.^.)
	defb 088h,089h,03eh,027h,05dh,008h,0cfh,0f8h,000h,000h,093h,040h,000h,008h,0a8h,094h	; 7423  ..>']......@....
	defb 000h,009h,02fh,0fah,000h,001h,029h,0ffh,000h,003h,0b7h,00fh,000h,00fh,093h,0f8h	; 7433  ../...).........
	defb 000h,00fh,0cfh,0efh,000h,01eh,0fch,027h,000h,035h,0d0h,035h,000h,07fh,0a0h,021h	; 7443  .......'.5.5...!
	defb 000h,0ffh,0c0h,029h,001h,0eah,080h,031h,003h,07fh,040h,029h,05fh,0eah,0fdh,07fh	; 7453  ...)...1..@)_...
	defb 08dh,0ddh,088h,03fh,00bh,0beh,008h,035h,01fh,050h,000h,021h,02bh,0e0h,008h,031h	; 7463  ...?...5.P.!+..1
	defb 01dh,0c0h,008h,03bh,03eh,080h,000h,031h,07dh,000h,008h,029h,0aah,000h,000h,031h	; 7473  ...;>..1}..)...1
	defb 078h,078h,078h,078h,078h,078h,068h,068h,078h,078h,078h,078h,078h,078h,078h,078h	; 7483  xxxxxxhhxxxxxxxx
	defb 000h,000h,000h,000h,005h,000h,010h,000h,00ah,018h,008h,040h,040h,021h,014h,022h	; 7493  ...........@@!."
	defb 000h,010h,000h,040h,008h,004h,000h,0a0h,000h,00ah,000h,050h,000h,014h,028h,020h	; 74a3  ...@.......P..( 
	defb 024h,008h,034h,050h,018h,014h,00ah,000h,034h,080h,01ch,001h,058h,011h,008h,001h	; 74b3  $.4P....4...X...
	defb 020h,000h,004h,020h,010h,000h,080h,048h,000h,021h,040h,010h,000h,030h,082h,028h	; 74c3   .. ...H.!@..0.(
	defb 002h,011h,006h,010h,010h,000h,000h,001h,040h,000h,010h,010h,020h,044h,02ah,038h	; 74d3  ........@... D*8
	defb 050h,020h,0d4h,054h,0a2h,040h,068h,028h,040h,010h,094h,002h,000h,000h,009h,004h	; 74e3  P .T.@h(@.......
	defb 000h,000h,021h,002h,00ah,000h,000h,000h,005h,042h,000h,060h,010h,088h,010h,010h	; 74f3  ..!......B.`....
	defb 081h,044h,080h,020h,02ah,088h,040h,000h,001h,000h,082h,004h,004h,081h,0c0h,000h	; 7503  .D. *.@.........
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 7513  ````````````````
	defb 0aah,0bfh,0ffh,0ffh,055h,07fh,0ffh,0ffh,0aah,0efh,0ffh,0ffh,055h,055h,0ffh,0ffh	; 7523  ....U.......UU..
	defb 0aah,0abh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0afh,0ffh,0ffh,055h,057h,0ffh,0ffh	; 7533  ....U_......UW..
	defb 0aah,0afh,0ffh,0ffh,055h,057h,0ffh,0ffh,0aah,0aah,0ffh,0ffh,055h,057h,0ffh,0ffh	; 7543  ....UW......UW..
	defb 0aah,0afh,0ffh,0ffh,055h,05bh,0ffh,0ffh,0aah,0afh,0ffh,0ffh,055h,057h,0ffh,0ffh	; 7553  ....U[......UW..
	defb 0aah,0bfh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0aah,0ffh,0ffh,055h,057h,0ffh,0ffh	; 7563  ....U_......UW..
	defb 0aah,0abh,0ffh,0ffh,055h,07fh,0ffh,0ffh,0aah,0bfh,0ffh,0ffh,055h,07fh,0ffh,0ffh	; 7573  ....U.......U...
	defb 0abh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh	; 7583  ....U.......U...
	defb 0abh,0efh,0ffh,0ffh,055h,075h,0ffh,0ffh,0aah,0abh,0ffh,0ffh,055h,05fh,0ffh,0ffh	; 7593  ....Uu......U_..
	defb 038h,038h,028h,028h,038h,038h,028h,028h,038h,038h,028h,028h,038h,028h,028h,028h	; 75a3  88((88((88((8(((
	defb 0c4h,057h,0eah,000h,0aah,0bch,030h,0f0h,01fh,0dah,011h,088h,0b5h,0fdh,0f3h,044h	; 75b3  .W....0........D
	defb 0e4h,07fh,05fh,084h,078h,02ah,0ach,002h,0ddh,03ah,078h,072h,07eh,01eh,0a8h,0fdh	; 75c3  .._.x*...:xr~...
	defb 0f8h,0fdh,07dh,0bfh,099h,0efh,0efh,03fh,0deh,076h,00dh,07fh,0f5h,01dh,039h,07eh	; 75d3  ..}....?.v....9~
	defb 074h,01ch,0f8h,0beh,0dch,03fh,0fch,072h,09ah,0f7h,0ffh,00ch,0e9h,0f8h,07fh,0c4h	; 75e3  t....?.r........
	defb 0fdh,00bh,02fh,0c8h,05bh,01ch,01dh,0f8h,0a8h,01dh,0eeh,0c8h,03ch,03eh,01dh,0f0h	; 75f3  ../.[.......<>..
	defb 067h,0fch,0eeh,0d8h,0c3h,0e9h,037h,0c8h,0afh,07ah,077h,088h,0f5h,0b8h,075h,038h	; 7603  g.....7..zw...u8
	defb 0a7h,0fdh,027h,05ch,0afh,0e4h,0cfh,0bfh,0e6h,0ebh,01fh,0bch,0f1h,0f1h,0efh,0fch	; 7613  ..'\............
	defb 0bfh,0f1h,01bh,028h,023h,0fch,035h,048h,0c5h,0ffh,0eah,0d0h,0f8h,0d5h,0b4h,060h	; 7623  ...(#.5H.......`
	defb 078h,070h,070h,078h,068h,070h,070h,070h,068h,068h,070h,078h,070h,078h,070h,078h	; 7633  xppxhppphhpxpxpx
	defb 0c6h,002h,014h,0a0h,0ebh,024h,04dh,041h,0c6h,00ah,036h,082h,0a2h,0a1h,05bh,0d1h	; 7643  .....$MA..6...[.
	defb 0c7h,016h,0f7h,0ebh,08ah,03bh,0ffh,0bfh,0c3h,017h,0fdh,0efh,0eah,0ffh,0bfh,0dfh	; 7653  .....;..........
	defb 0d7h,0dfh,0ffh,0ffh,0a7h,0abh,06bh,0dfh,0f7h,057h,0fdh,06dh,0aah,0efh,0ffh,0bfh	; 7663  ......k..W.m....
	defb 0d3h,0ffh,057h,04bh,0efh,0ffh,0eah,0b5h,0d6h,0ffh,0b5h,0c2h,0afh,0ffh,06bh,0e5h	; 7673  ..WK..........k.
	defb 0ffh,0efh,0d5h,052h,0dfh,05fh,0eeh,024h,0bfh,0ffh,0fdh,04ah,0dfh,0f5h,0eah,094h	; 7683  ...R._.$...J....
	defb 0abh,0ffh,0f5h,040h,0ffh,0deh,0feh,084h,0dfh,0b5h,055h,052h,0ffh,0fah,0aeh,0a8h	; 7693  ...@......UR....
	defb 0bfh,0fdh,07dh,040h,0feh,0eah,0aah,0a9h,0ffh,0bdh,0f5h,002h,077h,0efh,0bah,0a9h	; 76a3  ..}@........w...
	defb 0ffh,0bbh,063h,042h,0beh,0d5h,0b5h,090h,0f7h,06bh,05ah,0a1h,0deh,0f5h,0f5h,052h	; 76b3  ..cB.....kZ....R
	defb 078h,078h,078h,038h,078h,078h,060h,060h,078h,060h,060h,020h,060h,060h,020h,020h	; 76c3  xxx8xx``x`` ``  
	defb 023h,001h,0f0h,07eh,05eh,0c7h,0feh,0fdh,0fdh,0ffh,0ebh,0feh,0ffh,0ffh,0d5h,06fh	; 76d3  #..~^..........o
	defb 0dfh,0fah,0aah,0bbh,0afh,07dh,051h,075h,05ah,0eah,0eah,0bah,0e5h,0d4h,050h,054h	; 76e3  .....}QuZ.....PT
	defb 0a8h,02eh,084h,08ah,0d2h,0dah,050h,050h,0c9h,065h,000h,0a1h,0e2h,08ah,095h,004h	; 76f3  ......PP.e......
	defb 051h,015h,002h,08bh,0f4h,0aeh,081h,040h,0eah,01fh,012h,082h,0f6h,02ah,028h,008h	; 7703  Q......@.....*(.
	defb 06bh,015h,014h,02ah,054h,00ah,048h,054h,003h,020h,064h,03ah,050h,091h,020h,05ch	; 7713  k..*T.HT. d:P. \
	defb 0a9h,098h,002h,028h,011h,02eh,010h,000h,068h,01dh,088h,002h,041h,02ah,002h,024h	; 7723  ...(....h...A*.$
	defb 011h,010h,028h,042h,054h,028h,004h,0a0h,028h,000h,0c0h,008h,052h,090h,0b0h,020h	; 7733  ..(BT(..(...R.. 
	defb 001h,029h,040h,010h,0a8h,090h,0a0h,028h,054h,029h,046h,070h,0eah,050h,024h,058h	; 7743  .)@....(T)Fp.P$X
	defb 060h,020h,020h,020h,060h,020h,020h,020h,020h,020h,060h,060h,020h,060h,060h,060h	; 7753  `   `     `` ```
	defb 010h,000h,008h,031h,000h,000h,000h,031h,0e0h,000h,008h,021h,0f4h,000h,000h,031h	; 7763  ...1...1...!...1
	defb 0e6h,000h,008h,021h,0ffh,004h,008h,03bh,07fh,017h,000h,07fh,0feh,0ceh,088h,0a1h	; 7773  ...!...;........
	defb 0abh,01fh,0e3h,021h,005h,0bdh,07eh,033h,04bh,0eah,0deh,031h,057h,0fch,01eh,031h	; 7783  ...!..~3K..1W..1
	defb 00bh,0fah,0abh,0a1h,017h,0d0h,057h,0f1h,04bh,06ah,00eh,0ebh,027h,0b1h,045h,0fdh	; 7793  ......W.Kj..'.E.
	defb 077h,0c8h,008h,0f5h,055h,041h,025h,079h,0bah,08ah,080h,0dbh,055h,047h,0d1h,077h	; 77a3  w...UA%y....UG.w
	defb 002h,02bh,0a2h,09fh,009h,055h,048h,02eh,000h,0a2h,001h,097h,040h,050h,008h,05fh	; 77b3  .+...UH.....@P._
	defb 000h,009h,045h,00ah,00dh,000h,02ah,096h,09ah,000h,015h,02dh,007h,02ah,026h,09ah	; 77c3  ..E...*....-.*&.
	defb 00ah,054h,015h,03dh,080h,02ah,02ah,00eh,0a0h,014h,010h,014h,050h,021h,040h,0a9h	; 77d3  .T.=.**.....P!@.
	defb 078h,078h,078h,078h,020h,060h,060h,078h,060h,060h,060h,060h,060h,060h,060h,060h	; 77e3  xxxx ``x````````
	defb 0ffh,0dah,058h,028h,0fbh,075h,0dch,018h,0feh,0aah,0bah,081h,0ddh,055h,050h,050h	; 77f3  ..X(.u.......UPP
	defb 0beh,0a2h,08ah,022h,0ffh,0d5h,055h,040h,0ebh,08ah,0eeh,0ach,07ch,055h,055h,000h	; 7803  ..."..U@....|UU.
	defb 0d6h,008h,0fah,0a2h,07dh,05dh,075h,044h,0f2h,028h,0bbh,042h,0ech,052h,051h,0a5h	; 7813  ....}]uD.(.B.RQ.
	defb 0beh,025h,042h,0cah,0f0h,082h,091h,0a4h,0e9h,057h,014h,050h,055h,0a2h,0a0h,002h	; 7823  .%B......W.PU...
	defb 0eah,0e9h,042h,0a0h,0f5h,052h,089h,050h,0eeh,0adh,042h,0a1h,075h,056h,0a8h,052h	; 7833  ..B..R.P..B.uV.R
	defb 0efh,0a9h,055h,021h,0d6h,0d6h,0aah,002h,0efh,0ebh,05fh,001h,07eh,0dfh,0beh,082h	; 7843  ..U!......_.~...
	defb 0bfh,0aah,0ddh,048h,07fh,0dfh,07eh,090h,0fbh,0f7h,0fdh,049h,0dfh,0ffh,0fah,012h	; 7853  ...H..~....I....
	defb 0ffh,0ffh,0f5h,001h,06fh,0ffh,05ah,022h,0fbh,0f7h,0f4h,045h,0dfh,0bdh,0eah,0a2h	; 7863  ....o.Z"...E....
	defb 060h,060h,020h,060h,060h,060h,020h,060h,060h,060h,020h,020h,060h,060h,020h,020h	; 7873  `` ``` ```  ``  
	defb 07ch,020h,014h,034h,0b8h,048h,03ah,028h,054h,000h,036h,000h,020h,000h,01ch,011h	; 7883  | .4.H:(T.6. ...
	defb 008h,00ah,000h,000h,001h,004h,000h,000h,002h,002h,020h,040h,081h,044h,009h,020h	; 7893  .......... @.D. 
	defb 024h,020h,000h,046h,085h,011h,050h,080h,000h,028h,0a4h,048h,000h,001h,050h,084h	; 78a3  $ .F..P..(.H..P.
	defb 089h,062h,0e8h,009h,000h,0c9h,070h,004h,053h,092h,0a8h,058h,023h,049h,050h,000h	; 78b3  .b....p.S..X#IP.
	defb 051h,0a0h,081h,000h,0a8h,0c9h,002h,000h,070h,000h,010h,050h,0e8h,004h,004h,028h	; 78c3  Q.......p..P...(
	defb 070h,029h,040h,052h,0a8h,014h,00ch,068h,050h,0a0h,014h,0b0h,021h,002h,008h,052h	; 78d3  p)@R...hP...!..R
	defb 00ch,009h,042h,000h,000h,014h,080h,0a0h,000h,080h,020h,000h,045h,006h,000h,000h	; 78e3  ..B....... .E...
	defb 020h,041h,000h,040h,085h,000h,000h,000h,04ah,0a0h,045h,004h,085h,015h,002h,094h	; 78f3   A.@....J.E.....
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 7903  ````````````````
	defb 021h,000h,082h,003h,050h,049h,028h,006h,010h,080h,094h,000h,000h,020h,028h,005h	; 7913  !...PI(...... (.
	defb 042h,054h,014h,012h,080h,020h,061h,005h,005h,054h,000h,002h,00ah,028h,002h,080h	; 7923  BT... a..T...(..
	defb 044h,055h,001h,000h,048h,0a8h,004h,000h,004h,054h,082h,001h,028h,08ah,020h,0a4h	; 7933  DU..H....T..(. .
	defb 055h,050h,000h,004h,02ah,0aah,088h,051h,004h,051h,008h,0a0h,02ah,0a8h,000h,052h	; 7943  UP..*..Q.Q..*..R
	defb 034h,010h,000h,000h,010h,000h,000h,001h,028h,002h,000h,020h,070h,000h,0a4h,050h	; 7953  4.......(.. p..P
	defb 0e2h,004h,048h,025h,0a1h,040h,020h,050h,042h,082h,052h,028h,001h,040h,020h,010h	; 7963  ..H%.@ PB.R(.@ .
	defb 000h,0a0h,000h,00ah,000h,040h,002h,085h,000h,0a2h,0a5h,00ah,050h,001h,012h,085h	; 7973  .....@......P...
	defb 060h,000h,021h,013h,031h,015h,000h,081h,063h,022h,0a9h,02ah,0d0h,091h,050h,015h	; 7983  `.!.1...c".*..P.
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h	; 7993  ````````````````
	defb 0ffh,0feh,0b5h,048h,0ffh,0bfh,05ah,0a2h,0dfh,05fh,0adh,008h,0ffh,0ffh,0fbh,045h	; 79a3  ...H..Z.._.....E
	defb 0ffh,0dfh,0beh,0a2h,0ffh,0feh,0f5h,015h,0ffh,0bfh,07ah,0a2h,0bdh,0fdh,0f5h,055h	; 79b3  ..........z....U
	defb 0ffh,0ffh,0bah,0aah,0dfh,0ffh,05dh,055h,0ffh,0ffh,0bah,0fah,0d7h,07fh,077h,055h	; 79c3  ......]U......wU
	defb 0efh,03fh,0adh,0fah,0d7h,09fh,0f7h,0b5h,0aeh,09fh,0ffh,0eah,0d7h,0ffh,0fdh,0f7h	; 79d3  .?..............
	defb 0aeh,0afh,07fh,0fdh,0d5h,05fh,0ffh,0ffh,0eeh,0bfh,07fh,0f7h,0d7h,05fh,0bah,0dfh	; 79e3  ....._......._..
	defb 0aeh,0abh,0d7h,0ffh,0d5h,05fh,0beh,0afh,0a7h,0abh,0ffh,077h,0ffh,0ddh,0ffh,0afh	; 79f3  ....._.....w....
	defb 0feh,0fah,0ffh,0ffh,0d5h,07fh,0dfh,0ffh,0aeh,0aah,0bfh,0eeh,0d5h,055h,05dh,077h	; 7a03  .............U]w
	defb 0aeh,0aah,0bah,0aah,0d5h,055h,07dh,0d7h,0aeh,0aah,0aeh,0aah,0d5h,055h,055h,055h	; 7a13  .....U}......UUU
	defb 020h,060h,020h,020h,078h,060h,020h,020h,078h,078h,060h,020h,078h,078h,078h,078h	; 7a23   `  x`  xx` xxxx
	defb 02ah,082h,005h,040h,015h,055h,04ah,080h,0aah,02ah,085h,004h,05dh,051h,050h,040h	; 7a33  *..@.UJ..*..]QP@
	defb 0bah,0aah,092h,00ah,05dh,050h,000h,091h,0beh,0aah,0a0h,00ah,07dh,055h,002h,055h	; 7a43  ....]P......}U.U
	defb 0fah,0fah,0a0h,02ah,07dh,0b5h,044h,055h,0beh,0fah,0aah,0a2h,07dh,057h,050h,055h	; 7a53  ...*}.DU....}WPU
	defb 0bfh,0ebh,0aah,0aah,07fh,0f7h,055h,04fh,0feh,0beh,0aah,0beh,05fh,0fdh,075h,05bh	; 7a63  ......UO...._.u[
	defb 0ffh,0f6h,0dah,0aeh,06fh,0bfh,0f5h,055h,0ffh,0efh,0bbh,0eah,0ffh,0ffh,0ffh,0d5h	; 7a73  ....o..U........
	defb 0ffh,0fbh,06fh,0fbh,0ffh,0efh,0b5h,0f7h,0ffh,0ffh,0feh,0feh,0ffh,0fbh,0ffh,0ffh	; 7a83  ..o.............
	defb 0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0afh,0fbh,0ffh,0ffh,05fh,0d5h,0dfh,0fdh	; 7a93  ...._......._...
	defb 0afh,0abh,0afh,0feh,055h,057h,0ddh,0f5h,0aah,0aah,0aah,0a0h,055h,055h,05dh,050h	; 7aa3  ....UW......UU]P
	defb 020h,020h,020h,060h,020h,020h,020h,060h,020h,020h,020h,020h,078h,078h,078h,078h	; 7ab3     `   `    xxxx
	defb 020h,080h,0aah,0a2h,045h,015h,054h,055h,002h,02ah,0aah,0aah,011h,055h,05dh,055h	; 7ac3   ...E.TU.*...U]U
	defb 0aah,0aah,0aah,0aeh,055h,05dh,0d7h,07fh,02bh,0aeh,0beh,0bfh,057h,0dbh,05fh,07fh	; 7ad3  ....U]..+...W._.
	defb 0abh,0afh,0bfh,0ffh,057h,0dfh,0fbh,0ffh,0aeh,0beh,0ffh,0ffh,055h,07dh,0f7h,0ebh	; 7ae3  ....W.......U}..
	defb 0aah,0bah,0feh,0f9h,075h,0dfh,0ffh,0f1h,0aah,0bfh,05fh,0e3h,057h,07fh,0ffh,0f1h	; 7af3  ....u....._.W...
	defb 0bfh,0ffh,0ffh,0f9h,05fh,0ffh,0ffh,0f1h,0bfh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,031h	; 7b03  ...._..........1
	defb 0ffh,0ffh,0feh,031h,0ffh,0ddh,0ffh,021h,0ffh,083h,0ffh,03bh,0ffh,045h,0dfh,07fh	; 7b13  ...1...!...;.E..
	defb 0ffh,083h,0ebh,0abh,0fdh,0ffh,0fdh,0f1h,0feh,090h,0a8h,0b9h,0ffh,005h,019h,075h	; 7b23  ...............u
	defb 0feh,000h,008h,029h,0f4h,000h,008h,061h,0aah,000h,028h,029h,0c0h,000h,01ch,035h	; 7b33  ...)...a..()...5
	defb 060h,060h,060h,060h,060h,020h,020h,078h,020h,078h,078h,078h,078h,078h,078h,078h	; 7b43  `````  x xxxxxxx
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7b53  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7b63  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0abh,055h,055h,055h,057h,0aah,0aah,0aah,0bfh,055h,055h,055h,07fh	; 7b73  ....UUUW....UUU.
	defb 0aah,0aah,0abh,0ffh,055h,055h,05fh,0ffh,0aah,0aah,0afh,0ffh,055h,055h,05fh,0ffh	; 7b83  ....UU_.....UU_.
	defb 0aah,0aah,0bfh,0ffh,055h,055h,05fh,0ffh,0aah,0aah,0ffh,0ffh,055h,055h,07fh,0ffh	; 7b93  ....UU_.....UU..
	defb 0aah,0aah,0ffh,0ffh,055h,055h,07fh,0ffh,0aah,0aah,0bfh,0ffh,055h,055h,05fh,0ffh	; 7ba3  ....UU......UU_.
	defb 0aah,0aah,0ffh,0ffh,055h,055h,07fh,0ffh,0aah,0afh,0ffh,0ffh,055h,05fh,0ffh,0ffh	; 7bb3  ....UU......U_..
	defb 0aah,0bfh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0afh,0ffh,0ffh,055h,07fh,0ffh,0ffh	; 7bc3  ....U_......U...
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,028h,028h,038h,038h,028h,028h	; 7bd3  8888888888((88((
	defb 0aah,0aah,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0abh,0ffh,0ffh,057h,07dh,0ffh,0ffh	; 7be3  ....U_......W}..
	defb 0abh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh	; 7bf3  ....W......._...
	defb 0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c53  ................
	defb 038h,038h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 7c63  88((((((((((((((
	defb 0aah,0bfh,0ffh,0ffh,055h,07fh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,055h,07fh,0ffh,0ffh	; 7c73  ....U.......U...
	defb 0aah,0afh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0afh,0ffh,0ffh,055h,057h,0ffh,0ffh	; 7c83  ....U_......UW..
	defb 0aah,0bfh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0afh,0ffh,0ffh,055h,05fh,0ffh,0ffh	; 7c93  ....U_......U_..
	defb 0aah,0afh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0bfh,0ffh,0ffh,055h,0dfh,0ffh,0ffh	; 7ca3  ....U_......U...
	defb 0abh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh	; 7cb3  ....U.......U...
	defb 0abh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,056h,0ffh,0ffh,0ffh	; 7cc3  ....W.......V...
	defb 0abh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh	; 7cd3  ....U.......U...
	defb 0abh,0efh,0ffh,0ffh,055h,077h,0ffh,0ffh,0aah,0afh,0ffh,0ffh,055h,05fh,0ffh,0ffh	; 7ce3  ....Uw......U_..
	defb 038h,038h,028h,028h,038h,038h,028h,028h,038h,038h,028h,028h,038h,038h,028h,028h	; 7cf3  88((88((88((88((
	defb 0aah,0afh,0ffh,0ffh,055h,07fh,0ffh,0ffh,0aah,0beh,0ffh,0ffh,055h,055h,0ffh,0ffh	; 7d03  ....U.......UU..
	defb 0aah,0aah,0bfh,0ffh,055h,055h,05fh,0ffh,0aah,0aah,0afh,0ffh,055h,055h,05fh,0ffh	; 7d13  ....UU_.....UU_.
	defb 0aah,0aah,0bfh,0ffh,055h,055h,07fh,0ffh,0aah,0aah,0dfh,0ffh,055h,055h,07bh,0ffh	; 7d23  ....UU......UU{.
	defb 0aah,0aah,0afh,0ffh,055h,055h,05fh,0dfh,0aah,0aah,0bfh,0ffh,055h,055h,05dh,0dfh	; 7d33  ....UU_.....UU].
	defb 0aah,0aah,0aah,0abh,055h,055h,055h,057h,0aah,0aah,0aah,0afh,055h,055h,055h,057h	; 7d43  ....UUUW....UUUW
	defb 0aah,0aah,0aah,0bfh,055h,055h,055h,05fh,0aah,0aah,0aah,0abh,055h,055h,055h,057h	; 7d53  ....UUU_....UUUW
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7d63  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7d73  ....UUUU....UUUU
	defb 038h,038h,038h,028h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 7d83  888(888888888888
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7da3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7db3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,075h,0bfh,0ffh,0ffh	; 7de3  ............u...
	defb 0aah,0ffh,0ffh,0ffh,055h,05fh,0ffh,0ffh,0aah,0b7h,0ffh,0ffh,055h,07fh,0ffh,0ffh	; 7df3  ....U_......U...
	defb 0aah,0bbh,0beh,0efh,055h,055h,07dh,057h,0aah,0aah,0aah,0abh,055h,055h,055h,055h	; 7e03  ....UU}W....UUUU
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,038h,038h,038h,038h	; 7e13  ((((((((((((8888
	defb 0aeh,0aah,0aah,0aah,0d7h,055h,055h,055h,0aeh,0aah,0aah,0aah,0d5h,055h,055h,055h	; 7e23  .....UUU.....UUU
	defb 0aeh,0aah,0aah,0aah,0fdh,055h,05dh,055h,0feh,0aah,0aah,0aah,0d5h,05dh,0ddh,0dfh	; 7e33  .....U]U.....]..
	defb 0aeh,0aah,0ebh,0aah,0d7h,055h,07fh,05dh,0aeh,0aah,0aah,0aah,0d5h,055h,055h,05dh	; 7e43  .....U.].....UU]
	defb 0eeh,0aah,0aah,0aah,0d5h,055h,055h,05dh,0aeh,0aah,0aah,0aah,0d5h,055h,055h,05dh	; 7e53  .....UU].....UU]
	defb 0aeh,0aah,0aah,0aah,0d5h,05dh,055h,05dh,0eeh,0aah,0aah,0aah,0d5h,05dh,055h,05dh	; 7e63  .....]U].....]U]
	defb 0aeh,0aah,0aah,0aah,0d5h,055h,055h,05dh,0aeh,0aah,0aah,0aah,0ffh,05dh,05fh,05dh	; 7e73  .....UU].....]_]
	defb 0feh,0aah,0ebh,0aah,0d5h,05dh,0c5h,0d5h,0aeh,08ah,0aah,0aah,0d5h,055h,05dh,041h	; 7e83  .....].......U]A
	defb 0a6h,02eh,0aah,0a4h,0d5h,015h,018h,001h,086h,02ah,0a1h,000h,0d5h,044h,008h,000h	; 7e93  .........*...D..
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 7ea3  xxxxxxxxxxxxxxxx
	defb 0aah,0aah,0aah,020h,05dh,055h,055h,040h,0aah,0aah,0aah,0a0h,05dh,055h,055h,000h	; 7eb3  ... ]UU@....]UU.
	defb 0aah,0aah,0aeh,080h,05dh,055h,05dh,000h,0aah,0aah,0aah,000h,055h,05dh,05eh,0deh	; 7ec3  ....]U].....U]^.
	defb 0aah,08ah,0adh,008h,05dh,041h,05ah,008h,0aah,0aah,080h,000h,055h,058h,024h,008h	; 7ed3  ....]AZ.....UX$.
	defb 0aah,0aah,000h,000h,055h,054h,040h,008h,0aah,0a8h,000h,008h,057h,01ah,000h,008h	; 7ee3  ....UT@.....W...
	defb 0aah,088h,000h,000h,055h,058h,000h,008h,0aah,0a8h,000h,000h,055h,000h,000h,008h	; 7ef3  ....UX......U...
	defb 0aah,0a8h,000h,008h,054h,008h,000h,008h,0aah,088h,000h,000h,055h,020h,05eh,008h	; 7f03  ....T.......U ^.
	defb 022h,088h,089h,008h,050h,03eh,000h,0ddh,009h,000h,008h,000h,040h,000h,008h,000h	; 7f13  "...P>......@...
	defb 008h,000h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,000h,000h,008h,000h	; 7f23  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 7f33  xxxxxxxxxxxxxxxx
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7f43  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7f53  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,054h,004h,004h,005h	; 7f63  ....UUUU....T...
	defb 0a8h,042h,002h,022h,054h,0a4h,054h,051h,0a8h,042h,02ah,022h,054h,004h,054h,001h	; 7f73  .B."T.TQ.B*"T.T.
	defb 0a8h,00ah,00ah,002h,054h,054h,054h,055h,0a8h,0aah,02ah,022h,054h,054h,054h,051h	; 7f83  ....TTTU..*"TTTQ
	defb 0a8h,0aah,002h,02ah,054h,054h,004h,051h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7f93  ...*TT.Q....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7fa3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 7fb3  ....UUUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 7fc3  8888888888888888
	defb 008h,038h,008h,021h,008h,064h,000h,021h,001h,04ah,008h,021h,008h,0beh,008h,021h	; 7fd3  .8.!.d.!.J.!...!
	defb 001h,07dh,081h,0fdh,00ah,0fah,086h,00bh,00dh,0f3h,028h,045h,002h,0fbh,052h,07eh	; 7fe3  .}........(E..R~
	defb 08dh,076h,0f1h,0a1h,05eh,0bfh,0afh,061h,005h,08fh,0f8h,0f1h,000h,049h,0f5h,049h	; 7ff3  .v..^..a.....I.I
	defb 000h,033h,06bh,051h,000h,05fh,0f6h,061h,000h,0abh,02ah,0f1h,000h,075h,097h,089h	; 8003  .3kQ._.a..*..u..
	defb 000h,02ah,06fh,059h,000h,014h,0e2h,071h,000h,02ch,050h,0a3h,000h,019h,0bfh,071h	; 8013  .*oY...q.,P....q
	defb 000h,03bh,0eeh,0f1h,000h,02fh,0bbh,0b5h,000h,017h,09eh,0abh,05eh,00fh,0d5h,03fh	; 8023  .;.../......^..?
	defb 089h,01fh,0d3h,0ffh,008h,02bh,0a8h,02bh,008h,05dh,0f8h,031h,000h,02dh,02ch,039h	; 8033  .....+.+.].1.-,9
	defb 008h,016h,014h,031h,000h,02bh,038h,029h,008h,055h,0c0h,031h,000h,00ah,088h,031h	; 8043  ...1.+8).U.1...1
	defb 078h,070h,078h,078h,078h,078h,070h,078h,078h,078h,070h,078h,078h,078h,078h,078h	; 8053  xpxxxxpxxxpxxxxx
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8063  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8073  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,045h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,005h,041h,055h	; 8083  ....EUUU....U.AU
	defb 08ah,002h,080h,0aah,044h,051h,014h,055h,088h,0aah,088h,0aah,044h,055h,014h,055h	; 8093  ....DQ.U....DU.U
	defb 088h,0aah,088h,0aah,044h,055h,014h,055h,088h,0aah,088h,0aah,044h,051h,014h,055h	; 80a3  ....DU.U....DQ.U
	defb 08ah,002h,080h,0aah,045h,005h,041h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 80b3  ....E.AU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 80c3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 80d3  ....UUUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 80e3  8888888888888888
	defb 084h,0f0h,000h,000h,0c6h,09fh,0ffh,000h,084h,09dh,092h,080h,0c5h,0beh,092h,0c0h	; 80f3  ................
	defb 0a6h,09dh,092h,0c0h,0fdh,0beh,092h,0c0h,0feh,09ch,092h,0c0h,0d5h,0beh,0d0h,0deh	; 8103  ................
	defb 08eh,0bdh,092h,0c8h,0c7h,09eh,092h,0c8h,0aeh,0bdh,0d2h,0c0h,0c5h,09eh,092h,0c8h	; 8113  ................
	defb 0ceh,09dh,092h,0c0h,0d5h,0beh,0d2h,0c8h,0aeh,09ch,090h,0c8h,0d5h,0beh,0d2h,0c8h	; 8123  ................
	defb 0aeh,09dh,092h,0c0h,0d5h,0beh,0b2h,0c8h,0ceh,09ch,0d2h,0c0h,095h,096h,0b2h,0c8h	; 8133  ................
	defb 08eh,0bfh,092h,0c8h,0d5h,09eh,0d2h,0c8h,0aeh,0b5h,092h,0c0h,0ffh,09eh,0d2h,0c8h	; 8143  ................
	defb 0feh,09dh,09ah,0c8h,0d5h,0beh,0b2h,0ddh,08eh,094h,0d2h,0c0h,0d5h,0beh,0bah,0c0h	; 8153  ................
	defb 0aeh,09dh,0d2h,0c0h,095h,0beh,0b6h,0c0h,0aeh,09fh,0ffh,080h,0d5h,070h,000h,000h	; 8163  .............p..
	defb 078h,020h,060h,078h,078h,020h,060h,078h,078h,020h,060h,078h,078h,020h,060h,078h	; 8173  x `xx `xx `xx `x
	defb 008h,000h,00eh,029h,008h,0ffh,0f9h,031h,009h,049h,039h,021h,001h,049h,02dh,031h	; 8183  ...)...1.I9!.I-1
	defb 02bh,049h,03bh,029h,007h,049h,029h,03fh,02bh,049h,039h,03fh,057h,008h,029h,075h	; 8193  +I;).I)?+I9?W.)u
	defb 08bh,049h,03bh,0a1h,05fh,049h,039h,031h,00bh,04bh,02bh,02bh,057h,049h,079h,031h	; 81a3  .I;._I91.K++WIy1
	defb 0abh,049h,039h,039h,057h,049h,069h,031h,0abh,049h,039h,021h,057h,049h,03bh,031h	; 81b3  .I99WIi1.I9!WI;1
	defb 02bh,049h,039h,021h,057h,049h,03bh,031h,0abh,049h,039h,035h,057h,049h,02bh,021h	; 81c3  +I9!WI;1.I95WI+!
	defb 02bh,049h,03bh,029h,057h,04bh,079h,031h,02bh,049h,02bh,029h,05fh,049h,039h,07fh	; 81d3  +I;)WKy1+I+)_I9.
	defb 0abh,049h,039h,03fh,057h,049h,07bh,035h,0abh,049h,029h,021h,057h,049h,079h,031h	; 81e3  .I9?WI{5.I)!WIy1
	defb 02bh,049h,039h,03bh,057h,069h,039h,031h,0aah,0ffh,0fbh,029h,056h,03dh,06dh,031h	; 81f3  +I9;Wi91...)V=m1
	defb 078h,060h,020h,078h,078h,060h,020h,078h,078h,060h,020h,078h,078h,060h,020h,078h	; 8203  x` xx` xx` xx` x
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8213  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8223  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8233  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8243  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8253  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8263  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8273  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8283  ................
	defb 028h,028h,020h,020h,028h,028h,020h,020h,028h,028h,020h,020h,028h,028h,020h,020h	; 8293  ((  ((  ((  ((  
	defb 0aah,0aah,0b6h,0aah,055h,055h,063h,055h,0aah,0abh,0e3h,0eah,055h,056h,062h,035h	; 82a3  ....UUcU....UVb5
	defb 0aah,0aah,072h,02ah,055h,057h,0e3h,0d5h,0aah,0fbh,0b2h,0aah,057h,0ffh,06bh,055h	; 82b3  ..r*UW......W.kU
	defb 0bfh,0beh,0b2h,0aah,07dh,07dh,063h,055h,0ebh,0fah,0b2h,0aah,0dfh,05dh,063h,055h	; 82c3  ....}}cU.....]cU
	defb 0fah,0bah,0b2h,0aah,0d5h,0fdh,06bh,055h,0efh,0bah,0b2h,0aah,0fdh,05dh,063h,055h	; 82d3  ......kU.....]cU
	defb 0eah,0fah,0b2h,0aah,0d7h,0ddh,06bh,055h,0feh,0bah,0b2h,0aah,0d5h,07dh,063h,055h	; 82e3  ......kU.....}cU
	defb 0efh,0bah,0b2h,0aah,0fdh,05dh,0ebh,0d5h,0eah,0fah,076h,02ah,0d7h,0deh,0aah,035h	; 82f3  .....]....v*...5
	defb 0feh,0bbh,0f7h,0eah,0d5h,07fh,0fbh,055h,0ebh,0ffh,0b6h,0aah,0dfh,05dh,05dh,055h	; 8303  .......U.....]]U
	defb 0eah,0bah,0aah,0aah,0d5h,0fdh,055h,055h,0efh,0fah,0aah,0aah,0ffh,055h,055h,055h	; 8313  ......UU.....UUU
	defb 038h,038h,070h,038h,038h,038h,070h,038h,038h,038h,070h,038h,038h,038h,070h,038h	; 8323  88p888p888p888p8
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8333  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8343  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8353  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8363  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8373  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8383  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8393  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 83a3  ....UUUU....UUUU
	defb 038h,038h,038h,038h,028h,028h,028h,028h,038h,038h,038h,038h,038h,038h,038h,038h	; 83b3  8888((((88888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 83c3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 83d3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 83e3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 83f3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8403  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8413  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8423  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8433  ....UUUU....UUUU
	defb 020h,038h,038h,038h,020h,038h,038h,038h,020h,038h,038h,038h,020h,038h,038h,038h	; 8443   888 888 888 888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8453  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,05fh,0d5h,0aah,0afh,0e0h,06ah,05fh,0f0h,000h,035h	; 8463  ....UU_....j_..5
	defb 0b0h,000h,000h,05fh,040h,000h,080h,0b0h,0c0h,000h,040h,0a0h,080h,000h,001h,040h	; 8473  ..._@.....@....@
	defb 0a0h,000h,001h,0c1h,0d5h,010h,001h,04bh,0feh,0aah,0a0h,0e7h,05fh,0ffh,055h,0b0h	; 8483  .......K...._.U.
	defb 0b0h,0bfh,0ffh,0dfh,05fh,0e0h,07fh,0f5h,0aah,0bfh,0d0h,0eah,055h,055h,07fh,0d5h	; 8493  ...._.......UU..
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0abh,055h,055h,055h,057h	; 84a3  ....UUUU....UUUW
	defb 0aah,0aah,0aah,0afh,055h,055h,055h,05fh,0aah,0aah,0aah,0bfh,055h,055h,055h,07fh	; 84b3  ....UUU_....UUU.
	defb 0aah,0aah,0aah,0ffh,055h,055h,055h,0ffh,0aah,0aah,0aah,0ffh,055h,055h,055h,0ffh	; 84c3  ....UUU.....UUU.
	defb 038h,038h,038h,038h,028h,028h,028h,028h,038h,038h,038h,038h,038h,038h,038h,038h	; 84d3  8888((((88888888
	defb 0aah,0aah,0abh,0feh,055h,055h,057h,0fdh,0aah,0aah,0afh,0fah,055h,055h,05fh,0f5h	; 84e3  ....UUW.....UU_.
	defb 0aah,0aah,0bfh,0eah,055h,055h,07fh,0d5h,0aah,0aah,0ffh,0aah,055h,055h,0ffh,055h	; 84f3  ....UU......UU.U
	defb 0aah,0abh,0feh,0aah,055h,057h,0fdh,055h,0aah,0afh,0fah,0aah,055h,05fh,0f5h,055h	; 8503  ....UW.U....U_.U
	defb 0aah,0bfh,0eah,0aah,055h,07fh,0d5h,055h,0aah,0ffh,0aah,0aah,055h,0ffh,055h,055h	; 8513  ....U..U....U.UU
	defb 0abh,0feh,0aah,0aah,057h,0fdh,055h,055h,0afh,0fah,0aah,0aah,05fh,0f5h,055h,055h	; 8523  ....W.UU...._.UU
	defb 0bfh,0eah,0aah,0aah,07fh,0d5h,055h,055h,0ffh,0aah,0aah,0aah,0ffh,055h,055h,055h	; 8533  ......UU.....UUU
	defb 0feh,0aah,0aah,0aah,0fdh,055h,055h,055h,0fah,0aah,0aah,0aah,0f5h,055h,055h,055h	; 8543  .....UUU.....UUU
	defb 0eah,0aah,0aah,0aah,0d5h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8553  .....UUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 8563  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8573  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8583  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8593  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 85a3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 85b3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 85c3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0abh,055h,055h,055h,057h,0aah,0aah,0aah,0afh,055h,055h,055h,05fh	; 85d3  ....UUUW....UUU_
	defb 0aah,0aah,0aah,0bfh,055h,055h,055h,07fh,0aah,0aah,0aah,0ffh,055h,055h,055h,0ffh	; 85e3  ....UUU.....UUU.
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 85f3  8888888888888888
	defb 0aah,0aah,0abh,0feh,055h,055h,057h,0fdh,0aah,0aah,0afh,0fah,055h,055h,05fh,0f5h	; 8603  ....UUW.....UU_.
	defb 0aah,0aah,0bfh,0eah,055h,055h,05fh,0d5h,0aah,0aah,0bfh,0aah,055h,055h,07fh,055h	; 8613  ....UU_.....UU.U
	defb 0aah,0aah,0feh,0aah,055h,055h,0fdh,055h,0aah,0abh,0fah,0aah,055h,057h,0f5h,055h	; 8623  ....UU.U....UW.U
	defb 0aah,0afh,0eah,0aah,055h,05fh,0d5h,055h,0aah,0bfh,0aah,0aah,055h,07fh,055h,055h	; 8633  ....U_.U....U.UU
	defb 0aah,0feh,0aah,0aah,055h,0fdh,055h,055h,0abh,0fah,0aah,0aah,057h,0f5h,055h,055h	; 8643  ....U.UU....W.UU
	defb 0afh,0eah,0aah,0aah,05fh,0d5h,055h,055h,0bfh,0aah,0aah,0aah,07fh,055h,055h,055h	; 8653  ...._.UU.....UUU
	defb 0feh,0aah,0aah,0aah,0fdh,055h,055h,055h,0fah,0aah,0aah,0aah,0d5h,055h,055h,055h	; 8663  .....UUU.....UUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8673  ....UUUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 8683  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8693  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 86a3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 86b3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 86c3  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0fah,0aah,0aah,0aah,07fh,055h,055h,055h	; 86d3  ....UUUU.....UUU
	defb 0ffh,0efh,0aah,0aah,07fh,0ffh,0f5h,055h,0bfh,0ffh,0eah,0aah,05fh,0ffh,0ffh,0d5h	; 86e3  .......U...._...
	defb 0afh,0ffh,0ffh,0fbh,057h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,055h,07fh,0ffh,0ffh	; 86f3  ....W.......U...
	defb 0aah,0afh,0ffh,0beh,055h,055h,0ffh,055h,0aah,0aah,0beh,0aah,055h,055h,055h,055h	; 8703  ....UU.U....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 8713  8888888888888888
	defb 008h,000h,008h,001h,008h,000h,000h,002h,000h,000h,008h,005h,008h,000h,000h,00ah	; 8723  ................
	defb 000h,000h,008h,015h,008h,000h,008h,02bh,008h,000h,000h,075h,000h,05dh,089h,0fah	; 8733  .......+...u.]..
	defb 088h,088h,04bh,0dch,05dh,008h,03fh,0a8h,000h,000h,007h,070h,000h,008h,00ah,0a8h	; 8743  ..K.].?....p....
	defb 000h,008h,015h,040h,000h,000h,03bh,088h,000h,000h,055h,008h,000h,008h,0aeh,008h	; 8753  ...@..;...U.....
	defb 000h,001h,0dch,000h,000h,00bh,0a8h,008h,000h,005h,050h,000h,000h,00bh,0e0h,008h	; 8763  ..........P.....
	defb 000h,01fh,040h,008h,000h,02eh,080h,008h,000h,05dh,000h,000h,05fh,0bah,01eh,008h	; 8773  ..@......].._...
	defb 088h,0fch,049h,008h,009h,0ffh,080h,0ddh,00bh,050h,008h,000h,00eh,0a0h,008h,000h	; 8783  ..I......P......
	defb 00dh,040h,000h,000h,00ah,080h,008h,000h,01dh,000h,000h,000h,03ah,000h,008h,000h	; 8793  .@..........:...
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 87a3  xxxxxxxxxxxxxxxx
	defb 05ch,000h,000h,029h,0a8h,000h,008h,031h,0f8h,000h,008h,021h,0a8h,000h,000h,031h	; 87b3  \..)...1...!...1
	defb 040h,000h,008h,029h,088h,000h,000h,03fh,008h,000h,008h,03fh,000h,05dh,000h,075h	; 87c3  @..)...?...?.].u
	defb 088h,088h,088h,0a1h,05dh,008h,03dh,031h,000h,000h,000h,02bh,000h,008h,000h,031h	; 87d3  ....].=1...+...1
	defb 000h,008h,000h,039h,000h,000h,000h,031h,000h,000h,000h,021h,000h,008h,000h,031h	; 87e3  ...9...1...!...1
	defb 000h,000h,000h,021h,000h,008h,000h,031h,000h,008h,000h,035h,000h,000h,000h,021h	; 87f3  ...!...1...5...!
	defb 000h,008h,000h,029h,000h,008h,000h,031h,000h,008h,000h,029h,05fh,000h,05dh,07fh	; 8803  ...)...1...)_.].
	defb 088h,088h,088h,03fh,008h,03eh,008h,035h,008h,000h,000h,021h,000h,000h,008h,031h	; 8813  ...?.>.5...!...1
	defb 008h,000h,008h,03bh,000h,000h,000h,031h,008h,000h,008h,029h,000h,000h,000h,031h	; 8823  ...;...1...)...1
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 8833  xxxxxxxxxxxxxxxx
	defb 084h,000h,0f8h,000h,0c6h,001h,0aeh,000h,084h,002h,0c1h,000h,0c4h,001h,0e8h,080h	; 8843  ................
	defb 0a4h,002h,0deh,080h,0fch,005h,0abh,000h,0feh,003h,045h,000h,0d4h,051h,0c9h,01eh	; 8853  ..........E..Q..
	defb 084h,083h,0d1h,008h,0c7h,005h,0abh,008h,0a4h,003h,05eh,000h,0c4h,007h,0c2h,070h	; 8863  ..........^....p
	defb 0c4h,0ffh,064h,088h,0c5h,0a1h,0f9h,044h,0a5h,010h,021h,0fch,0c4h,0a5h,010h,0d6h	; 8873  ..d....D..!.....
	defb 0ach,07eh,013h,0aah,0c4h,01bh,0d1h,0b2h,0c4h,0b7h,06bh,09ah,084h,06ah,0bdh,0d6h	; 8883  .~........k..j..
	defb 084h,029h,07ah,0fah,0c4h,07ah,0b9h,0a2h,0a4h,039h,05ah,0c4h,0feh,05dh,0ffh,078h	; 8893  .)z..z...9Z..].x
	defb 0fch,03bh,0d5h,0a8h,0d5h,054h,02ah,0ddh,084h,03ch,05dh,040h,0c4h,01fh,08ah,000h	; 88a3  .;...T*..<]@....
	defb 08ch,0aah,000h,000h,084h,010h,008h,000h,084h,000h,000h,000h,0d4h,000h,008h,000h	; 88b3  ................
	defb 078h,078h,068h,078h,078h,078h,068h,078h,078h,078h,070h,070h,078h,078h,078h,078h	; 88c3  xxhxxxhxxxppxxxx
	defb 00fh,0c0h,000h,029h,058h,03ch,008h,031h,030h,012h,008h,021h,051h,04ah,000h,031h	; 88d3  ...)X<.10..!QJ.1
	defb 037h,0fch,008h,029h,07fh,070h,000h,03fh,03fh,0a8h,008h,03fh,09dh,0bdh,000h,075h	; 88e3  7..).p.??..?...u
	defb 07fh,0b8h,088h,0a1h,01fh,059h,0ffh,031h,02bh,0b7h,009h,02bh,018h,07ch,045h,031h	; 88f3  .....Y.1+..+.|E1
	defb 00ch,0b8h,02eh,039h,017h,0f8h,070h,031h,00ah,073h,0c0h,021h,000h,0b7h,038h,031h	; 8903  ...9..p1.s.!..81
	defb 000h,07eh,094h,021h,000h,03fh,05ch,031h,000h,07dh,0d0h,035h,000h,03fh,058h,021h	; 8913  .~.!.?\1.}.5.?X!
	defb 000h,056h,0a4h,029h,000h,033h,0ech,031h,000h,018h,058h,029h,05fh,028h,03dh,07fh	; 8923  .V.).3.1..X)_(=.
	defb 089h,0dch,048h,03fh,00ah,0bfh,088h,035h,009h,010h,000h,021h,000h,000h,008h,031h	; 8933  ..H?...5...!...1
	defb 008h,000h,008h,03bh,000h,000h,000h,031h,008h,000h,008h,029h,000h,000h,000h,031h	; 8943  ...;...1...)...1
	defb 070h,078h,078h,078h,078h,068h,078h,078h,078h,068h,078h,078h,078h,078h,078h,078h	; 8953  pxxxxhxxxhxxxxxx
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,082h,0a0h,0a8h,02ah,045h,051h,054h,055h	; 8963  ....UUUU...*EQTU
	defb 082h,0a0h,0a8h,02ah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8973  ...*UUUU....UUUU
	defb 0a8h,0aah,028h,002h,054h,054h,050h,001h,0a8h,028h,028h,0aah,054h,010h,050h,055h	; 8983  ..(.TTP..((.T.PU
	defb 0a8h,000h,028h,0aah,054h,000h,050h,055h,0a8h,000h,028h,0aah,054h,044h,050h,005h	; 8993  ..(.T.PU..(.TDP.
	defb 0a8h,028h,028h,00ah,054h,054h,050h,055h,0a8h,028h,028h,0aah,054h,054h,050h,055h	; 89a3  .((.TTPU.((.TTPU
	defb 0a8h,028h,028h,0aah,054h,054h,050h,055h,0a8h,028h,028h,0aah,054h,054h,050h,001h	; 89b3  .((.TTPU.((.TTP.
	defb 0a8h,028h,028h,002h,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 89c3  .((.UUUU....UUUU
	defb 082h,0a0h,0a8h,02ah,045h,051h,054h,055h,082h,0a0h,0a8h,02ah,055h,055h,055h,055h	; 89d3  ...*EQTU...*UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 89e3  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,00ah,082h,0a0h,0a8h,015h,045h,051h,054h	; 89f3  ....UUUU.....EQT
	defb 00ah,082h,0a0h,0a8h,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8a03  ....UUUU....UUUU
	defb 000h,002h,002h,0aah,000h,004h,001h,055h,0a0h,0a8h,000h,0aah,051h,050h,050h,055h	; 8a13  .......U....QPPU
	defb 0a0h,0a8h,0a8h,0aah,051h,050h,050h,055h,0a0h,0a8h,0a8h,0aah,051h,050h,000h,055h	; 8a23  ....QPPU....QP.U
	defb 0a0h,0a8h,000h,0aah,051h,050h,050h,055h,0a0h,0a8h,0a8h,0aah,051h,050h,050h,055h	; 8a33  ....QPPU....QPPU
	defb 0a0h,0a8h,0a8h,0aah,051h,050h,050h,055h,0a0h,0a8h,0a8h,0aah,051h,050h,050h,055h	; 8a43  ....QPPU....QPPU
	defb 080h,020h,0a8h,02ah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8a53  . .*UUUU....UUUU
	defb 00ah,082h,0a0h,0a8h,015h,045h,051h,054h,00ah,082h,0a0h,0a8h,055h,055h,055h,055h	; 8a63  .....EQT....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 8a73  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8a83  ....UUUU....UUUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,07fh,055h,055h,055h	; 8a93  ....UUUU.....UUU
	defb 0a2h,0aah,0aah,0aah,063h,055h,055h,055h,0e3h,0ffh,0aah,0aah,000h,001h,055h,055h	; 8aa3  ....cUUU......UU
	defb 000h,071h,0fah,0bah,0e3h,08eh,045h,045h,0a3h,006h,002h,082h,062h,022h,011h,011h	; 8ab3  .q....EE....b"..
	defb 0a2h,022h,011h,011h,062h,022h,011h,011h,0a1h,004h,002h,082h,051h,08ch,045h,047h	; 8ac3  ."..b"......Q.EG
	defb 0b0h,0f8h,07ah,0bah,058h,040h,0d5h,05bh,0fch,041h,0ffh,0fah,096h,042h,002h,045h	; 8ad3  ..z.X@.[.A...B.E
	defb 0ffh,04ch,004h,09ah,055h,0ffh,0ffh,0fbh,0aah,0aah,0aah,0aah,055h,055h,055h,05fh	; 8ae3  .L..U.......UUU_
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8af3  ....UUUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 8b03  8888888888888888
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8b13  ....UUUU....UUUU
	defb 0aah,0aah,0abh,0fah,055h,055h,056h,02dh,0aah,0aah,0a8h,026h,055h,055h,050h,0e3h	; 8b23  ....UUV-...&UUP.
	defb 0aah,0aah,0b3h,0e1h,055h,055h,0f3h,000h,0aah,0abh,010h,001h,055h,056h,000h,0e3h	; 8b33  ....UU......UV..
	defb 0aah,0ach,083h,0e7h,055h,078h,0c3h,02fh,0abh,088h,080h,03eh,07ch,000h,010h,075h	; 8b43  ....Ux./...>|..u
	defb 080h,040h,011h,0eah,080h,0c0h,083h,0d5h,0f8h,088h,0c7h,0aah,078h,018h,09fh,055h	; 8b53  .@..........x..U
	defb 080h,008h,01eh,0aah,080h,088h,035h,055h,0f8h,080h,0eah,0aah,078h,0c3h,0d5h,055h	; 8b63  ......5U....x..U
	defb 080h,0cfh,0aah,0aah,080h,0ffh,055h,055h,0ffh,0fah,0aah,0aah,0ffh,055h,055h,055h	; 8b73  ......UU.....UUU
	defb 0aah,0aah,0aah,0aah,055h,055h,055h,055h,0aah,0aah,0aah,0aah,055h,055h,055h,055h	; 8b83  ....UUUU....UUUU
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 8b93  8888888888888888

; ======================================================================
; CODIGO 0x8ba3..0x8e73  (720 bytes)
; ======================================================================


pinta_la_calle:		; Las casillas que se ven, en la copia de la memoria
	ld hl,(08e74h)		;8ba3   ; la columna de la vista en el mapa
	ld a,(08e77h)		;8ba6   ; la linea del corredor en el mapa
	ld h,a			;8ba9   ; la linea del corredor en el mapa, a H
	ld (08e7fh),hl		;8baa   ; guarda la esquina de la vista
	push hl			;8bad   ; guarda HL, que saldra en DE
	ex de,hl			;8bae   ; HL pasa a DE: la esquina de la vista
	ld hl,(08e77h)		;8baf   ; la linea del corredor en el mapa
	res 0,l		;8bb2   ; quita el bit 0 de la linea del corredor en el mapa, byte bajo
	res 1,l		;8bb4   ; quita el bit 1 de la linea del corredor en el mapa, byte bajo
	add hl,hl			;8bb6   ; x 2: la linea del corredor en el mapa
	ld a,(08e74h)		;8bb7   ; la columna de la vista en el mapa
	and 01ch		;8bba   ; la columna de la vista en el mapa: solo los bits de 0x1C
	rrca			;8bbc   ; la columna de la vista en el mapa: gira a la derecha
	rrca			;8bbd   ; la columna de la vista en el mapa: gira a la derecha
	add a,l			;8bbe   ; HL + A, sin tocar otros registros: la linea del corredor en el mapa
	ld l,a			;8bbf   ; L, ya sumado
	adc a,h			;8bc0   ; el acarreo pasa a H
	sub l			;8bc1   ; sin contar L dos veces
	ld h,a			;8bc2   ; H, ya sumado: HL listo
	ld bc,0348bh		;8bc3
	add hl,bc			;8bc6   ; HL + 745 filas de ocho casillas
	push hl			;8bc7   ; guarda HL: hace falta para otra cosa (la columna de la vista en el mapa)
	ld a,(08e74h)		;8bc8   ; la columna de la vista en el mapa
	srl a		;8bcb   ; entre 4: la columna de la vista en el mapa
	srl a		;8bcd   ; entre 4: la columna de la vista en el mapa
	exx			;8bcf   ; cambia al otro juego de registros: la columna, byte alto
	ld b,a			;8bd0   ; la columna de la vista en el mapa, a B
	ld a,(08e75h)		;8bd1   ; la columna, byte alto
	rrca			;8bd4   ; los bits bajos, arriba: la columna, byte alto
	rrca			;8bd5   ; los bits bajos, arriba: la columna, byte alto
	and 0c0h		;8bd6   ; la columna, byte alto: solo los bits de 0xC0
	or b			;8bd8   ; la columna, byte alto, junto con la columna de la vista en el mapa
	ld b,a			;8bd9   ; la columna, byte alto, a B
	ld c,b			;8bda   ; la columna, byte alto, a C
	pop hl			;8bdb   ; HL otra vez, como en 0x8BC7
	pop de			;8bdc   ; DE, con lo que habia en HL
	push hl			;8bdd   ; guarda HL: se saca mas adelante, en otra parte
	exx			;8bde   ; vuelve a los de antes
	ex de,hl			;8bdf   ; HL pasa a DE, y al reves
	ld a,h			;8be0
	cpl			;8be1
	and 003h		;8be2   ; A: solo los bits de 3
	inc a			;8be4
	ld c,a			;8be5
	ld a,h			;8be6
	and 003h		;8be7   ; A: solo los bits de 3
	add a,a			;8be9   ; de doble en doble, hasta por 32
	add a,a			;8bea   ; de doble en doble, hasta por 32
	add a,a			;8beb   ; de doble en doble, hasta por 32
	add a,a			;8bec   ; de doble en doble, hasta por 32
	add a,a			;8bed   ; de doble en doble, hasta por 32
	ld b,a			;8bee
	ld de,09300h		;8bef
	call nz,fila_cortada_de_arriba		;8bf2   ; la que solo se ve a medias
	ld iy,pinta_la_calle_4		;8bf5   ; la rutina: sigue en pinta_la_calle
	exx			;8bf9   ; cambia al otro juego de registros
	push de			;8bfa   ; guarda DE, que saldra en HL
	exx			;8bfb   ; vuelve a los de antes: 6 vueltas
	pop hl			;8bfc   ; HL, con lo que habia en DE
	ld a,h			;8bfd
	and 003h		;8bfe   ; A: solo los bits de 3
	ld b,006h		;8c00   ; 6 vueltas
	jr z,pinta_la_calle_1		;8c02   ; si: adelante, a 0x8C05
	dec b			;8c04   ; 6 vueltas - 1
pinta_la_calle_1:
	ld a,l			;8c05
	and 003h		;8c06   ; A: solo los bits de 3
	ld c,005h		;8c08
	jr z,pinta_la_calle_2		;8c0a   ; si: adelante, a 0x8C0D
	inc c			;8c0c
pinta_la_calle_2:
	push bc			;8c0d   ; guarda BC mientras llama a busca_la_casilla
	exx			;8c0e   ; cambia al otro juego de registros
	ld c,b			;8c0f   ; 6 vueltas, a C
	push hl			;8c10   ; guarda HL mientras llama a busca_la_casilla
	exx			;8c11   ; vuelve a los de antes: HL, sus puntos, y IX, como se copia
	push de			;8c12   ; guarda DE, que saldra en HL
	ld b,c			;8c13   ; 6 vueltas, a B
pinta_la_calle_3:
	push bc			;8c14   ; guarda BC mientras llama a busca_la_casilla
	call busca_la_casilla		;8c15   ; HL, sus puntos, y IX, como se copia
	ld bc,0001ch		;8c18
	ld a,004h		;8c1b
	jp (ix)		;8c1d
pinta_la_calle_4:
	exx			;8c1f   ; cambia al otro juego de registros
	inc c			;8c20
	exx			;8c21   ; vuelve a los de antes
	pop bc			;8c22   ; BC otra vez, como en 0x8C14
	djnz pinta_la_calle_3		;8c23   ; repite desde 0x8C14, B vueltas: HL, sus puntos, y IX, como se copia
	pop hl			;8c25   ; HL, con lo que habia en DE
	ld bc,00380h		;8c26   ; 896: para sumarlo
	add hl,bc			;8c29   ; HL + 896
	ex de,hl			;8c2a   ; HL pasa a DE, y al reves
	exx			;8c2b   ; cambia al otro juego de registros
	pop hl			;8c2c   ; HL otra vez, como en 0x8C10
	push bc			;8c2d   ; guarda BC: hace falta para otra cosa
	ld bc,00008h		;8c2e   ; 8: para sumarlo
	add hl,bc			;8c31   ; HL + 8
	pop bc			;8c32   ; BC otra vez, como en 0x8C2D
	exx			;8c33   ; vuelve a los de antes
	pop bc			;8c34   ; BC otra vez, como en 0x8C0D
	djnz pinta_la_calle_2		;8c35   ; repite desde 0x8C0D, B vueltas
	exx			;8c37   ; cambia al otro juego de registros
	ld c,000h		;8c38
	ld a,d			;8c3a   ; 896, byte alto, a A
	exx			;8c3b   ; vuelve a los de antes: la que solo se ve a medias
	and 003h		;8c3c   ; 896, byte alto: solo los bits de 3
	ld c,a			;8c3e   ; 896, byte alto, a C
	ld b,000h		;8c3f
	call nz,fila_cortada_de_arriba		;8c41   ; la que solo se ve a medias
	jp pon_los_colores		;8c44   ; dieciseis por casilla, en la tabla de colores de la vista
fila_cortada_de_arriba:		; La que solo se ve a medias
	exx			;8c47   ; cambia al otro juego de registros: la rutina: sigue en fila_cortada_de_arriba
	push hl			;8c48   ; guarda HL mientras llama a busca_la_casilla
	ld c,b			;8c49
	exx			;8c4a   ; vuelve a los de antes: la rutina: sigue en fila_cortada_de_arriba
	ld iy,fila_cortada_de_arriba_2		;8c4b   ; la rutina: sigue en fila_cortada_de_arriba
	push de			;8c4f   ; guarda DE mientras llama a busca_la_casilla
	ld a,006h		;8c50
fila_cortada_de_arriba_1:
	push af			;8c52   ; guarda A y banderas mientras llama a busca_la_casilla
	push bc			;8c53   ; guarda BC mientras llama a busca_la_casilla
	call busca_la_casilla		;8c54   ; HL, sus puntos, y IX, como se copia
	ld a,c			;8c57
	jp (ix)		;8c58
fila_cortada_de_arriba_2:
	exx			;8c5a   ; cambia al otro juego de registros
	inc c			;8c5b
	exx			;8c5c   ; vuelve a los de antes
	pop bc			;8c5d   ; BC otra vez, como en 0x8C53
	pop af			;8c5e   ; A y banderas otra vez, como en 0x8C52
	dec a			;8c5f
	jp nz,fila_cortada_de_arriba_1		;8c60   ; no: atras, a 0x8C52: HL, sus puntos, y IX, como se copia
	pop de			;8c63   ; DE otra vez, como en 0x8C4F
	ld a,c			;8c64
	add a,a			;8c65   ; de doble en doble, hasta por 4
	add a,a			;8c66   ; de doble en doble, hasta por 4
	ld c,a			;8c67
	add a,a			;8c68   ; de doble en doble, hasta por 2
	ld b,a			;8c69
	add a,a			;8c6a   ; de doble en doble, hasta por 2
	add a,b			;8c6b
	add a,c			;8c6c
	ld l,a			;8c6d
	ld h,000h		;8c6e   ; H a cero, para multiplicar solo L
	add hl,hl			;8c70   ; HL x 2, y quedan 2
	add hl,hl			;8c71   ; HL x 2, y quedan 1
	add hl,hl			;8c72   ; HL x 2, y ya esta
	add hl,de			;8c73   ; HL + DE
	ex de,hl			;8c74   ; HL pasa a DE, y al reves
	exx			;8c75   ; cambia al otro juego de registros
	pop hl			;8c76   ; HL otra vez, como en 0x8C48
	push bc			;8c77   ; guarda BC: hace falta para otra cosa
	ld bc,00008h		;8c78   ; 8: para sumarlo
	add hl,bc			;8c7b   ; HL + 8
	pop bc			;8c7c   ; BC otra vez, como en 0x8C77
	exx			;8c7d   ; vuelve a los de antes
	ret			;8c7e   ; fin de fila_cortada_de_arriba
copia_una_casilla:		; 32 por 32 puntos
	push de			;8c7f   ; guarda DE: hace falta para otra cosa
	ex af,af'			;8c80   ; guarda A en el otro juego
	ld a,l			;8c81
	add a,b			;8c82
	ld l,a			;8c83
	ld a,h			;8c84
	adc a,000h		;8c85   ; A + 0, con el acarreo
	ld h,a			;8c87
	ex af,af'			;8c88   ; recupera el A guardado
	ld bc,00018h		;8c89
copia_una_casilla_1:
	ex af,af'			;8c8c   ; guarda A en el otro juego
	ld a,c			;8c8d
	ldi		;8c8e   ; copia un byte
	ldi		;8c90   ; copia un byte
	ldi		;8c92   ; copia un byte
	ldi		;8c94   ; copia un byte
	ld c,a			;8c96
	ex de,hl			;8c97   ; HL pasa a DE, y al reves
	add hl,bc			;8c98   ; HL + BC
	ex de,hl			;8c99   ; HL pasa a DE, y al reves
	ldi		;8c9a   ; copia un byte
	ldi		;8c9c   ; copia un byte
	ldi		;8c9e   ; copia un byte
	ldi		;8ca0   ; copia un byte
	ld c,a			;8ca2
	ex de,hl			;8ca3   ; HL pasa a DE, y al reves
	add hl,bc			;8ca4   ; HL + BC
	ex de,hl			;8ca5   ; HL pasa a DE, y al reves
	ldi		;8ca6   ; copia un byte
	ldi		;8ca8   ; copia un byte
	ldi		;8caa   ; copia un byte
	ldi		;8cac   ; copia un byte
	ld c,a			;8cae
	ex de,hl			;8caf   ; HL pasa a DE, y al reves
	add hl,bc			;8cb0   ; HL + BC
	ex de,hl			;8cb1   ; HL pasa a DE, y al reves
	ldi		;8cb2   ; copia un byte
	ldi		;8cb4   ; copia un byte
	ldi		;8cb6   ; copia un byte
	ldi		;8cb8   ; copia un byte
	ld c,a			;8cba
	ex de,hl			;8cbb   ; HL pasa a DE, y al reves
	add hl,bc			;8cbc   ; HL + BC
	ex de,hl			;8cbd   ; HL pasa a DE, y al reves
	ldi		;8cbe   ; copia un byte
	ldi		;8cc0   ; copia un byte
	ldi		;8cc2   ; copia un byte
	ldi		;8cc4   ; copia un byte
	ld c,a			;8cc6
	ex de,hl			;8cc7   ; HL pasa a DE, y al reves
	add hl,bc			;8cc8   ; HL + BC
	ex de,hl			;8cc9   ; HL pasa a DE, y al reves
	ldi		;8cca   ; copia un byte
	ldi		;8ccc   ; copia un byte
	ldi		;8cce   ; copia un byte
	ldi		;8cd0   ; copia un byte
	ld c,a			;8cd2
	ex de,hl			;8cd3   ; HL pasa a DE, y al reves
	add hl,bc			;8cd4   ; HL + BC
	ex de,hl			;8cd5   ; HL pasa a DE, y al reves
	ldi		;8cd6   ; copia un byte
	ldi		;8cd8   ; copia un byte
	ldi		;8cda   ; copia un byte
	ldi		;8cdc   ; copia un byte
	ld c,a			;8cde
	ex de,hl			;8cdf   ; HL pasa a DE, y al reves
	add hl,bc			;8ce0   ; HL + BC
	ex de,hl			;8ce1   ; HL pasa a DE, y al reves
	ldi		;8ce2   ; copia un byte
	ldi		;8ce4   ; copia un byte
	ldi		;8ce6   ; copia un byte
	ldi		;8ce8   ; copia un byte
	ld c,a			;8cea
	ex de,hl			;8ceb   ; HL pasa a DE, y al reves
	add hl,bc			;8cec   ; HL + BC
	ex de,hl			;8ced   ; HL pasa a DE, y al reves
	ex af,af'			;8cee   ; recupera el A guardado
	dec a			;8cef
	jr nz,copia_una_casilla_1		;8cf0   ; no: atras, a 0x8C8C
	pop de			;8cf2   ; DE otra vez, como en 0x8C7F
	inc de			;8cf3   ; DE al byte siguiente, para la proxima
	inc de			;8cf4   ; DE al byte siguiente, para la proxima
	inc de			;8cf5   ; DE al byte siguiente, para la proxima
	inc de			;8cf6   ; DE al byte siguiente, para la proxima
	jp (iy)		;8cf7
copia_una_del_reves:		; De abajo arriba
	push bc			;8cf9   ; guarda BC: hace falta para otra cosa
	ld bc,0ffefh		;8cfa   ; 17 menos, al sumarlo
	add hl,bc			;8cfd   ; HL + 17 menos, al sumarlo
	pop bc			;8cfe   ; BC otra vez, como en 0x8CF9
	inc de			;8cff   ; DE al byte siguiente, para la proxima
	inc de			;8d00   ; DE al byte siguiente, para la proxima
	inc de			;8d01   ; DE al byte siguiente, para la proxima
	push de			;8d02   ; guarda DE: hace falta para otra cosa
	ex af,af'			;8d03   ; guarda A en el otro juego
	ld a,l			;8d04   ; 17 menos, al sumarlo, byte bajo, a A
	and a			;8d05   ; mira si A es cero
	sbc a,b			;8d06
	ld l,a			;8d07
	ld a,h			;8d08
	sbc a,000h		;8d09   ; A - 0, con el acarreo
	ld h,a			;8d0b
	ex af,af'			;8d0c   ; recupera el A guardado
	ld bc,00020h		;8d0d
copia_una_del_reves_1:
	ex af,af'			;8d10   ; guarda A en el otro juego
	ld a,c			;8d11
	ldd		;8d12
	ldd		;8d14
	ldd		;8d16
	ldd		;8d18
	ld c,a			;8d1a
	ex de,hl			;8d1b   ; HL pasa a DE, y al reves
	add hl,bc			;8d1c   ; HL + BC
	ex de,hl			;8d1d   ; HL pasa a DE, y al reves
	ldd		;8d1e
	ldd		;8d20
	ldd		;8d22
	ldd		;8d24
	ld c,a			;8d26
	ex de,hl			;8d27   ; HL pasa a DE, y al reves
	add hl,bc			;8d28   ; HL + BC
	ex de,hl			;8d29   ; HL pasa a DE, y al reves
	ldd		;8d2a
	ldd		;8d2c
	ldd		;8d2e
	ldd		;8d30
	ld c,a			;8d32
	ex de,hl			;8d33   ; HL pasa a DE, y al reves
	add hl,bc			;8d34   ; HL + BC
	ex de,hl			;8d35   ; HL pasa a DE, y al reves
	ldd		;8d36
	ldd		;8d38
	ldd		;8d3a
	ldd		;8d3c
	ld c,a			;8d3e
	ex de,hl			;8d3f   ; HL pasa a DE, y al reves
	add hl,bc			;8d40   ; HL + BC
	ex de,hl			;8d41   ; HL pasa a DE, y al reves
	ldd		;8d42
	ldd		;8d44
	ldd		;8d46
	ldd		;8d48
	ld c,a			;8d4a
	ex de,hl			;8d4b   ; HL pasa a DE, y al reves
	add hl,bc			;8d4c   ; HL + BC
	ex de,hl			;8d4d   ; HL pasa a DE, y al reves
	ldd		;8d4e
	ldd		;8d50
	ldd		;8d52
	ldd		;8d54
	ld c,a			;8d56
	ex de,hl			;8d57   ; HL pasa a DE, y al reves
	add hl,bc			;8d58   ; HL + BC
	ex de,hl			;8d59   ; HL pasa a DE, y al reves
	ldd		;8d5a
	ldd		;8d5c
	ldd		;8d5e
	ldd		;8d60
	ld c,a			;8d62
	ex de,hl			;8d63   ; HL pasa a DE, y al reves
	add hl,bc			;8d64   ; HL + BC
	ex de,hl			;8d65   ; HL pasa a DE, y al reves
	ldd		;8d66
	ldd		;8d68
	ldd		;8d6a
	ldd		;8d6c
	ld c,a			;8d6e
	ex de,hl			;8d6f   ; HL pasa a DE, y al reves
	add hl,bc			;8d70   ; HL + BC
	ex de,hl			;8d71   ; HL pasa a DE, y al reves
	ex af,af'			;8d72   ; recupera el A guardado
	dec a			;8d73
	jp nz,copia_una_del_reves_1		;8d74   ; no: atras, a 0x8D10
	pop de			;8d77   ; DE otra vez, como en 0x8D02
	inc de			;8d78   ; DE al byte siguiente, para la proxima
	jp (iy)		;8d79
busca_la_casilla:		; HL, sus puntos, y IX, como se copia
	push bc			;8d7b   ; guarda BC: hace falta para otra cosa
	exx			;8d7c   ; cambia al otro juego de registros
	push hl			;8d7d   ; guarda HL: hace falta para otra cosa
	inc hl			;8d7e   ; HL al byte siguiente, para la proxima
	ld a,c			;8d7f
	exx			;8d80   ; vuelve a los de antes
	pop hl			;8d81   ; HL otra vez, como en 0x8D7D
	ld b,(hl)			;8d82
	ld a,b			;8d83
	and 07fh		;8d84   ; A: solo los bits de 0x7F
	bit 7,b		;8d86   ; bit 7 de B?
	ld ix,copia_una_casilla		;8d88   ; la rutina: 32 por 32 puntos
	jr z,busca_la_casilla_1		;8d8c   ; si: adelante, a 0x8D93
	inc a			;8d8e
	ld ix,copia_una_del_reves		;8d8f   ; la rutina: de abajo arriba
busca_la_casilla_1:
	ld c,000h		;8d93
	ld l,a			;8d95
	srl a		;8d96   ; A: entre 2
	rr c		;8d98   ; C: a la derecha, con el acarreo
	ld b,a			;8d9a
	ld h,000h		;8d9b   ; H a cero, para multiplicar solo L
	add hl,hl			;8d9d   ; HL x 2, y quedan 3
	add hl,hl			;8d9e   ; HL x 2, y quedan 2
	add hl,hl			;8d9f   ; HL x 2, y quedan 1
	add hl,hl			;8da0   ; HL x 2, y ya esta
	add hl,bc			;8da1   ; HL + BC
	ld bc,06713h		;8da2
	add hl,bc			;8da5   ; HL + sesenta y cinco
	pop bc			;8da6   ; BC otra vez, como en 0x8D7B
	ret			;8da7   ; fin de busca_la_casilla
pon_los_colores:		; Dieciseis por casilla, en la tabla de colores de la vista
	exx			;8da8   ; cambia al otro juego de registros: lo que habia en la memoria al grabar la cinta
	pop hl			;8da9   ; saca HL, que se guardo antes de llegar aqui
	exx			;8daa   ; vuelve a los de antes: lo que habia en la memoria al grabar la cinta
	ld de,08fb9h		;8dab   ; lo que habia en la memoria al grabar la cinta
	ld bc,00706h		;8dae
pon_los_colores_1:
	push bc			;8db1   ; guarda BC: hace falta para otra cosa
	exx			;8db2   ; cambia al otro juego de registros
	ld c,b			;8db3
	push hl			;8db4   ; guarda HL: hace falta para otra cosa
	exx			;8db5   ; vuelve a los de antes
	push de			;8db6   ; guarda DE, que saldra en HL
	ld b,c			;8db7
pon_los_colores_2:
	push bc			;8db8   ; guarda BC: hace falta para otra cosa
	exx			;8db9   ; cambia al otro juego de registros
	push hl			;8dba   ; guarda HL: hace falta para otra cosa
	inc hl			;8dbb   ; HL al byte siguiente, que es el que toca
	exx			;8dbc   ; vuelve a los de antes
	pop hl			;8dbd   ; HL otra vez, como en 0x8DBA
	ld b,(hl)			;8dbe
	ld a,b			;8dbf
	ex af,af'			;8dc0   ; guarda A en el otro juego
	ld a,b			;8dc1
	and 07fh		;8dc2   ; A: solo los bits de 0x7F
	ld c,000h		;8dc4
	ld l,a			;8dc6
	srl a		;8dc7   ; A: entre 2
	rr c		;8dc9   ; C: a la derecha, con el acarreo
	ld b,a			;8dcb
	ld h,000h		;8dcc   ; H a cero, para multiplicar solo L
	add hl,hl			;8dce   ; HL x 2, y quedan 3
	add hl,hl			;8dcf   ; HL x 2, y quedan 2
	add hl,hl			;8dd0   ; HL x 2, y quedan 1
	add hl,hl			;8dd1   ; HL x 2, y ya esta
	add hl,bc			;8dd2   ; HL + BC
	ex af,af'			;8dd3   ; recupera el A guardado
	bit 7,a		;8dd4   ; bit 7 de A?
	jr z,pon_los_colores_3		;8dd6   ; no: adelante, a 0x8E18
	ld bc,067a2h		;8dd8   ; 26530: para sumarlo
	add hl,bc			;8ddb   ; HL + 26530
	inc de			;8ddc   ; DE al byte siguiente, para la proxima
	inc de			;8ddd   ; DE al byte siguiente, para la proxima
	inc de			;8dde   ; DE al byte siguiente, para la proxima
	push de			;8ddf   ; guarda DE: hace falta para otra cosa
	ld bc,00020h		;8de0
	ld a,c			;8de3
	ldd		;8de4
	ldd		;8de6
	ldd		;8de8
	ldd		;8dea
	ld c,a			;8dec
	ex de,hl			;8ded   ; HL pasa a DE, y al reves
	add hl,bc			;8dee   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8def   ; HL pasa a DE, y al reves
	ldd		;8df0
	ldd		;8df2
	ldd		;8df4
	ldd		;8df6
	ld c,a			;8df8
	ex de,hl			;8df9   ; HL pasa a DE, y al reves
	add hl,bc			;8dfa   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8dfb   ; HL pasa a DE, y al reves
	ldd		;8dfc
	ldd		;8dfe
	ldd		;8e00
	ldd		;8e02
	ld c,a			;8e04
	ex de,hl			;8e05   ; HL pasa a DE, y al reves
	add hl,bc			;8e06   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8e07   ; HL pasa a DE, y al reves
	ldd		;8e08
	ldd		;8e0a
	ldd		;8e0c
	ldd		;8e0e
	ld c,a			;8e10
	ex de,hl			;8e11   ; HL pasa a DE, y al reves
	add hl,bc			;8e12   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8e13   ; HL pasa a DE, y al reves
	pop de			;8e14   ; DE otra vez, como en 0x8DDF
	inc de			;8e15   ; DE al byte siguiente, para la proxima
	jr pon_los_colores_4		;8e16   ; adelante, a 0x8E56
pon_los_colores_3:
	ld bc,06793h		;8e18   ; 26515: para sumarlo
	add hl,bc			;8e1b   ; HL + 26515
	push de			;8e1c   ; guarda DE: hace falta para otra cosa
	ld bc,00018h		;8e1d
	ld a,c			;8e20
	ldi		;8e21   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e23   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e25   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e27   ; copia un byte de 26515 a lo que habia en la memoria al
	ld c,a			;8e29
	ex de,hl			;8e2a   ; HL pasa a DE, y al reves
	add hl,bc			;8e2b   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8e2c   ; HL pasa a DE, y al reves
	ldi		;8e2d   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e2f   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e31   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e33   ; copia un byte de 26515 a lo que habia en la memoria al
	ld c,a			;8e35
	ex de,hl			;8e36   ; HL pasa a DE, y al reves
	add hl,bc			;8e37   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8e38   ; HL pasa a DE, y al reves
	ldi		;8e39   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e3b   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e3d   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e3f   ; copia un byte de 26515 a lo que habia en la memoria al
	ld c,a			;8e41
	ex de,hl			;8e42   ; HL pasa a DE, y al reves
	add hl,bc			;8e43   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8e44   ; HL pasa a DE, y al reves
	ldi		;8e45   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e47   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e49   ; copia un byte de 26515 a lo que habia en la memoria al
	ldi		;8e4b   ; copia un byte de 26515 a lo que habia en la memoria al
	ld c,a			;8e4d
	ex de,hl			;8e4e   ; HL pasa a DE, y al reves
	add hl,bc			;8e4f   ; lo que habia en la memoria al grabar la + BC
	ex de,hl			;8e50   ; HL pasa a DE, y al reves
	pop de			;8e51   ; DE otra vez, como en 0x8E1C
	inc de			;8e52   ; DE al byte siguiente, para la proxima
	inc de			;8e53   ; DE al byte siguiente, para la proxima
	inc de			;8e54   ; DE al byte siguiente, para la proxima
	inc de			;8e55   ; DE al byte siguiente, para la proxima
pon_los_colores_4:
	exx			;8e56   ; cambia al otro juego de registros
	inc c			;8e57
	exx			;8e58   ; vuelve a los de antes
	pop bc			;8e59   ; BC otra vez, como en 0x8DB8
	dec b			;8e5a
	jp nz,pon_los_colores_2		;8e5b   ; no: atras, a 0x8DB8
	pop hl			;8e5e   ; HL, con lo que habia en DE
	ld bc,00070h		;8e5f   ; 112: para sumarlo
	add hl,bc			;8e62   ; HL + 112
	ex de,hl			;8e63   ; HL pasa a DE, y al reves
	exx			;8e64   ; cambia al otro juego de registros
	pop hl			;8e65   ; HL otra vez, como en 0x8DB4
	push bc			;8e66   ; guarda BC: hace falta para otra cosa
	ld bc,00008h		;8e67   ; 8: para sumarlo
	add hl,bc			;8e6a   ; HL + 8
	pop bc			;8e6b   ; BC otra vez, como en 0x8E66
	exx			;8e6c   ; vuelve a los de antes
	pop bc			;8e6d   ; BC otra vez, como en 0x8DB1
	dec b			;8e6e
	jp nz,pon_los_colores_1		;8e6f   ; no: atras, a 0x8DB1
	ret			;8e72   ; fin de pon_los_colores

; ----------------------------------------------------------------------
; DATOS sitio_en_el_mapa: La columna, la linea y la esquina de la vista, ahora
;   y en la vuelta siguiente
;   0x8e73..0x8e81  (14 bytes)
DATA_sitio_en_el_mapa:
	defb 000h,010h,000h,000h,000h,008h,000h,010h,000h,000h,000h,008h,000h,000h	; 8e73  ..............

; ======================================================================
; CODIGO 0x8e81..0x8e8e  (13 bytes)
; ======================================================================


espera_a_la_pantalla:		; Avisa de que la vista esta hecha y espera a que la interrupcion la ensenie
	ld a,001h		;8e81   ; 1, para si la vista esta hecha
	ld (08e8eh),a		;8e83   ; guarda si la vista esta hecha
	ei			;8e86   ; vuelven las interrupciones, y con ellas los relojes
espera_a_la_pantalla_1:
	ld a,(08e8eh)		;8e87   ; si la vista esta hecha
	and a			;8e8a   ; es cero? (si la vista esta hecha)
	jr nz,espera_a_la_pantalla_1		;8e8b   ; no: atras, a 0x8E87: si la vista esta hecha
	ret			;8e8d   ; fin de espera_a_la_pantalla

; ----------------------------------------------------------------------
; DATOS var_8E8E: Si la vista esta hecha
;   0x8e8e..0x8e8f  (1 bytes)
DATA_var_8E8E:
	defb 000h	; 8e8e

; ======================================================================
; CODIGO 0x8e8f..0x8fb9  (298 bytes)
; ======================================================================


vista_a_la_vram:		; Tres tercios
	call corredor_de_amarillo		;8e8f   ; casillas de alrededor, si eran blancas
	ld hl,(08e7fh)		;8e92   ; la esquina de la vista
	ld a,l			;8e95   ; la esquina de la vista, byte bajo, a A
	and 003h		;8e96   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;8e98   ; la esquina de la vista, byte bajo, a B
	ld a,h			;8e99   ; la esquina de la vista, byte alto, a A
	and 003h		;8e9a   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;8e9c   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;8e9d   ; y otra vez por dos
	ld c,a			;8e9e   ; sigue la cuenta del sitio en la tabla
	add a,a			;8e9f   ; por dos: es el calculo de un sitio en una tabla
	ld e,a			;8ea0   ; sigue la cuenta del sitio en la tabla
	add a,a			;8ea1   ; por dos: es el calculo de un sitio en una tabla
	add a,c			;8ea2   ; y se le suma C, para llegar al sitio
	add a,e			;8ea3   ; y se le suma E, para llegar al sitio
	add a,b			;8ea4   ; y se le suma B, para llegar al sitio
	exx			;8ea5   ; cambia al otro juego de registros: lo que habia en la memoria al grabar la cinta
	ld hl,08fb9h		;8ea6   ; lo que habia en la memoria al grabar la cinta
	add a,l			;8ea9   ; y se le suma L, para llegar al sitio
	ld l,a			;8eaa   ; sigue la cuenta del sitio en la tabla
	ld a,h			;8eab
	adc a,000h		;8eac   ; A + 0, con el acarreo
	ld h,a			;8eae
	ld bc,001e0h		;8eaf
	exx			;8eb2   ; vuelve a los de antes
	ld a,b			;8eb3
	ld hl,09300h		;8eb4
	add a,l			;8eb7
	ld l,a			;8eb8
	inc hl			;8eb9   ; HL al byte siguiente, para la proxima
	inc hl			;8eba   ; HL al byte siguiente, para la proxima
	exx			;8ebb   ; cambia al otro juego de registros
	inc hl			;8ebc   ; HL al byte siguiente, para la proxima
	inc hl			;8ebd   ; HL al byte siguiente, para la proxima
	exx			;8ebe   ; vuelve a los de antes
	push hl			;8ebf   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;8ec0   ; cambia al otro juego de registros
	push hl			;8ec1   ; guarda HL mientras llama a una_columna_de_casillas
	ld de,02080h		;8ec2
	exx			;8ec5   ; vuelve a los de antes: ocho lineas de puntos y luego el color
	ld b,012h		;8ec6
	ld de,00080h		;8ec8
	call una_columna_de_casillas		;8ecb   ; ocho lineas de puntos y luego el color
	exx			;8ece   ; cambia al otro juego de registros
	pop hl			;8ecf   ; HL otra vez, como en 0x8EC1
	ld de,000e0h		;8ed0   ; 224: para sumarlo
	add hl,de			;8ed3   ; HL + 224
	ld de,02880h		;8ed4   ; 10368: para sumarlo
	exx			;8ed7   ; vuelve a los de antes
	ld b,012h		;8ed8
	pop hl			;8eda   ; HL otra vez, como en 0x8EBF
	ld de,00700h		;8edb   ; 1792: para sumarlo
	add hl,de			;8ede   ; HL + 1792
	ld de,00880h		;8edf
	push hl			;8ee2   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;8ee3   ; cambia al otro juego de registros: ocho lineas de puntos y luego el color
	push hl			;8ee4   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;8ee5   ; vuelve a los de antes: ocho lineas de puntos y luego el color
	call una_columna_de_casillas		;8ee6   ; ocho lineas de puntos y luego el color
	exx			;8ee9   ; cambia al otro juego de registros
	pop hl			;8eea   ; HL otra vez, como en 0x8EE4
	ld de,000e0h		;8eeb   ; 224: para sumarlo
	add hl,de			;8eee   ; HL + 224
	ld de,03080h		;8eef   ; 12416: para sumarlo
	exx			;8ef2   ; vuelve a los de antes
	ld b,012h		;8ef3
	pop hl			;8ef5   ; HL otra vez: ocho lineas de puntos y luego el color
	ld de,00700h		;8ef6   ; 1792: para sumarlo
	add hl,de			;8ef9   ; HL + 1792
	ld de,01080h		;8efa
	call una_columna_de_casillas		;8efd   ; ocho lineas de puntos y luego el color
	ret			;8f00   ; fin de vista_a_la_vram
una_columna_de_casillas:		; Ocho lineas de puntos y luego el color
	push bc			;8f01   ; guarda BC: se saca mas adelante, en otra parte
	push de			;8f02   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;8f03   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;8f04   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;8f05   ; HL, la direccion de la VRAM
	ex de,hl			;8f08   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,0001ch		;8f09   ; 28: para sumarlo
	ld a,008h		;8f0c
una_columna_de_casillas_1:
	ex af,af'			;8f0e   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;8f0f   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f10   ; a la VRAM
	add hl,bc			;8f12   ; HL + 28
	ld a,(hl)			;8f13   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f14   ; a la VRAM
	add hl,bc			;8f16   ; 28 + 28
	ld a,(hl)			;8f17   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f18   ; a la VRAM
	add hl,bc			;8f1a   ; 28 + 28
	ld a,(hl)			;8f1b   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f1c   ; a la VRAM
	add hl,bc			;8f1e   ; 28 + 28
	ld a,(hl)			;8f1f   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f20   ; a la VRAM
	add hl,bc			;8f22   ; 28 + 28
	ld a,(hl)			;8f23   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f24   ; a la VRAM
	add hl,bc			;8f26   ; 28 + 28
	ld a,(hl)			;8f27   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f28   ; a la VRAM
	add hl,bc			;8f2a   ; 28 + 28
	ld a,(hl)			;8f2b   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f2c   ; a la VRAM
	add hl,bc			;8f2e   ; 28 + 28
	ex af,af'			;8f2f   ; recupera el A guardado
	dec a			;8f30
	jp nz,una_columna_de_casillas_1		;8f31   ; no: atras, a 0x8F0E: a la VRAM
	exx			;8f34   ; cambia al otro juego de registros
	push de			;8f35   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;8f36   ; guarda HL: se saca mas adelante, en otra parte
	ld a,008h		;8f37
	jp mira_si_cambia_el_color		;8f39   ; compara con lo que hay en la VRAM
cambia_el_color:		; Ocho lineas iguales
	ex de,hl			;8f3c   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;8f3d   ; HL, la direccion de la VRAM
	ex de,hl			;8f40   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;8f41   ; guarda A en el otro juego
	ld d,019h		;8f42
	ld bc,0001ch		;8f44   ; 28: para sumarlo
cambia_el_color_1:
	ex af,af'			;8f47   ; recupera el A guardado
	ld e,(hl)			;8f48
	add hl,bc			;8f49   ; HL + 28
	ld a,(de)			;8f4a   ; lee el byte que toca: a la VRAM
	out (098h),a		;8f4b   ; a la VRAM
	nop			;8f4d
	nop			;8f4e
	nop			;8f4f
	out (098h),a		;8f50   ; a la VRAM
	nop			;8f52
	nop			;8f53
	nop			;8f54
	out (098h),a		;8f55   ; a la VRAM
	nop			;8f57
	nop			;8f58
	nop			;8f59
	out (098h),a		;8f5a   ; a la VRAM
	nop			;8f5c
	nop			;8f5d
	nop			;8f5e
	out (098h),a		;8f5f   ; a la VRAM
	nop			;8f61
	nop			;8f62
	nop			;8f63
	out (098h),a		;8f64   ; a la VRAM
	nop			;8f66
	nop			;8f67
	nop			;8f68
	out (098h),a		;8f69   ; a la VRAM
	nop			;8f6b
	nop			;8f6c
	nop			;8f6d
	out (098h),a		;8f6e   ; a la VRAM
	nop			;8f70
	nop			;8f71
	nop			;8f72
	ex af,af'			;8f73   ; guarda A en el otro juego
	dec a			;8f74
	jp nz,cambia_el_color_1		;8f75   ; no: atras, a 0x8F47: a la VRAM
casilla_de_la_derecha:		; 64 bytes mas alla en la VRAM
	pop de			;8f78   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;8f79   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;8f7a   ; 64: para sumarlo
	add hl,bc			;8f7d   ; HL + 64
	ex de,hl			;8f7e   ; HL pasa a DE, y al reves
	inc hl			;8f7f   ; HL al byte siguiente, para la proxima
	exx			;8f80   ; cambia al otro juego de registros
	pop de			;8f81   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;8f82   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;8f83   ; 64: para sumarlo
	add hl,bc			;8f86   ; HL + 64
	ex de,hl			;8f87   ; HL pasa a DE, y al reves
	inc hl			;8f88   ; HL al byte siguiente, para la proxima
	pop bc			;8f89   ; saca BC, que se guardo antes de llegar aqui
	dec b			;8f8a
	jp nz,una_columna_de_casillas		;8f8b   ; no: ocho lineas de puntos y luego el color
	ret			;8f8e   ; fin de casilla_de_la_derecha
mira_si_cambia_el_color:		; Compara con lo que hay en la VRAM; ver la nota
	ld b,000h		;8f8f
mira_si_cambia_el_color_1:
	ex af,af'			;8f91   ; guarda A en el otro juego: al VDP
	push hl			;8f92   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;8f93   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8f94   ; al VDP
	ld a,d			;8f96   ; la direccion de la VRAM, byte alto
	out (099h),a		;8f97   ; al VDP
	push hl			;8f99   ; HL pasa a HL
	pop hl			;8f9a   ; y ya esta en HL
	ld l,(hl)			;8f9b   ; el color que toca en esta casilla
	ld h,000h		;8f9c   ; aqui tendria que ir 0x19, la pagina de la tabla de colores: con 0 compara con la memoria vacia del principio
	in a,(098h)		;8f9e   ; el color que tiene ahora en la VRAM
	cp (hl)			;8fa0   ; sale distinto casi siempre, y se vuelve a escribir todo
	jp nz,mira_si_cambia_el_color_2		;8fa1   ; no: adelante, a 0x8FB5
	ex de,hl			;8fa4   ; HL pasa a DE, y al reves
	ld c,008h		;8fa5
	add hl,bc			;8fa7   ; HL + BC
	ex de,hl			;8fa8   ; HL pasa a DE, y al reves
	pop hl			;8fa9   ; HL otra vez, como en 0x8F92
	ld c,01ch		;8faa
	add hl,bc			;8fac   ; HL + BC
	ex af,af'			;8fad   ; recupera el A guardado
	dec a			;8fae
	jp nz,mira_si_cambia_el_color_1		;8faf   ; no: atras, a 0x8F91: al VDP
	jp casilla_de_la_derecha		;8fb2   ; 64 bytes mas alla en la VRAM
mira_si_cambia_el_color_2:
	pop hl			;8fb5   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;8fb6   ; ocho lineas iguales

; ----------------------------------------------------------------------
; DATOS resto_8FB9: Lo que habia en la memoria al grabar la cinta
;   0x8fb9..0x901c  (99 bytes)
DATA_resto_8FB9:
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 8fb9  ((((((((((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 8fc9  ((((((((((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 8fd9  ((((((((((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 8fe9  ((((((((((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 8ff9  ((((((((((((((((
	defb 028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h,028h	; 9009  ((((((((((((((((
	defb 028h,028h,028h	; 9019
