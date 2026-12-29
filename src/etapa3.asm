; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - bajada de puertos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x01060


; ======================================================================
; CODIGO 0x1060..0x10bc  (92 bytes)
; ======================================================================


entra:		; Aqui salta el que lee la cinta
	jp prepara_la_etapa		;1060   ; tambien abre el enlace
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
	cp 004h		;1097   ; el numero de etapa que se ha leido: 4?
	jr nz,lee_la_etapa		;1099   ; no: se ejecuta en 0xFF00
	ld ix,entra		;109b   ; los primeros 16 KB, encima del menu
	ld de,04000h		;109f
	ld a,0ffh		;10a2
	scf			;10a4   ; acarreo: lee_la_etapa dice que no
	call 00562h		;10a5   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,lee_la_etapa		;10a8   ; no: se ejecuta en 0xFF00
	ld de,03fbch		;10aa   ; y lo que quede: cada etapa mide lo suyo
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
; CODIGO 0x10f9..0x114c  (83 bytes)
; ======================================================================


pon_la_interrupcion:		; En 0x0038
	xor a			;10f9   ; A a cero, para si los relojes estan en marcha
	ld (01641h),a		;10fa   ; guarda si los relojes estan en marcha
	ld a,0c3h		;10fd
	ld hl,interrupcion		;10ff   ; la rutina: ensenia la vista cuando esta hecha y mueve los relojes
	ld (00038h),a		;1102
	ld (00039h),hl		;1105
	im 1		;1108
	ei			;110a   ; vuelven las interrupciones, y con ellas los relojes
	ret			;110b   ; fin de pon_la_interrupcion
interrupcion:		; Ensenia la vista cuando esta hecha y mueve los relojes
	di			;110c   ; sin interrupciones mientras: al VDP
	push af			;110d   ; guarda A y banderas mientras llama a mira_el_enlace y ensenia_si_toca
	in a,(099h)		;110e   ; al VDP
	and a			;1110   ; es cero? (al VDP)
	jp p,interrupcion_1		;1111   ; segun el signo, adelante
	push hl			;1114   ; guarda HL mientras llama a mira_el_enlace y ensenia_si_toca
	push de			;1115   ; guarda DE mientras llama a mira_el_enlace y ensenia_si_toca
	push bc			;1116   ; guarda BC mientras llama a mira_el_enlace y ensenia_si_toca
	exx			;1117   ; cambia al otro juego de registros
	ex af,af'			;1118   ; guarda A en el otro juego
	push af			;1119   ; guarda A y banderas mientras llama a mira_el_enlace y ensenia_si_toca
	push hl			;111a   ; guarda HL mientras llama a mira_el_enlace y ensenia_si_toca
	push de			;111b   ; guarda DE mientras llama a mira_el_enlace y ensenia_si_toca
	push bc			;111c   ; guarda BC mientras llama a mira_el_enlace y ensenia_si_toca
	push ix		;111d   ; guarda IX mientras llama a mira_el_enlace y ensenia_si_toca
	push iy		;111f   ; guarda IY mientras llama a mira_el_enlace y ensenia_si_toca
	ld hl,(0159bh)		;1121   ; la pila de la interrupcion: encima, por donde iba el programa
	ld a,(hl)			;1124   ; lee la pila de la interrupcion, que aqui nadie apunta
	inc hl			;1125   ; HL al byte siguiente de la pila de la interrupcion
	ld h,(hl)			;1126   ; H, de la pila de la interrupcion, que aqui nadie apunta
	ld l,a			;1127   ; la pila de la interrupcion, que aqui nadie apunta, a L
	call mira_el_enlace		;1128   ; la escucha del cable, cincuenta veces por segundo
	call ensenia_si_toca		;112b   ; si la vista nueva esta lista, a la pantalla
	call mueve_los_relojes		;112e   ; el parcial y el total, si la carrera esta en marcha
	pop iy		;1131   ; IY otra vez, como en 0x111F
	pop ix		;1133   ; IX otra vez, como en 0x111D
	pop bc			;1135   ; BC otra vez, como en 0x111C
	pop de			;1136   ; DE otra vez, como en 0x111B
	pop hl			;1137   ; HL otra vez, como en 0x111A
	pop af			;1138   ; A y banderas otra vez, como en 0x1119
	ex af,af'			;1139   ; recupera el A guardado
	exx			;113a   ; vuelve a los de antes: al VDP
	pop bc			;113b   ; BC otra vez: al VDP
	pop de			;113c   ; DE otra vez: al VDP
	pop hl			;113d   ; HL otra vez: al VDP
	in a,(099h)		;113e   ; al VDP
	ld a,(0114ch)		;1140   ; pantalla encendida, con interrupcion y sprites de 16 por 16
	out (099h),a		;1143   ; al VDP
	ld a,081h		;1145
	out (099h),a		;1147   ; al VDP
interrupcion_1:
	pop af			;1149   ; A y banderas otra vez, como en 0x110D
	ei			;114a   ; vuelven las interrupciones, y con ellas los relojes
	ret			;114b   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS valor_del_registro_1: Pantalla encendida, con interrupcion y sprites
;   de 16 por 16
;   0x114c..0x114d  (1 bytes)
DATA_valor_del_registro_1:
	defb 0e2h	; 114c

; ======================================================================
; CODIGO 0x114d..0x1154  (7 bytes)
; ======================================================================


valor_al_registro_7:		; El color del borde
	out (099h),a		;114d   ; al VDP
	ld a,087h		;114f
	out (099h),a		;1151   ; al VDP
	ret			;1153   ; fin de valor_al_registro_7

; ----------------------------------------------------------------------
; DATOS sonidos_que_no_suenan: Se apuntan, y nadie los lee
;   0x1154..0x1156  (2 bytes)
DATA_sonidos_que_no_suenan:
	defb 000h,000h	; 1154

; ======================================================================
; CODIGO 0x1156..0x129e  (328 bytes)
; ======================================================================


ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(06ba8h)		;1156   ; lo pone a 1 la vuelta de la carrera cuando acaba de pintar
	ld b,a			;1159   ; si la vista esta hecha, a B
	xor a			;115a   ; A a cero, para si la vista esta hecha
	ld (06ba8h),a		;115b   ; guarda si la vista esta hecha
	inc a			;115e
	cp b			;115f   ; A, contra si la vista esta hecha
	jr nz,ensenia_si_toca_1		;1160   ; no: adelante, a 0x1168
	call vista_a_la_vram		;1162   ; tres tercios
	xor a			;1165   ; A a cero, y sin acarreo
	out (0ffh),a		;1166   ; un puerto que aqui no es nada: en el Spectrum, 0xFE es el borde
ensenia_si_toca_1:
	ret			;1168   ; fin de ensenia_si_toca
ensenia_si_toca_2:
	inc l			;1169
	ld a,l			;116a
	and 03fh		;116b   ; A: solo los bits de 0x3F
	ret nz			;116d   ; sale de ensenia_si_toca si no es cero
	ld a,l			;116e
	sub 040h		;116f   ; A - 0x40
	ld l,a			;1171
	ld a,h			;1172
	add a,008h		;1173   ; A + 8
	ld h,a			;1175
	ret			;1176   ; fin de ensenia_si_toca
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1177   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1178
	and 0f8h		;1179   ; A: solo los bits de 0xF8
	ld l,a			;117b
	ld h,000h		;117c   ; H a cero, para multiplicar solo L
	add hl,hl			;117e   ; HL x 2, y quedan 2
	add hl,hl			;117f   ; HL x 2, y quedan 1
	add hl,hl			;1180   ; HL x 2, y ya esta
	ld a,b			;1181
	and 03fh		;1182   ; A: solo los bits de 0x3F
	or l			;1184
	ld l,a			;1185
	ld a,b			;1186
	and 0c0h		;1187   ; A: solo los bits de 0xC0
	rrca			;1189   ; A: gira a la derecha
	rrca			;118a   ; A: gira a la derecha
	rrca			;118b   ; A: gira a la derecha
	or h			;118c   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;118d
	pop af			;118e   ; A y banderas otra vez, como en 0x1177
	ret			;118f   ; fin de casilla_a_vram
sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ld a,c			;1190
	and 0f8h		;1191   ; A: solo los bits de 0xF8
	rrca			;1193   ; A: gira a la derecha
	rrca			;1194   ; A: gira a la derecha
	rrca			;1195   ; A: gira a la derecha
	ld l,b			;1196
	ld h,000h		;1197   ; H a cero, para multiplicar solo L
	add hl,hl			;1199   ; HL x 2, y quedan 4
	add hl,hl			;119a   ; HL x 2, y quedan 3
	add hl,hl			;119b   ; HL x 2, y quedan 2
	add hl,hl			;119c   ; HL x 2, y quedan 1
	add hl,hl			;119d   ; HL x 2, y ya esta
	ld c,a			;119e
	ld a,(06b98h)		;119f   ; la esquina de la vista
	and 003h		;11a2   ; la esquina de la vista: solo los bits de 3
	add a,c			;11a4   ; la esquina de la vista + C
	add a,l			;11a5
	ld l,a			;11a6
	ld a,h			;11a7   ; H a cero, para multiplicar solo L, a A
	adc a,08bh		;11a8   ; H a cero, para multiplicar solo L + 0x8B, con el acarreo
	ld h,a			;11aa   ; H a cero, para multiplicar solo L, a H
	ret			;11ab   ; fin de sitio_en_la_vista
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	di			;11ac   ; sin interrupciones mientras: de la linea B y la columna C, en puntos, a HL
	push hl			;11ad   ; guarda HL, que saldra en DE
	call casilla_a_vram		;11ae   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;11b1
	ld c,e			;11b2
	add a,a			;11b3   ; de doble en doble, hasta por 8
	add a,a			;11b4   ; de doble en doble, hasta por 8
	add a,a			;11b5   ; de doble en doble, hasta por 8
	ld b,a			;11b6
	pop de			;11b7   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;11b8   ; guarda BC mientras llama a un_byte_a_vram
	push hl			;11b9   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;11ba   ; 0 vueltas
ensenia_un_dibujo_2:
	push bc			;11bc   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;11bd   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;11be   ; A, en HL
	ld c,040h		;11c1
	add hl,bc			;11c3   ; HL + BC
	inc de			;11c4   ; DE al byte siguiente, para la proxima
	pop bc			;11c5   ; BC otra vez, como en 0x11BC
	dec c			;11c6
	jp nz,ensenia_un_dibujo_2		;11c7   ; no: atras, a 0x11BC: A, en HL
	pop hl			;11ca   ; HL otra vez, como en 0x11B9
	call ensenia_si_toca_2		;11cb   ; atras, a 0x1169
	pop bc			;11ce   ; BC otra vez, como en 0x11B8
	djnz ensenia_un_dibujo_1		;11cf   ; repite desde 0x11B8, B vueltas: 0 vueltas
	ret			;11d1   ; fin de ensenia_un_dibujo
escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;11d2   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;11d5   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
escribe_en_grande_1:
	ld a,(ix+000h)		;11d6   ; la cifra, o el final
	inc ix		;11d9   ; IX al byte siguiente
	cp 0ffh		;11db   ; es 0xFF? (la cifra, o el final)
	ret z			;11dd   ; sale de escribe_en_grande si es igual (la cifra, o el final)
	push de			;11de   ; guarda DE, que saldra en HL
	ld l,a			;11df   ; la cifra, o el final, a L
	ld h,000h		;11e0   ; H a cero, para multiplicar solo L
	ld bc,013ceh		;11e2
	sub 010h		;11e5   ; la cifra, o el final - 0x10
	ld l,a			;11e7   ; la cifra, o el final, a L
	add hl,hl			;11e8   ; HL x 2, y quedan 3
	add hl,hl			;11e9   ; HL x 2, y quedan 2
	add hl,hl			;11ea   ; HL x 2, y quedan 1
	add hl,hl			;11eb   ; HL x 2, y ya esta
	dec h			;11ec   ; H a cero, para multiplicar solo L - 1
	dec h			;11ed   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;11ee   ; HL + del 0 al 9 y los dos puntos, de 8 por 16
	ld bc,00010h		;11ef
	call copia_a_vram		;11f2   ; BC bytes de HL a DE
	pop hl			;11f5   ; HL, con lo que habia en DE
	ld bc,00040h		;11f6   ; 64: para sumarlo
	add hl,bc			;11f9   ; HL + 64
	ex de,hl			;11fa   ; HL pasa a DE, y al reves
	jr escribe_en_grande_1		;11fb   ; atras, a 0x11D6: la cifra, o el final
mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;11fd   ; el mando, 0 teclado y 1 joystick
	and a			;1200   ; es cero? (el mando, 0 teclado y 1 joystick)
	jr z,mira_el_teclado		;1201   ; si: las cinco teclas elegidas
	jp mira_el_joystick		;1203   ; el registro 14 del PSG, con los bits en el mismo orden que las teclas
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;1206
	ld e,000h		;120a
	ld b,005h		;120c   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;120e   ; Z si esta pulsada
	jr nz,mira_las_cinco_1		;1211   ; no: adelante, a 0x1219
	scf			;1213   ; acarreo: mira_las_cinco dice que no
	rl e		;1214   ; E: a la izquierda, con el acarreo
	jp mira_las_cinco_2		;1216   ; adelante, a 0x121C: Z si esta pulsada
mira_las_cinco_1:
	and a			;1219   ; mira si A es cero
	rl e		;121a   ; E: a la izquierda, con el acarreo
mira_las_cinco_2:
	inc ix		;121c   ; IX al byte siguiente
	inc ix		;121e   ; IX al byte siguiente
	djnz mira_las_cinco		;1220   ; repite desde 0x120E, 5 vueltas: Z si esta pulsada
mira_la_pausa:		; La sexta tecla
	ld ix,0100ch		;1222
	call mira_una_tecla		;1226   ; Z si esta pulsada
	jr nz,mira_la_pausa_1		;1229   ; no: adelante, a 0x122D
	set 5,e		;122b   ; pone el bit 5 de E
mira_la_pausa_1:
	ld a,e			;122d
	ret			;122e   ; fin de mira_la_pausa
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;122f   ; la fila de la tecla
	out (0aah),a		;1232   ; que fila del teclado
	in a,(0a9h)		;1234   ; la fila del teclado
	and (ix+001h)		;1236   ; el bit de la tecla
	ret			;1239   ; fin de mira_una_tecla
mira_el_joystick:		; El registro 14 del PSG, con los bits en el mismo orden que las teclas
	ld a,007h		;123a
	out (0a0h),a		;123c   ; elige el registro del PSG
	in a,(0a2h)		;123e   ; lee del PSG
	or 0c0h		;1240   ; los dos bits altos a uno: el conector, de salida
	push af			;1242   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1243
	out (0a0h),a		;1245   ; elige el registro del PSG
	pop af			;1247   ; A y banderas otra vez: su valor
	out (0a1h),a		;1248   ; su valor
	ld a,00eh		;124a
	out (0a0h),a		;124c   ; elige el registro del PSG
	in a,(0a2h)		;124e   ; lee del PSG
	ld e,000h		;1250
	rra			;1252   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_1		;1253   ; si: adelante, a 0x1257
	set 3,e		;1255   ; pone el bit 3 de E
mira_el_joystick_1:
	rra			;1257   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_2		;1258   ; si: adelante, a 0x125C
	set 2,e		;125a   ; pone el bit 2 de E
mira_el_joystick_2:
	rra			;125c   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_3		;125d   ; si: adelante, a 0x1261
	set 1,e		;125f   ; pone el bit 1 de E
mira_el_joystick_3:
	rra			;1261   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_4		;1262   ; si: adelante, a 0x1266
	set 0,e		;1264   ; pone el bit 0 de E
mira_el_joystick_4:
	rra			;1266   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_5		;1267   ; si: adelante, a 0x126B
	set 4,e		;1269   ; pone el bit 4 de E
mira_el_joystick_5:
	ld a,e			;126b
	jr mira_la_pausa		;126c   ; la sexta tecla
espera_una_tecla:		; Cualquiera
	call hay_alguna_tecla		;126e   ; mira las nueve filas
	jr z,espera_una_tecla		;1271   ; si: cualquiera
	ret			;1273   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;1274   ; mira las nueve filas
	jr nz,espera_que_suelten		;1277   ; no: todas
	ret			;1279   ; fin de espera_que_suelten
una_fila_del_teclado:		; La fila A, entera
	push bc			;127a   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;127b
	di			;127c   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;127d   ; que fila del teclado
	and 0f0h		;127f   ; A: solo los bits de 0xF0
	add a,c			;1281
	out (0aah),a		;1282   ; que fila del teclado
	in a,(0a9h)		;1284   ; la fila del teclado
	ei			;1286   ; vuelven las interrupciones, y con ellas los relojes
	pop bc			;1287   ; BC otra vez, como en 0x127A
	ret			;1288   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1289
hay_alguna_tecla_1:
	in a,(0aah)		;128b   ; que fila del teclado
	and 0f0h		;128d   ; A: solo los bits de 0xF0
	add a,c			;128f
	out (0aah),a		;1290   ; que fila del teclado
	in a,(0a9h)		;1292   ; la fila del teclado
	cp 0ffh		;1294   ; es 0xFF? (la fila del teclado)
	ret nz			;1296   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;1297
	ld a,009h		;1298
	cp c			;129a
	ret z			;129b   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;129c   ; atras, a 0x128B: que fila del teclado

; ----------------------------------------------------------------------
; DATOS cifras: Del 0 al 9, ocho bytes cada una
;   0x129e..0x12ee  (80 bytes)
DATA_cifras:
	defb 000h,038h,044h,044h,000h,044h,044h,038h,000h,000h,010h,010h,000h,010h,010h,000h	; 129e  .8DD.DD8........
	defb 000h,038h,004h,004h,010h,040h,040h,038h,000h,038h,004h,004h,038h,004h,004h,038h	; 12ae  .8...@@8.8..8..8
	defb 000h,000h,044h,044h,038h,004h,004h,000h,000h,038h,040h,040h,038h,004h,004h,038h	; 12be  ..DD8....8@@8..8
	defb 000h,038h,040h,040h,038h,044h,044h,038h,000h,038h,004h,004h,000h,004h,004h,000h	; 12ce  .8@@8DD8.8......
	defb 000h,038h,044h,044h,038h,044h,044h,038h,000h,038h,044h,044h,038h,004h,004h,038h	; 12de  .8DD8DD8.8DD8..8

; ----------------------------------------------------------------------
; DATOS dos_puntos: El signo
;   0x12ee..0x12f6  (8 bytes)
DATA_dos_puntos:
	defb 000h,000h,000h,010h,000h,010h,000h,000h	; 12ee  ........

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, ocho bytes cada una
;   0x12f6..0x13c6  (208 bytes)
DATA_letras:
	defb 000h,00fh,01fh,036h,07eh,0fch,0cch,000h,000h,00fh,01bh,03eh,07eh,0ech,0fch,000h	; 12f6  ...6~......>~...
	defb 000h,00fh,01fh,038h,070h,0fch,0fch,000h,000h,00fh,01fh,03bh,076h,0feh,0fch,000h	; 1306  ...8p......;v...
	defb 000h,00fh,01fh,038h,07ch,0e0h,0fch,000h,000h,00fh,01fh,038h,07ch,0f0h,0e0h,000h	; 1316  ...8|......8|...
	defb 000h,00fh,01fh,038h,072h,0feh,0fch,000h,000h,00dh,01bh,03eh,07eh,0f4h,0ech,000h	; 1326  ...8r......>~...
	defb 000h,006h,00eh,01ch,03ch,078h,078h,000h,000h,003h,007h,04eh,0deh,0fch,07ch,000h	; 1336  ....<xx....N..|.
	defb 000h,00dh,01bh,03eh,07ch,0f4h,0c4h,000h,000h,00ch,01ch,038h,078h,0f0h,0fch,000h	; 1346  ...>|......8x...
	defb 000h,009h,01bh,03eh,07eh,0fch,0d4h,000h,000h,00dh,01fh,03eh,07eh,0ech,0dch,000h	; 1356  ...>~......>~...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fch,000h,000h,00fh,01dh,03ah,07ch,0f0h,0e0h,000h	; 1366  ...:v......:|...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fah,000h,000h,00fh,01dh,03ah,07ch,0f8h,0ech,000h	; 1376  ...:v......:|...
	defb 000h,007h,01ch,03eh,00eh,0fch,0f8h,000h,000h,07fh,07fh,03ch,078h,0f0h,0e0h,000h	; 1386  ...>.......<x...
	defb 000h,00dh,01bh,036h,07eh,0fch,0fch,000h,000h,00dh,01bh,016h,03ch,038h,070h,000h	; 1396  ...6~.......<8p.
	defb 000h,009h,015h,03eh,07eh,0fch,0ech,000h,000h,01bh,01eh,01ch,03ch,06ch,0cch,000h	; 13a6  ...>~.......<l..
	defb 000h,00dh,01bh,03eh,07ch,0f0h,0e0h,000h,000h,01fh,03fh,00ch,030h,0fch,0fch,000h	; 13b6  ...>|.....?.0...

; ----------------------------------------------------------------------
; DATOS suelto_13C6: Un signo que no se usa
;   0x13c6..0x13ce  (8 bytes)
DATA_suelto_13C6:
	defb 006h,000h,01dh,03fh,07eh,0ech,0dch,000h	; 13c6  ...?~...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Del 0 al 9 y los dos puntos, de 8 por 16; aqui no se
;   usan
;   0x13ce..0x147e  (176 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13ce  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 13de  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 13ee  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13fe  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 140e  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 141e  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 142e  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 143e  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 144e  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 145e  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 146e  ................

; ----------------------------------------------------------------------
; DATOS hueco_147E: A cero
;   0x147e..0x148e  (16 bytes)
DATA_hueco_147E:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 147e  ................

; ======================================================================
; CODIGO 0x148e..0x159b  (269 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;148e   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;1491
	ld bc,01800h		;1494
	call llena_la_vram		;1497   ; BC bytes con el valor de A
	ld hl,00000h		;149a
	ld a,h			;149d
	ld bc,01800h		;149e
	call llena_la_vram		;14a1   ; BC bytes con el valor de A
	ld hl,01b00h		;14a4
	call quita_los_sprites		;14a7   ; para el VDP en el primero que toque
	ret			;14aa   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;14ab
	call un_byte_a_vram		;14ad   ; A, en HL
	ret			;14b0   ; fin de quita_los_sprites
pinta_un_ciclista:		; 24 por 24 puntos, recortado en los bordes
	ld a,b			;14b1
	ld h,a			;14b2
	ld l,000h		;14b3
	srl h		;14b5   ; H: entre 2
	rr l		;14b7   ; L: a la derecha, con el acarreo
	push hl			;14b9   ; guarda HL, que saldra en BC
	ld l,a			;14ba
	ld h,000h		;14bb   ; H a cero, para multiplicar solo L
	add hl,hl			;14bd   ; HL x 2, y quedan 3
	add hl,hl			;14be   ; HL x 2, y quedan 2
	add hl,hl			;14bf   ; HL x 2, y quedan 1
	add hl,hl			;14c0   ; HL x 2, y ya esta
	pop bc			;14c1   ; BC, con lo que habia en HL
	add hl,bc			;14c2   ; HL + BC
	ld bc,0312ah		;14c3
	add hl,bc			;14c6   ; HL + veintidos, de 24 por 24 puntos
	ld b,018h		;14c7
	ld c,003h		;14c9
	push bc			;14cb   ; guarda BC mientras llama a sitio_en_la_vista
	ld b,d			;14cc
	ld a,d			;14cd
	exx			;14ce   ; cambia al otro juego de registros
	ld b,a			;14cf
	exx			;14d0   ; vuelve a los de antes
	ld c,e			;14d1
	ex de,hl			;14d2   ; HL pasa a DE, y al reves
	ld hl,00000h		;14d3
	ld a,b			;14d6
	cp 0a0h		;14d7   ; 0xA0?
	jp c,recorta_por_la_izquierda		;14d9   ; si: si la columna es negativa
	ld b,000h		;14dc
recorta_por_la_izquierda:		; Si la columna es negativa
	ld a,c			;14de
	cp 0d8h		;14df   ; 0xD8?
	jr c,recorta_por_la_izquierda_1		;14e1   ; si: adelante, a 0x14EE: de la linea B y la columna C a su byte
	sra a		;14e3   ; A: entre 2, con signo
	sra a		;14e5   ; A: entre 2, con signo
	sra a		;14e7   ; A: entre 2, con signo
	ld l,a			;14e9
	ld h,0ffh		;14ea
	ld c,000h		;14ec
recorta_por_la_izquierda_1:
	push hl			;14ee   ; guarda HL, que saldra en BC
	call sitio_en_la_vista		;14ef   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	pop bc			;14f2   ; BC, con lo que habia en HL
	add hl,bc			;14f3   ; HL + BC
	ex de,hl			;14f4   ; HL pasa a DE, y al reves
	pop bc			;14f5   ; BC otra vez, como en 0x14CB
	ld a,c			;14f6
	ex af,af'			;14f7   ; guarda A en el otro juego
	ld a,020h		;14f8   ; 0x20 menos C
	sub c			;14fa   ; 0x20 menos C - C
	exx			;14fb   ; cambia al otro juego de registros
	ld c,a			;14fc
	exx			;14fd   ; vuelve a los de antes
	ex de,hl			;14fe   ; HL pasa a DE, y al reves
recorta_por_la_izquierda_2:
	ex af,af'			;14ff   ; recupera el A guardado
	ld c,a			;1500
	ex af,af'			;1501   ; guarda A en el otro juego
	exx			;1502   ; cambia al otro juego de registros
	ld a,b			;1503
	inc b			;1504
	exx			;1505   ; vuelve a los de antes
	cp 0a0h		;1506   ; 0xA0?
	jp nc,recorta_por_la_izquierda_4		;1508   ; no: adelante, a 0x1531
	ld a,(de)			;150b   ; lee el byte que toca
	and (hl)			;150c
	inc de			;150d   ; DE al byte siguiente, para la proxima
	ex de,hl			;150e   ; HL pasa a DE, y al reves
	or (hl)			;150f
	ex de,hl			;1510   ; HL pasa a DE, y al reves
	ld (hl),a			;1511   ; lo guarda donde apunta HL
	inc hl			;1512   ; HL al byte siguiente, para la proxima
	inc de			;1513   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;1514   ; lee el byte que toca
	and (hl)			;1515
	inc de			;1516   ; DE al byte siguiente, para la proxima
	ex de,hl			;1517   ; HL pasa a DE, y al reves
	or (hl)			;1518
	ex de,hl			;1519   ; HL pasa a DE, y al reves
	ld (hl),a			;151a   ; lo guarda donde apunta HL
	inc hl			;151b   ; HL al byte siguiente, para la proxima
	inc de			;151c   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;151d   ; lee el byte que toca
	and (hl)			;151e
	inc de			;151f   ; DE al byte siguiente, para la proxima
	ex de,hl			;1520   ; HL pasa a DE, y al reves
	or (hl)			;1521
	ex de,hl			;1522   ; HL pasa a DE, y al reves
	ld (hl),a			;1523   ; lo guarda donde apunta HL
	inc hl			;1524   ; HL al byte siguiente, para la proxima
	inc de			;1525   ; DE al byte siguiente, para la proxima
	exx			;1526   ; cambia al otro juego de registros
	ld a,c			;1527
	exx			;1528   ; vuelve a los de antes
	add a,l			;1529   ; HL + A, sin tocar otros registros
	ld l,a			;152a   ; L, ya sumado
	adc a,h			;152b   ; el acarreo pasa a H
	sub l			;152c   ; sin contar L dos veces
	ld h,a			;152d   ; H, ya sumado: HL listo
recorta_por_la_izquierda_3:
	djnz recorta_por_la_izquierda_2		;152e   ; repite desde 0x14FF, B vueltas
	ret			;1530   ; fin de recorta_por_la_izquierda
recorta_por_la_izquierda_4:
	ld a,c			;1531
	add a,a			;1532   ; de doble en doble, hasta por 2
	add a,e			;1533   ; DE + A, sin tocar otros registros
	ld e,a			;1534   ; E, ya sumado
	adc a,d			;1535   ; el acarreo pasa a D
	sub e			;1536   ; sin contar E dos veces
	ld d,a			;1537   ; D, ya sumado: DE listo
	jr recorta_por_la_izquierda_3		;1538   ; atras, a 0x152E
pinta_una_figura:		; De C bytes por B lineas, recortada en los bordes
	push bc			;153a   ; guarda BC mientras llama a sitio_en_la_vista
	ld b,d			;153b
	ld a,d			;153c
	exx			;153d   ; cambia al otro juego de registros
	ld b,a			;153e
	exx			;153f   ; vuelve a los de antes
	ld c,e			;1540
	ex de,hl			;1541   ; HL pasa a DE, y al reves
	ld hl,00000h		;1542
	ld a,b			;1545
	cp 0a0h		;1546   ; 0xA0?
	jp c,pinta_una_figura_1		;1548   ; si: adelante, a 0x154D
	ld b,000h		;154b   ; 0 vueltas
pinta_una_figura_1:
	ld a,c			;154d
	cp 0d8h		;154e   ; 0xD8?
	jr c,pinta_una_figura_2		;1550   ; si: adelante, a 0x155D: de la linea B y la columna C a su byte
	sra a		;1552   ; A: entre 2, con signo
	sra a		;1554   ; A: entre 2, con signo
	sra a		;1556   ; A: entre 2, con signo
	ld l,a			;1558
	ld h,0ffh		;1559
	ld c,000h		;155b
pinta_una_figura_2:
	push hl			;155d   ; guarda HL, que saldra en BC
	call sitio_en_la_vista		;155e   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	pop bc			;1561   ; BC, con lo que habia en HL
	add hl,bc			;1562   ; HL + BC
	ex de,hl			;1563   ; HL pasa a DE, y al reves
	pop bc			;1564   ; BC otra vez, como en 0x153A
	ld a,c			;1565
	ex af,af'			;1566   ; guarda A en el otro juego
	ld a,020h		;1567   ; 0x20 menos C
	sub c			;1569   ; 0x20 menos C - C
	exx			;156a   ; cambia al otro juego de registros
	ld c,a			;156b
	exx			;156c   ; vuelve a los de antes
	ex de,hl			;156d   ; HL pasa a DE, y al reves
pinta_una_figura_3:
	ex af,af'			;156e   ; recupera el A guardado
	ld c,a			;156f
	ex af,af'			;1570   ; guarda A en el otro juego
	exx			;1571   ; cambia al otro juego de registros
	ld a,b			;1572
	inc b			;1573
	exx			;1574   ; vuelve a los de antes
	cp 0a0h		;1575   ; 0xA0?
	jp nc,pinta_una_figura_6		;1577   ; no: adelante, a 0x1592
pinta_una_figura_4:
	ld a,(de)			;157a   ; lee el byte que toca
	and (hl)			;157b
	inc de			;157c   ; DE al byte siguiente, para la proxima
	ex de,hl			;157d   ; HL pasa a DE, y al reves
	or (hl)			;157e
	ex de,hl			;157f   ; HL pasa a DE, y al reves
	ld (hl),a			;1580   ; lo guarda donde apunta HL
	inc hl			;1581   ; HL al byte siguiente, para la proxima
	inc de			;1582   ; DE al byte siguiente, para la proxima
	dec c			;1583
	jp nz,pinta_una_figura_4		;1584   ; no: atras, a 0x157A
	exx			;1587   ; cambia al otro juego de registros
	ld a,c			;1588
	exx			;1589   ; vuelve a los de antes
	add a,l			;158a   ; HL + A, sin tocar otros registros
	ld l,a			;158b   ; L, ya sumado
	adc a,h			;158c   ; el acarreo pasa a H
	sub l			;158d   ; sin contar L dos veces
	ld h,a			;158e   ; H, ya sumado: HL listo
pinta_una_figura_5:
	djnz pinta_una_figura_3		;158f   ; repite desde 0x156E, B vueltas
	ret			;1591   ; fin de pinta_una_figura
pinta_una_figura_6:
	ld a,c			;1592
	add a,a			;1593   ; de doble en doble, hasta por 2
	add a,e			;1594   ; DE + A, sin tocar otros registros
	ld e,a			;1595   ; E, ya sumado
	adc a,d			;1596   ; el acarreo pasa a D
	sub e			;1597   ; sin contar E dos veces
	ld d,a			;1598   ; D, ya sumado: DE listo
	jr pinta_una_figura_5		;1599   ; atras, a 0x158F

; ----------------------------------------------------------------------
; DATOS var_159B: La pila de la interrupcion, que aqui nadie apunta
;   0x159b..0x159d  (2 bytes)
DATA_var_159B:
	defb 000h,000h	; 159b

; ======================================================================
; CODIGO 0x159d..0x163e  (161 bytes)
; ======================================================================


mueve_los_relojes:		; El parcial y el total, si la carrera esta en marcha
	ld a,(01641h)		;159d   ; si los relojes estan en marcha
	and a			;15a0   ; es cero? (si los relojes estan en marcha)
	ret z			;15a1   ; sale de mueve_los_relojes si es cero: si los relojes estan en marcha
	ld ix,01642h		;15a2   ; el reloj parcial
	ld b,0b0h		;15a6
	ld c,008h		;15a8
	call un_reloj		;15aa   ; cincuenta cuadros, un segundo
	ld ix,0164ch		;15ad   ; el reloj total
	ld b,0b0h		;15b1
	ld c,000h		;15b3
	call un_reloj		;15b5   ; cincuenta cuadros, un segundo
	ret			;15b8   ; fin de mueve_los_relojes
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;15b9   ; cuadros, no centesimas: cincuenta por segundo
	ld a,(ix+000h)		;15ba   ; los cuadros del segundo
	inc a			;15bd   ; los cuadros del segundo + 1
	ld (ix+000h),a		;15be   ; guarda los cuadros del segundo
	cp 032h		;15c1   ; cincuenta: ha pasado un segundo
	jr nz,un_reloj_3		;15c3   ; no: adelante, a 0x1615
	ld (ix+000h),000h		;15c5   ; los cuadros del segundo, a cero
	inc (ix+007h)		;15c9   ; los segundos en total, que nadie llega a comparar
	jr nz,un_reloj_1		;15cc   ; no: adelante, a 0x15D1: los segundos
	inc (ix+008h)		;15ce   ; los segundos en total, byte alto, uno mas
un_reloj_1:
	ld a,(ix+005h)		;15d1   ; los segundos
	inc a			;15d4   ; los segundos + 1
	ld (ix+005h),a		;15d5   ; guarda los segundos
	cp 03ah		;15d8   ; los segundos: 0x3A?
	jr c,un_reloj_2		;15da   ; si: adelante, a 0x160D: cifras de 8 por 16, hasta
	ld (ix+005h),030h		;15dc   ; los segundos: 0x30
	ld a,(ix+004h)		;15e0   ; las decenas de segundo
	inc a			;15e3   ; las decenas de segundo + 1
	ld (ix+004h),a		;15e4   ; guarda las decenas de segundo
	cp 036h		;15e7   ; las decenas de segundo: 0x36?
	jr c,un_reloj_2		;15e9   ; si: adelante, a 0x160D: cifras de 8 por 16, hasta
	ld (ix+004h),030h		;15eb   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;15ef   ; los minutos
	inc a			;15f2   ; los minutos + 1
	ld (ix+002h),a		;15f3   ; guarda los minutos
	cp 03ah		;15f6   ; los minutos: 0x3A?
	jr c,un_reloj_2		;15f8   ; si: adelante, a 0x160D: cifras de 8 por 16, hasta
	ld (ix+002h),030h		;15fa   ; los minutos: 0x30
	ld a,(ix+001h)		;15fe   ; las decenas de minuto
	inc a			;1601   ; las decenas de minuto + 1
	ld (ix+001h),a		;1602   ; guarda las decenas de minuto
	cp 036h		;1605   ; las decenas de minuto: 0x36?
	jr c,un_reloj_2		;1607   ; si: adelante, a 0x160D: cifras de 8 por 16, hasta
	ld (ix+001h),030h		;1609   ; las decenas de minuto: 0x30
un_reloj_2:
	inc ix		;160d   ; IX al byte siguiente
	ld a,c			;160f
	and a			;1610   ; mira si A es cero
	call nz,escribe_en_grande		;1611   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;1614   ; A a cero, y sin acarreo
un_reloj_3:
	pop bc			;1615   ; BC otra vez, como en 0x15B9
	bit 1,a		;1616   ; bit 1 de A?
	ret nz			;1618   ; sale de un_reloj si no es cero
	add a,a			;1619   ; de doble en doble, hasta por 2
	ld e,0ffh		;161a
un_reloj_4:
	inc e			;161c
	sub 00ah		;161d   ; A - 0x0A
	jr nc,un_reloj_4		;161f   ; no: atras, a 0x161C
	add a,00ah		;1621   ; A + 0x0A
	ld hl,01640h		;1623
	add a,0b0h		;1626   ; A + 0xB0
	ld (hl),a			;1628   ; lo guarda donde apunta HL
	dec hl			;1629   ; HL, al byte de antes
	ld a,e			;162a
	add a,030h		;162b   ; A + 0x30
	ld (hl),a			;162d   ; lo guarda donde apunta HL
	dec hl			;162e   ; HL, al byte de antes
	ex de,hl			;162f   ; HL pasa a DE, y al reves
	ld a,b			;1630
	add a,008h		;1631   ; A + 8
	ld b,a			;1633
	ld a,c			;1634
	add a,028h		;1635   ; A + 0x28
	ld c,a			;1637
	cp 028h		;1638   ; 0x28?
	call nz,escribe_un_texto		;163a   ; el color, y letras hasta la que lleva el bit 7
	ret			;163d   ; fin de un_reloj

; ----------------------------------------------------------------------
; DATOS decimas_del_reloj: Color y dos cifras; y si los relojes estan en
;   marcha
;   0x163e..0x1642  (4 bytes)
DATA_decimas_del_reloj:
	defb 004h,041h,0c2h,000h	; 163e

; ----------------------------------------------------------------------
; DATOS reloj_parcial: Cuadros, las cinco letras, un 0xFF y los segundos en
;   total
;   0x1642..0x164b  (9 bytes)
DATA_reloj_parcial:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 1642  .00:00...

; ----------------------------------------------------------------------
; DATOS suelto_164B: Un byte que nadie usa
;   0x164b..0x164c  (1 bytes)
DATA_suelto_164B:
	defb 001h	; 164b

; ----------------------------------------------------------------------
; DATOS reloj_total: Lo mismo; aqui se cargan los tiempos de las etapas de
;   antes
;   0x164c..0x1655  (9 bytes)
DATA_reloj_total:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 164c  .00:00...

; ----------------------------------------------------------------------
; DATOS hueco_1655: A cero
;   0x1655..0x1656  (1 bytes)
DATA_hueco_1655:
	defb 000h	; 1655

; ======================================================================
; CODIGO 0x1656..0x16bb  (101 bytes)
; ======================================================================


deshace_la_pantalla:		; Apaga casillas al azar y luego las que queden
	exx			;1656   ; cambia al otro juego de registros
	ld d,0ffh		;1657
	exx			;1659   ; vuelve a los de antes
	ld bc,001e0h		;165a
deshace_la_pantalla_1:
	push bc			;165d   ; guarda BC, que saldra en A y banderas
deshace_la_pantalla_2:
	exx			;165e   ; cambia al otro juego de registros
	dec d			;165f
	exx			;1660   ; vuelve a los de antes
	jr nz,deshace_la_pantalla_3		;1661   ; no: adelante, a 0x1666: con el registro R
	pop af			;1663   ; A y banderas, con lo que habia en BC
	jr deshace_la_pantalla_6		;1664   ; adelante, a 0x16A7: negro sobre negro
deshace_la_pantalla_3:
	ex af,af'			;1666   ; guarda A en el otro juego: con el registro R
	call al_azar		;1667   ; con el registro R
	and 01fh		;166a   ; A: solo los bits de 0x1F
	cp 013h		;166c   ; 0x13?
	jr c,deshace_la_pantalla_4		;166e   ; si: adelante, a 0x1672
	sub 00ch		;1670   ; A - 0x0C
deshace_la_pantalla_4:
	ld b,a			;1672
	add a,a			;1673   ; de doble en doble, hasta por 16
	add a,a			;1674   ; de doble en doble, hasta por 16
	add a,a			;1675   ; de doble en doble, hasta por 16
	add a,a			;1676   ; de doble en doble, hasta por 16
	ld l,a			;1677
	ld h,000h		;1678   ; H a cero, para multiplicar solo L
	add hl,hl			;167a   ; HL x 2, y ya esta
	ex de,hl			;167b   ; HL pasa a DE, y al reves
	call al_azar		;167c   ; con el registro R
	and 01fh		;167f   ; A: solo los bits de 0x1F
	cp 017h		;1681   ; 0x17?
	jr c,deshace_la_pantalla_5		;1683   ; si: adelante, a 0x1687: el que tiene ahora en la VRAM
	sub 017h		;1685   ; A - 0x17
deshace_la_pantalla_5:
	add a,000h		;1687   ; A + 0
	ld c,a			;1689
	call color_de_una_casilla		;168a   ; el que tiene ahora en la VRAM
	cp 011h		;168d   ; 0x11?
	jr z,deshace_la_pantalla_2		;168f   ; si: atras, a 0x165E
	ld ix,016bbh		;1691   ; 5 bytes que nadie usa
	ld (ix+000h),c		;1695   ; guarda la columna de la casilla al azar
	ld (ix+001h),b		;1698   ; guarda su linea
	call apaga_una_casilla		;169b   ; negro sobre negro
	exx			;169e   ; cambia al otro juego de registros
	inc d			;169f
	exx			;16a0   ; vuelve a los de antes
	pop bc			;16a1   ; saca BC, que se guardo antes de llegar aqui
	dec bc			;16a2   ; BC, una vuelta menos
	ld a,b			;16a3   ; queda algo en BC?
	or c			;16a4   ; cero si los dos bytes de BC lo son
	jr nz,deshace_la_pantalla_1		;16a5   ; no: atras, a 0x165D
deshace_la_pantalla_6:
	ld b,013h		;16a7
deshace_la_pantalla_7:
	push bc			;16a9   ; guarda BC mientras llama a apaga_una_casilla
	ld c,017h		;16aa
deshace_la_pantalla_8:
	call apaga_una_casilla		;16ac   ; negro sobre negro
	dec c			;16af
	bit 7,c		;16b0   ; bit 7 de C?
	jr z,deshace_la_pantalla_8		;16b2   ; no: atras, a 0x16AC: negro sobre negro
	pop bc			;16b4   ; BC otra vez, como en 0x16A9
	dec b			;16b5
	bit 7,b		;16b6   ; bit 7 de B?
	jr z,deshace_la_pantalla_7		;16b8   ; no: atras, a 0x16A9: negro sobre negro
	ret			;16ba   ; fin de deshace_la_pantalla

; ----------------------------------------------------------------------
; DATOS suelto_16BB: 5 bytes que nadie usa
;   0x16bb..0x16c0  (5 bytes)
DATA_suelto_16BB:
	defb 008h,006h,011h,0a0h,0ffh	; 16bb

; ======================================================================
; CODIGO 0x16c0..0x1706  (70 bytes)
; ======================================================================


apaga_una_casilla:		; Negro sobre negro
	push bc			;16c0   ; guarda BC mientras llama a casilla_a_vram y llena_la_vram
	sla b		;16c1   ; B: x 2
	sla b		;16c3   ; B: x 2
	sla b		;16c5   ; B: x 2
	sla c		;16c7   ; C: x 2
	sla c		;16c9   ; C: x 2
	sla c		;16cb   ; C: x 2
	call casilla_a_vram		;16cd   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;16d0
	add a,020h		;16d1   ; A + 0x20
	ld h,a			;16d3
	ld a,011h		;16d4
	ld bc,00008h		;16d6
	call llena_la_vram		;16d9   ; BC bytes con el valor de A
	pop bc			;16dc   ; BC otra vez, como en 0x16C0
	ret			;16dd   ; fin de apaga_una_casilla
color_de_una_casilla:		; El que tiene ahora en la VRAM
	push bc			;16de   ; guarda BC mientras llama a casilla_a_vram y un_byte_de_la_vram
	sla b		;16df   ; B: x 2
	sla b		;16e1   ; B: x 2
	sla b		;16e3   ; B: x 2
	sla c		;16e5   ; C: x 2
	sla c		;16e7   ; C: x 2
	sla c		;16e9   ; C: x 2
	call casilla_a_vram		;16eb   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;16ee
	add a,020h		;16ef   ; A + 0x20
	ld h,a			;16f1
	call un_byte_de_la_vram		;16f2   ; el de HL
	pop bc			;16f5   ; BC otra vez, como en 0x16DE
	ret			;16f6   ; fin de color_de_una_casilla
al_azar:		; Con el registro R
	push hl			;16f7   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(01706h)		;16f8   ; la semilla del azar
	ld a,r		;16fb   ; un numero al azar: el registro R
	rrca			;16fd   ; un numero al azar: gira a la derecha
	adc a,l			;16fe   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;16ff   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;1700   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (01706h),hl		;1701   ; guarda la semilla del azar
	pop hl			;1704   ; HL otra vez, como en 0x16F7
	ret			;1705   ; fin de al_azar

; ----------------------------------------------------------------------
; DATOS var_1706: La semilla del azar
;   0x1706..0x1708  (2 bytes)
DATA_var_1706:
	defb 000h,08bh	; 1706

; ======================================================================
; CODIGO 0x1708..0x17d4  (204 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;1708   ; guarda HL, que saldra en DE
	ld de,010eeh		;1709
	cp 041h		;170c   ; 0x41?
	jr nc,una_letra_1		;170e   ; no: adelante, a 0x171A
	ld de,0137eh		;1710
	cp 020h		;1713   ; 0x20?
	jr z,una_letra_1		;1715   ; si: adelante, a 0x171A
	ld de,0111eh		;1717   ; 4382: para sumarlo
una_letra_1:
	ld l,a			;171a
	ld h,000h		;171b   ; H a cero, para multiplicar solo L
	add hl,hl			;171d   ; HL x 2, y quedan 2
	add hl,hl			;171e   ; HL x 2, y quedan 1
	add hl,hl			;171f   ; HL x 2, y ya esta
	add hl,de			;1720   ; HL + 4382
	pop de			;1721   ; DE, con lo que habia en HL
	push de			;1722   ; guarda DE, que saldra en HL
	ld bc,00008h		;1723
	call copia_a_vram		;1726   ; BC bytes de HL a DE
	exx			;1729   ; cambia al otro juego de registros
	push bc			;172a   ; guarda BC: hace falta para otra cosa
	exx			;172b   ; vuelve a los de antes
	pop bc			;172c   ; BC otra vez, como en 0x172A
	pop hl			;172d   ; HL, con lo que habia en DE
	ld a,h			;172e
	add a,020h		;172f   ; A + 0x20
	ld h,a			;1731
	ld a,c			;1732
	call color_del_msx		;1733   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1736
	call llena_la_vram		;1739   ; BC bytes con el valor de A
	ret			;173c   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;173d   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;1740   ; lee el byte que toca
	exx			;1741   ; cambia al otro juego de registros
	ld c,a			;1742
	exx			;1743   ; vuelve a los de antes
	inc de			;1744   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;1745   ; lee el byte que toca
	res 7,a		;1746   ; quita el bit 7 de A
	push hl			;1748   ; guarda HL mientras llama a una_letra
	push de			;1749   ; guarda DE mientras llama a una_letra
	call una_letra		;174a   ; sus ocho puntos y su color
	pop de			;174d   ; DE otra vez, como en 0x1749
	pop hl			;174e   ; HL otra vez, como en 0x1748
	ld bc,00040h		;174f   ; 64: para sumarlo
	ld a,h			;1752
	or 007h		;1753   ; A, con los bits de 7 puestos
	add hl,bc			;1755   ; HL + 64
	cp h			;1756   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;1757   ; no: adelante, a 0x1764
	res 6,l		;1759   ; quita el bit 6 de 64, byte bajo
	res 7,l		;175b   ; quita el bit 7 de 64, byte bajo
	and 018h		;175d   ; A: solo los bits de 0x18
	ld h,a			;175f
	ld a,008h		;1760
	add a,l			;1762
	ld l,a			;1763
escribe_un_texto_2:
	ld a,(de)			;1764   ; lee el byte que toca
	inc de			;1765   ; DE al byte siguiente, para la proxima
	bit 7,a		;1766   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1768   ; no: atras, a 0x1745: sus ocho puntos y su color
	ret			;176a   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;176b   ; la columna del texto, o el final
	cp 0ffh		;176e   ; es 0xFF? (la columna del texto, o el final)
	ret z			;1770   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;1771   ; x 8: la columna del texto, o el final
	add a,a			;1772   ; x 8: la columna del texto, o el final
	add a,a			;1773   ; x 8: la columna del texto, o el final
	ld c,a			;1774   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;1775   ; la linea del texto
	add a,a			;1778   ; x 8: la linea del texto
	add a,a			;1779   ; x 8: la linea del texto
	add a,a			;177a   ; x 8: la linea del texto
	ld b,a			;177b   ; sigue la cuenta del sitio en la tabla
	push ix		;177c   ; IX pasa a DE
	pop de			;177e   ; y ya esta en DE
	inc de			;177f   ; DE al byte siguiente, para la proxima
	inc de			;1780   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;1781   ; el color, y letras hasta la que lleva el bit 7
	push de			;1784   ; DE pasa a IX
	pop ix		;1785   ; y ya esta en IX
	jr escribe_los_textos		;1787   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1789   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;178a   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;178b   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;178c   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;178d   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;1790   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1791
	call llena_la_vram		;1794   ; BC bytes con el valor de A
	ld bc,00040h		;1797   ; 64: para sumarlo
	add hl,bc			;179a   ; HL + 64
	ex de,hl			;179b   ; HL pasa a DE, y al reves
	inc hl			;179c   ; HL al byte siguiente, para la proxima
	pop bc			;179d   ; BC otra vez, como en 0x178B
	dec c			;179e
	jp nz,colores_de_un_dibujo_1		;179f   ; no: atras, a 0x178B: el color del Spectrum que hay en A
	pop de			;17a2   ; DE otra vez, como en 0x178A
	ld bc,00007h		;17a3   ; 7: para sumarlo
	ex de,hl			;17a6   ; HL pasa a DE, y al reves
	add hl,bc			;17a7   ; HL + 7
	call ensenia_si_toca_2		;17a8   ; atras, a 0x1169
	ex de,hl			;17ab   ; HL pasa a DE, y al reves
	pop bc			;17ac   ; BC otra vez, como en 0x1789
	djnz colores_de_un_dibujo		;17ad   ; repite desde 0x1789, B vueltas: el color del Spectrum que hay en A
	ret			;17af   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;17b0   ; los ocho del VDP
	call borra_los_puntos		;17b3   ; los 16 KB
	call llena_los_nombres		;17b6   ; por columnas de ocho casillas
	ld b,0f1h		;17b9
	call llena_los_colores		;17bb   ; todos con el valor de B
	jp enciende_la_pantalla		;17be   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;17c1
	ld hl,017d4h		;17c3   ; los ocho registros
	ld b,008h		;17c6
manda_los_registros_1:
	outi		;17c8
	ld a,b			;17ca
	or 080h		;17cb   ; A, con los bits de 0x80 puestos
	out (c),a		;17cd
	and 07fh		;17cf   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;17d1   ; no: atras, a 0x17C8
	ret			;17d3   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Los ocho registros
;   0x17d4..0x17dc  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 17d4  ..6.....

; ======================================================================
; CODIGO 0x17dc..0x1853  (119 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;17dc
	ld de,04000h		;17df
	ld b,000h		;17e2   ; 0 vueltas
	jr llena_los_colores_1		;17e4   ; adelante, a 0x17EC: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;17e6
	ld de,01800h		;17e9
llena_los_colores_1:
	call apunta_para_escribir		;17ec   ; HL, la direccion de la VRAM
	ld c,098h		;17ef
llena_los_colores_2:
	out (c),b		;17f1
	dec de			;17f3   ; DE, una vuelta menos
	ld a,d			;17f4   ; queda algo en DE?
	or e			;17f5   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;17f6   ; no: atras, a 0x17F1
	ret			;17f8   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas: asi un dibujo se manda seguido de arriba abajo
	ld hl,01800h		;17f9
	call apunta_para_escribir		;17fc   ; HL, la direccion de la VRAM
	ld a,098h		;17ff
	ld b,003h		;1801   ; 3 vueltas
llena_los_nombres_1:
	xor a			;1803   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;1804
	add a,008h		;1806   ; A + 8
	jr nc,llena_los_nombres_2		;1808   ; no: atras, a 0x1804
	inc a			;180a
	cp 008h		;180b   ; 8?
	jr nz,llena_los_nombres_2		;180d   ; no: atras, a 0x1804
	djnz llena_los_nombres_1		;180f   ; repite desde 0x1803, 3 vueltas
	ret			;1811   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;1812
	ld b,0e2h		;1814
	out (c),b		;1816
	ld b,081h		;1818
	out (c),b		;181a
	ret			;181c   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;181d   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;181e   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;181f   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;1822   ; recupera el A guardado: a la VRAM
	out (098h),a		;1823   ; a la VRAM
	ex af,af'			;1825   ; guarda A en el otro juego
	dec bc			;1826   ; BC, una vuelta menos
	ld a,b			;1827   ; queda algo en BC?
	or c			;1828   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;1829   ; no: atras, a 0x1822: a la VRAM
	ei			;182b   ; vuelven las interrupciones, y con ellas los relojes
	ret			;182c   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	di			;182d   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;182e   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;182f   ; HL, la direccion de la VRAM
	ex af,af'			;1832   ; recupera el A guardado: a la VRAM
	out (098h),a		;1833   ; a la VRAM
	ei			;1835   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1836   ; fin de un_byte_a_vram
un_byte_de_la_vram:		; El de HL
	di			;1837   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1838   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;1839   ; HL, la direccion de la VRAM
	ex af,af'			;183c   ; recupera el A guardado: a la VRAM
	in a,(098h)		;183d   ; a la VRAM
	ei			;183f   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1840   ; fin de un_byte_de_la_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;1841   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1842   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1843   ; HL, la direccion de la VRAM
	ex de,hl			;1846   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_1:
	ld a,(hl)			;1847   ; lee el byte que toca: a la VRAM
	out (098h),a		;1848   ; a la VRAM
	inc hl			;184a   ; HL al byte siguiente, para la proxima
	dec bc			;184b   ; BC, una vuelta menos
	ld a,b			;184c   ; queda algo en BC?
	or c			;184d   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;184e   ; no: atras, a 0x1847: a la VRAM
	ei			;1851   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1852   ; fin de copia_a_vram

; ----------------------------------------------------------------------
; DATOS resto_1853: Trozo sin uso: copiar a la VRAM
;   0x1853..0x1864  (17 bytes)
DATA_resto_1853:
	defb 0f3h,0ebh,0cdh,064h,018h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,059h,018h	; 1853  ...d..~..#.x..Y.
	defb 0c9h	; 1863

; ======================================================================
; CODIGO 0x1864..0x187c  (24 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;1864
	out (099h),a		;1865   ; al VDP
	ld a,h			;1867
	and 03fh		;1868   ; solo 14 bits de direccion
	or 040h		;186a   ; bit 6: es para escribir
	out (099h),a		;186c   ; al VDP
	ex (sp),hl			;186e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;186f   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1870   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;1871
	out (099h),a		;1872   ; al VDP
	ld a,h			;1874
	and 03fh		;1875   ; solo 14 bits de direccion
	out (099h),a		;1877   ; al VDP
	ex (sp),hl			;1879   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;187a   ; tiempo muerto: el VDP no va mas deprisa
	ret			;187b   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS resto_187C: Trozo sin uso: apuntar a la VRAM
;   0x187c..0x1889  (13 bytes)
DATA_resto_187C:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 187c  {..z.?.@.....

; ======================================================================
; CODIGO 0x1889..0x1892  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;1889   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01900h		;188a   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;188d   ; A + el byte de color del MSX para cada uno
	ld l,a			;188e
	ld a,(hl)			;188f   ; lee el byte que toca
	pop hl			;1890   ; HL otra vez, como en 0x1889
	ret			;1891   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_1892: Trozo sin uso: es del menu, que se cargaba en este mismo
;   sitio
;   0x1892..0x1900  (110 bytes)
DATA_resto_1892:
	defb 06fh,08ch,095h,067h,011h,07ch,019h,001h,010h,000h,0edh,0b0h,03ah,001h,010h,021h	; 1892  o..g.|......:..!
	defb 057h,01ah,001h,033h,000h,0a7h,028h,004h,009h,03dh,018h,0f9h,011h,0abh,019h,001h	; 18a2  W..3..(..=......
	defb 033h,000h,0edh,0b0h,0ddh,021h,05fh,019h,0cdh,005h,015h,0c9h,03eh,000h,0cdh,004h	; 18b2  3....!_.....>...
	defb 014h,021h,0bch,021h,006h,040h,00eh,028h,016h,008h,01eh,016h,0d5h,0cdh,01fh,011h	; 18c2  .!.!.@.(........
	defb 0c1h,021h,03ch,027h,011h,040h,029h,0cdh,023h,015h,0ddh,021h,056h,01bh,0cdh,005h	; 18d2  .!<'.@).#..!V...
	defb 015h,021h,00eh,010h,034h,0cdh,0f2h,011h,0cdh,0ech,011h,0cdh,05ch,052h,0ddh,021h	; 18e2  .!..4.......\R.!
	defb 0bdh,01bh,0cdh,005h,015h,03ah,001h,010h,0a7h,0cah,063h,010h,0f5h,03dh	; 18f2  .....:....c..=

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
	defb 0cdh,077h,011h,0ebh,079h,0e6h,007h,021h,093h,019h,085h,06fh,07ch,0ceh,000h,067h	; 1980  .w..y..!...o|..g
	defb 07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 1990  ~...@ .....

; ----------------------------------------------------------------------
; DATOS variables_de_la_energia: Aqui no se gasta ni se ve
;   0x199b..0x19a0  (5 bytes)
DATA_variables_de_la_energia:
	defb 000h,010h,000h,000h,000h	; 199b

; ----------------------------------------------------------------------
; DATOS resto_19A0: Las cuentas de la energia y el gasto por velocidad de la
;   etapa 1, sin uso
;   0x19a0..0x19b3  (19 bytes)
DATA_resto_19A0:
	defb 000h,018h,000h,00ch,000h,00ch,000h,000h,000h,0f1h,0ffh,0e2h,0ffh,0ech,0ffh,0ceh	; 19a0  ................
	defb 0ffh,000h,000h	; 19b0

; ======================================================================
; CODIGO 0x19b3..0x19d6  (35 bytes)
; ======================================================================


la_pausa:		; ESPACIO empieza la etapa otra vez; las demas teclas siguen
	xor a			;19b3   ; A a cero, y sin acarreo
	ld hl,01dc9h		;19b4   ; la velocidad del corredor
	ld (019d6h),hl		;19b7   ; guarda que valor ensenia la barra
	ld b,007h		;19ba
	ld c,034h		;19bc
	ld (019dah),bc		;19be   ; guarda sus casillas y lo que vale la ultima
	ld b,0b0h		;19c2
	ld c,090h		;19c4
	ld (019d8h),bc		;19c6   ; guarda el sitio de la barra
	call pinta_una_barra		;19ca   ; siete casillas
	ret			;19cd   ; fin de la_pausa
pinta_una_barra:		; Siete casillas
	push hl			;19ce   ; guarda HL mientras llama a una_barra
	push bc			;19cf   ; guarda BC mientras llama a una_barra
	call una_barra		;19d0   ; de la ultima casilla a la primera
	pop bc			;19d3   ; BC otra vez, como en 0x19CF
	pop hl			;19d4   ; HL otra vez, como en 0x19CE
	ret			;19d5   ; fin de pinta_una_barra

; ----------------------------------------------------------------------
; DATOS variables_de_la_barra: Que valor ensenia, donde y cuantas casillas
;   0x19d6..0x19dc  (6 bytes)
DATA_variables_de_la_barra:
	defb 000h,000h,000h,000h,000h,000h	; 19d6

; ======================================================================
; CODIGO 0x19dc..0x1a2b  (79 bytes)
; ======================================================================


una_barra:		; De la ultima casilla a la primera
	ld bc,(019d8h)		;19dc   ; el sitio de la barra
	call casilla_a_vram		;19e0   ; de la linea B y la columna C, en puntos, a HL
	ld ix,(019d6h)		;19e3   ; que valor ensenia la barra
	ld d,(ix+000h)		;19e7   ; el valor que ensenia
	res 0,d		;19ea   ; quita el bit 0 del valor que ensenia
	ld bc,(019dah)		;19ec   ; sus casillas y lo que vale la ultima
una_barra_1:
	ld a,d			;19f0   ; el valor que ensenia, a A
	sub c			;19f1   ; el valor que ensenia - sus casillas y lo que vale la ultima
	ld e,a			;19f2   ; el valor que ensenia - sus casillas y lo que vale, a E
	ld a,000h		;19f3
	jr c,una_barra_2		;19f5   ; si: adelante, a 0x19FF: una casilla, de vacia a llena en cinco pasos
	ld d,c			;19f7   ; sus casillas y lo que vale la ultima, byte bajo, a D
	ld a,e			;19f8   ; el valor que ensenia - sus casillas y lo que vale, a A
	cp 008h		;19f9   ; el valor que ensenia - sus casillas y lo que vale: 8?
	jr c,una_barra_2		;19fb   ; si: adelante, a 0x19FF: una casilla, de vacia a llena en cinco pasos
	ld a,008h		;19fd
una_barra_2:
	srl a		;19ff   ; A: entre 2
	call trozo_de_la_barra		;1a01   ; una casilla, de vacia a llena en cinco pasos
	ld a,c			;1a04
	sub 008h		;1a05   ; A - 8
	ld c,a			;1a07
	djnz una_barra_1		;1a08   ; repite desde 0x19F0, B vueltas
	ret			;1a0a   ; fin de una_barra
trozo_de_la_barra:		; Una casilla, de vacia a llena en cinco pasos
	push de			;1a0b   ; guarda DE mientras llama a copia_a_vram
	push hl			;1a0c   ; guarda HL mientras llama a copia_a_vram
	push bc			;1a0d   ; guarda BC mientras llama a copia_a_vram
	add a,a			;1a0e   ; de doble en doble, hasta por 8
	add a,a			;1a0f   ; de doble en doble, hasta por 8
	add a,a			;1a10   ; de doble en doble, hasta por 8
	ld de,01a2bh		;1a11   ; cinco, de vacio a lleno
	add a,e			;1a14   ; A + cinco, de vacio a lleno, byte bajo
	ld e,a			;1a15
	ld a,d			;1a16
	adc a,000h		;1a17   ; A + 0, con el acarreo
	ld d,a			;1a19
	ld bc,00006h		;1a1a
	ex de,hl			;1a1d   ; HL pasa a DE, y al reves
	call copia_a_vram		;1a1e   ; BC bytes de HL a DE
	pop bc			;1a21   ; BC otra vez, como en 0x1A0D
	pop hl			;1a22   ; HL otra vez, como en 0x1A0C
	ld de,00040h		;1a23   ; 64: para restarlo
	and a			;1a26   ; quita el acarreo antes de restar
	sbc hl,de		;1a27   ; HL - 64: para restarlo
	pop de			;1a29   ; DE otra vez, como en 0x1A0B
	ret			;1a2a   ; fin de trozo_de_la_barra

; ----------------------------------------------------------------------
; DATOS trozos_de_las_barras: Cinco, de vacio a lleno
;   0x1a2b..0x1a53  (40 bytes)
DATA_trozos_de_las_barras:
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h	; 1a2b  ................
	defb 0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech	; 1a3b  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 1a4b  ........

; ======================================================================
; CODIGO 0x1a53..0x1a7b  (40 bytes)
; ======================================================================


trozo_de_la_barra_1:
	xor a			;1a53   ; A a cero, para si los relojes estan en marcha
	ld (01641h),a		;1a54   ; guarda si los relojes estan en marcha
	call deshace_la_pantalla		;1a57   ; apaga casillas al azar y luego las que queden
	ld ix,01a7bh		;1a5a   ; textos
	call escribe_los_textos		;1a5e   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;1a61   ; todas
	call espera_una_tecla		;1a64   ; cualquiera
	ei			;1a67   ; vuelven las interrupciones, y con ellas los relojes
	ld a,008h		;1a68
	call una_fila_del_teclado		;1a6a   ; la fila A, entera
	and 001h		;1a6d   ; A: solo los bits de 1
	jp z,le_toca_a_uno		;1a6f   ; si: su nombre, el marcador y la carretera
	ld a,001h		;1a72   ; 1, para si los relojes estan en marcha
	ld (01641h),a		;1a74   ; guarda si los relojes estan en marcha
	xor a			;1a77   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;1a78   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos
;   0x1a7b..0x1ac5  (74 bytes)
DATA_textos_de_la_pausa:
	defb 002h,006h,004h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,002h,008h,042h,045h,053h	; 1a7b  ...PULSA: ...BES
	defb 050h,041h,043h,049h,04fh,0a0h,002h,009h,002h,050h,041h,052h,041h,020h,052h,045h	; 1a8b  PACIO....PARA RE
	defb 049h,04eh,049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,002h,00bh,044h,04fh,054h	; 1a9b  INICIALIZA...DOT
	defb 052h,041h,020h,054h,045h,043h,04ch,0c1h,002h,00ch,004h,050h,041h,052h,041h,020h	; 1aab  RA TECL....PARA 
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 1abb  CONTINUA..

; ======================================================================
; CODIGO 0x1ac5..0x1b18  (83 bytes)
; ======================================================================


la_posicion:		; Cuantos rivales van por delante, mas uno
	ld ix,02ee2h		;1ac5   ; trece, de diez bytes
	ld l,(ix+002h)		;1ac9   ; la linea del rival
	ld h,(ix+003h)		;1acc   ; la linea, byte alto
	ld bc,006e1h		;1acf   ; la linea de la meta para el primero de los rivales
	and a			;1ad2   ; quita el acarreo antes de restar
	sbc hl,bc		;1ad3   ; HL - la linea de la meta para el primero de
	jr nz,la_posicion_1		;1ad5   ; no: adelante, a 0x1AE2: desde aqui
	ld hl,01642h		;1ad7   ; el reloj parcial de ese momento
	ld de,0270dh		;1ada   ; pasa a ser el tiempo de COMPUTER, pero la tabla es de tiempos totales: sale uno de dos minutos entre los de ocho
	ld bc,00009h		;1add   ; 9 bytes
	ldir		;1ae0   ; copia el reloj parcial en: ocho
la_posicion_1:
	ld hl,(06b8eh)		;1ae2   ; desde aqui, la posicion; antes, el reloj del primero
	ld bc,00007h		;1ae5   ; siete lineas mas alla del corredor
	add hl,bc			;1ae8   ; la linea del corredor en el mapa + siete lineas mas alla del corredor
	ld a,001h		;1ae9
la_posicion_2:
	ex af,af'			;1aeb   ; guarda A en el otro juego: la linea del rival
	push hl			;1aec   ; guarda HL: hace falta para otra cosa (la linea del rival)
	ld c,(ix+002h)		;1aed   ; la linea del rival
	ld b,(ix+003h)		;1af0   ; la linea, byte alto
	and a			;1af3   ; quita el acarreo antes de restar
	sbc hl,bc		;1af4   ; la linea del corredor en el mapa - BC
	pop hl			;1af6   ; HL otra vez, como en 0x1AEC
	jr nc,la_posicion_3		;1af7   ; no: adelante, a 0x1B06: la cifra de la posicion
	ld bc,0000ah		;1af9   ; 10: para sumarlo
	add ix,bc		;1afc   ; IX, 10 mas: a lo que sigue
	ex af,af'			;1afe   ; recupera el A guardado
	inc a			;1aff
	cp 00ah		;1b00   ; 0x0A?
	jr nz,la_posicion_2		;1b02   ; no: atras, a 0x1AEB: la linea del rival
	inc a			;1b04
	ex af,af'			;1b05   ; guarda A en el otro juego: la cifra de la posicion
la_posicion_3:
	ex af,af'			;1b06   ; recupera el A guardado: la cifra de la posicion
	add a,030h		;1b07   ; A + 0x30
	ld ix,01b18h		;1b09   ; la cifra de la posicion
	ld (ix+000h),a		;1b0d   ; guarda la columna del rival
	ld b,0b0h		;1b10
	ld c,0d8h		;1b12
	call escribe_en_grande		;1b14   ; cifras de 8 por 16, hasta un 0xFF
	ret			;1b17   ; fin de la_posicion

; ----------------------------------------------------------------------
; DATOS var_1B18: La cifra de la posicion
;   0x1b18..0x1b1a  (2 bytes)
DATA_var_1B18:
	defb 030h,0ffh	; 1b18

; ======================================================================
; CODIGO 0x1b1a..0x1c6e  (340 bytes)
; ======================================================================


abre_el_enlace:		; Programa los puertos 0x1F, 0x3F, 0x5F y 0x7F: el cable de la maquina de desarrollo
	ld a,0ffh		;1b1a   ; 0xFF, para el estado del enlace
	out (07fh),a		;1b1c   ; el cable: como se usan los puertos
	out (03fh),a		;1b1e   ; el cable: avisos
	ld a,03fh		;1b20   ; 0x3F, para el estado del enlace
	out (07fh),a		;1b22   ; el cable: como se usan los puertos
	inc a			;1b24   ; 0x3F, para el estado del enlace + 1
	ld (01b30h),a		;1b25   ; guarda el estado del enlace
	ld a,0ffh		;1b28
	out (05fh),a		;1b2a   ; el cable: hacia donde va
	out (05fh),a		;1b2c   ; el cable: hacia donde va
	ret			;1b2e   ; fin de abre_el_enlace
mira_el_enlace:		; Si llega un byte por el cable, es una orden
	ld d,001h		;1b2f   ; el numero se escribe aqui desde 0x1B25 y 0x1B50: el cable: como se usan los puertos
	in a,(03fh)		;1b31   ; los avisos del cable
	xor d			;1b33   ; A, comparado, bit a bit, con el numero se escribe aqui desde
	rrca			;1b34   ; el bit 0 dice si llega algo
	jr c,mira_el_enlace_1		;1b35   ; si: adelante, a 0x1B4F: se lo guarda dentro de la propia rutina
	call recibe_un_byte		;1b37   ; por el puerto 0x1F, con aviso en 0x3F
	ld a,e			;1b3a
	cp 0b4h		;1b3b   ; 0xB4: recibe un trozo de memoria
	jr z,enlace_recibe		;1b3d   ; si: 0xB4
	cp 0b7h		;1b3f   ; 0xB7: cambia la pagina del Spectrum de 128 KB
	jr z,enlace_pagina		;1b41   ; si: 0xB7
	cp 0b6h		;1b43   ; 0xB6: manda un trozo de memoria
	jr z,enlace_manda		;1b45   ; si: 0xB6
	cp 0bbh		;1b47   ; 0xBB: dice por donde va el programa
	jr z,enlace_donde_va		;1b49   ; si: 0xBB
	cp 0b5h		;1b4b   ; 0xB5: salta a una direccion
	jr z,enlace_salta		;1b4d   ; si: 0xB5
mira_el_enlace_1:
	ld a,d			;1b4f
	ld (01b30h),a		;1b50   ; se lo guarda dentro de la propia rutina
	ret			;1b53   ; fin de mira_el_enlace
enlace_salta:		; 0xB5: dos bytes, y salta a esa direccion
	call recibe_un_byte		;1b54   ; por el puerto 0x1F, con aviso en 0x3F
	ld h,e			;1b57
	call recibe_un_byte		;1b58   ; por el puerto 0x1F, con aviso en 0x3F
	ld l,e			;1b5b
	ld bc,mira_el_enlace_1		;1b5c
	push bc			;1b5f   ; guarda BC: se saca mas adelante, en otra parte
	jp (hl)			;1b60   ; salta a donde diga HL
enlace_recibe:		; 0xB4: direccion, cuantos y los bytes, a la memoria
	call recibe_un_byte		;1b61   ; por el puerto 0x1F, con aviso en 0x3F
	ld h,e			;1b64
	call recibe_un_byte		;1b65   ; por el puerto 0x1F, con aviso en 0x3F
	ld l,e			;1b68
	call recibe_un_byte		;1b69   ; por el puerto 0x1F, con aviso en 0x3F
	ld b,e			;1b6c
	call recibe_un_byte		;1b6d   ; por el puerto 0x1F, con aviso en 0x3F
	ld c,e			;1b70
enlace_recibe_1:
	call recibe_un_byte		;1b71   ; por el puerto 0x1F, con aviso en 0x3F
	ld (hl),e			;1b74
	inc hl			;1b75   ; HL al byte siguiente, para la proxima
	dec bc			;1b76   ; BC, una vuelta menos
	ld a,b			;1b77   ; queda algo en BC?
	or c			;1b78   ; cero si los dos bytes de BC lo son
	jr nz,enlace_recibe_1		;1b79   ; no: atras, a 0x1B71: por el puerto 0x1F, con aviso
	jr mira_el_enlace_1		;1b7b   ; atras, a 0x1B4F: se lo guarda dentro de la propia rutina
enlace_pagina:		; 0xB7: un byte al puerto 0x7FFD, el de las paginas del Spectrum de 128 KB
	call recibe_un_byte		;1b7d   ; por el puerto 0x1F, con aviso en 0x3F
	ld bc,07ffdh		;1b80
	out (c),e		;1b83
	jr mira_el_enlace_1		;1b85   ; atras, a 0x1B4F: se lo guarda dentro de la propia rutina
enlace_donde_va:		; 0xBB: manda por donde iba el programa
	call enlace_se_da_la_vuelta		;1b87   ; de recibir a mandar
	ld a,l			;1b8a
	call manda_un_byte		;1b8b   ; por el puerto 0x1F, con aviso en 0x3F
	ld a,h			;1b8e
	call manda_un_byte		;1b8f   ; por el puerto 0x1F, con aviso en 0x3F
	jr enlace_acaba		;1b92   ; otra vez a la escucha
enlace_manda:		; 0xB6: direccion y cuantos, y manda esa memoria
	call recibe_un_byte		;1b94   ; por el puerto 0x1F, con aviso en 0x3F
	ld h,e			;1b97
	call recibe_un_byte		;1b98   ; por el puerto 0x1F, con aviso en 0x3F
	ld l,e			;1b9b
	call recibe_un_byte		;1b9c   ; por el puerto 0x1F, con aviso en 0x3F
	ld b,e			;1b9f
	call recibe_un_byte		;1ba0   ; por el puerto 0x1F, con aviso en 0x3F
	ld c,e			;1ba3
	call enlace_se_da_la_vuelta		;1ba4   ; de recibir a mandar
enlace_manda_1:
	ld a,(hl)			;1ba7   ; lee el byte que toca: por el puerto 0x1F, con aviso
	call manda_un_byte		;1ba8   ; por el puerto 0x1F, con aviso en 0x3F
	inc hl			;1bab   ; HL al byte siguiente, para la proxima
	dec bc			;1bac   ; BC, una vuelta menos
	ld a,b			;1bad   ; queda algo en BC?
	or c			;1bae   ; cero si los dos bytes de BC lo son
	jr nz,enlace_manda_1		;1baf   ; no: atras, a 0x1BA7: por el puerto 0x1F, con aviso
enlace_acaba:		; Otra vez a la escucha
	ld a,0ffh		;1bb1
	out (05fh),a		;1bb3   ; el cable: hacia donde va
	out (05fh),a		;1bb5   ; el cable: hacia donde va
	ld a,d			;1bb7
	xor 040h		;1bb8   ; A, con los bits de 0x40 del reves
	out (03fh),a		;1bba   ; el cable: avisos
	xor 080h		;1bbc   ; A, con los bits de 0x80 del reves
	ld d,a			;1bbe
	jr mira_el_enlace_1		;1bbf   ; atras, a 0x1B4F: se lo guarda dentro de la propia rutina
enlace_se_da_la_vuelta:		; De recibir a mandar
	in a,(03fh)		;1bc1   ; el cable: avisos
	xor d			;1bc3
	rrca			;1bc4   ; A: gira a la derecha
	jr c,enlace_se_da_la_vuelta		;1bc5   ; si: de recibir a mandar
	ld a,0ffh		;1bc7
	out (05fh),a		;1bc9   ; el cable: hacia donde va
	inc a			;1bcb
	out (05fh),a		;1bcc   ; el cable: hacia donde va
	ld a,d			;1bce
	xor 041h		;1bcf   ; A, con los bits de 0x41 del reves
	ld d,a			;1bd1
	ret			;1bd2   ; fin de enlace_se_da_la_vuelta
recibe_un_byte:		; Por el puerto 0x1F, con aviso en 0x3F
	in a,(03fh)		;1bd3   ; el cable: avisos
	xor d			;1bd5
	rrca			;1bd6   ; A: gira a la derecha
	jr c,recibe_un_byte		;1bd7   ; si: por el puerto 0x1F, con aviso en 0x3F
	in a,(01fh)		;1bd9   ; el cable de la maquina de desarrollo: datos
	ld e,a			;1bdb
	ld a,d			;1bdc
	out (03fh),a		;1bdd   ; el cable: avisos
	xor 081h		;1bdf   ; A, con los bits de 0x81 del reves
	ld d,a			;1be1
	ret			;1be2   ; fin de recibe_un_byte
manda_un_byte:		; Por el puerto 0x1F, con aviso en 0x3F
	out (01fh),a		;1be3   ; el cable de la maquina de desarrollo: datos
	ld a,d			;1be5
	out (03fh),a		;1be6   ; el cable: avisos
	xor 081h		;1be8   ; A, con los bits de 0x81 del reves
	ld d,a			;1bea
manda_un_byte_1:
	in a,(03fh)		;1beb   ; el cable: avisos
	xor d			;1bed
	rrca			;1bee   ; A: gira a la derecha
	jr nc,manda_un_byte_1		;1bef   ; no: atras, a 0x1BEB: el cable: avisos
	ret			;1bf1   ; fin de manda_un_byte
prepara_la_etapa:		; Tambien abre el enlace
	call abre_el_enlace		;1bf2   ; programa los puertos 0x1F, 0x3F, 0x5F y 0x7F
	call pon_la_interrupcion		;1bf5   ; en 0x0038
	call prepara_la_pantalla		;1bf8   ; SCREEN 2, con la VRAM limpia
	ld a,011h		;1bfb
	call valor_al_registro_7		;1bfd   ; el color del borde
desde_el_primer_jugador:		; Con los tiempos que traian
	ld a,001h		;1c00   ; 1, para el jugador al que le toca
	ld (0100fh),a		;1c02   ; guarda el jugador al que le toca
	ld hl,01010h		;1c05   ; los tiempos que pasan de una etapa a otra
	ld de,0298eh		;1c08   ; los tiempos de los cinco
	ld bc,0002dh		;1c0b   ; 45 bytes
	ldir		;1c0e   ; copia los tiempos que pasan de una etapa en: los tiempos de los cinco
le_toca_a_uno:		; Su nombre, el marcador y la carretera
	call dice_quien_corre		;1c10   ; PRIMER, SEGUNDO
	ld de,01642h		;1c13   ; el reloj parcial
	ld hl,02985h		;1c16   ; nueve bytes
	ld bc,00009h		;1c19   ; 9 bytes
	ldir		;1c1c   ; copia nueve bytes en: el reloj parcial
	call pinta_el_marcador		;1c1e   ; el mapa, los letreros y el reloj
	call principio_de_la_bajada		;1c21   ; los rivales y el corredor, a su sitio
	ld a,001h		;1c24   ; 1, para si los relojes estan en marcha
	ld (01641h),a		;1c26   ; guarda si los relojes estan en marcha
vuelta_de_la_bajada:		; Los mandos; con la sexta tecla, la pausa
	ei			;1c29   ; vuelven las interrupciones, y con ellas los relojes
	call espera_tras_la_caida		;1c2a   ; una tecla, con los relojes parados
	call mira_el_mando		;1c2d   ; un bit por direccion
	bit 5,a		;1c30   ; bit 5 de A?
	jp nz,trozo_de_la_barra_1		;1c32   ; si: atras, a 0x1A53: si los relojes estan en marcha
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1c35   ; guarda A y banderas mientras llama a mira_los_tuneles y pinta_la_carretera
	call mira_los_tuneles		;1c36   ; al llegar a un corte, salta al trozo siguiente del mapa
	ld hl,06b8bh		;1c39   ; la columna del corredor en el mapa
	ld de,06b93h		;1c3c   ; la columna de la vista que se pinta
	ld bc,00005h		;1c3f   ; 5 bytes
	ldir		;1c42   ; copia la columna del corredor en el mapa en: la columna de la vista que se pinta
	call pinta_la_carretera		;1c44   ; las casillas que se ven, en la copia de la memoria
	call mira_la_cuneta		;1c47   ; la casilla de delante del corredor
	call mueve_a_los_rivales		;1c4a   ; cada uno sigue una lista escrita
	pop af			;1c4d   ; A y banderas otra vez: hacia abajo
	call mueve_al_corredor		;1c4e   ; hacia abajo
	call pinta_las_figuras		;1c51   ; las apuntadas en esta vuelta
	call lo_que_tapa_a_los_ciclistas		;1c54   ; matorrales y muros que se pintan encima
	call espera_a_la_pantalla		;1c57   ; avisa de que la vista esta hecha y espera a que la interrupcion la ensenie
	call la_pausa		;1c5a   ; ESPACIO empieza la etapa otra vez
	call mapa_pequenio		;1c5d   ; los puntos del primero de los rivales y del corredor
	call la_posicion		;1c60   ; cuantos rivales van por delante, mas uno
	call mira_la_meta		;1c63   ; al llegar abajo para los relojes y espera diez vueltas
	call mira_el_mando		;1c66   ; un bit por direccion
	bit 4,a		;1c69   ; el boton de fuego, que en la bajada no hace nada mas
	ret nz			;1c6b   ; y aqui se cuelga: no hay a donde volver, porque a la etapa se entra con un salto. En la reedicion de la Serie Leyenda esto ya no esta
	jr vuelta_de_la_bajada		;1c6c   ; los mandos

; ----------------------------------------------------------------------
; DATOS suelto_1C6E: Un byte que nadie usa
;   0x1c6e..0x1c6f  (1 bytes)
DATA_suelto_1C6E:
	defb 0c9h	; 1c6e

; ======================================================================
; CODIGO 0x1c6f..0x1cc1  (82 bytes)
; ======================================================================


principio_de_la_bajada:		; Los rivales y el corredor, a su sitio
	ld hl,03bffh		;1c6f
	ld (0199bh),hl		;1c72   ; guarda la energia
	xor a			;1c75   ; A a cero, para la velocidad del corredor
	ld (01dc9h),a		;1c76   ; guarda la velocidad del corredor
	ld (030fbh),a		;1c79   ; guarda la cuenta de la posicion
	ld (0199fh),a		;1c7c   ; guarda si esta vuelta va mas despacio
	ld (06b9ah),a		;1c7f   ; guarda si esta dentro del tunel
	ld (02085h),a		;1c82   ; guarda la cuenta para pararse
	ld a,008h		;1c85   ; 8, para el rumbo del corredor
	ld (06b90h),a		;1c87   ; guarda el rumbo del corredor
	ld a,0ffh		;1c8a   ; 0xFF, para el rumbo al que rebota
	ld (020d8h),a		;1c8c   ; guarda el rumbo al que rebota
	ld hl,00111h		;1c8f
	ld (06b8bh),hl		;1c92   ; guarda la columna del corredor en el mapa
	ld hl,00010h		;1c95
	ld (06b8eh),hl		;1c98   ; guarda la linea del corredor en el mapa
	ld hl,06b8ah		;1c9b   ; la columna del corredor en el mapa, con decimales
	ld de,0204fh		;1c9e   ; el sitio recordado
	ld bc,00008h		;1ca1   ; 8 bytes
	ldir		;1ca4   ; copia la columna del corredor en el mapa en: el sitio recordado
	ld hl,06b8ah		;1ca6   ; la columna del corredor en el mapa, con decimales
	ld de,02058h		;1ca9   ; el sitio recordado la vez anterior
	ld bc,00008h		;1cac   ; 8 bytes
	ldir		;1caf   ; copia la columna del corredor en el mapa en: el sitio recordado la vez anterior
	ld hl,02e60h		;1cb1   ; trece, de diez bytes
	ld de,02ee2h		;1cb4   ; trece, de diez bytes
	ld bc,00082h		;1cb7   ; 130 bytes
	ldir		;1cba   ; copia trece, de diez bytes en: trece, de diez bytes
	xor a			;1cbc   ; A a cero, para la cuenta de vueltas
	ld (01cc1h),a		;1cbd   ; guarda la cuenta de vueltas
	ret			;1cc0   ; fin de principio_de_la_bajada

; ----------------------------------------------------------------------
; DATOS var_1CC1: La cuenta de vueltas
;   0x1cc1..0x1cc2  (1 bytes)
DATA_var_1CC1:
	defb 000h	; 1cc1

; ======================================================================
; CODIGO 0x1cc2..0x1dc9  (263 bytes)
; ======================================================================


mueve_al_corredor:		; Hacia abajo: cae solo, y solo gira entre dos rumbos
	ld e,a			;1cc2
	ld a,(01dc9h)		;1cc3   ; la velocidad del corredor
	and a			;1cc6   ; es cero? (la velocidad del corredor)
	jr nz,mueve_al_corredor_1		;1cc7   ; no: adelante, a 0x1CCD: el rumbo del corredor
	res 0,e		;1cc9   ; quita el bit 0 de E
	res 1,e		;1ccb   ; quita el bit 1 de E
mueve_al_corredor_1:
	ld hl,06b90h		;1ccd   ; el rumbo del corredor
	ld a,e			;1cd0
	and 003h		;1cd1   ; A: solo los bits de 3
	ex af,af'			;1cd3   ; guarda A en el otro juego: los mandos de la vuelta anterior
	ld a,(01dceh)		;1cd4   ; los mandos de la vuelta anterior
	cp 002h		;1cd7   ; los mandos de la vuelta anterior: 2?
	jr z,mueve_al_corredor_2		;1cd9   ; si: adelante, a 0x1CDF
	res 0,(hl)		;1cdb   ; quita el bit 0 del rumbo del corredor
	jr mueve_al_corredor_3		;1cdd   ; adelante, a 0x1CE5: los mandos de la vuelta anterior
mueve_al_corredor_2:
	ld a,(hl)			;1cdf   ; lee el rumbo del corredor
	cp 00ah		;1ce0   ; el rumbo del corredor: 0x0A?
	jr nc,mueve_al_corredor_3		;1ce2   ; no: adelante, a 0x1CE5: los mandos de la vuelta anterior
	inc (hl)			;1ce4   ; el rumbo del corredor + 1
mueve_al_corredor_3:
	ex af,af'			;1ce5   ; recupera el A guardado: los mandos de la vuelta anterior
	ld (01dceh),a		;1ce6   ; guarda los mandos de la vuelta anterior
	ld a,(hl)			;1ce9   ; lee el rumbo del corredor
	bit 1,e		;1cea   ; bit 1 de E?
	jr z,mueve_al_corredor_4		;1cec   ; no: adelante, a 0x1CF4: seis, lo mas a la derecha
	cp 00ah		;1cee   ; diez es lo mas que gira a la izquierda de quien mira
	call z,mas_a_la_izquierda		;1cf0   ; ya no gira mas
	inc a			;1cf3
mueve_al_corredor_4:
	bit 0,e		;1cf4   ; bit 0 de E?
	jr z,mueve_al_corredor_5		;1cf6   ; no: adelante, a 0x1CFE: dieciseis rumbos
	cp 006h		;1cf8   ; seis, lo mas a la derecha
	call z,mas_a_la_derecha		;1cfa   ; ya no gira mas
	dec a			;1cfd
mueve_al_corredor_5:
	and 00fh		;1cfe   ; dieciseis rumbos
	ld (hl),a			;1d00   ; lo guarda donde apunta HL: dieciseis rumbos
	ld d,a			;1d01
	ld hl,01dc9h		;1d02   ; la velocidad del corredor
	ld a,(hl)			;1d05   ; lee la velocidad del corredor
	bit 3,e		;1d06   ; bit 3 de E?
	jr z,mueve_al_corredor_6		;1d08   ; no: adelante, a 0x1D13: cuesta abajo: acelera sin tocar nada
	and a			;1d0a   ; mira si A es cero
	jr z,mueve_al_corredor_6		;1d0b   ; si: adelante, a 0x1D13: cuesta abajo: acelera sin tocar nada
	sub 006h		;1d0d   ; arriba es el freno
	jp p,mueve_al_corredor_6		;1d0f   ; segun el signo, adelante
	xor a			;1d12   ; A a cero, y sin acarreo
mueve_al_corredor_6:
	add a,004h		;1d13   ; cuesta abajo: acelera sin tocar nada
	bit 2,e		;1d15   ; bit 2 de E?
	jr z,mueve_al_corredor_7		;1d17   ; no: adelante, a 0x1D1B: 0x3F es el tope
	add a,002h		;1d19   ; abajo, todavia mas
mueve_al_corredor_7:
	cp 040h		;1d1b   ; 0x3F es el tope
	jr c,mueve_al_corredor_8		;1d1d   ; si: adelante, a 0x1D21
	ld a,03fh		;1d1f   ; 0x3F, para guardarlo en la velocidad del corredor
mueve_al_corredor_8:
	ld (hl),a			;1d21   ; lo guarda en la velocidad del corredor
	ld b,a			;1d22   ; 0x3F, para guardarlo en la velocidad del corredor, a B
	and 030h		;1d23   ; 0x3F, para guardarlo en la velocidad del corredor: solo los bits de 0x30
	res 0,d		;1d25   ; quita el bit 0 de D
	or d			;1d27   ; 0x3F, junto con D
	add a,a			;1d28   ; dos bytes por etapa
	ld hl,01dcfh		;1d29   ; lo que avanza por rumbo, a cuatro velocidades
	add a,l			;1d2c   ; HL + A, sin tocar otros registros: lo que avanza por rumbo, a cuatro velocidades
	ld l,a			;1d2d   ; L, ya sumado
	adc a,h			;1d2e   ; el acarreo pasa a H
	sub l			;1d2f   ; sin contar L dos veces
	ld h,a			;1d30   ; H, ya sumado: HL listo
	push hl			;1d31   ; HL pasa a IX
	pop ix		;1d32   ; y ya esta en IX
	ld l,(ix+000h)		;1d34   ; lo que avanza de lado
	ld h,000h		;1d37   ; H a cero, para multiplicar solo L
	ld b,h			;1d39   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1d3a   ; bit 7 de lo que avanza de lado?
	jr z,mueve_al_corredor_9		;1d3c   ; no: adelante, a 0x1D41: la columna del corredor en el mapa
	ld h,0ffh		;1d3e
	ld b,h			;1d40
mueve_al_corredor_9:
	add hl,hl			;1d41   ; HL x 2, y quedan 2
	add hl,hl			;1d42   ; HL x 2, y quedan 1
	add hl,hl			;1d43   ; HL x 2, y ya esta
	ex de,hl			;1d44   ; HL pasa a DE, y al reves
	ld hl,(06b8ah)		;1d45   ; la columna del corredor en el mapa, con decimales
	ld a,(06b8ch)		;1d48   ; la columna, byte alto
	add hl,de			;1d4b   ; la columna del corredor en el mapa + DE
	adc a,b			;1d4c   ; la columna, byte alto + B
	ld (06b8ah),hl		;1d4d   ; guarda la columna del corredor en el mapa, con decimales
	ld (06b8ch),a		;1d50   ; guarda la columna, byte alto
	ld l,(ix+001h)		;1d53   ; lo que avanza de arriba abajo
	ld h,000h		;1d56   ; H a cero, para multiplicar solo L
	ld b,h			;1d58   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1d59   ; bit 7 de lo que avanza de arriba abajo?
	jr z,mueve_al_corredor_10		;1d5b   ; no: adelante, a 0x1D60: la linea del corredor en el mapa
	ld h,0ffh		;1d5d
	ld b,h			;1d5f
mueve_al_corredor_10:
	add hl,hl			;1d60   ; HL x 2, y quedan 2
	add hl,hl			;1d61   ; HL x 2, y quedan 1
	add hl,hl			;1d62   ; HL x 2, y ya esta
	ex de,hl			;1d63   ; HL pasa a DE, y al reves
	ld hl,(06b8dh)		;1d64   ; la linea del corredor en el mapa, con decimales
	ld a,(06b8fh)		;1d67   ; la linea, byte alto
	add hl,de			;1d6a   ; la linea del corredor en el mapa + DE
	adc a,b			;1d6b   ; la linea, byte alto + B
	ld (06b8dh),hl		;1d6c   ; guarda la linea del corredor en el mapa, con decimales
	ld (06b8fh),a		;1d6f   ; guarda la linea, byte alto
	ld hl,(01dcah)		;1d72   ; lo andado para el pedaleo
	add hl,de			;1d75   ; lo andado para el pedaleo + DE
	ld a,h			;1d76   ; lo andado para el pedaleo, byte alto, a A
	cp 003h		;1d77   ; lo andado para el pedaleo, byte alto: 3?
	jr c,mueve_al_corredor_11		;1d79   ; si: adelante, a 0x1D7D: lo andado para el pedaleo
	ld h,000h		;1d7b
mueve_al_corredor_11:
	ld (01dcah),hl		;1d7d   ; guarda lo andado para el pedaleo
	ld a,(06b90h)		;1d80   ; el rumbo del corredor
	ld hl,01eafh		;1d83   ; cual de los dibujos
	add a,l			;1d86   ; HL + A, sin tocar otros registros: cual de los dibujos
	ld l,a			;1d87   ; L, ya sumado
	adc a,h			;1d88   ; el acarreo pasa a H
	sub l			;1d89   ; sin contar L dos veces
	ld h,a			;1d8a   ; H, ya sumado: HL listo
	ld b,(hl)			;1d8b
	ld a,(06b90h)		;1d8c   ; el rumbo del corredor
	bit 0,a		;1d8f   ; bit 0 del rumbo del corredor?
	jr nz,mueve_al_corredor_12		;1d91   ; si: adelante, a 0x1D98: B, que figura
	ld a,(01dcbh)		;1d93   ; el paso del pedaleo
	add a,b			;1d96   ; el paso del pedaleo + B
	ld b,a			;1d97
mueve_al_corredor_12:
	ld d,038h		;1d98
	ld e,058h		;1d9a
	call apunta_una_figura		;1d9c   ; B, que figura
	ei			;1d9f   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1da0   ; fin de mueve_al_corredor
mas_a_la_izquierda:		; Ya no gira mas: se corre un sitio
	push hl			;1da1   ; guarda HL: hace falta para otra cosa (la columna del corredor en el mapa)
	ld hl,(06b8bh)		;1da2   ; la columna del corredor en el mapa
	dec hl			;1da5   ; HL, al byte de antes de la columna del corredor en el mapa
	ld (06b8bh),hl		;1da6   ; guarda la columna del corredor en el mapa
	pop hl			;1da9   ; HL otra vez, como en 0x1DA1
	dec a			;1daa
	ret			;1dab   ; fin de mas_a_la_izquierda
mas_a_la_derecha:		; Ya no gira mas: se corre un sitio
	push hl			;1dac   ; guarda HL: hace falta para otra cosa (la columna del corredor en el mapa)
	ld hl,(06b8bh)		;1dad   ; la columna del corredor en el mapa
	inc hl			;1db0   ; HL al byte siguiente de la columna del corredor en el mapa
	ld (06b8bh),hl		;1db1   ; guarda la columna del corredor en el mapa
	pop hl			;1db4   ; HL otra vez, como en 0x1DAC
	inc a			;1db5
	ret			;1db6   ; fin de mas_a_la_derecha
rival_a_la_izquierda:		; Se corre un sitio
	dec a			;1db7
	dec (iy+000h)		;1db8   ; la columna del rival, uno menos
	ret nc			;1dbb   ; sale de rival_a_la_izquierda si no hay acarreo: la columna del rival, uno menos
	dec (iy+001h)		;1dbc   ; la columna, byte alto, uno menos
	ret			;1dbf   ; fin de rival_a_la_izquierda
rival_a_la_derecha:		; Se corre un sitio
	inc a			;1dc0
	inc (iy+000h)		;1dc1   ; la columna del rival, uno mas
	ret nc			;1dc4   ; sale de rival_a_la_derecha si no hay acarreo: la columna del rival, uno mas
	inc (iy+001h)		;1dc5   ; la columna, byte alto, uno mas
	ret			;1dc8   ; fin de rival_a_la_derecha

; ----------------------------------------------------------------------
; DATOS variables_del_corredor: La velocidad, lo andado, el paso y los mandos
;   0x1dc9..0x1dcf  (6 bytes)
DATA_variables_del_corredor:
	defb 000h,000h,000h,000h,000h,000h	; 1dc9

; ----------------------------------------------------------------------
; DATOS pasos_del_corredor: Lo que avanza por rumbo, a cuatro velocidades
;   0x1dcf..0x1e4f  (128 bytes)
DATA_pasos_del_corredor:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dcf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1ddf  ................
	defb 000h,0f8h,008h,0f0h,008h,0f8h,010h,0f8h,008h,000h,010h,008h,008h,008h,008h,010h	; 1def  ................
	defb 000h,008h,0f8h,010h,0f8h,008h,0f0h,008h,0f8h,000h,0f0h,0f0h,0f8h,0f8h,0f8h,0f0h	; 1dff  ................
	defb 000h,0f0h,010h,0e0h,010h,0f0h,020h,0f0h,010h,000h,020h,010h,010h,010h,010h,020h	; 1e0f  ...... ... .... 
	defb 000h,010h,0f0h,020h,0f0h,010h,0e0h,010h,0f0h,000h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h	; 1e1f  ... ............
	defb 000h,0e0h,020h,0c0h,020h,0e0h,040h,0e0h,020h,000h,040h,020h,020h,020h,020h,040h	; 1e2f  .. . .@. .@    @
	defb 000h,020h,0e0h,040h,0e0h,020h,0c0h,020h,0e0h,000h,0c0h,0c0h,0e0h,0e0h,0e0h,0c0h	; 1e3f  . .@. . ........

; ----------------------------------------------------------------------
; DATOS pasos_de_los_rivales: Lo que avanzan por rumbo, a tres velocidades
;   0x1e4f..0x1eaf  (96 bytes)
DATA_pasos_de_los_rivales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e4f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e5f  ................
	defb 000h,0e8h,00ch,0e8h,018h,0e8h,018h,0f4h,018h,000h,018h,00ch,018h,018h,00ch,018h	; 1e6f  ................
	defb 000h,018h,0f4h,018h,0e8h,018h,0e8h,00ch,0e8h,000h,0e8h,0f4h,0e8h,0e8h,0f4h,0e8h	; 1e7f  ................
	defb 000h,0e0h,010h,0e0h,020h,0e0h,020h,0f0h,020h,000h,020h,010h,020h,020h,010h,020h	; 1e8f  .... . . . .  . 
	defb 000h,020h,0f0h,020h,0e0h,020h,0e0h,010h,0e0h,000h,0e0h,0f0h,0e0h,0e0h,0f0h,0e0h	; 1e9f  . . . ..........

; ----------------------------------------------------------------------
; DATOS figura_de_cada_rumbo: Cual de los dibujos
;   0x1eaf..0x1ebe  (15 bytes)
DATA_figura_de_cada_rumbo:
	defb 000h,000h,000h,000h,000h,000h,000h,006h,003h,00ah,007h,007h,007h,007h,007h	; 1eaf  ...............

; ======================================================================
; CODIGO 0x1ebe..0x1ef9  (59 bytes)
; ======================================================================


apunta_una_figura:		; B, que figura; E y D, donde
	ld hl,01ef9h		;1ebe   ; cuantas figuras hay apuntadas
	ld a,(hl)			;1ec1   ; lee cuantas figuras hay apuntadas
	inc (hl)			;1ec2   ; cuantas figuras hay apuntadas + 1
	add a,a			;1ec3   ; x 4: cuantas figuras hay apuntadas
	add a,a			;1ec4   ; dos bytes por etapa
	ld hl,01efah		;1ec5   ; figura, columna, linea y un byte sin usar
	add a,l			;1ec8   ; HL + A, sin tocar otros registros: figura, columna, linea y un byte sin usar
	ld l,a			;1ec9   ; L, ya sumado
	adc a,h			;1eca   ; el acarreo pasa a H
	sub l			;1ecb   ; sin contar L dos veces
	ld h,a			;1ecc   ; H, ya sumado: HL listo
	ld (hl),b			;1ecd
	inc hl			;1ece   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;1ecf
	inc hl			;1ed0   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;1ed1
	ret			;1ed2   ; fin de apunta_una_figura
pinta_las_figuras:		; Las apuntadas en esta vuelta
	ld hl,01ef9h		;1ed3   ; cuantas figuras hay apuntadas
	ld a,(hl)			;1ed6   ; lee cuantas figuras hay apuntadas
	and a			;1ed7   ; mira si A es cero
	ret z			;1ed8   ; sale de pinta_las_figuras si es cero
	ld (hl),000h		;1ed9   ; 0, en cuantas figuras hay apuntadas
	di			;1edb   ; sin interrupciones mientras: figura, columna, linea y un byte sin usar
	ld hl,01efah		;1edc   ; figura, columna, linea y un byte sin usar
pinta_las_figuras_1:
	push af			;1edf   ; guarda A y banderas mientras llama a pinta_un_ciclista
	ld b,(hl)			;1ee0   ; B, de figura, columna, linea y un byte sin usar
	inc hl			;1ee1   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	ld e,(hl)			;1ee2   ; E, byte bajo de figura, columna, linea y un byte sin usar
	inc hl			;1ee3   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	ld d,(hl)			;1ee4   ; D, byte alto de figura, columna, linea y un byte sin usar
	inc hl			;1ee5   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	inc hl			;1ee6   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	sla b		;1ee7   ; figura, columna, linea y un byte sin usar: x 2
	ld a,e			;1ee9   ; figura, columna, linea y un byte sin usar, a A
	and 002h		;1eea   ; figura, columna, linea y un byte sin usar: solo los bits de 2
	rrca			;1eec   ; figura, columna, linea y un byte sin usar: gira a la derecha
	or b			;1eed   ; figura, junto con figura
	ld b,a			;1eee   ; figura, columna, linea y un byte sin usar, a B
	push hl			;1eef   ; guarda HL mientras llama a pinta_un_ciclista
	call pinta_un_ciclista		;1ef0   ; 24 por 24 puntos, recortado en los bordes
	pop hl			;1ef3   ; HL otra vez, como en 0x1EEF
	pop af			;1ef4   ; A y banderas otra vez, como en 0x1EDF
	dec a			;1ef5
	jr nz,pinta_las_figuras_1		;1ef6   ; no: atras, a 0x1EDF
	ret			;1ef8   ; fin de pinta_las_figuras

; ----------------------------------------------------------------------
; DATOS var_1EF9: Cuantas figuras hay apuntadas
;   0x1ef9..0x1efa  (1 bytes)
DATA_var_1EF9:
	defb 000h	; 1ef9

; ----------------------------------------------------------------------
; DATOS figuras_apuntadas: Figura, columna, linea y un byte sin usar
;   0x1efa..0x1f4a  (80 bytes)
DATA_figuras_apuntadas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,017h,040h,02fh,02eh	; 1efa  .............@/.
	defb 02eh,0aah,023h,018h,00ah,00ah,019h,01ah,000h,000h,000h,000h,000h,000h,000h,000h	; 1f0a  ..#.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,017h,040h,040h,040h,040h,040h,037h,01bh	; 1f1a  .........@@@@@7.
	defb 00ah,00ah,01ch,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f2a  ................
	defb 000h,000h,000h,000h,016h,0bdh,038h,039h,000h,040h,040h,040h,001h,002h,00ah,003h	; 1f3a  ......89.@@@....

; ======================================================================
; CODIGO 0x1f4a..0x204e  (260 bytes)
; ======================================================================


corredor_de_amarillo:		; Nueve casillas de alrededor, si eran blancas
	ld hl,(06b98h)		;1f4a   ; la esquina de la vista
	ld a,l			;1f4d   ; la esquina de la vista, byte bajo, a A
	and 003h		;1f4e   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;1f50   ; la esquina de la vista, byte bajo, a B
	ld a,h			;1f51   ; la esquina de la vista, byte alto, a A
	and 003h		;1f52   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;1f54   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;1f55   ; y otra vez por dos
	add a,a			;1f56   ; y otra vez por dos
	add a,a			;1f57   ; y otra vez por dos
	add a,a			;1f58   ; y otra vez por dos
	add a,b			;1f59   ; y se le suma B, para llegar al sitio
	ld hl,087e6h		;1f5a   ; dos bytes que nadie usa
	add a,l			;1f5d   ; HL + A, sin tocar otros registros: dos bytes que nadie usa
	ld l,a			;1f5e   ; L, ya sumado
	adc a,h			;1f5f   ; el acarreo pasa a H
	sub l			;1f60   ; sin contar L dos veces
	ld h,a			;1f61   ; H, ya sumado: HL listo
	ex de,hl			;1f62   ; HL pasa a DE, y al reves
	ld hl,000ebh		;1f63   ; 0x00EB: a lo que se suma
	add hl,de			;1f66   ; 0x00EB: a lo que se suma + DE
	ld e,070h		;1f67   ; 0x70, para E en 0x00EB: a lo que se suma
	ld bc,0001eh		;1f69
	ld a,078h		;1f6c   ; 0x78, a comparar con 0x00EB: a lo que se suma
	cp (hl)			;1f6e   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_1		;1f6f   ; no: adelante, a 0x1F72
	ld (hl),e			;1f71   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_1:
	inc hl			;1f72   ; HL al byte siguiente, que es el que toca
	cp (hl)			;1f73   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_2		;1f74   ; no: adelante, a 0x1F77
	ld (hl),e			;1f76   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_2:
	inc hl			;1f77   ; HL al byte siguiente, que es el que toca
	cp (hl)			;1f78   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_3		;1f79   ; no: adelante, a 0x1F7C
	ld (hl),e			;1f7b   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_3:
	add hl,bc			;1f7c   ; 0x00EB: a lo que se suma + BC
	cp (hl)			;1f7d   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_4		;1f7e   ; no: adelante, a 0x1F81
	ld (hl),e			;1f80   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_4:
	inc hl			;1f81   ; HL al byte siguiente, que es el que toca
	cp (hl)			;1f82   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_5		;1f83   ; no: adelante, a 0x1F86
	ld (hl),e			;1f85   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_5:
	inc hl			;1f86   ; HL al byte siguiente, que es el que toca
	cp (hl)			;1f87   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_6		;1f88   ; no: adelante, a 0x1F8B
	ld (hl),e			;1f8a   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_6:
	add hl,bc			;1f8b   ; 0x00EB: a lo que se suma + BC
	cp (hl)			;1f8c   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_7		;1f8d   ; no: adelante, a 0x1F90
	ld (hl),e			;1f8f   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_7:
	inc hl			;1f90   ; HL al byte siguiente, que es el que toca
	cp (hl)			;1f91   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_8		;1f92   ; no: adelante, a 0x1F95
	ld (hl),e			;1f94   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_8:
	inc hl			;1f95   ; HL al byte siguiente, que es el que toca
	cp (hl)			;1f96   ; 0x78, contra 0x00EB: a lo que se suma
	jr nz,corredor_de_amarillo_9		;1f97   ; no: adelante, a 0x1F9A
	ld (hl),e			;1f99   ; guarda E en 0x00EB: a lo que se suma
corredor_de_amarillo_9:
	add hl,bc			;1f9a   ; 0x00EB: a lo que se suma + BC
	ret			;1f9b   ; fin de corredor_de_amarillo
mira_la_cuneta:		; La casilla de delante del corredor
	ld hl,(06b98h)		;1f9c   ; la esquina de la vista
	ld a,l			;1f9f   ; la esquina de la vista, byte bajo, a A
	and 003h		;1fa0   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;1fa2   ; la esquina de la vista, byte bajo, a B
	ld a,h			;1fa3   ; la esquina de la vista, byte alto, a A
	and 003h		;1fa4   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;1fa6   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;1fa7   ; y otra vez por dos
	add a,a			;1fa8   ; y otra vez por dos
	add a,a			;1fa9   ; y otra vez por dos
	add a,a			;1faa   ; y otra vez por dos
	add a,b			;1fab   ; y se le suma B, para llegar al sitio
	ld hl,087e6h		;1fac   ; dos bytes que nadie usa
	add a,l			;1faf   ; HL + A, sin tocar otros registros: dos bytes que nadie usa
	ld l,a			;1fb0   ; L, ya sumado
	adc a,h			;1fb1   ; el acarreo pasa a H
	sub l			;1fb2   ; sin contar L dos veces
	ld h,a			;1fb3   ; H, ya sumado: HL listo
	ex de,hl			;1fb4   ; HL pasa a DE, y al reves
	ld hl,000ech		;1fb5   ; 0x00EC: a lo que se suma
	add hl,de			;1fb8   ; 0x00EC: a lo que se suma + DE
	ld (030d6h),hl		;1fb9   ; guarda el sitio del corredor en los colores
	xor a			;1fbc   ; A a cero, para si va por fuera de la carretera
	ld d,a			;1fbd
	ld (020d9h),a		;1fbe   ; guarda si va por fuera de la carretera
	ld bc,00040h		;1fc1   ; 64: para sumarlo
	add hl,bc			;1fc4   ; 0x00EC: a lo que se suma + 64
	ld a,(06b90h)		;1fc5   ; el rumbo del corredor
	sub 006h		;1fc8   ; el rumbo del corredor - 6
	srl a		;1fca   ; el rumbo del corredor: entre 2
	ld c,a			;1fcc   ; el rumbo del corredor, a C
	ld a,l			;1fcd   ; 0x00EC: a lo que se suma, byte bajo, a A
	sub c			;1fce   ; 0x00EC: a lo que se suma, byte bajo - el rumbo del corredor
	ld l,a			;1fcf   ; 0x00EC - el rumbo del corredor, a L
	ld a,004h		;1fd0
	call mira_una_casilla		;1fd2   ; si no es carretera, se cae y va al ultimo sitio recordado
	ld a,d			;1fd5
	ld (020d7h),a		;1fd6   ; guarda lo que ha tocado en la cuneta
	ld hl,02084h		;1fd9   ; si se acaba de caer
	ld a,(hl)			;1fdc   ; lee si se acaba de caer
	or a			;1fdd   ; si se acaba de caer: es cero?
	jp nz,se_ha_caido		;1fde   ; no: pide la parada
	ld a,d			;1fe1
	and a			;1fe2   ; mira si A es cero
	ret nz			;1fe3   ; sale de mira_la_cuneta si no es cero
	jr z,recuerda_el_sitio		;1fe4   ; si: cada ocho lineas, por si se cae
	call nz,frena_mucho		;1fe6   ; dieciseis menos, sin bajar de dieciseis
	cp 002h		;1fe9   ; solo ha tocado por un lado
	jr nz,mira_la_cuneta_1		;1feb   ; no: adelante, a 0x1FFB: el rumbo del corredor
	ld a,(06b90h)		;1fed   ; el rumbo del corredor
	cp 008h		;1ff0   ; el rumbo del corredor: 8?
	ret c			;1ff2   ; sale de mira_la_cuneta si es menor (el rumbo del corredor)
	neg		;1ff3   ; el rumbo, en el espejo
	and 00fh		;1ff5   ; el rumbo del corredor: solo los bits de 0x0F
	ld (020d8h),a		;1ff7   ; guarda el rumbo al que rebota
	ret			;1ffa   ; fin de mira_la_cuneta
mira_la_cuneta_1:
	cp 001h		;1ffb   ; 1?
	jr nz,mira_la_cuneta_2		;1ffd   ; no: adelante, a 0x200D: el rumbo del corredor
	ld a,(06b90h)		;1fff   ; el rumbo del corredor
	cp 008h		;2002   ; el rumbo del corredor: 8?
	ret nc			;2004   ; sale de mira_la_cuneta si es mayor o igual (el rumbo del corredor)
	neg		;2005   ; el rumbo del corredor, con el signo cambiado
	and 00fh		;2007   ; el rumbo del corredor: solo los bits de 0x0F
	ld (020d8h),a		;2009   ; guarda el rumbo al que rebota
	ret			;200c   ; fin de mira_la_cuneta
mira_la_cuneta_2:
	add a,a			;200d   ; de doble en doble, hasta por 4
	add a,a			;200e   ; de doble en doble, hasta por 4
	ld d,a			;200f
	ld a,(06b90h)		;2010   ; el rumbo del corredor
	and 00ch		;2013   ; el rumbo del corredor: solo los bits de 0x0C
	rrca			;2015   ; el rumbo del corredor: gira a la derecha
	rrca			;2016   ; el rumbo del corredor: gira a la derecha
	or d			;2017   ; el rumbo del corredor, junto con D
	ld hl,020dah		;2018   ; por las casillas tocadas y el cuadrante
	add a,l			;201b   ; HL + A, sin tocar otros registros: por las casillas tocadas y el cuadrante
	ld l,a			;201c   ; L, ya sumado
	adc a,h			;201d   ; el acarreo pasa a H
	sub l			;201e   ; sin contar L dos veces
	ld h,a			;201f   ; H, ya sumado: HL listo
	ld a,(hl)			;2020   ; lee el byte que toca: el rumbo al que rebota
	ld (020d8h),a		;2021   ; guarda el rumbo al que rebota
	ret			;2024   ; fin de mira_la_cuneta
recuerda_el_sitio:		; Cada ocho lineas, por si se cae
	ld hl,06b8eh		;2025   ; la linea del corredor en el mapa
	ld a,(hl)			;2028   ; lee la linea del corredor en el mapa
	and 007h		;2029   ; solo cada ocho lineas
	ret nz			;202b   ; sale de recuerda_el_sitio si no es cero: solo cada ocho lineas
	ld a,(hl)			;202c   ; lee la linea del corredor en el mapa
	ld hl,0204eh		;202d   ; la ultima linea recordada
	cp (hl)			;2030   ; la linea del corredor en el mapa, contra la ultima linea recordada
	ret z			;2031   ; sale de recuerda_el_sitio si es igual
	push de			;2032   ; guarda DE: el bucle lo gasta
	push bc			;2033   ; guarda BC: el bucle lo gasta
	ld (hl),a			;2034   ; lo guarda en la ultima linea recordada
	ld hl,0204fh		;2035   ; el sitio recordado
	ld de,02058h		;2038   ; el sitio recordado la vez anterior
	ld bc,00007h		;203b   ; 7 bytes
	ldir		;203e   ; copia el sitio recordado en: el sitio recordado la vez anterior
	ld hl,06b8ah		;2040   ; la columna del corredor en el mapa, con decimales
	ld de,0204fh		;2043   ; el sitio recordado
	ld bc,00007h		;2046   ; 7 bytes
	ldir		;2049   ; copia la columna del corredor en el mapa en: el sitio recordado
	pop bc			;204b   ; BC otra vez, como en 0x2033
	pop de			;204c   ; DE otra vez, como en 0x2032
	ret			;204d   ; fin de recuerda_el_sitio

; ----------------------------------------------------------------------
; DATOS sitios_recordados: La linea del ultimo, el ultimo y el anterior
;   0x204e..0x2061  (19 bytes)
DATA_sitios_recordados:
	defb 000h,000h,0b8h,004h,000h,000h,001h,000h,000h,000h,000h,0b8h,004h,000h,000h,001h	; 204e  ................
	defb 000h,000h,000h	; 205e

; ======================================================================
; CODIGO 0x2061..0x2084  (35 bytes)
; ======================================================================


se_ha_caido:		; Pide la parada
	ld (hl),000h		;2061   ; 0, en si se acaba de caer
	ld a,002h		;2063   ; una vuelta mas antes de pararse, para que se vea
	ld (02085h),a		;2065   ; guarda la cuenta para pararse
	ret			;2068   ; fin de se_ha_caido
espera_tras_la_caida:		; Una tecla, con los relojes parados
	ld hl,02085h		;2069   ; la cuenta para pararse
	ld a,(hl)			;206c   ; lee la cuenta para pararse
	and a			;206d   ; mira si A es cero
	ret z			;206e   ; sale de espera_tras_la_caida si es cero
	dec (hl)			;206f   ; la cuenta para pararse - 1
	ret nz			;2070   ; sale de espera_tras_la_caida si no es cero
	xor a			;2071   ; A a cero, para la cuenta para pararse
	ld (02085h),a		;2072   ; guarda la cuenta para pararse
	ld (01641h),a		;2075   ; los relojes se paran mientras tanto
	call espera_que_suelten		;2078   ; todas
	call espera_una_tecla		;207b   ; hasta que no se pulsa algo no sigue
	ld a,001h		;207e   ; 1, para si los relojes estan en marcha
	ld (01641h),a		;2080   ; guarda si los relojes estan en marcha
	ret			;2083   ; fin de espera_tras_la_caida

; ----------------------------------------------------------------------
; DATOS variables_2084: si se acaba de caer; la cuenta para pararse
;   0x2084..0x2086  (2 bytes)
DATA_variables_2084:
	defb 000h,000h	; 2084

; ======================================================================
; CODIGO 0x2086..0x20d7  (81 bytes)
; ======================================================================


mira_una_casilla:		; Si no es carretera, se cae y va al ultimo sitio recordado
	ld b,a			;2086
	ld a,(hl)			;2087   ; lee el byte que toca: con brillo es carretera
	bit 6,a		;2088   ; con brillo es carretera
	ret nz			;208a   ; sale de mira_una_casilla si no es cero: con brillo es carretera
	ld a,b			;208b
	or d			;208c
	ld d,a			;208d
	call frena_un_poco		;208e   ; dos menos, sin bajar de dieciseis
	ld a,001h		;2091   ; 1, para si va por fuera de la carretera
	ld (020d9h),a		;2093   ; guarda si va por fuera de la carretera
	ld a,003h		;2096   ; 3, para un sonido que nadie toca
	ld (01155h),a		;2098   ; guarda un sonido que nadie toca
	ld a,b			;209b
	or d			;209c
	ld d,a			;209d
	push hl			;209e   ; guarda HL: el bucle lo gasta
	push de			;209f   ; guarda DE, que saldra en BC
	push bc			;20a0   ; guarda BC, que saldra en DE
	ld hl,02058h		;20a1   ; el penultimo sitio recordado, no el ultimo
	ld de,06b8ah		;20a4   ; la columna del corredor en el mapa, con decimales
	ld bc,00007h		;20a7   ; 7 bytes
	ldir		;20aa   ; copia el sitio recordado la vez anterior en: la columna del corredor en el mapa
	ld a,001h		;20ac   ; 1, para si se acaba de caer
	ld (02084h),a		;20ae   ; guarda si se acaba de caer
	pop de			;20b1   ; DE, con lo que habia en BC
	pop bc			;20b2   ; BC, con lo que habia en DE
	pop hl			;20b3   ; HL otra vez, como en 0x209E
	ret			;20b4   ; fin de mira_una_casilla
frena_mucho:		; Dieciseis menos, sin bajar de dieciseis
	push af			;20b5   ; guarda A y banderas: hace falta para otra cosa (la velocidad del corredor)
	ld a,(01dc9h)		;20b6   ; la velocidad del corredor
	sub 010h		;20b9   ; la velocidad del corredor - 0x10
	cp 010h		;20bb   ; la velocidad del corredor: 0x10?
	jr nc,frena_mucho_1		;20bd   ; no: adelante, a 0x20C1: la velocidad del corredor
	ld a,010h		;20bf   ; 0x10, para la velocidad del corredor
frena_mucho_1:
	ld (01dc9h),a		;20c1   ; guarda la velocidad del corredor
	pop af			;20c4   ; A y banderas otra vez, como en 0x20B5
	ret			;20c5   ; fin de frena_mucho
frena_un_poco:		; Dos menos, sin bajar de dieciseis
	push af			;20c6   ; guarda A y banderas: hace falta para otra cosa (la velocidad del corredor)
	ld a,(01dc9h)		;20c7   ; la velocidad del corredor
	sub 002h		;20ca   ; la velocidad del corredor - 2
	cp 010h		;20cc   ; la velocidad del corredor: 0x10?
	jr nc,frena_un_poco_1		;20ce   ; no: adelante, a 0x20D2: la velocidad del corredor
	ld a,010h		;20d0   ; 0x10, para la velocidad del corredor
frena_un_poco_1:
	ld (01dc9h),a		;20d2   ; guarda la velocidad del corredor
	pop af			;20d5   ; A y banderas otra vez, como en 0x20C6
	ret			;20d6   ; fin de frena_un_poco

; ----------------------------------------------------------------------
; DATOS variables_20D7: lo que ha tocado en la cuneta; el rumbo al que rebota;
;   si va por fuera de la carretera
;   0x20d7..0x20da  (3 bytes)
DATA_variables_20D7:
	defb 000h,000h,000h	; 20d7

; ----------------------------------------------------------------------
; DATOS rumbo_tras_el_choque: Por las casillas tocadas y el cuadrante; 0xFF,
;   ninguno
;   0x20da..0x211a  (64 bytes)
DATA_rumbo_tras_el_choque:
	defb 0ffh,0ffh,0ffh,0ffh,00eh,00eh,00ah,0ffh,002h,0ffh,006h,004h,0ffh,0ffh,0ffh,0ffh	; 20da  ................
	defb 0ffh,002h,00ah,00ah,0ffh,000h,00ch,0ffh,0ffh,0ffh,004h,000h,000h,0ffh,000h,0ffh	; 20ea  ................
	defb 008h,0ffh,0ffh,0ffh,00ch,008h,0ffh,0ffh,004h,0ffh,008h,008h,008h,0ffh,008h,00ah	; 20fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00ch,0ffh,00ch,0ffh,004h,0ffh,004h,0ffh,0ffh,0ffh,0ffh	; 210a  ................

; ======================================================================
; CODIGO 0x211a..0x21a8  (142 bytes)
; ======================================================================


mira_los_tuneles:		; Al llegar a un corte, salta al trozo siguiente del mapa
	ld hl,(06b8eh)		;211a   ; la linea del corredor en el mapa
	ld ix,021a8h		;211d   ; seis
	ld b,006h		;2121   ; 6 vueltas
mira_los_tuneles_1:
	push hl			;2123   ; guarda HL: hace falta para otra cosa (la linea donde se corta)
	ld e,(ix+000h)		;2124   ; la linea donde se corta
	ld d,(ix+001h)		;2127   ; la linea, byte alto
	and a			;212a   ; quita el acarreo antes de restar
	sbc hl,de		;212b   ; la linea del corredor en el mapa - DE
	pop hl			;212d   ; HL otra vez: si es el interior del tunel
	jr nz,mira_los_tuneles_2		;212e   ; no: adelante, a 0x2151
	ld a,(ix+006h)		;2130   ; si es el interior del tunel
	ld hl,06b9ah		;2133   ; si esta dentro del tunel
	ld (hl),a			;2136   ; lo guarda en si esta dentro del tunel
	ld l,(ix+002h)		;2137   ; la linea a la que pasa
	ld h,(ix+003h)		;213a   ; la linea nueva, byte alto
	ld (06b8eh),hl		;213d   ; guarda la linea del corredor en el mapa
	ld hl,(06b8bh)		;2140   ; la columna del corredor en el mapa
	ld c,(ix+004h)		;2143   ; lo que se corre de lado
	ld b,(ix+005h)		;2146   ; lo que se corre, byte alto
	add hl,bc			;2149   ; la columna del corredor en el mapa + BC
	ld (06b8bh),hl		;214a   ; guarda la columna del corredor en el mapa
	call deshace_la_pantalla		;214d   ; apaga casillas al azar y luego las que queden
	ret			;2150   ; fin de mira_los_tuneles
mira_los_tuneles_2:
	ld de,00007h		;2151   ; 7: para sumarlo
	add ix,de		;2154   ; IX, 7 mas: a lo que sigue
	djnz mira_los_tuneles_1		;2156   ; repite desde 0x2123, 6 vueltas: la linea donde se corta
	ret			;2158   ; fin de mira_los_tuneles
tunel_para_un_rival:		; El mismo salto
	push ix		;2159   ; guarda IX: hace falta para otra cosa (la linea del rival)
	ld l,(iy+002h)		;215b   ; la linea del rival
	ld h,(iy+003h)		;215e   ; la linea, byte alto
	ld bc,0fff9h		;2161   ; 7 menos, al sumarlo
	add hl,bc			;2164   ; HL + 7 menos, al sumarlo
	ld ix,021a8h		;2165   ; seis
	ld b,006h		;2169   ; 6 vueltas
tunel_para_un_rival_1:
	push hl			;216b   ; guarda HL: hace falta para otra cosa (la linea donde se corta)
	ld e,(ix+000h)		;216c   ; la linea donde se corta
	ld d,(ix+001h)		;216f   ; la linea, byte alto
	and a			;2172   ; quita el acarreo antes de restar
	sbc hl,de		;2173   ; 7 menos, al sumarlo - DE
	pop hl			;2175   ; HL otra vez: la linea a la que pasa
	jr nz,tunel_para_un_rival_2		;2176   ; no: adelante, a 0x219E
	ld l,(ix+002h)		;2178   ; la linea a la que pasa
	ld h,(ix+003h)		;217b   ; la linea nueva, byte alto
	ld bc,00007h		;217e   ; 7: para sumarlo
	add hl,bc			;2181   ; HL + 7
	ld (iy+002h),l		;2182   ; guarda la linea del rival
	ld (iy+003h),h		;2185   ; guarda la linea, byte alto
	ld e,(ix+004h)		;2188   ; lo que se corre de lado
	ld d,(ix+005h)		;218b   ; lo que se corre, byte alto
	ld l,(iy+000h)		;218e   ; la columna del rival
	ld h,(iy+001h)		;2191   ; la columna, byte alto
	add hl,de			;2194   ; HL + DE
	ld (iy+000h),l		;2195   ; guarda la columna del rival
	ld (iy+001h),h		;2198   ; guarda la columna, byte alto
	pop ix		;219b   ; IX otra vez, como en 0x2159
	ret			;219d   ; fin de tunel_para_un_rival
tunel_para_un_rival_2:
	ld de,00007h		;219e   ; 7: para sumarlo
	add ix,de		;21a1   ; IX, 7 mas: a lo que sigue
	djnz tunel_para_un_rival_1		;21a3   ; repite desde 0x216B, 6 vueltas: la linea donde se corta
	pop ix		;21a5   ; saca IX, que se guardo antes de llegar aqui
	ret			;21a7   ; fin de tunel_para_un_rival

; ----------------------------------------------------------------------
; DATOS tuneles: Seis: en que linea, a cual pasa, cuanto se corre y si es el
;   interior
;   0x21a8..0x21d2  (42 bytes)
DATA_tuneles:
	defb 072h,000h,08ch,000h,0fah,0ffh,001h,0bdh,000h,0e5h,000h,0f1h,0ffh,000h,0cah,002h	; 21a8  r...............
	defb 0e7h,002h,0f9h,0ffh,001h,015h,003h,03ch,003h,0f1h,0ffh,000h,018h,005h,03ch,005h	; 21b8  .......<......<.
	defb 0f1h,0ffh,001h,06dh,005h,094h,005h,0f1h,0ffh,000h	; 21c8  ...m......

; ======================================================================
; CODIGO 0x21d2..0x2208  (54 bytes)
; ======================================================================


lo_que_tapa_a_los_ciclistas:		; Matorrales y muros que se pintan encima
	ld iy,02214h		;21d2   ; quince
	ld b,00fh		;21d6   ; 15 vueltas
lo_que_tapa_a_los_ciclistas_1:
	push bc			;21d8   ; guarda BC mientras llama a esta_a_la_vista y pinta_una_figura
	call esta_a_la_vista		;21d9   ; con acarreo si no se ve
	jr c,lo_que_tapa_a_los_ciclistas_2		;21dc   ; si: adelante, a 0x21FF
	add a,a			;21de   ; x 8: con acarreo si no se ve
	add a,a			;21df   ; x 8: con acarreo si no se ve
	add a,a			;21e0   ; x 8: con acarreo si no se ve
	ld d,a			;21e1
	ex af,af'			;21e2   ; guarda A en el otro juego
	add a,a			;21e3   ; x 8: con acarreo si no se ve
	add a,a			;21e4   ; x 8: con acarreo si no se ve
	add a,a			;21e5   ; x 8: con acarreo si no se ve
	ld e,a			;21e6
	ld hl,02208h		;21e7   ; tres
	ld a,(iy+004h)		;21ea   ; cual de los tres dibujos
	add a,a			;21ed   ; x 4: cual de los tres dibujos
	add a,a			;21ee   ; x 4: cual de los tres dibujos
	add a,l			;21ef   ; HL + A, sin tocar otros registros: tres
	ld l,a			;21f0   ; L, ya sumado
	adc a,h			;21f1   ; el acarreo pasa a H
	sub l			;21f2   ; sin contar L dos veces
	ld h,a			;21f3   ; H, ya sumado: HL listo
	ld c,(hl)			;21f4   ; C, byte bajo de la direccion leida
	inc hl			;21f5   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;21f6   ; B, byte alto de la direccion leida
	inc hl			;21f7   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;21f8   ; lee el byte que toca
	inc hl			;21f9   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;21fa
	ld l,a			;21fb
	call pinta_una_figura		;21fc   ; de C bytes por B lineas, recortada en los bordes
lo_que_tapa_a_los_ciclistas_2:
	ld bc,00005h		;21ff   ; 5: para sumarlo
	add iy,bc		;2202   ; IY, 5 mas: a lo que sigue
	pop bc			;2204   ; BC otra vez, como en 0x21D8
	djnz lo_que_tapa_a_los_ciclistas_1		;2205   ; repite desde 0x21D8, 15 vueltas: con acarreo si no se ve
	ret			;2207   ; fin de lo_que_tapa_a_los_ciclistas

; ----------------------------------------------------------------------
; DATOS dibujos_que_tapan: Tres: bytes de ancho, lineas y donde estan
;   0x2208..0x2214  (12 bytes)
DATA_dibujos_que_tapan:
	defb 004h,018h,08ah,03dh,004h,020h,04ah,03eh,004h,018h,04ah,03fh	; 2208  ...=. J>..J?

; ----------------------------------------------------------------------
; DATOS sitios_de_lo_que_tapa: Quince: columna, linea y cual
;   0x2214..0x225f  (75 bytes)
DATA_sitios_de_lo_que_tapa:
	defb 012h,001h,07ah,000h,000h,010h,001h,07ah,000h,002h,018h,001h,07ah,000h,002h,016h	; 2214  ..z....z....z...
	defb 001h,079h,000h,002h,0d3h,000h,0ech,000h,001h,012h,001h,0d2h,002h,000h,010h,001h	; 2224  .y..............
	defb 0d2h,002h,002h,018h,001h,0d2h,002h,002h,016h,001h,0d1h,002h,002h,0d3h,000h,044h	; 2234  ...............D
	defb 003h,001h,012h,001h,02ah,005h,000h,010h,001h,02ah,005h,002h,018h,001h,02ah,005h	; 2244  ....*....*....*.
	defb 002h,016h,001h,029h,005h,002h,0d3h,000h,09ch,005h,001h	; 2254  ...).......

; ----------------------------------------------------------------------
; DATOS hueco_225F: Sitio para mas matorrales
;   0x225f..0x227c  (29 bytes)
DATA_hueco_225F:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h	; 225f  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 226f  .............

; ======================================================================
; CODIGO 0x227c..0x22eb  (111 bytes)
; ======================================================================


pinta_el_marcador:		; El mapa, los letreros y el reloj
	ld a,047h		;227c
	call pantalla_de_un_color		;227e   ; borra los puntos y pone el color A
	ld hl,02423h		;2281   ; 4 por 15, del Spectrum
	ld de,026c0h		;2284
	ld b,00fh		;2287
	ld c,004h		;2289
	call colores_de_un_dibujo		;228b   ; los del Spectrum, pasados a los del MSX
	ld hl,0245fh		;228e   ; 32 por 4, del Spectrum
	ld de,03020h		;2291
	ld b,004h		;2294
	ld c,020h		;2296
	call colores_de_un_dibujo		;2298   ; los del Spectrum, pasados a los del MSX
	ld hl,022ebh		;229b   ; 5 por 2 casillas
	ld b,0a0h		;229e
	ld c,008h		;22a0
	ld d,002h		;22a2
	ld e,005h		;22a4
	call ensenia_un_dibujo		;22a6   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,0233bh		;22a9   ; 6 por 2 casillas
	ld b,0a0h		;22ac
	ld c,0c8h		;22ae
	ld d,002h		;22b0
	ld e,006h		;22b2
	call ensenia_un_dibujo		;22b4   ; D filas de E casillas, de la memoria a la VRAM
	ld ix,02986h		;22b7
	ld b,0b0h		;22bb
	ld c,008h		;22bd
	call escribe_en_grande		;22bf   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,023c3h		;22c2   ; 6 casillas, y lo que sobra
	ld b,0a8h		;22c5
	ld c,060h		;22c7
	ld d,001h		;22c9
	ld e,006h		;22cb
	call ensenia_un_dibujo		;22cd   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,024dfh		;22d0   ; 4 por 15 casillas
	ld b,000h		;22d3
	ld c,0d8h		;22d5
	ld d,00fh		;22d7
	ld e,004h		;22d9
	call ensenia_un_dibujo		;22db   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,03067h		;22de   ; tres, de 16 por 16
	ld de,03800h		;22e1
	ld bc,00060h		;22e4
	call copia_a_vram		;22e7   ; BC bytes de HL a DE
	ret			;22ea   ; fin de pinta_el_marcador

; ----------------------------------------------------------------------
; DATOS letrero_tiempo_parcial: 5 por 2 casillas
;   0x22eb..0x233b  (80 bytes)
DATA_letrero_tiempo_parcial:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 22eb  ................
	defb 0ebh,0d1h,071h,0c0h,000h,08ah,01bh,04ah,020h,000h,08bh,015h,07ah,020h,000h,000h	; 22fb  ..q....J ...z ..
	defb 000h,000h,000h,000h,08bh,0d1h,041h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 230b  ......A.........
	defb 000h,000h,003h,08ch,0e3h,04ch,080h,000h,000h,000h,000h,000h,003h,09eh,0e4h,05eh	; 231b  .....L.........^
	defb 080h,002h,012h,094h,052h,080h,002h,012h,093h,052h,0e0h,000h,000h,000h,000h,000h	; 232b  ....R....R......

; ----------------------------------------------------------------------
; DATOS letrero_posicion: 6 por 2 casillas
;   0x233b..0x239b  (96 bytes)
DATA_letrero_posicion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 233b  ................
	defb 000h,000h,003h,08eh,034h,0e9h,0c9h,000h,002h,051h,045h,00ah,02dh,000h,003h,091h	; 234b  ....4....QE.-...
	defb 075h,00ah,02bh,000h,000h,000h,000h,000h,000h,000h,002h,00eh,064h,0e9h,0c9h,000h	; 235b  u.+.........d...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ah,043h,099h,0ceh	; 236b  ............:C..
	defb 077h,018h,000h,000h,000h,000h,000h,000h,032h,0c4h,03dh,0ceh,067h,03ch,022h,044h	; 237b  w.......2.=.g<"D
	defb 025h,029h,044h,0a4h,03ah,043h,0a5h,029h,074h,0a4h,000h,000h,000h,000h,000h,000h	; 238b  %)D.:C.)t.......

; ----------------------------------------------------------------------
; DATOS letrero_en_blanco: Para que parpadeen los demas
;   0x239b..0x23c3  (40 bytes)
DATA_letrero_en_blanco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 239b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 23bb  ........

; ----------------------------------------------------------------------
; DATOS letrero_velocidad: 6 casillas, y lo que sobra
;   0x23c3..0x2423  (96 bytes)
DATA_letrero_velocidad:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,08bh,0d0h,0e3h,02eh	; 23c3  ................
	defb 033h,080h,08ah,011h,014h,029h,04ah,040h,08bh,011h,014h,029h,07ah,040h,000h,000h	; 23d3  3....)J@...)z@..
	defb 000h,000h,000h,000h,073h,0dch,0e3h,02eh,04bh,080h,000h,000h,000h,000h,000h,000h	; 23e3  ....s...K.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,05eh,0e3h,0a6h	; 23f3  .............^..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c5h,058h,095h,0afh,000h,000h,084h,0d0h	; 2403  .........X......
	defb 0e4h,0a9h,000h,000h,0f4h,05eh,093h,0a9h,000h,000h,000h,000h,000h,000h,000h,000h	; 2413  .....^..........

; ----------------------------------------------------------------------
; DATOS colores_del_mapa_pequenio: 4 por 15, del Spectrum
;   0x2423..0x245f  (60 bytes)
DATA_colores_del_mapa_pequenio:
	defb 041h,041h,041h,043h,041h,041h,042h,043h,041h,003h,043h,044h,041h,041h,043h,043h	; 2423  AAACAABCA.CDAACC
	defb 041h,041h,041h,003h,041h,041h,042h,043h,041h,003h,042h,042h,041h,003h,043h,044h	; 2433  AAA.AABCA.BBA.CD
	defb 041h,044h,043h,003h,041h,041h,044h,003h,041h,041h,043h,043h,041h,003h,043h,042h	; 2443  ADC.AAD.AACCA.CB
	defb 041h,043h,043h,043h,041h,041h,043h,003h,041h,041h,041h,043h	; 2453  ACCCAAC.AAAC

; ----------------------------------------------------------------------
; DATOS colores_del_marcador: 32 por 4, del Spectrum
;   0x245f..0x24df  (128 bytes)
DATA_colores_del_marcador:
	defb 045h,005h,045h,045h,005h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 245f  E.EE.DDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,003h,003h,043h,043h,003h,044h,044h	; 246f  DDDDDDDDD..CC.DD
	defb 006h,046h,046h,046h,006h,044h,044h,044h,044h,044h,044h,044h,043h,043h,043h,043h	; 247f  .FFF.DDDDDDDCCCC
	defb 043h,043h,044h,044h,044h,044h,044h,044h,044h,006h,046h,046h,046h,046h,006h,044h	; 248f  CCDDDDDDD.FFFF.D
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 249f  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 24af  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 24bf  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; 24cf  DDDDDDDDDDDDDDDD

; ----------------------------------------------------------------------
; DATOS mapa_pequenio_dibujo: 4 por 15 casillas
;   0x24df..0x26bf  (480 bytes)
DATA_mapa_pequenio_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,0b4h,088h,00ch	; 24df  ................
	defb 000h,000h,000h,00eh,004h,000h,000h,007h,004h,000h,000h,00fh,000h,000h,000h,03eh	; 24ef  ...............>
	defb 004h,000h,000h,010h,007h,064h,000h,080h,000h,000h,001h,040h,004h,000h,002h,080h	; 24ff  .....d.....@....
	defb 004h,000h,005h,000h,000h,000h,00ah,000h,004h,000h,014h,000h,004h,001h,0c8h,000h	; 250f  ................
	defb 000h,007h,0e0h,000h,004h,00fh,080h,000h,007h,01eh,000h,000h,000h,01ch,000h,000h	; 251f  ................
	defb 004h,01fh,000h,000h,004h,00fh,080h,000h,000h,007h,0c0h,000h,004h,001h,0f0h,000h	; 252f  ................
	defb 004h,000h,0fch,000h,000h,000h,03eh,000h,004h,000h,00fh,000h,007h,090h,007h,0c0h	; 253f  ......>.........
	defb 000h,000h,003h,0f0h,004h,000h,000h,0f8h,004h,000h,000h,038h,000h,000h,000h,078h	; 254f  ...........8...x
	defb 004h,000h,000h,0f0h,004h,000h,001h,0e0h,000h,000h,001h,0f0h,004h,000h,000h,0fch	; 255f  ................
	defb 007h,055h,080h,03eh,000h,000h,000h,01eh,004h,000h,000h,00eh,004h,000h,000h,00eh	; 256f  .U.>............
	defb 000h,000h,000h,00ch,004h,000h,000h,00eh,004h,000h,000h,007h,000h,000h,000h,00fh	; 257f  ................
	defb 004h,000h,000h,03eh,007h,06dh,000h,010h,000h,000h,000h,080h,004h,000h,001h,040h	; 258f  ...>.m.........@
	defb 004h,000h,002h,080h,000h,000h,005h,000h,004h,000h,00ah,000h,004h,000h,014h,000h	; 259f  ................
	defb 000h,001h,0c8h,000h,004h,007h,0e0h,000h,007h,00fh,080h,000h,000h,01eh,000h,000h	; 25af  ................
	defb 004h,01ch,000h,000h,004h,01fh,000h,000h,000h,00fh,080h,000h,004h,007h,0c0h,000h	; 25bf  ................
	defb 004h,001h,0f0h,000h,000h,000h,0fch,000h,004h,000h,03eh,000h,007h,000h,00fh,000h	; 25cf  ..........>.....
	defb 000h,000h,007h,0c0h,004h,000h,003h,0f0h,004h,000h,000h,0f8h,000h,000h,000h,038h	; 25df  ...............8
	defb 004h,000h,000h,078h,004h,000h,000h,0f0h,000h,000h,001h,0e0h,004h,000h,001h,0f0h	; 25ef  ...x............
	defb 007h,069h,000h,0fch,000h,000h,000h,03eh,004h,000h,000h,01eh,004h,000h,000h,00eh	; 25ff  .i.....>........
	defb 000h,000h,000h,00eh,004h,000h,000h,00ch,004h,000h,000h,00eh,000h,000h,000h,007h	; 260f  ................
	defb 004h,000h,000h,00fh,007h,069h,000h,03eh,000h,000h,000h,010h,004h,000h,000h,080h	; 261f  .....i.>........
	defb 004h,000h,001h,040h,000h,000h,002h,080h,004h,000h,005h,000h,004h,000h,00ah,000h	; 262f  ...@............
	defb 000h,000h,014h,000h,004h,001h,0c8h,000h,007h,007h,0e0h,000h,000h,00fh,080h,000h	; 263f  ................
	defb 004h,01eh,000h,000h,004h,01ch,000h,000h,000h,01fh,000h,000h,004h,00fh,080h,000h	; 264f  ................
	defb 004h,007h,0c0h,000h,000h,001h,0f0h,000h,004h,000h,0fch,000h,007h,000h,03eh,000h	; 265f  ..............>.
	defb 000h,000h,00fh,000h,004h,000h,007h,0c0h,004h,000h,003h,0f0h,000h,000h,000h,0f8h	; 266f  ................
	defb 004h,000h,000h,038h,004h,000h,000h,078h,000h,000h,000h,0f0h,004h,000h,001h,0e0h	; 267f  ...8...x........
	defb 007h,069h,001h,0f0h,000h,000h,000h,0fch,004h,000h,000h,03eh,004h,000h,000h,01eh	; 268f  .i.........>....
	defb 000h,000h,000h,00eh,004h,000h,000h,00eh,004h,000h,000h,00ch,000h,000h,000h,000h	; 269f  ................
	defb 005h,0b2h,044h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 26af  ..D.............

; ======================================================================
; CODIGO 0x26bf..0x270d  (78 bytes)
; ======================================================================


acaba_la_etapa:		; Guarda el tiempo y pasa al jugador siguiente
	call deshace_la_pantalla		;26bf   ; apaga casillas al azar y luego las que queden
	call parpadea_hasta_una_tecla		;26c2   ; el tiempo y los letreros
	ld a,(0100eh)		;26c5   ; cuantos juegan de verdad
	ld hl,0100fh		;26c8   ; el jugador al que le toca
	cp (hl)			;26cb   ; cuantos jugadores hay, contra el jugador al que le toca
	push af			;26cc   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	ld a,(hl)			;26cd   ; lee el jugador al que le toca
	inc (hl)			;26ce   ; el jugador al que le toca + 1
	call tiempo_de_un_jugador		;26cf   ; DE, donde esta el del jugador A
	ld hl,0164ch		;26d2   ; el reloj total
	ld bc,00009h		;26d5   ; 9 bytes
	ldir		;26d8   ; copia el reloj total
	pop af			;26da   ; A y banderas otra vez: cuantos jugadores hay
	jp nz,le_toca_a_uno		;26db   ; no: su nombre, el marcador y la carretera
	ld a,(0100eh)		;26de   ; cuantos jugadores hay
acaba_la_etapa_1:
	cp 005h		;26e1   ; cinco renglones: cuatro jugadores y COMPUTER
	jp z,tabla_de_tiempos		;26e3   ; si: los cinco
	inc a			;26e6   ; cuantos jugadores hay + 1
	push af			;26e7   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	call tiempo_de_un_jugador		;26e8   ; DE, donde esta el del jugador A
	pop af			;26eb   ; A y banderas otra vez: el quinto es COMPUTER
	push af			;26ec   ; guarda A y banderas: el bucle lo gasta
	cp 005h		;26ed   ; el quinto es COMPUTER
	ld a,000h		;26ef   ; y se lleva siempre el primer tiempo de la tabla, que es el del primer rival
	jr z,acaba_la_etapa_2		;26f1   ; si: adelante, a 0x26F7: por nueve bytes
	ld a,r		;26f3   ; a los que no juegan les toca uno cualquiera
	and 007h		;26f5   ; uno de ocho
acaba_la_etapa_2:
	ld h,a			;26f7   ; un numero al azar, a H
	add a,a			;26f8   ; un numero al azar + un numero al azar
	add a,a			;26f9   ; y otra vez por dos
	add a,a			;26fa   ; y otra vez por dos
	add a,h			;26fb   ; por nueve bytes
	ld hl,0270dh		;26fc   ; ocho
	add a,l			;26ff   ; y se le suma L, para llegar al sitio
	ld l,a			;2700   ; sigue la cuenta del sitio en la tabla
	ld a,h			;2701
	adc a,000h		;2702   ; A + 0, con el acarreo
	ld h,a			;2704
	ld bc,00009h		;2705   ; 9 bytes
	ldir		;2708   ; copia BC bytes de HL a DE
	pop af			;270a   ; A y banderas otra vez, como en 0x26EC
	jr acaba_la_etapa_1		;270b   ; atras, a 0x26E1: cinco renglones: cuatro jugadores y COMPUTER

; ----------------------------------------------------------------------
; DATOS tiempos_inventados: Ocho: el primero es el de COMPUTER, que se cambia
;   por el del primer rival si llega; los demas, al azar para los jugadores
;   que faltan
;   0x270d..0x2755  (72 bytes)
DATA_tiempos_inventados:
	defb 000h,030h,038h,03ah,034h,030h,0ffh,008h,002h,000h,030h,038h,03ah,034h,033h,0ffh	; 270d  .08:40....08:43.
	defb 00bh,002h,000h,030h,038h,03ah,034h,032h,0ffh,00ah,002h,000h,030h,038h,03ah,034h	; 271d  ...08:42....08:4
	defb 035h,0ffh,00dh,002h,000h,030h,038h,03ah,034h,037h,0ffh,00fh,002h,000h,030h,038h	; 272d  5....08:47....08
	defb 03ah,034h,031h,0ffh,009h,002h,000h,030h,038h,03ah,033h,038h,0ffh,0e8h,001h,000h	; 273d  :41....08:38....
	defb 030h,038h,03ah,034h,039h,0ffh,011h,002h	; 274d  08:49...

; ----------------------------------------------------------------------
; DATOS textos_de_la_tabla: Textos
;   0x2755..0x27c5  (112 bytes)
DATA_textos_de_la_tabla:
	defb 000h,006h,044h,054h,049h,045h,04dh,050h,04fh,053h,0a0h,000h,009h,007h,050h,052h	; 2755  ..DTIEMPOS....PR
	defb 049h,04dh,045h,052h,020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,0a0h,000h	; 2765  IMER  JUGADOR ..
	defb 00ch,006h,053h,045h,047h,055h,04eh,044h,04fh,020h,04ah,055h,047h,041h,044h,04fh	; 2775  ..SEGUNDO JUGADO
	defb 052h,020h,0a0h,000h,00fh,005h,054h,045h,052h,043h,045h,052h,020h,020h,04ah,055h	; 2785  R ....TERCER  JU
	defb 047h,041h,044h,04fh,052h,020h,0a0h,000h,012h,004h,043h,055h,041h,052h,054h,04fh	; 2795  GADOR ....CUARTO
	defb 020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,0a0h,000h,015h,003h,043h,04fh	; 27a5    JUGADOR ....CO
	defb 04dh,050h,055h,054h,045h,052h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh	; 27b5  MPUTER        ..

; ======================================================================
; CODIGO 0x27c5..0x2846  (129 bytes)
; ======================================================================


tabla_de_tiempos:		; Los cinco: cuatro jugadores y COMPUTER
	ld a,(01001h)		;27c5   ; la prueba elegida, 0 la etapa completa
	and a			;27c8   ; es cero? (la prueba elegida, 0 la etapa completa)
	jp nz,repite_o_sigue		;27c9   ; no: la S o la N
	ld a,004h		;27cc
	call pantalla_de_un_color		;27ce   ; borra los puntos y pone el color A
	ld ix,02755h		;27d1   ; textos
	call escribe_los_textos		;27d5   ; columna, linea y texto, hasta un 0xFF
	ld ix,0298fh		;27d8
	ld b,040h		;27dc
	ld c,0d0h		;27de
	call escribe_en_grande		;27e0   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,02998h		;27e3
	ld b,058h		;27e7
	ld c,0d0h		;27e9
	call escribe_en_grande		;27eb   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,029a1h		;27ee
	ld b,070h		;27f2
	ld c,0d0h		;27f4
	call escribe_en_grande		;27f6   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,029aah		;27f9
	ld b,088h		;27fd
	ld c,0d0h		;27ff
	call escribe_en_grande		;2801   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,029b3h		;2804
	ld b,0a0h		;2808
	ld c,0d0h		;280a
	call escribe_en_grande		;280c   ; cifras de 8 por 16, hasta un 0xFF
	call espera_que_suelten		;280f   ; todas
	call espera_una_tecla		;2812   ; cualquiera
repite_o_sigue:		; La S o la N
	xor a			;2815   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;2816   ; borra los puntos y pone el color A
	ld ix,02848h		;2819   ; textos
	call escribe_los_textos		;281d   ; columna, linea y texto, hasta un 0xFF
repite_o_sigue_1:
	ld a,005h		;2820
	call una_fila_del_teclado		;2822   ; la fila A, entera
	and 001h		;2825   ; A: solo los bits de 1
	jp z,desde_el_primer_jugador		;2827   ; si: con los tiempos que traian
	ld a,004h		;282a
	call una_fila_del_teclado		;282c   ; la fila A, entera
	and 008h		;282f   ; A: solo los bits de 8
	jp z,a_la_etapa_siguiente		;2831   ; si: guarda los tiempos donde la cinta no los pisa
	jr repite_o_sigue_1		;2834   ; atras, a 0x2820: la fila A, entera
tiempo_de_un_jugador:		; DE, donde esta el del jugador A
	dec a			;2836
	ld d,a			;2837
	add a,a			;2838   ; de doble en doble, hasta por 8
	add a,a			;2839   ; de doble en doble, hasta por 8
	add a,a			;283a   ; de doble en doble, hasta por 8
	add a,d			;283b
	ld de,0298eh		;283c   ; los tiempos de los cinco
	add a,e			;283f   ; A + los tiempos de los cinco, byte bajo
	ld e,a			;2840
	ld a,d			;2841
	adc a,000h		;2842   ; A + 0, con el acarreo
	ld d,a			;2844
	ret			;2845   ; fin de tiempo_de_un_jugador

; ----------------------------------------------------------------------
; DATOS hueco_2846: A cero
;   0x2846..0x2848  (2 bytes)
DATA_hueco_2846:
	defb 000h,000h	; 2846

; ----------------------------------------------------------------------
; DATOS textos_para_seguir: Textos
;   0x2848..0x2887  (63 bytes)
DATA_textos_para_seguir:
	defb 000h,002h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,005h,044h,020h,053h,020h	; 2848  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,045h,020h,0a0h	; 2858  REPITE LA FASE .
	defb 001h,007h,042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h	; 2868  ..B N PASA A LA 
	defb 053h,049h,047h,055h,049h,045h,04eh,054h,045h,020h,050h,052h,055h,045h,042h	; 2878  SIGUIENTE PRUEB

; ----------------------------------------------------------------------
; DATOS suelto_2887: 2 bytes que nadie usa
;   0x2887..0x2889  (2 bytes)
DATA_suelto_2887:
	defb 0c1h,0ffh	; 2887

; ======================================================================
; CODIGO 0x2889..0x28e5  (92 bytes)
; ======================================================================


parpadea_hasta_una_tecla:		; El tiempo y los letreros
	ld hl,022ebh		;2889   ; 5 por 2 casillas
	ld b,0a0h		;288c
	ld c,008h		;288e
	ld d,002h		;2890
	ld e,005h		;2892
	call ensenia_un_dibujo		;2894   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,0233bh		;2897   ; 6 por 2 casillas
	ld b,0a0h		;289a
	ld c,0c8h		;289c
	ld d,002h		;289e
	ld e,006h		;28a0
	call ensenia_un_dibujo		;28a2   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;28a5   ; medio segundo
	ld hl,0239bh		;28a8   ; para que parpadeen los demas
	ld b,0a0h		;28ab
	ld c,008h		;28ad
	ld d,001h		;28af
	ld e,005h		;28b1
	call ensenia_un_dibujo		;28b3   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,0239bh		;28b6   ; para que parpadeen los demas
	ld b,0a8h		;28b9
	ld c,008h		;28bb
	ld d,001h		;28bd
	ld e,005h		;28bf
	call ensenia_un_dibujo		;28c1   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,0239bh		;28c4   ; para que parpadeen los demas
	ld b,0a0h		;28c7
	ld c,0c8h		;28c9
	ld d,001h		;28cb
	ld e,006h		;28cd
	call ensenia_un_dibujo		;28cf   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,0239bh		;28d2   ; para que parpadeen los demas
	ld b,0a8h		;28d5
	ld c,0c8h		;28d7
	ld d,001h		;28d9
	ld e,006h		;28db
	call ensenia_un_dibujo		;28dd   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;28e0   ; medio segundo
	jr parpadea_hasta_una_tecla		;28e3   ; el tiempo y los letreros

; ----------------------------------------------------------------------
; DATOS suelto_28E5: Un byte que nadie usa
;   0x28e5..0x28e6  (1 bytes)
DATA_suelto_28E5:
	defb 0c9h	; 28e5

; ======================================================================
; CODIGO 0x28e6..0x294d  (103 bytes)
; ======================================================================


espera_o_tecla:		; Medio segundo; con una tecla, sale tambien de la que llama
	ld b,019h		;28e6   ; 25 vueltas
espera_o_tecla_1:
	halt			;28e8
	push bc			;28e9   ; guarda BC mientras llama a hay_alguna_tecla
	call hay_alguna_tecla		;28ea   ; mira las nueve filas
	pop bc			;28ed   ; BC otra vez, como en 0x28E9
	jr nz,espera_o_tecla_2		;28ee   ; no: adelante, a 0x28F3
	djnz espera_o_tecla_1		;28f0   ; repite desde 0x28E8, 25 vueltas: mira las nueve filas
	ret			;28f2   ; fin de espera_o_tecla
espera_o_tecla_2:
	pop hl			;28f3   ; saca HL, que se guardo antes de llegar aqui
	ret			;28f4   ; fin de espera_o_tecla
a_la_etapa_siguiente:		; Guarda los tiempos donde la cinta no los pisa
	ld hl,0298eh		;28f5   ; los tiempos de los cinco
	ld de,01010h		;28f8   ; los tiempos que pasan de una etapa a otra
	ld bc,0002dh		;28fb   ; 45 bytes
	ldir		;28fe   ; copia los tiempos de los cinco en: los tiempos que pasan de una etapa
	ld iy,05c3ah		;2900
	jp pide_la_cinta		;2904   ; pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo
dice_quien_corre:		; PRIMER, SEGUNDO... y carga su tiempo total
	ld a,(0100fh)		;2907   ; el jugador al que le toca
	push af			;290a   ; guarda A y banderas mientras llama a pantalla_de_un_color
	dec a			;290b   ; el jugador al que le toca - 1
	ld d,a			;290c   ; el jugador al que le toca, a D
	add a,a			;290d   ; el jugador al que le toca + el jugador al que le toca
	add a,a			;290e   ; y otra vez por dos
	add a,a			;290f   ; y otra vez por dos
	add a,d			;2910   ; y se le suma D, para llegar al sitio
	ld hl,01010h		;2911   ; los tiempos que pasan de una etapa a otra
	add a,l			;2914   ; y se le suma L, para llegar al sitio
	ld l,a			;2915   ; sigue la cuenta del sitio en la tabla
	ld a,h			;2916
	adc a,000h		;2917   ; A + 0, con el acarreo
	ld h,a			;2919
	ld de,0164ch		;291a   ; el reloj total
	ld bc,00009h		;291d   ; 9 bytes
	ldir		;2920   ; copia BC bytes de HL a DE en: el reloj total
	xor a			;2922   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;2923   ; borra los puntos y pone el color A
	pop af			;2926   ; A y banderas otra vez, como en 0x290A
	dec a			;2927
	add a,a			;2928   ; de doble en doble, hasta por 8
	add a,a			;2929   ; de doble en doble, hasta por 8
	add a,a			;292a   ; de doble en doble, hasta por 8
	ld hl,02965h		;292b
	add a,l			;292e
	ld l,a			;292f
	ld a,h			;2930
	adc a,000h		;2931   ; A + 0, con el acarreo
	ld h,a			;2933
	ld de,02950h		;2934   ; el nombre del que corre
	ld bc,00008h		;2937   ; 8 bytes
	ldir		;293a   ; copia BC bytes de HL a DE en: el nombre del que corre
	ld a,(0100eh)		;293c   ; cuantos jugadores hay
	ld ix,0294dh		;293f   ; PRIMER, SEGUNDO, TERCER y CUARTO
	call escribe_los_textos		;2943   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;2946   ; todas
	call espera_una_tecla		;2949   ; cualquiera
	ret			;294c   ; fin de dice_quien_corre

; ----------------------------------------------------------------------
; DATOS textos_de_quien_corre: PRIMER, SEGUNDO, TERCER y CUARTO
;   0x294d..0x2985  (56 bytes)
DATA_textos_de_quien_corre:
	defb 006h,006h,045h,020h,020h,050h,052h,049h,04dh,045h,052h,020h,04ah,055h,047h,041h	; 294d  ..E  PRIMER JUGA
	defb 044h,04fh,052h,020h,020h,020h,0a0h,0ffh,020h,020h,050h,052h,049h,04dh,045h,052h	; 295d  DOR   ..  PRIMER
	defb 020h,053h,045h,047h,055h,04eh,044h,04fh,020h,020h,054h,045h,052h,043h,045h,052h	; 296d   SEGUNDO  TERCER
	defb 020h,020h,043h,055h,041h,052h,054h,04fh	; 297d    CUARTO

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Nueve bytes
;   0x2985..0x298e  (9 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 2985  .00:00...

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_tabla: Los cinco, de nueve bytes
;   0x298e..0x29bb  (45 bytes)
DATA_tiempos_de_la_tabla:
	defb 012h,000h,001h,002h,008h,000h,001h,002h,00eh,000h,001h,001h,00eh,000h,001h,001h	; 298e  ................
	defb 021h,000h,001h,002h,01fh,000h,001h,001h,00ch,000h,002h,002h,008h,000h,001h,001h	; 299e  !...............
	defb 005h,000h,001h,001h,008h,000h,001h,002h,00fh,000h,001h,002h,00ch	; 29ae  .............

; ======================================================================
; CODIGO 0x29bb..0x2b06  (331 bytes)
; ======================================================================


mueve_a_los_rivales:		; Cada uno sigue una lista escrita: cuantas vueltas y que mandos
	ld hl,01cc1h		;29bb   ; la cuenta de vueltas
	inc (hl)			;29be   ; la cuenta de vueltas + 1
	ld iy,02ee2h		;29bf   ; trece, de diez bytes
	ld a,00dh		;29c3
mueve_a_los_rivales_1:
	push af			;29c5   ; guarda A y banderas mientras llama a rival_a_la_izquierda y rival_a_la_derecha
	bit 7,(iy+007h)		;29c6   ; ha llegado al final de su recorrido?
	jp nz,siguiente_rival		;29ca   ; si: diez bytes mas alla
	ld l,(iy+004h)		;29cd   ; por donde va su recorrido
	ld h,(iy+005h)		;29d0   ; su recorrido, byte alto
	push hl			;29d3   ; HL pasa a IX
	pop ix		;29d4   ; y ya esta en IX
	inc (iy+006h)		;29d6   ; las vueltas que lleva con ese mando, uno mas
	ld a,(iy+006h)		;29d9   ; las vueltas que lleva con ese mando
	cp (ix+000h)		;29dc   ; las vueltas de este tramo de su recorrido
	ld a,(ix+001h)		;29df   ; los mandos de este tramo
	jr c,mueve_a_los_rivales_2		;29e2   ; si: adelante, a 0x29F8: pone la marca
	inc ix		;29e4   ; IX al byte siguiente: las vueltas que lleva con ese mando, a cero
	inc ix		;29e6   ; IX al byte siguiente: las vueltas que lleva con ese mando, a cero
	ld (iy+006h),000h		;29e8   ; las vueltas que lleva con ese mando, a cero
	ld a,(ix+001h)		;29ec   ; los mandos de este tramo
	push ix		;29ef   ; IX pasa a HL
	pop hl			;29f1   ; y ya esta en HL
	ld (iy+004h),l		;29f2   ; guarda por donde va su recorrido
	ld (iy+005h),h		;29f5   ; guarda su recorrido, byte alto
mueve_a_los_rivales_2:
	cp 0ffh		;29f8   ; es 0xFF?
	jr nz,mueve_a_los_rivales_3		;29fa   ; no: adelante, a 0x2A03: la cuenta de vueltas
	set 7,(iy+007h)		;29fc   ; pone la marca: ha llegado al final de su recorrido
	jp siguiente_rival		;2a00   ; diez bytes mas alla
mueve_a_los_rivales_3:
	ld e,a			;2a03   ; los mandos de este tramo, a E
	ld hl,01cc1h		;2a04   ; la cuenta de vueltas
	bit 0,(hl)		;2a07   ; bit 0 de la cuenta de vueltas?
	jr z,mueve_a_los_rivales_4		;2a09   ; no: adelante, a 0x2A0F: su rumbo y su velocidad
	res 0,e		;2a0b   ; quita el bit 0 de los mandos de este tramo
	res 1,e		;2a0d   ; quita el bit 1 de los mandos de este tramo
mueve_a_los_rivales_4:
	ld b,00fh		;2a0f
	and 003h		;2a11   ; los mandos de este tramo: solo los bits de 3
	jr nz,mueve_a_los_rivales_5		;2a13   ; no: adelante, a 0x2A17: su rumbo y su velocidad
	ld b,00eh		;2a15
mueve_a_los_rivales_5:
	ld a,(iy+007h)		;2a17   ; su rumbo y su velocidad
	and b			;2a1a   ; su rumbo y su velocidad, solo lo comun con B
	ld d,a			;2a1b   ; su rumbo y su velocidad, a D
	bit 1,e		;2a1c   ; bit 1 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_6		;2a1e   ; no: adelante, a 0x2A26: se corre un sitio
	cp 00ah		;2a20   ; su rumbo y su velocidad: 0x0A?
	call z,rival_a_la_izquierda		;2a22   ; se corre un sitio
	inc a			;2a25
mueve_a_los_rivales_6:
	bit 0,e		;2a26   ; bit 0 de E?
	jr z,mueve_a_los_rivales_7		;2a28   ; no: adelante, a 0x2A30: su rumbo y su velocidad
	cp 006h		;2a2a   ; 6?
	call z,rival_a_la_derecha		;2a2c   ; se corre un sitio
	dec a			;2a2f
mueve_a_los_rivales_7:
	and 00fh		;2a30   ; A: solo los bits de 0x0F
	ld d,a			;2a32
	ld a,(iy+007h)		;2a33   ; su rumbo y su velocidad
	and 0f0h		;2a36   ; su rumbo y su velocidad: solo los bits de 0xF0
	or d			;2a38   ; su rumbo y su velocidad, junto con D
	ld d,a			;2a39   ; su rumbo y su velocidad, a D
	and 030h		;2a3a   ; su rumbo y su velocidad: solo los bits de 0x30
	bit 3,e		;2a3c   ; bit 3 de E?
	jr z,mueve_a_los_rivales_8		;2a3e   ; no: adelante, a 0x2A42
	ld a,010h		;2a40
mueve_a_los_rivales_8:
	bit 2,e		;2a42   ; bit 2 de E?
	jr z,mueve_a_los_rivales_9		;2a44   ; no: adelante, a 0x2A48
	ld a,020h		;2a46
mueve_a_los_rivales_9:
	ld hl,00000h		;2a48
	cp 010h		;2a4b   ; 0x10?
	jr nz,mueve_a_los_rivales_10		;2a4d   ; no: adelante, a 0x2A52
	ld hl,000c0h		;2a4f
mueve_a_los_rivales_10:
	cp 020h		;2a52   ; 0x20?
	jr nz,mueve_a_los_rivales_11		;2a54   ; no: adelante, a 0x2A59
	ld hl,00100h		;2a56
mueve_a_los_rivales_11:
	push hl			;2a59   ; guarda HL, que saldra en DE
	ld b,a			;2a5a
	ld a,d			;2a5b   ; su rumbo y su velocidad, a A
	and 0cfh		;2a5c   ; su rumbo y su velocidad: solo los bits de 0xCF
	or b			;2a5e   ; su rumbo y su velocidad, junto con B
	ld (iy+007h),a		;2a5f   ; guarda su rumbo y su velocidad
	and 03eh		;2a62   ; su rumbo y su velocidad: solo los bits de 0x3E
	add a,a			;2a64   ; dos bytes por etapa
	ld hl,01e4fh		;2a65   ; lo que avanzan por rumbo, a tres velocidades
	add a,l			;2a68   ; HL + A, sin tocar otros registros: lo que avanzan por rumbo, a tres velocidades
	ld l,a			;2a69   ; L, ya sumado
	adc a,h			;2a6a   ; el acarreo pasa a H
	sub l			;2a6b   ; sin contar L dos veces
	ld h,a			;2a6c   ; H, ya sumado: HL listo
	push hl			;2a6d   ; HL pasa a IX
	pop ix		;2a6e   ; y ya esta en IX
	ld l,(ix+000h)		;2a70   ; las vueltas de este tramo de su recorrido
	ld h,000h		;2a73   ; H a cero, para multiplicar solo L
	ld b,h			;2a75   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;2a76   ; bit 7 de las vueltas de este tramo de su recorrido?
	jr z,mueve_a_los_rivales_12		;2a78   ; no: adelante, a 0x2A7D: la columna, decimales
	ld h,0ffh		;2a7a
	ld b,h			;2a7c
mueve_a_los_rivales_12:
	add hl,hl			;2a7d   ; HL x 2, y quedan 2
	add hl,hl			;2a7e   ; HL x 2, y quedan 1
	add hl,hl			;2a7f   ; HL x 2, y ya esta
	ex de,hl			;2a80   ; HL pasa a DE, y al reves
	ld l,(iy+008h)		;2a81   ; la columna, decimales
	ld h,(iy+000h)		;2a84   ; la columna del rival
	ld a,(iy+001h)		;2a87   ; la columna, byte alto
	add hl,de			;2a8a   ; HL + DE
	adc a,b			;2a8b   ; la columna, byte alto + B
	ld (iy+008h),l		;2a8c   ; guarda la columna, decimales
	ld (iy+000h),h		;2a8f   ; guarda la columna del rival
	ld (iy+001h),a		;2a92   ; guarda la columna, byte alto
	call tunel_para_un_rival		;2a95   ; el mismo salto
	pop de			;2a98   ; DE, con lo que habia en HL
	ld l,(iy+009h)		;2a99   ; la linea, decimales
	ld h,(iy+002h)		;2a9c   ; la linea del rival
	ld a,(iy+003h)		;2a9f   ; la linea, byte alto
	add hl,de			;2aa2   ; HL + DE
	adc a,000h		;2aa3   ; la linea, byte alto + 0, con el acarreo
	jp m,mueve_a_los_rivales_13		;2aa5   ; segun el signo, adelante
	ld (iy+009h),l		;2aa8   ; guarda la linea, decimales
	ld (iy+002h),h		;2aab   ; guarda la linea del rival
	ld (iy+003h),a		;2aae   ; guarda la linea, byte alto
mueve_a_los_rivales_13:
	call pinta_un_rival		;2ab1   ; si se ve
siguiente_rival:		; Diez bytes mas alla
	ld bc,0000ah		;2ab4   ; 10: para sumarlo
	add iy,bc		;2ab7   ; IY, 10 mas: a lo que sigue
	pop af			;2ab9   ; A y banderas otra vez, como en 0x29C5
	dec a			;2aba
	jp nz,mueve_a_los_rivales_1		;2abb   ; no: atras, a 0x29C5: ha llegado al final de su recorrido
	ret			;2abe   ; fin de siguiente_rival
pinta_un_rival:		; Si se ve
	call esta_a_la_vista		;2abf   ; con acarreo si no se ve
	ret c			;2ac2   ; sale de pinta_un_rival si esta_a_la_vista vuelve con C
	ld d,(iy+009h)		;2ac3   ; la linea, decimales
	rl d		;2ac6   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;2ac8   ; A: a la izquierda, con el acarreo
	rl d		;2aca   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;2acc   ; A: a la izquierda, con el acarreo
	rl d		;2ace   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;2ad0   ; A: a la izquierda, con el acarreo
	ld d,a			;2ad2
	ex af,af'			;2ad3   ; guarda A en el otro juego: la columna, decimales
	ld e,(iy+008h)		;2ad4   ; la columna, decimales
	rl e		;2ad7   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2ad9   ; A: a la izquierda, con el acarreo
	rl e		;2adb   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2add   ; A: a la izquierda, con el acarreo
	rl e		;2adf   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2ae1   ; A: a la izquierda, con el acarreo
	ld e,a			;2ae3
	ld a,(iy+007h)		;2ae4   ; su rumbo y su velocidad
	and 00fh		;2ae7   ; su rumbo y su velocidad: solo los bits de 0x0F
	ld hl,01eafh		;2ae9   ; cual de los dibujos
	add a,l			;2aec   ; HL + A, sin tocar otros registros: cual de los dibujos
	ld l,a			;2aed   ; L, ya sumado
	adc a,h			;2aee   ; el acarreo pasa a H
	sub l			;2aef   ; sin contar L dos veces
	ld h,a			;2af0   ; H, ya sumado: HL listo
	ld b,(hl)			;2af1
	bit 0,(iy+007h)		;2af2   ; bit 0 de su rumbo y su velocidad?
	jr nz,pinta_un_rival_1		;2af6   ; si: adelante, a 0x2AFD: B, que figura
	ld a,(01dcbh)		;2af8   ; el paso del pedaleo
	add a,b			;2afb   ; el paso del pedaleo + B
	ld b,a			;2afc
pinta_un_rival_1:
	push de			;2afd   ; guarda DE mientras llama a apunta_una_figura
	call apunta_una_figura		;2afe   ; B, que figura
	pop de			;2b01   ; DE otra vez: frena
	call choca_con_el_corredor		;2b02   ; frena
	ret			;2b05   ; fin de pinta_un_rival

; ----------------------------------------------------------------------
; DATOS recorridos_de_los_rivales: Parejas: cuantas vueltas y que mandos;
;   0xFF, se para
;   0x2b06..0x2e60  (858 bytes)
DATA_recorridos_de_los_rivales:
	defb 020h,000h,003h,004h,002h,005h,00bh,004h,001h,006h,002h,004h,002h,006h,002h,004h	; 2b06   ...............
	defb 004h,006h,009h,004h,005h,006h,00eh,004h,00ah,006h,023h,004h,005h,005h,004h,006h	; 2b16  ..........#.....
	defb 031h,004h,001h,00ch,004h,008h,002h,009h,005h,008h,003h,00ah,002h,008h,005h,00ah	; 2b26  1...............
	defb 001h,008h,004h,009h,003h,008h,01bh,004h,002h,005h,00eh,004h,005h,006h,009h,004h	; 2b36  ................
	defb 005h,005h,012h,004h,004h,008h,00fh,009h,00bh,008h,005h,00ah,011h,008h,009h,004h	; 2b46  ................
	defb 003h,005h,021h,004h,005h,006h,007h,004h,002h,008h,002h,009h,007h,008h,005h,00ah	; 2b56  ..!.............
	defb 005h,008h,007h,004h,004h,006h,001h,004h,015h,008h,006h,004h,001h,00ch,002h,008h	; 2b66  ................
	defb 005h,009h,003h,008h,00ah,004h,001h,008h,004h,009h,009h,008h,001h,00ch,014h,004h	; 2b76  ................
	defb 005h,005h,002h,004h,002h,008h,006h,00ah,014h,008h,006h,00ah,008h,008h,003h,009h	; 2b86  ................
	defb 017h,008h,00dh,004h,002h,005h,00ch,004h,003h,00ah,022h,008h,005h,00ah,00dh,008h	; 2b96  ..........".....
	defb 019h,004h,013h,000h,005h,001h,003h,000h,007h,002h,006h,000h,012h,002h,017h,000h	; 2ba6  ................
	defb 002h,008h,005h,009h,01bh,008h,007h,00ah,002h,008h,002h,009h,003h,008h,008h,004h	; 2bb6  ................
	defb 008h,000h,004h,001h,01eh,000h,006h,002h,001h,000h,006h,001h,011h,000h,00ah,001h	; 2bc6  ................
	defb 001h,009h,004h,008h,004h,00ah,005h,008h,001h,000h,00eh,004h,003h,005h,004h,004h	; 2bd6  ................
	defb 003h,006h,002h,004h,005h,006h,001h,004h,004h,005h,010h,004h,004h,006h,008h,004h	; 2be6  ................
	defb 001h,00ch,001h,008h,002h,009h,008h,008h,003h,00ah,001h,006h,006h,004h,005h,006h	; 2bf6  ................
	defb 014h,004h,005h,005h,015h,004h,005h,005h,01ah,004h,005h,006h,004h,004h,005h,005h	; 2c06  ................
	defb 004h,004h,002h,006h,001h,004h,003h,006h,001h,00eh,003h,00ah,004h,002h,00fh,000h	; 2c16  ................
	defb 004h,001h,006h,000h,015h,004h,002h,005h,00fh,004h,005h,006h,012h,004h,005h,006h	; 2c26  ................
	defb 025h,004h,004h,000h,002h,008h,006h,009h,00ah,00ah,010h,008h,00dh,00ah,00bh,008h	; 2c36  %...............
	defb 019h,004h,003h,005h,02ch,004h,005h,008h,003h,009h,005h,008h,006h,00ah,00ch,008h	; 2c46  ....,...........
	defb 018h,009h,004h,008h,006h,00ah,009h,008h,013h,009h,004h,008h,008h,00ah,002h,008h	; 2c56  ................
	defb 00ah,009h,008h,008h,003h,00ah,001h,008h,005h,00ah,006h,008h,001h,00ch,00ch,004h	; 2c66  ................
	defb 007h,005h,015h,004h,003h,006h,002h,004h,004h,006h,017h,004h,007h,006h,00fh,004h	; 2c76  ................
	defb 004h,005h,012h,004h,005h,005h,021h,004h,006h,006h,020h,004h,0ffh,0ffh,020h,000h	; 2c86  ......!... ... .
	defb 02fh,004h,004h,005h,00bh,004h,005h,006h,00eh,004h,004h,006h,022h,004h,001h,005h	; 2c96  /..........."...
	defb 004h,004h,003h,006h,002h,004h,004h,006h,04fh,004h,003h,008h,002h,009h,00ch,008h	; 2ca6  ........O.......
	defb 020h,004h,004h,008h,002h,009h,00bh,008h,018h,004h,003h,006h,003h,004h,006h,006h	; 2cb6   ...............
	defb 001h,004h,006h,005h,015h,004h,002h,008h,006h,00ah,00dh,008h,001h,00ch,00bh,004h	; 2cc6  ................
	defb 003h,009h,008h,008h,01bh,004h,001h,00ch,006h,008h,007h,00ah,006h,008h,010h,004h	; 2cd6  ................
	defb 002h,008h,005h,00ah,008h,008h,00fh,004h,002h,008h,002h,009h,00ah,008h,001h,00ch	; 2ce6  ................
	defb 00ah,004h,006h,005h,021h,004h,002h,008h,004h,00ah,005h,008h,001h,00ch,00ah,004h	; 2cf6  ....!...........
	defb 004h,006h,006h,004h,004h,005h,01eh,004h,002h,005h,00eh,004h,001h,006h,001h,00eh	; 2d06  ................
	defb 003h,00ah,009h,008h,001h,00ch,002h,008h,00ah,004h,006h,006h,036h,004h,007h,006h	; 2d16  ............6...
	defb 036h,004h,003h,008h,003h,00ah,005h,009h,003h,008h,004h,00ah,004h,008h,021h,004h	; 2d26  6.............!.
	defb 003h,008h,002h,009h,009h,008h,005h,00ah,00dh,008h,006h,009h,006h,008h,02ch,004h	; 2d36  ..............,.
	defb 005h,005h,001h,006h,003h,00ah,00ch,008h,009h,004h,005h,005h,00ch,004h,006h,005h	; 2d46  ................
	defb 00ch,004h,001h,00ch,002h,008h,005h,00ah,01dh,008h,009h,004h,004h,006h,011h,004h	; 2d56  ................
	defb 002h,008h,005h,009h,008h,008h,00bh,004h,005h,005h,00ch,004h,006h,005h,00dh,004h	; 2d66  ................
	defb 002h,008h,005h,00ah,014h,008h,003h,00ah,009h,008h,003h,00ah,004h,009h,00ah,008h	; 2d76  ................
	defb 019h,004h,003h,005h,00fh,004h,001h,008h,004h,00ah,017h,008h,003h,00ah,014h,008h	; 2d86  ................
	defb 001h,00ch,01ah,004h,005h,008h,005h,009h,003h,008h,005h,00ah,018h,008h,001h,00ch	; 2d96  ................
	defb 001h,004h,001h,006h,003h,004h,00eh,006h,011h,004h,001h,00ch,001h,008h,005h,009h	; 2da6  ................
	defb 017h,008h,01eh,004h,002h,008h,003h,009h,00fh,008h,003h,009h,00ch,008h,031h,004h	; 2db6  ..............1.
	defb 005h,006h,016h,004h,002h,008h,004h,009h,014h,008h,012h,004h,001h,008h,005h,00ah	; 2dc6  ................
	defb 018h,008h,00ah,004h,003h,006h,013h,004h,001h,008h,005h,009h,01bh,008h,005h,009h	; 2dd6  ................
	defb 01dh,008h,00dh,004h,004h,006h,023h,004h,0ffh,0ffh,020h,000h,031h,004h,004h,005h	; 2de6  ......#... .1...
	defb 00dh,004h,006h,006h,00bh,004h,006h,006h,002h,004h,001h,005h,007h,004h,004h,006h	; 2df6  ................
	defb 06ch,004h,009h,008h,003h,009h,013h,008h,01eh,004h,001h,00ch,001h,008h,004h,009h	; 2e06  l...............
	defb 003h,008h,00ch,000h,007h,004h,039h,000h,003h,008h,002h,009h,001h,008h,008h,00ah	; 2e16  ......9.........
	defb 005h,008h,003h,000h,003h,001h,016h,000h,005h,001h,017h,000h,004h,004h,001h,000h	; 2e26  ................
	defb 002h,008h,011h,000h,005h,002h,013h,000h,007h,001h,00fh,000h,005h,002h,025h,000h	; 2e36  ..............%.
	defb 003h,002h,002h,000h,004h,002h,02ah,000h,003h,001h,031h,000h,005h,001h,047h,000h	; 2e46  ......*...1...G.
	defb 003h,002h,02eh,000h,0ffh,0ffh,000h,000h,000h,000h	; 2e56  ..........

; ----------------------------------------------------------------------
; DATOS rivales_al_principio: Trece, de diez bytes
;   0x2e60..0x2ee2  (130 bytes)
DATA_rivales_al_principio:
	defb 020h,001h,030h,000h,006h,02bh,01fh,008h,000h,000h,020h,001h,030h,000h,006h,02bh	; 2e60   .0..+.... .0..+
	defb 015h,008h,000h,000h,020h,001h,030h,000h,006h,02bh,013h,008h,000h,000h,020h,001h	; 2e70  .... .0..+.... .
	defb 030h,000h,006h,02bh,011h,008h,000h,000h,020h,001h,030h,000h,006h,02bh,007h,008h	; 2e80  0..+.... .0..+..
	defb 000h,000h,021h,001h,031h,000h,006h,02bh,003h,008h,000h,000h,020h,001h,030h,000h	; 2e90  ..!.1..+.... .0.
	defb 006h,02bh,005h,008h,000h,000h,020h,001h,000h,000h,094h,02ch,01fh,008h,000h,000h	; 2ea0  .+.... ....,....
	defb 020h,001h,000h,000h,094h,02ch,017h,008h,000h,000h,020h,001h,000h,000h,094h,02ch	; 2eb0   ....,.... ....,
	defb 013h,008h,000h,000h,020h,001h,000h,000h,094h,02ch,00bh,008h,000h,000h,020h,001h	; 2ec0  .... ....,.... .
	defb 000h,000h,094h,02ch,007h,008h,000h,000h,020h,001h,000h,000h,094h,02ch,003h,008h	; 2ed0  ...,.... ....,..
	defb 000h,000h	; 2ee0

; ----------------------------------------------------------------------
; DATOS rivales: Trece, de diez bytes
;   0x2ee2..0x2f64  (130 bytes)
DATA_rivales:
	defb 001h,000h,000h,000h,057h,004h,080h,004h,0a2h,028h,01fh,000h,000h,000h,057h,004h	; 2ee2  ....W....(....W.
	defb 080h,004h,0a2h,028h,015h,000h,000h,000h,058h,004h,081h,004h,0a2h,028h,013h,000h	; 2ef2  ...(....X....(..
	defb 000h,000h,057h,004h,080h,004h,0a2h,028h,011h,000h,000h,000h,057h,004h,080h,004h	; 2f02  ..W....(....W...
	defb 0a2h,028h,006h,000h,000h,000h,057h,004h,080h,004h,0a2h,028h,004h,000h,000h,000h	; 2f12  .(....W....(....
	defb 058h,004h,081h,004h,0a2h,028h,004h,000h,000h,000h,05ch,004h,090h,004h,0deh,02ah	; 2f22  X....(....\....*
	defb 01fh,000h,000h,000h,05ch,004h,090h,004h,0deh,02ah,017h,000h,000h,000h,05ch,004h	; 2f32  ....\....*....\.
	defb 090h,004h,0deh,02ah,012h,000h,000h,000h,05ch,004h,090h,004h,0deh,02ah,00ch,000h	; 2f42  ...*....\....*..
	defb 000h,000h,05ch,004h,090h,004h,0deh,02ah,008h,000h,000h,000h,05dh,004h,091h,004h	; 2f52  ..\....*....]...
	defb 0deh,02ah	; 2f62

; ======================================================================
; CODIGO 0x2f64..0x3067  (259 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;2f64   ; la columna del rival
	ld d,(iy+001h)		;2f67   ; la columna, byte alto
	ld hl,(06b93h)		;2f6a   ; la columna de la vista que se pinta
	push hl			;2f6d   ; guarda HL: hace falta para otra cosa
	push de			;2f6e   ; guarda DE: hace falta para otra cosa
	ld bc,00004h		;2f6f   ; 4: para sumarlo
	add hl,bc			;2f72   ; la columna de la vista que se pinta + 4
	ex de,hl			;2f73   ; HL pasa a DE: la columna de la vista que se pinta
	add hl,bc			;2f74   ; HL + 4
	and a			;2f75   ; quita el acarreo antes de restar
	sbc hl,de		;2f76   ; 4 - la columna de la vista que se pinta
	ld a,l			;2f78   ; 4, byte bajo, a A
	pop de			;2f79   ; DE otra vez, como en 0x2F6E
	pop hl			;2f7a   ; HL otra vez, como en 0x2F6D
	ret c			;2f7b   ; sale de esta_a_la_vista si hay acarreo
	ld bc,0001ah		;2f7c   ; 26: para sumarlo
	add hl,bc			;2f7f   ; HL + 26
	and a			;2f80   ; quita el acarreo antes de restar
	sbc hl,de		;2f81   ; 26 - DE
	ret c			;2f83   ; sale de esta_a_la_vista si hay acarreo
	sub 004h		;2f84   ; A - 4
	ex af,af'			;2f86   ; guarda A en el otro juego: la linea de la vista que se pinta
	ld hl,(06b96h)		;2f87   ; la linea de la vista que se pinta
	push hl			;2f8a   ; guarda HL: hace falta para otra cosa (la linea del rival)
	ld de,0fff9h		;2f8b   ; 7 menos, al sumarlo
	add hl,de			;2f8e   ; la linea de la vista que se pinta + 7 menos, al sumarlo
	ld e,(iy+002h)		;2f8f   ; la linea del rival
	ld d,(iy+003h)		;2f92   ; la linea, byte alto
	push de			;2f95   ; guarda DE: hace falta para otra cosa
	ex de,hl			;2f96   ; HL pasa a DE: la linea de la vista que se pinta
	and a			;2f97   ; quita el acarreo antes de restar
	sbc hl,de		;2f98   ; HL - la linea de la vista que se pinta
	ld a,l			;2f9a
	pop de			;2f9b   ; DE otra vez, como en 0x2F95
	pop hl			;2f9c   ; HL otra vez, como en 0x2F8A
	ret c			;2f9d   ; sale de esta_a_la_vista si hay acarreo
	sub 007h		;2f9e   ; A - 7
	ld bc,00018h		;2fa0   ; 24: para sumarlo
	add hl,bc			;2fa3   ; HL + 24
	and a			;2fa4   ; quita el acarreo antes de restar
	sbc hl,de		;2fa5   ; 24 - DE
	ret c			;2fa7   ; sale de esta_a_la_vista si hay acarreo
	and a			;2fa8   ; sale sin acarreo, y con Z si A es cero
	ret			;2fa9   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista
choca_con_el_corredor:		; Frena
	ld a,d			;2faa
	add a,00ch		;2fab   ; A + 0x0C
	cp 038h		;2fad   ; 0x38?
	ret c			;2faf   ; sale de choca_con_el_corredor si es menor
	ld a,d			;2fb0
	cp 044h		;2fb1   ; 0x44?
	ret nc			;2fb3   ; sale de choca_con_el_corredor si es mayor o igual
	ld a,e			;2fb4
	add a,008h		;2fb5   ; A + 8
	cp 058h		;2fb7   ; 0x58?
	ret c			;2fb9   ; sale de choca_con_el_corredor si es menor
	ld a,e			;2fba
	cp 060h		;2fbb   ; 0x60?
	ret nc			;2fbd   ; sale de choca_con_el_corredor si es mayor o igual
	ld a,007h		;2fbe   ; 7, para un sonido que nadie toca
	ld (01154h),a		;2fc0   ; guarda un sonido que nadie toca
	ld a,001h		;2fc3   ; un golpe, si hubiera sonido
	ld (01155h),a		;2fc5   ; guarda un sonido que nadie toca
	ld bc,00050h		;2fc8   ; lo que cuesta un choque
	ld hl,(0199bh)		;2fcb   ; la energia
	sbc hl,bc		;2fce   ; la energia - lo que cuesta un choque
	jr nc,choca_con_el_corredor_1		;2fd0   ; no: adelante, a 0x2FD5: la energia
	ld hl,00001h		;2fd2   ; que no llegue a cero
choca_con_el_corredor_1:
	ld (0199bh),hl		;2fd5   ; guarda la energia
	jp frena_mucho		;2fd8   ; dieciseis menos, sin bajar de dieciseis
mapa_pequenio:		; Los puntos del primero de los rivales y del corredor
	ld hl,030c7h		;2fdb   ; la cuenta del parpadeo del mapa
	inc (hl)			;2fde   ; la cuenta del parpadeo del mapa + 1
	ld a,(hl)			;2fdf   ; lee la cuenta del parpadeo del mapa
	and 004h		;2fe0   ; la cuenta del parpadeo del mapa: solo los bits de 4
	ld e,00fh		;2fe2
	jr z,mapa_pequenio_1		;2fe4   ; si: adelante, a 0x2FE8: trece, de diez bytes
	ld e,004h		;2fe6
mapa_pequenio_1:
	ld hl,(02ee2h)		;2fe8   ; trece, de diez bytes
	ld a,l			;2feb   ; trece, de diez bytes, byte bajo, a A
	srl h		;2fec   ; entre 2: trece, de diez bytes
	rra			;2fee   ; trece, de diez bytes, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;2fef   ; entre 2: trece, de diez bytes
	rra			;2ff1   ; trece, de diez bytes, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;2ff2   ; entre 2: trece, de diez bytes
	rra			;2ff4   ; trece, de diez bytes, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0d0h		;2ff5   ; trece, de diez bytes, byte bajo + 0xD0
	ld c,a			;2ff7   ; trece, de diez bytes, byte bajo, a C
	ld hl,(02ee4h)		;2ff8
	ld a,l			;2ffb
	srl h		;2ffc   ; H: entre 2
	rra			;2ffe   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;2fff   ; H: entre 2
	rra			;3001   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;3002   ; H: entre 2
	rra			;3004   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;3005   ; H: entre 2
	rra			;3007   ; A: a la derecha: el bit 0 sale al acarreo
	sub 008h		;3008   ; A - 8
	ld b,a			;300a
	ld d,002h		;300b
	call pon_un_sprite		;300d   ; uno solo, y corta la lista detras
	ld hl,(06b8bh)		;3010   ; la columna del corredor en el mapa
	ld a,l			;3013   ; la columna del corredor en el mapa, byte bajo, a A
	srl h		;3014   ; entre 2: la columna del corredor en el mapa
	rra			;3016   ; la columna del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;3017   ; entre 2: la columna del corredor en el mapa
	rra			;3019   ; la columna del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;301a   ; entre 2: la columna del corredor en el mapa
	rra			;301c   ; la columna del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,0d4h		;301d   ; la columna del corredor en el mapa, byte bajo + 0xD4
	ld c,a			;301f   ; la columna del corredor en el mapa, byte bajo, a C
	ld hl,(06b8eh)		;3020   ; la linea del corredor en el mapa
	ld a,l			;3023   ; la linea del corredor en el mapa, byte bajo, a A
	srl h		;3024   ; entre 2: la linea del corredor en el mapa
	rra			;3026   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;3027   ; entre 2: la linea del corredor en el mapa
	rra			;3029   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;302a   ; entre 2: la linea del corredor en el mapa
	rra			;302c   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;302d   ; la linea del corredor en el mapa, byte alto: entre 2
	rra			;302f   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	dec a			;3030   ; la linea del corredor en el mapa, byte bajo - 1
	dec a			;3031   ; la linea del corredor en el mapa, byte bajo - 1
	ld b,a			;3032   ; la linea del corredor en el mapa, byte bajo, a B
	sub 006h		;3033   ; la linea del corredor en el mapa, byte bajo - 6
	ld b,a			;3035   ; la linea del corredor en el mapa, byte bajo, a B
	ld d,000h		;3036
	ld e,00ah		;3038
	call pon_un_sprite		;303a   ; uno solo, y corta la lista detras
	ld d,001h		;303d
	ld e,004h		;303f
	call pon_un_sprite		;3041   ; uno solo, y corta la lista detras
	ret			;3044   ; fin de mapa_pequenio
pon_un_sprite:		; Uno solo, y corta la lista detras
	ld hl,01b00h		;3045
	ld a,d			;3048
	add a,a			;3049   ; de doble en doble, hasta por 4
	add a,a			;304a   ; de doble en doble, hasta por 4
	ld l,a			;304b
	ld a,b			;304c
	call un_byte_a_vram		;304d   ; A, en HL
	inc hl			;3050   ; HL al byte siguiente, para la proxima
	ld a,c			;3051
	call un_byte_a_vram		;3052   ; A, en HL
	inc hl			;3055   ; HL al byte siguiente, para la proxima
	ld a,d			;3056
	add a,a			;3057   ; de doble en doble, hasta por 4
	add a,a			;3058   ; de doble en doble, hasta por 4
	call un_byte_a_vram		;3059   ; A, en HL
	inc hl			;305c   ; HL al byte siguiente, para la proxima
	ld a,e			;305d
	call un_byte_a_vram		;305e   ; A, en HL
	ld hl,01b0ch		;3061
	jp quita_los_sprites		;3064   ; para el VDP en el primero que toque

; ----------------------------------------------------------------------
; DATOS sprites_del_mapa: Tres, de 16 por 16
;   0x3067..0x30c7  (96 bytes)
DATA_sprites_del_mapa:
	defb 000h,000h,000h,004h,00ch,013h,020h,040h,020h,013h,00ch,004h,000h,000h,000h,000h	; 3067  ...... @ .......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 3077  ................
	defb 000h,000h,000h,004h,00ch,01fh,03fh,07fh,03fh,01fh,00ch,004h,000h,000h,000h,000h	; 3087  ......?.?.......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 3097  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 30a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30b7  ................

; ----------------------------------------------------------------------
; DATOS cuenta_del_mapa: Para que parpadee el punto
;   0x30c7..0x30c8  (1 bytes)
DATA_cuenta_del_mapa:
	defb 000h	; 30c7

; ----------------------------------------------------------------------
; DATOS variables_de_la_posicion: El sitio en los colores, la cuenta, y un
;   trozo de programa que nadie ejecuta entre medias
;   0x30c8..0x30fc  (52 bytes)
DATA_variables_de_la_posicion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 30c8  ................
	defb 07ah,0c6h,010h,0feh,038h,0d8h,07ah,0feh,048h,030h,00dh,07bh,0c6h,00ch,0feh,058h	; 30d8  z...8.z.H0.{...X
	defb 0d8h,07bh,0feh,064h,030h,002h,0a7h,0c9h,037h,0c9h,0c9h,000h,000h,000h,000h,08ah	; 30e8  .{.d0...7.......
	defb 03dh,000h,000h,000h	; 30f8

; ======================================================================
; CODIGO 0x30fc..0x3129  (45 bytes)
; ======================================================================


mira_la_meta:		; Al llegar abajo para los relojes y espera diez vueltas
	ld a,(03129h)		;30fc   ; la cuenta de la meta
	and a			;30ff   ; es cero? (la cuenta de la meta)
	jr nz,mira_la_meta_1		;3100   ; no: adelante, a 0x311C: la cuenta de la meta
	ld a,(06b9ah)		;3102   ; si esta dentro del tunel
	and a			;3105   ; es cero? (si esta dentro del tunel)
	ret nz			;3106   ; sale de mira_la_meta si no es cero: si esta dentro del tunel
	ld hl,(06b8eh)		;3107   ; la linea del corredor en el mapa
	ld bc,006e8h		;310a   ; 1768: para restarlo
	and a			;310d   ; quita el acarreo antes de restar
	sbc hl,bc		;310e   ; la linea del corredor en el mapa - 1768: para restarlo
	ret c			;3110   ; sale de mira_la_meta si hay acarreo
	xor a			;3111   ; A a cero, para los relojes se paran
	ld (01641h),a		;3112   ; los relojes se paran
	ld a,004h		;3115   ; 4, para un sonido que nadie toca
	ld (01154h),a		;3117   ; guarda un sonido que nadie toca
	ld a,00ah		;311a   ; diez vueltas mas antes de cerrar
mira_la_meta_1:
	dec a			;311c   ; diez vueltas mas antes de cerrar - 1
	ld (03129h),a		;311d   ; guarda la cuenta de la meta
	ret nz			;3120   ; sale de mira_la_meta si no es cero: la cuenta de la meta
	ld a,005h		;3121   ; 5, para un sonido que nadie toca
	ld (01154h),a		;3123   ; guarda un sonido que nadie toca
	jp acaba_la_etapa		;3126   ; guarda el tiempo y pasa al jugador siguiente

; ----------------------------------------------------------------------
; DATOS var_3129: La cuenta de la meta
;   0x3129..0x312a  (1 bytes)
DATA_var_3129:
	defb 000h	; 3129

; ----------------------------------------------------------------------
; DATOS ciclistas: Veintidos, de 24 por 24 puntos: mascara y dibujo
;   0x312a..0x3d8a  (3168 bytes)
DATA_ciclistas:
	defb 0ffh,000h,0ffh,070h,0ffh,000h,0ffh,000h,0afh,0ach,0ffh,000h,0ffh,00fh,063h,062h	; 312a  ...p..........cb
	defb 0ffh,000h,0f1h,011h,071h,071h,0ffh,000h,0e4h,024h,0f0h,0f0h,0ffh,0e0h,0c1h,041h	; 313a  ....qq...$.....A
	defb 07bh,07bh,09fh,090h,0c3h,043h,0ddh,0ddh,04fh,048h,0a5h,0a5h,099h,099h,04fh,048h	; 314a  {{...C..OH....OH
	defb 0aah,0aah,0c9h,0c9h,0dfh,0d0h,08fh,08fh,00bh,00bh,0ffh,0e0h,0c2h,042h,039h,039h	; 315a  .............B99
	defb 0bfh,0a0h,0c2h,042h,0fdh,0fdh,03fh,020h,0e9h,029h,07ah,07ah,0ffh,0c0h,0f1h,011h	; 316a  ...B..? .)zz....
	defb 0f4h,0f4h,07fh,040h,0ffh,00eh,0e5h,065h,03fh,020h,0ffh,000h,0e4h,024h,03fh,020h	; 317a  ...@...e? ...$? 
	defb 0ffh,000h,0c4h,044h,01fh,010h,0ffh,000h,0c4h,044h,09fh,090h,0ffh,000h,0c4h,044h	; 318a  ...D.....D.....D
	defb 09fh,090h,0ffh,000h,0e0h,020h,03fh,020h,0ffh,000h,0e0h,020h,03fh,020h,0ffh,000h	; 319a  ..... ? ... ? ..
	defb 0f2h,012h,07fh,040h,0ffh,000h,0f8h,008h,0ffh,080h,0ffh,000h,0ffh,007h,0ffh,000h	; 31aa  ...@............
	defb 0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h,0fah,00ah,0ffh,0c0h,0ffh,000h,0f6h,0f6h	; 31ba  ................
	defb 03fh,020h,0ffh,001h,017h,017h,01fh,010h,0feh,002h,04fh,04fh,00fh,00eh,0fch,004h	; 31ca  ? ........OO....
	defb 017h,017h,0b9h,0b9h,0fch,004h,03dh,03dh,0d4h,0d4h,0fah,00ah,059h,059h,094h,094h	; 31da  ......==....YY..
	defb 0fah,00ah,0ach,0ach,09dh,09dh,0f8h,008h,0f0h,0f0h,0bfh,0beh,0fch,004h,023h,023h	; 31ea  ..............##
	defb 09bh,09ah,0fch,004h,02fh,02fh,0d3h,0d2h,0feh,002h,097h,097h,0afh,0ach,0ffh,001h	; 31fa  ....//..........
	defb 01fh,01fh,047h,044h,0ffh,000h,0feh,0e6h,053h,052h,0ffh,000h,0feh,002h,043h,042h	; 320a  ..GD....SR....CB
	defb 0ffh,000h,0fch,004h,041h,041h,0ffh,000h,0fch,004h,049h,049h,0ffh,000h,0fch,004h	; 321a  ....AA....II....
	defb 049h,049h,0ffh,000h,0feh,002h,003h,002h,0ffh,000h,0feh,002h,003h,002h,0ffh,000h	; 322a  II..............
	defb 0ffh,001h,027h,024h,0ffh,000h,0ffh,000h,08fh,088h,0ffh,000h,0ffh,000h,0ffh,070h	; 323a  ..'$...........p
	defb 0ffh,000h,0ffh,070h,0ffh,000h,0ffh,000h,0afh,0ach,0ffh,000h,0ffh,00fh,063h,062h	; 324a  ...p..........cb
	defb 0ffh,000h,0f1h,031h,071h,071h,0ffh,000h,0e4h,024h,0f0h,0f0h,0ffh,0e0h,0c9h,049h	; 325a  ...1qq...$.....I
	defb 07bh,07bh,09fh,090h,0c3h,043h,0ddh,0ddh,04fh,048h,085h,085h,099h,099h,04fh,048h	; 326a  {{...C..OH....OH
	defb 08ah,08ah,0c9h,0c9h,0dfh,0d0h,08fh,08fh,00bh,00bh,0ffh,0e0h,0a2h,0a2h,039h,039h	; 327a  ..............99
	defb 0bfh,0a0h,0c2h,042h,0fdh,0fdh,03fh,020h,0c1h,041h,07ah,07ah,0ffh,0c0h,0e0h,020h	; 328a  ...B..? .Azz... 
	defb 0f4h,0f4h,07fh,040h,0f1h,011h,0e4h,0a4h,03fh,020h,0ffh,00eh,0e4h,024h,03fh,020h	; 329a  ...@....? ...$? 
	defb 0ffh,000h,0c4h,044h,09fh,090h,0ffh,000h,0c4h,044h,01fh,010h,0ffh,000h,0d4h,054h	; 32aa  ...D.....D.....T
	defb 01fh,010h,0ffh,000h,0e0h,020h,03fh,020h,0ffh,000h,0e0h,020h,0bfh,0a0h,0ffh,000h	; 32ba  ..... ? ... ....
	defb 0f1h,011h,07fh,040h,0ffh,000h,0f8h,008h,0ffh,080h,0ffh,000h,0ffh,007h,0ffh,000h	; 32ca  ...@............
	defb 0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h,0fah,00ah,0ffh,0c0h,0ffh,000h,0f6h,0f6h	; 32da  ................
	defb 03fh,020h,0ffh,003h,017h,017h,01fh,010h,0feh,002h,04fh,04fh,00fh,00eh,0fch,004h	; 32ea  ? ........OO....
	defb 097h,097h,0b9h,0b9h,0fch,004h,03dh,03dh,0d4h,0d4h,0f8h,008h,059h,059h,094h,094h	; 32fa  ......==....YY..
	defb 0f8h,008h,0ach,0ach,09dh,09dh,0f8h,008h,0f0h,0f0h,0bfh,0beh,0fah,00ah,023h,023h	; 330a  ..............##
	defb 09bh,09ah,0fch,004h,02fh,02fh,0d3h,0d2h,0fch,004h,017h,017h,0afh,0ach,0feh,002h	; 331a  ....//..........
	defb 00fh,00fh,047h,044h,0ffh,001h,01eh,01ah,043h,042h,0ffh,000h,0feh,0e2h,043h,042h	; 332a  ..GD....CB....CB
	defb 0ffh,000h,0fch,004h,049h,049h,0ffh,000h,0fch,004h,041h,041h,0ffh,000h,0fdh,005h	; 333a  ....II....AA....
	defb 041h,041h,0ffh,000h,0feh,002h,003h,002h,0ffh,000h,0feh,002h,00bh,00ah,0ffh,000h	; 334a  AA..............
	defb 0ffh,001h,017h,014h,0ffh,000h,0ffh,000h,08fh,088h,0ffh,000h,0ffh,000h,0ffh,070h	; 335a  ...............p
	defb 0ffh,000h,0ffh,070h,0ffh,000h,0ffh,000h,0afh,0ach,0ffh,000h,0ffh,00fh,063h,062h	; 336a  ...p..........cb
	defb 0ffh,000h,0f1h,011h,071h,071h,0ffh,000h,0e0h,020h,0f0h,0f0h,0ffh,0e0h,0c1h,041h	; 337a  ....qq... .....A
	defb 07bh,07bh,09fh,090h,0d3h,053h,0ddh,0ddh,04fh,048h,085h,085h,099h,099h,04fh,048h	; 338a  {{...S..OH....OH
	defb 08ah,08ah,0c9h,0c9h,0dfh,0d0h,08fh,08fh,00bh,00bh,0ffh,0e0h,082h,082h,039h,039h	; 339a  ..............99
	defb 0bfh,0a0h,0c2h,042h,0fdh,0fdh,03fh,020h,0c1h,041h,07ah,07ah,0ffh,0c0h,0e4h,024h	; 33aa  ...B..? .Azz...$
	defb 0f4h,0f4h,07fh,040h,0f1h,011h,0e4h,0a4h,03fh,020h,0ffh,00eh,0edh,06dh,03fh,020h	; 33ba  ...@....? ...m? 
	defb 0ffh,000h,0c4h,044h,09fh,090h,0ffh,000h,0c4h,044h,01fh,010h,0ffh,000h,0c4h,044h	; 33ca  ...D.....D.....D
	defb 01fh,010h,0ffh,000h,0e0h,020h,0bfh,0a0h,0ffh,000h,0e8h,028h,03fh,020h,0ffh,000h	; 33da  ..... .....(? ..
	defb 0f4h,014h,07fh,040h,0ffh,000h,0f8h,008h,0ffh,080h,0ffh,000h,0ffh,007h,0ffh,000h	; 33ea  ...@............
	defb 0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h,0fah,00ah,0ffh,0c0h,0ffh,000h,0f6h,0f6h	; 33fa  ................
	defb 03fh,020h,0ffh,001h,017h,017h,01fh,010h,0feh,002h,00fh,00fh,00fh,00eh,0fch,004h	; 340a  ? ..............
	defb 017h,017h,0b9h,0b9h,0fdh,005h,03dh,03dh,0d4h,0d4h,0f8h,008h,059h,059h,094h,094h	; 341a  ......==....YY..
	defb 0f8h,008h,0ach,0ach,09dh,09dh,0f8h,008h,0f0h,0f0h,0bfh,0beh,0f8h,008h,023h,023h	; 342a  ..............##
	defb 09bh,09ah,0fch,004h,02fh,02fh,0d3h,0d2h,0fch,004h,017h,017h,0afh,0ach,0feh,002h	; 343a  ....//..........
	defb 04fh,04fh,047h,044h,0ffh,001h,01eh,01ah,043h,042h,0ffh,000h,0feh,0e6h,0d3h,0d2h	; 344a  OOGD....CB......
	defb 0ffh,000h,0fch,004h,049h,049h,0ffh,000h,0fch,004h,041h,041h,0ffh,000h,0fch,004h	; 345a  ....II....AA....
	defb 041h,041h,0ffh,000h,0feh,002h,00bh,00ah,0ffh,000h,0feh,002h,083h,082h,0ffh,000h	; 346a  AA..............
	defb 0ffh,001h,047h,044h,0ffh,000h,0ffh,000h,08fh,088h,0ffh,000h,0ffh,000h,0ffh,070h	; 347a  ..GD...........p
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,09fh,090h,0ffh,000h,0ffh,001h,00fh,008h	; 348a  ...`............
	defb 0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0feh,002h,0e7h,0e4h,0ffh,000h,0ffh,003h	; 349a  ....OH..........
	defb 097h,094h,0ffh,000h,0ffh,003h,007h,004h,0ffh,000h,0feh,002h,0cbh,0cah,0ffh,000h	; 34aa  ................
	defb 0feh,002h,09bh,09ah,0ffh,000h,0feh,002h,0fbh,0fah,0ffh,000h,0feh,002h,073h,072h	; 34ba  ..............sr
	defb 0ffh,000h,0ffh,003h,057h,056h,0ffh,000h,0feh,002h,0fbh,0fah,0ffh,000h,0feh,002h	; 34ca  ....WV..........
	defb 057h,054h,0ffh,000h,0feh,002h,07fh,07ch,0ffh,000h,0ffh,001h,057h,054h,0ffh,000h	; 34da  WT.....|....WT..
	defb 0ffh,001h,057h,054h,0ffh,000h,0ffh,001h,05fh,058h,0ffh,000h,0ffh,001h,0dfh,0d0h	; 34ea  ..WT...._X......
	defb 0ffh,000h,0ffh,001h,05fh,050h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,000h	; 34fa  ...._P..........
	defb 0ffh,070h,0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh,000h	; 350a  .p.....P..... ..
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0f0h,010h	; 351a  ................
	defb 0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0eeh,02eh,07fh,040h,0ffh,000h	; 352a  .............@..
	defb 0f9h,039h,07fh,040h,0ffh,000h,0f0h,030h,07fh,040h,0ffh,000h,0ech,02ch,0bfh,0a0h	; 353a  .9.@...0.@...,..
	defb 0ffh,000h,0e9h,029h,0bfh,0a0h,0ffh,000h,0efh,02fh,0bfh,0a0h,0ffh,000h,0e7h,027h	; 354a  ...)...../.....'
	defb 03fh,020h,0ffh,000h,0f5h,035h,07fh,060h,0ffh,000h,0efh,02fh,0bfh,0a0h,0ffh,000h	; 355a  ? ...5.`.../....
	defb 0e5h,025h,07fh,040h,0ffh,000h,0e7h,027h,0ffh,0c0h,0ffh,000h,0f5h,015h,07fh,040h	; 356a  .%.@...'.......@
	defb 0ffh,000h,0f5h,015h,07fh,040h,0ffh,000h,0f5h,015h,0ffh,080h,0ffh,000h,0fdh,01dh	; 357a  .....@..........
	defb 0ffh,000h,0ffh,000h,0f5h,015h,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 358a  ................
	defb 0ffh,007h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,000h	; 359a  ................
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,09fh,090h,0ffh,000h,0ffh,001h,00fh,008h	; 35aa  ...`............
	defb 0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0feh,002h,0e7h,0e4h,0ffh,000h,0ffh,003h	; 35ba  ....OH..........
	defb 097h,094h,0ffh,000h,0ffh,003h,007h,004h,0ffh,000h,0feh,002h,0cbh,0cah,0ffh,000h	; 35ca  ................
	defb 0feh,002h,09bh,09ah,0ffh,000h,0feh,002h,0fbh,0fah,0ffh,000h,0feh,002h,073h,072h	; 35da  ..............sr
	defb 0ffh,000h,0ffh,003h,057h,056h,0ffh,000h,0feh,002h,0fbh,0fah,0ffh,000h,0feh,002h	; 35ea  ....WV..........
	defb 057h,054h,0ffh,000h,0feh,002h,05fh,05ch,0ffh,000h,0ffh,001h,057h,054h,0ffh,000h	; 35fa  WT...._\....WT..
	defb 0ffh,001h,077h,074h,0ffh,000h,0ffh,001h,05fh,058h,0ffh,000h,0ffh,001h,0dfh,0d0h	; 360a  ..wt...._X......
	defb 0ffh,000h,0ffh,001h,05fh,050h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,000h	; 361a  ...._P..........
	defb 0dfh,050h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 362a  .P..... ........
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0f0h,010h	; 363a  ................
	defb 0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0eeh,02eh,07fh,040h,0ffh,000h	; 364a  .............@..
	defb 0f9h,039h,07fh,040h,0ffh,000h,0f0h,030h,07fh,040h,0ffh,000h,0ech,02ch,0bfh,0a0h	; 365a  .9.@...0.@...,..
	defb 0ffh,000h,0e9h,029h,0bfh,0a0h,0ffh,000h,0efh,02fh,0bfh,0a0h,0ffh,000h,0e7h,027h	; 366a  ...)...../.....'
	defb 03fh,020h,0ffh,000h,0f5h,035h,07fh,060h,0ffh,000h,0efh,02fh,0bfh,0a0h,0ffh,000h	; 367a  ? ...5.`.../....
	defb 0e5h,025h,07fh,040h,0ffh,000h,0e5h,025h,0ffh,0c0h,0ffh,000h,0f5h,015h,07fh,040h	; 368a  .%.@...%.......@
	defb 0ffh,000h,0f7h,017h,07fh,040h,0ffh,000h,0f5h,015h,0ffh,080h,0ffh,000h,0fdh,01dh	; 369a  .....@..........
	defb 0ffh,000h,0ffh,000h,0f5h,015h,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 36aa  ................
	defb 0fdh,005h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 36ba  ................
	defb 0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,09fh,090h,0ffh,000h,0ffh,001h,00fh,008h	; 36ca  ...`............
	defb 0ffh,000h,0ffh,001h,04fh,048h,0ffh,000h,0feh,002h,0e7h,0e4h,0ffh,000h,0ffh,003h	; 36da  ....OH..........
	defb 097h,094h,0ffh,000h,0ffh,003h,007h,004h,0ffh,000h,0feh,002h,0cbh,0cah,0ffh,000h	; 36ea  ................
	defb 0feh,002h,09bh,09ah,0ffh,000h,0feh,002h,0fbh,0fah,0ffh,000h,0feh,002h,073h,072h	; 36fa  ..............sr
	defb 0ffh,000h,0ffh,003h,057h,056h,0ffh,000h,0feh,002h,0fbh,0fah,0ffh,000h,0feh,002h	; 370a  ....WV..........
	defb 057h,054h,0ffh,000h,0feh,002h,05fh,05ch,0ffh,000h,0ffh,001h,057h,054h,0ffh,000h	; 371a  WT...._\....WT..
	defb 0ffh,001h,057h,054h,0ffh,000h,0ffh,001h,05fh,058h,0ffh,000h,0ffh,001h,0dfh,0d0h	; 372a  ..WT...._X......
	defb 0ffh,000h,0ffh,001h,07fh,070h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,000h	; 373a  .....p..........
	defb 0dfh,050h,0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh,000h	; 374a  .P.....P..... ..
	defb 0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0f9h,009h,0ffh,000h,0ffh,000h,0f0h,010h	; 375a  ................
	defb 0ffh,080h,0ffh,000h,0f4h,014h,0ffh,080h,0ffh,000h,0eeh,02eh,07fh,040h,0ffh,000h	; 376a  .............@..
	defb 0f9h,039h,07fh,040h,0ffh,000h,0f0h,030h,07fh,040h,0ffh,000h,0ech,02ch,0bfh,0a0h	; 377a  .9.@...0.@...,..
	defb 0ffh,000h,0e9h,029h,0bfh,0a0h,0ffh,000h,0efh,02fh,0bfh,0a0h,0ffh,000h,0e7h,027h	; 378a  ...)...../.....'
	defb 03fh,020h,0ffh,000h,0f5h,035h,07fh,060h,0ffh,000h,0efh,02fh,0bfh,0a0h,0ffh,000h	; 379a  ? ...5.`.../....
	defb 0e5h,025h,07fh,040h,0ffh,000h,0e5h,025h,0ffh,0c0h,0ffh,000h,0f5h,015h,07fh,040h	; 37aa  .%.@...%.......@
	defb 0ffh,000h,0f5h,015h,07fh,040h,0ffh,000h,0f5h,015h,0ffh,080h,0ffh,000h,0fdh,01dh	; 37ba  .....@..........
	defb 0ffh,000h,0ffh,000h,0f7h,017h,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h	; 37ca  ................
	defb 0fdh,005h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,000h	; 37da  ................
	defb 0ffh,003h,0ffh,0c0h,0ffh,000h,0feh,006h,0bfh,0a0h,0ffh,000h,0fdh,005h,01fh,010h	; 37ea  ................
	defb 0ffh,000h,0ffh,007h,00fh,008h,0ffh,000h,0fbh,00bh,00fh,00ch,0ffh,000h,0fbh,00bh	; 37fa  ................
	defb 093h,092h,0ffh,000h,0fah,00ah,0b9h,0b9h,0ffh,000h,0f9h,009h,0d1h,0d1h,0ffh,000h	; 380a  ................
	defb 0f9h,009h,097h,097h,0ffh,000h,0f8h,008h,0bdh,0bdh,0ffh,000h,0fch,004h,0b5h,0b5h	; 381a  ................
	defb 0ffh,000h,0fdh,005h,0dfh,0deh,0ffh,000h,0ffh,002h,0f7h,0f4h,0ffh,000h,0ffh,000h	; 382a  ................
	defb 0d7h,054h,0ffh,000h,0ffh,000h,093h,092h,0ffh,000h,0ffh,000h,0b3h,0b2h,0ffh,000h	; 383a  .T..............
	defb 0ffh,000h,093h,092h,0ffh,000h,0ffh,000h,083h,082h,0ffh,000h,0ffh,000h,08bh,08ah	; 384a  ................
	defb 0ffh,000h,0ffh,000h,0c3h,042h,0ffh,000h,0ffh,000h,0c7h,044h,0ffh,000h,0ffh,000h	; 385a  .....B.....D....
	defb 0c7h,044h,0ffh,000h,0ffh,000h,0efh,028h,0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h	; 386a  .D.....(........
	defb 0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,000h,0ebh,06ah,0ffh,000h,0ffh,000h,0d1h,051h	; 387a  ...<.....j.....Q
	defb 0ffh,000h,0ffh,000h,0f0h,070h,0ffh,080h,0ffh,000h,0b0h,0b0h,0ffh,0c0h,0ffh,000h	; 388a  .....p..........
	defb 0b9h,0b9h,03fh,020h,0ffh,000h,0abh,0abh,09fh,090h,0ffh,000h,09dh,09dh,01fh,010h	; 389a  ..? ............
	defb 0ffh,000h,099h,099h,07fh,070h,0ffh,000h,08bh,08bh,0dfh,0d0h,0ffh,000h,0cbh,04bh	; 38aa  .....p.........K
	defb 05fh,050h,0ffh,000h,0ddh,05dh,0ffh,0e0h,0ffh,000h,0ffh,02fh,07fh,040h,0ffh,000h	; 38ba  _P...]...../.@..
	defb 0fdh,005h,07fh,040h,0ffh,000h,0f9h,009h,03fh,020h,0ffh,000h,0fbh,00bh,03fh,020h	; 38ca  ...@....? ....? 
	defb 0ffh,000h,0f9h,009h,03fh,020h,0ffh,000h,0f8h,008h,03fh,020h,0ffh,000h,0f8h,008h	; 38da  ....? ....? ....
	defb 0bfh,0a0h,0ffh,000h,0fch,004h,03fh,020h,0ffh,000h,0fch,004h,07fh,040h,0ffh,000h	; 38ea  ......? .....@..
	defb 0fch,004h,07fh,040h,0ffh,000h,0feh,002h,0ffh,080h,0ffh,000h,0ffh,001h,0ffh,000h	; 38fa  ...@............
	defb 0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,003h,05fh,050h,0ffh,000h,0fch,004h,06fh,06fh	; 390a  ........_P....oo
	defb 0ffh,000h,0f8h,008h,0e8h,0e8h,0ffh,080h,0f0h,070h,0f0h,0f0h,07fh,040h,09dh,09dh	; 391a  .........p...@..
	defb 0e8h,0e8h,03fh,020h,02bh,02bh,0bch,0bch,0bfh,0a0h,029h,029h,09ah,09ah,01fh,010h	; 392a  ..? ++....))....
	defb 0b9h,0b9h,035h,035h,01fh,010h,0fdh,07dh,00fh,00fh,01fh,010h,0d9h,059h,0c4h,0c4h	; 393a  ..55...}.....Y..
	defb 01fh,010h,0cbh,04bh,0f4h,0f4h,03fh,020h,0f5h,035h,0e8h,0e8h,03fh,020h,0e2h,022h	; 394a  ...K..? .5..? ."
	defb 0f2h,0f2h,07fh,040h,0c2h,042h,078h,058h,0ffh,080h,0cbh,04bh,07fh,067h,0ffh,000h	; 395a  ...@.BxX...K.g..
	defb 092h,092h,03fh,020h,0ffh,000h,082h,082h,03fh,020h,0ffh,000h,082h,082h,03fh,020h	; 396a  ..? ....? ....? 
	defb 0ffh,000h,0d0h,050h,07fh,040h,0ffh,000h,0c1h,041h,07fh,040h,0ffh,000h,0e2h,022h	; 397a  ...P.@...A.@..."
	defb 0ffh,080h,0ffh,000h,0f1h,011h,0ffh,000h,0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h	; 398a  ................
	defb 0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h,0f5h,035h,0ffh,000h,0ffh,000h,0c6h,046h	; 399a  .........5.....F
	defb 0ffh,0f0h,0ffh,000h,08eh,08eh,08fh,088h,0ffh,007h,00fh,00fh,007h,004h,0f9h,009h	; 39aa  ................
	defb 0deh,0deh,083h,082h,0f2h,012h,0bbh,0bbh,0cbh,0cah,0f2h,012h,099h,099h,0a1h,0a1h	; 39ba  ................
	defb 0fbh,00bh,093h,093h,051h,051h,0ffh,007h,0d0h,0d0h,0f1h,0f1h,0fdh,005h,09ch,09ch	; 39ca  ....QQ..........
	defb 041h,041h,0fch,004h,0bfh,0bfh,043h,042h,0ffh,003h,05eh,05eh,083h,082h,0feh,002h	; 39da  AA....CB..^^....
	defb 02fh,02fh,027h,024h,0fch,004h,027h,025h,08fh,088h,0fch,004h,0b7h,0b6h,0ffh,070h	; 39ea  //'$..'%.......p
	defb 0f9h,009h,023h,022h,0ffh,000h,0f8h,008h,023h,022h,0ffh,000h,0f8h,008h,023h,022h	; 39fa  ..#"....#"....#"
	defb 0ffh,000h,0fdh,005h,007h,004h,0ffh,000h,0fch,004h,017h,014h,0ffh,000h,0feh,002h	; 3a0a  ................
	defb 02fh,028h,0ffh,000h,0ffh,001h,01fh,010h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 3a1a  /(..............
	defb 0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,003h,05fh,050h,0ffh,000h,0fch,004h,06fh,06fh	; 3a2a  ........_P....oo
	defb 0ffh,000h,0f8h,008h,0e8h,0e8h,0ffh,0c0h,0f0h,070h,0f2h,0f2h,07fh,040h,09dh,09dh	; 3a3a  .........p...@..
	defb 0e9h,0e9h,03fh,020h,02bh,02bh,0bch,0bch,03fh,020h,029h,029h,09ah,09ah,01fh,010h	; 3a4a  ..? ++..? ))....
	defb 0b9h,0b9h,035h,035h,01fh,010h,0fdh,07dh,00fh,00fh,01fh,010h,0d9h,059h,0c4h,0c4h	; 3a5a  ..55...}.....Y..
	defb 05fh,050h,0cbh,04bh,0f4h,0f4h,03fh,020h,0f5h,035h,0e8h,0e8h,03fh,020h,0e2h,022h	; 3a6a  _P.K..? .5..? ."
	defb 0f0h,0f0h,07fh,040h,0c2h,042h,078h,058h,0ffh,080h,0c2h,042h,07fh,047h,0ffh,000h	; 3a7a  ...@.BxX...B.G..
	defb 092h,092h,03fh,020h,0ffh,000h,082h,082h,03fh,020h,0ffh,000h,082h,082h,0bfh,0a0h	; 3a8a  ..? ....? ......
	defb 0ffh,000h,0c0h,040h,07fh,040h,0ffh,000h,0d0h,050h,07fh,040h,0ffh,000h,0e8h,028h	; 3a9a  ...@.@...P.@...(
	defb 0ffh,080h,0ffh,000h,0f1h,011h,0ffh,000h,0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h	; 3aaa  ................
	defb 0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h,0f5h,035h,0ffh,000h,0ffh,000h,0c6h,046h	; 3aba  .........5.....F
	defb 0ffh,0f0h,0ffh,000h,08eh,08eh,08fh,08ch,0ffh,007h,00fh,00fh,027h,024h,0f9h,009h	; 3aca  ............'$..
	defb 0deh,0deh,093h,092h,0f2h,012h,0bbh,0bbh,0c3h,0c2h,0f2h,012h,099h,099h,0a1h,0a1h	; 3ada  ................
	defb 0fbh,00bh,093h,093h,051h,051h,0ffh,007h,0d0h,0d0h,0f1h,0f1h,0fdh,005h,09ch,09ch	; 3aea  ....QQ..........
	defb 045h,045h,0fch,004h,0bfh,0bfh,043h,042h,0ffh,003h,05eh,05eh,083h,082h,0feh,002h	; 3afa  EE....CB..^^....
	defb 02fh,02fh,007h,004h,0fch,004h,027h,025h,08fh,088h,0fch,004h,027h,024h,0ffh,070h	; 3b0a  //....'%....'$.p
	defb 0f9h,009h,023h,022h,0ffh,000h,0f8h,008h,023h,022h,0ffh,000h,0f8h,008h,02bh,02ah	; 3b1a  ..#"....#"....+*
	defb 0ffh,000h,0fch,004h,007h,004h,0ffh,000h,0fdh,005h,007h,004h,0ffh,000h,0feh,002h	; 3b2a  ................
	defb 08fh,088h,0ffh,000h,0ffh,001h,01fh,010h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 3b3a  ................
	defb 0ffh,000h,0ffh,0e0h,0ffh,000h,0ffh,003h,05fh,050h,0ffh,000h,0fch,004h,06fh,06fh	; 3b4a  ........_P....oo
	defb 0ffh,000h,0f8h,008h,0e8h,0e8h,0ffh,080h,0f0h,070h,0f2h,0f2h,07fh,040h,09dh,09dh	; 3b5a  .........p...@..
	defb 0e8h,0e8h,03fh,020h,02bh,02bh,0bch,0bch,03fh,020h,029h,029h,09ah,09ah,05fh,050h	; 3b6a  ..? ++..? )).._P
	defb 0b9h,0b9h,035h,035h,05fh,050h,0fdh,07dh,00fh,00fh,01fh,010h,0d9h,059h,0c4h,0c4h	; 3b7a  ..55_P.}.....Y..
	defb 03fh,020h,0cbh,04bh,0f4h,0f4h,03fh,020h,0f5h,035h,0e9h,0e9h,07fh,040h,0e2h,022h	; 3b8a  ? .K..? .5...@."
	defb 0f8h,0f8h,0ffh,080h,0cah,04ah,07fh,067h,0ffh,000h,0c2h,042h,07fh,040h,0ffh,000h	; 3b9a  .....J.g...B.@..
	defb 082h,082h,03fh,020h,0ffh,000h,092h,092h,03fh,020h,0ffh,000h,092h,092h,03fh,020h	; 3baa  ..? ....? ....? 
	defb 0ffh,000h,0c0h,040h,07fh,040h,0ffh,000h,0c0h,040h,07fh,040h,0ffh,000h,0e4h,024h	; 3bba  ...@.@...@.@...$
	defb 0ffh,080h,0ffh,000h,0f1h,011h,0ffh,000h,0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h	; 3bca  ................
	defb 0ffh,000h,0ffh,00eh,0ffh,000h,0ffh,000h,0f5h,035h,0ffh,000h,0ffh,000h,0c6h,046h	; 3bda  .........5.....F
	defb 0ffh,0f0h,0ffh,000h,08eh,08eh,08fh,088h,0ffh,007h,00fh,00fh,027h,024h,0f9h,009h	; 3bea  ............'$..
	defb 0deh,0deh,083h,082h,0f2h,012h,0bbh,0bbh,0c3h,0c2h,0f2h,012h,099h,099h,0a5h,0a5h	; 3bfa  ................
	defb 0fbh,00bh,093h,093h,055h,055h,0ffh,007h,0d0h,0d0h,0f1h,0f1h,0fdh,005h,09ch,09ch	; 3c0a  ....UU..........
	defb 043h,042h,0fch,004h,0bfh,0bfh,043h,042h,0ffh,003h,05eh,05eh,097h,094h,0feh,002h	; 3c1a  CB....CB..^^....
	defb 02fh,02fh,08fh,088h,0fch,004h,0a7h,0a6h,0ffh,070h,0fch,004h,027h,024h,0ffh,000h	; 3c2a  //.......p..'$..
	defb 0f8h,008h,023h,022h,0ffh,000h,0f9h,009h,023h,022h,0ffh,000h,0f9h,009h,023h,022h	; 3c3a  ..#"....#"....#"
	defb 0ffh,000h,0fch,004h,007h,004h,0ffh,000h,0fch,004h,007h,004h,0ffh,000h,0feh,002h	; 3c4a  ................
	defb 04fh,048h,0ffh,000h,0ffh,001h,01fh,010h,0ffh,000h,0ffh,000h,0ffh,0e0h,0ffh,000h	; 3c5a  OH..............
	defb 0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,000h,0d7h,056h,0ffh,000h,0ffh,000h,08bh,08ah	; 3c6a  ...<.....V......
	defb 0ffh,000h,0ffh,001h,00fh,00eh,0ffh,000h,0ffh,003h,00dh,00dh,0ffh,000h,0fch,004h	; 3c7a  ................
	defb 09dh,09dh,0ffh,000h,0f9h,009h,0d5h,0d5h,0ffh,000h,0f8h,008h,0b9h,0b9h,0ffh,000h	; 3c8a  ................
	defb 0feh,00eh,099h,099h,0ffh,000h,0fbh,00bh,0d1h,0d1h,0ffh,000h,0fah,00ah,0d3h,0d2h	; 3c9a  ................
	defb 0ffh,000h,0ffh,007h,0bbh,0bah,0ffh,000h,0feh,002h,0ffh,0f4h,0ffh,000h,0feh,002h	; 3caa  ................
	defb 0bfh,0a0h,0ffh,000h,0fch,004h,09fh,090h,0ffh,000h,0fch,004h,0dfh,0d0h,0ffh,000h	; 3cba  ................
	defb 0fch,004h,09fh,090h,0ffh,000h,0fch,004h,01fh,010h,0ffh,000h,0fdh,005h,01fh,010h	; 3cca  ................
	defb 0ffh,000h,0fch,004h,03fh,020h,0ffh,000h,0feh,002h,03fh,020h,0ffh,000h,0feh,002h	; 3cda  ....? ....? ....
	defb 03fh,020h,0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h	; 3cea  ? .....@........
	defb 0ffh,000h,0ffh,003h,0ffh,0c0h,0ffh,000h,0fdh,005h,07fh,060h,0ffh,000h,0f8h,008h	; 3cfa  ...........`....
	defb 0bfh,0a0h,0ffh,000h,0f0h,010h,0ffh,0e0h,0ffh,000h,0f0h,030h,0dfh,0d0h,0ffh,000h	; 3d0a  ...........0....
	defb 0c9h,049h,0dfh,0d0h,0ffh,000h,09dh,09dh,05fh,050h,0ffh,000h,08bh,08bh,09fh,090h	; 3d1a  .I......_P......
	defb 0ffh,000h,0e9h,0e9h,09fh,090h,0ffh,000h,0bdh,0bdh,01fh,010h,0ffh,000h,0adh,0adh	; 3d2a  ................
	defb 03fh,020h,0ffh,000h,0fbh,07bh,0bfh,0a0h,0ffh,000h,0efh,02fh,0ffh,040h,0ffh,000h	; 3d3a  ? ...{...../.@..
	defb 0ebh,02ah,0ffh,000h,0ffh,000h,0c9h,049h,0ffh,000h,0ffh,000h,0cdh,04dh,0ffh,000h	; 3d4a  .*.....I.....M..
	defb 0ffh,000h,0c9h,049h,0ffh,000h,0ffh,000h,0c1h,041h,0ffh,000h,0ffh,000h,0d1h,051h	; 3d5a  ...I.....A.....Q
	defb 0ffh,000h,0ffh,000h,0c3h,042h,0ffh,000h,0ffh,000h,0e3h,022h,0ffh,000h,0ffh,000h	; 3d6a  .....B....."....
	defb 0e3h,022h,0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0ffh,008h,0ffh,000h	; 3d7a  ."..............

; ----------------------------------------------------------------------
; DATOS matorral_que_tapa: 32 por 24 puntos, con su mascara
;   0x3d8a..0x3e4a  (192 bytes)
DATA_matorral_que_tapa:
	defb 0ffh,000h,0ffh,000h,0ffh,019h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,00dh,0ffh,0c4h	; 3d8a  ................
	defb 0ffh,000h,0ffh,000h,0fah,03ah,0bfh,0b8h,0ffh,000h,0ffh,002h,0edh,06dh,0d7h,0d4h	; 3d9a  .....:.......m..
	defb 0ffh,000h,0ffh,003h,0a2h,0a2h,0abh,0aah,0ffh,000h,0fdh,005h,055h,055h,067h,066h	; 3daa  ............UUgf
	defb 0ffh,001h,0feh,01eh,0aah,0aah,0d5h,0d5h,0ffh,000h,0f5h,0f5h,055h,055h,06bh,06bh	; 3dba  ............UUkk
	defb 0ffh,061h,04ah,04ah,0bah,0bah,056h,056h,0bfh,03fh,017h,017h,018h,018h,0afh,0afh	; 3dca  .aJJ..VV.?......
	defb 0bah,03ah,0aah,0aah,005h,005h,07dh,07dh,0d5h,055h,01ch,01ch,050h,050h,0deh,0deh	; 3dda  .:....}}.U..PP..
	defb 0aah,02ah,0aah,0aah,021h,021h,06fh,06fh,0d5h,0d5h,05dh,05dh,04ah,04ah,0d7h,0d7h	; 3dea  .*..!!oo..]]JJ..
	defb 0ebh,0ebh,0b2h,0b2h,001h,001h,0adh,0adh,0bah,0bah,0e8h,0e8h,046h,046h,0dbh,0dbh	; 3dfa  ............FF..
	defb 0efh,0efh,0ceh,0ceh,0abh,0abh,0aeh,0aeh,0bdh,0bdh,0d5h,0d5h,025h,025h,055h,055h	; 3e0a  ............%%UU
	defb 0dbh,0dbh,0eah,0eah,08bh,08bh,0beh,0beh,0fdh,0fdh,095h,095h,057h,057h,0e9h,0e9h	; 3e1a  ............WW..
	defb 0a6h,0a6h,0fbh,0fbh,08ah,08ah,0f4h,0f4h,0d3h,0d3h,055h,055h,055h,055h,06ah,06ah	; 3e2a  ..........UUUUjj
	defb 0c4h,0c4h,0beh,0beh,0b5h,0b5h,04ah,04ah,0a8h,0a8h,05fh,05fh,04ah,04ah,0f4h,0f4h	; 3e3a  ......JJ..__JJ..

; ----------------------------------------------------------------------
; DATOS muro_que_tapa: 32 por 32 puntos, con su mascara
;   0x3e4a..0x3f4a  (256 bytes)
DATA_muro_que_tapa:
	defb 056h,056h,03eh,03eh,078h,078h,013h,013h,0a4h,0a4h,03bh,03bh,0deh,0deh,0bfh,0bfh	; 3e4a  VV>>xx....;;....
	defb 056h,056h,060h,060h,017h,017h,055h,055h,0abh,0abh,0e8h,0e8h,00bh,00bh,0abh,0abh	; 3e5a  VV``..UU........
	defb 075h,075h,052h,052h,054h,054h,0deh,0deh,0abh,0abh,0eah,0eah,0adh,0adh,07fh,07fh	; 3e6a  uuRRTT..........
	defb 0f6h,0f6h,0d4h,0d4h,04ah,04ah,0afh,0afh,0ffh,0ffh,0eah,0eah,015h,015h,07fh,07fh	; 3e7a  ....JJ..........
	defb 056h,056h,075h,075h,04bh,04bh,0f1h,0f1h,0fch,0fch,09fh,09fh,0a5h,0a5h,0a8h,0a8h	; 3e8a  VVuuKK..........
	defb 00bh,00bh,047h,047h,0dbh,0dbh,061h,061h,0a4h,0a4h,007h,007h,0feh,0feh,0bbh,0bbh	; 3e9a  ..GG..aa........
	defb 056h,056h,05bh,05bh,03fh,03fh,077h,077h,0aeh,0aeh,0aah,0aah,053h,053h,0bah,0bah	; 3eaa  VV[[??ww....SS..
	defb 053h,053h,052h,052h,0adh,0adh,07dh,07dh,0fbh,0fbh,02fh,02fh,052h,052h,0fah,0fah	; 3eba  SSRR..}}..//RR..
	defb 076h,076h,016h,016h,0abh,0abh,05eh,05eh,0bah,0bah,02bh,02bh,054h,054h,0adh,0adh	; 3eca  vv....^^..++TT..
	defb 0feh,0feh,015h,015h,0a9h,0a9h,05eh,05eh,0dbh,0dbh,04ah,04ah,0feh,0feh,0bbh,0bbh	; 3eda  ......^^..JJ....
	defb 076h,076h,0a5h,0a5h,0ffh,0ffh,0eeh,0eeh,0ffh,0ffh,05bh,05bh,0a8h,0a8h,0ffh,0ffh	; 3eea  vv........[[....
	defb 006h,006h,0f7h,0f7h,012h,012h,03fh,03fh,083h,083h,0ebh,0ebh,005h,005h,019h,019h	; 3efa  ......??........
	defb 052h,052h,0feh,0feh,04ah,04ah,082h,082h,0a2h,0a2h,05eh,05eh,0a5h,0a5h,051h,051h	; 3f0a  RR..JJ....^^..QQ
	defb 056h,056h,0afh,0afh,050h,050h,0aah,0aah,0eah,0eah,017h,017h,0eah,0eah,051h,051h	; 3f1a  VV..PP........QQ
	defb 0b7h,0b7h,036h,036h,076h,076h,0aah,0aah,0fah,0fah,084h,084h,09dh,09dh,057h,057h	; 3f2a  ..66vv........WW
	defb 077h,077h,015h,015h,04fh,04fh,0afh,0afh,0aeh,0aeh,0aeh,0aeh,03fh,03fh,0ffh,0ffh	; 3f3a  ww..OO......??..

; ----------------------------------------------------------------------
; DATOS matorral_bajo_que_tapa: 32 por 24 puntos, con su mascara
;   0x3f4a..0x400a  (192 bytes)
DATA_matorral_bajo_que_tapa:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f4a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f5a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f6a  ................
	defb 0ffh,000h,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,028h,0ffh,000h	; 3f7a  .............(..
	defb 0ffh,002h,0ffh,082h,0dfh,0d8h,0ffh,018h,0fdh,02dh,0fdh,0e5h,077h,074h,0f7h,015h	; 3f8a  .........-..wt..
	defb 0fbh,07bh,0bbh,0bbh,0abh,0abh,0eeh,02eh,0b5h,035h,06fh,06fh,0edh,0edh,0d5h,0d5h	; 3f9a  .{.......5oo....
	defb 0fah,07ah,09ah,09ah,0dfh,0dfh,07eh,07eh,0a5h,025h,065h,065h,079h,079h,0a9h,0a9h	; 3faa  .z....~~.%eeyy..
	defb 098h,018h,0bah,0bah,0aah,0aah,0f6h,0f6h,0edh,06dh,014h,014h,055h,055h,069h,069h	; 3fba  .........m..UUii
	defb 051h,051h,04ah,04ah,00ah,00ah,0b2h,0b2h,0aah,0aah,0a4h,0a4h,014h,014h,041h,041h	; 3fca  QQJJ..........AA
	defb 0f5h,0f5h,04ah,04ah,08ah,08ah,096h,096h,01ah,01ah,0e5h,0e5h,055h,055h,029h,029h	; 3fda  ..JJ........UU))
	defb 095h,095h,0bbh,0bbh,0a2h,0a2h,096h,096h,06ah,06ah,0d5h,0d5h,055h,055h,06bh,06bh	; 3fea  ........jj..UUkk
	defb 0d5h,0d5h,06eh,06eh,0a9h,0a9h,04ah,04ah,0abh,0abh,09bh,09bh,056h,056h,0f5h,0f5h	; 3ffa  ..nn..JJ....VV..

; ----------------------------------------------------------------------
; DATOS casillas: Setenta y dos, de 32 por 32 puntos y 4 por 4 colores
;   0x400a..0x688a  (10368 bytes)
DATA_casillas:
	defb 012h,002h,080h,0a8h,040h,065h,054h,055h,0a8h,0cah,097h,002h,046h,025h,00bh,0adh	; 400a  ....@eTU....F%..
	defb 090h,052h,0a4h,0cah,02eh,02fh,049h,000h,062h,097h,0a4h,0b2h,039h,04dh,050h,099h	; 401a  .R.../I.b...9MP.
	defb 05ah,0a6h,0abh,035h,0a5h,062h,045h,0bah,017h,0a8h,08fh,045h,08dh,0d4h,016h,096h	; 402a  Z..5.bE....E....
	defb 056h,0a9h,02bh,0e8h,0a9h,072h,016h,0f6h,054h,021h,041h,05ch,0bah,08ah,0a4h,0a7h	; 403a  V.+..r..T!A\....
	defb 075h,021h,0dah,0bfh,0fbh,098h,0e4h,0dfh,0deh,021h,032h,0adh,0bdh,054h,0a5h,05eh	; 404a  u!.......!2..T.^
	defb 056h,0aah,00eh,0adh,0fdh,005h,027h,06bh,05ah,02ah,042h,05dh,0b9h,055h,010h,02fh	; 405a  V.....'kZ*B].U./
	defb 062h,020h,022h,0bah,0f5h,038h,095h,055h,0cfh,065h,00ah,0a3h,0a6h,0b2h,0a1h,055h	; 406a  b "..8.U.e.....U
	defb 05ch,07dh,02ah,0abh,0ach,0d6h,0d4h,0d6h,044h,06dh,068h,06fh,001h,0cah,062h,09bh	; 407a  \}*.....Dmho..b.
	defb 060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,060h,020h	; 408a  ``````````````` 
	defb 09eh,093h,0e8h,002h,03bh,02bh,051h,00ch,0d5h,057h,0a5h,055h,042h,0ffh,0d2h,05bh	; 409a  ....;+Q..W.UB..[
	defb 0b6h,0deh,0a4h,0b7h,0ddh,0b7h,0c0h,05eh,0f6h,0d7h,0aah,0a7h,07dh,0e9h,055h,07ch	; 40aa  .......^....}.U|
	defb 057h,022h,08bh,0f2h,0aeh,045h,05fh,0bch,05bh,010h,03dh,057h,0f4h,0b9h,07ah,0b2h	; 40ba  W"...E_.[.=W..z.
	defb 0a9h,054h,0bfh,00fh,062h,02bh,076h,0a5h,089h,045h,0ebh,056h,05ch,08ah,0f7h,0a5h	; 40ca  .T..b+v..E.V\...
	defb 0bah,007h,07bh,0c6h,0f4h,02dh,056h,0f7h,0eah,0bbh,0edh,06bh,0d5h,04fh,052h,0f2h	; 40da  ..{..-V....k.OR.
	defb 072h,0dfh,099h,073h,0f8h,0bfh,01ch,0beh,05dh,05dh,084h,07dh,0e6h,0fah,056h,08ah	; 40ea  r..s....]].}..V.
	defb 0f3h,0b6h,00bh,028h,07ah,09bh,007h,0b8h,0bdh,0e5h,0a6h,0ech,0f7h,0c2h,0d3h,078h	; 40fa  ...(z..........x
	defb 0efh,071h,06ah,0aah,0deh,0f0h,0f1h,0d4h,079h,079h,069h,081h,0b0h,0ach,061h,006h	; 410a  .qj.....yyi...a.
	defb 060h,060h,020h,020h,060h,020h,020h,030h,060h,020h,030h,030h,020h,030h,030h,030h	; 411a  ``  `  0` 00 000
	defb 030h,0dfh,0b6h,02bh,0fah,036h,0e8h,015h,0dch,02fh,050h,06fh,06eh,014h,0a0h,0bfh	; 412a  0..+.6.../Pon...
	defb 0f5h,029h,0e5h,05fh,0ceh,017h,062h,0ffh,085h,05ch,055h,0ffh,04eh,023h,00bh,0ffh	; 413a  .)._..b..\U.N#..
	defb 0a7h,03ah,055h,0ffh,0c3h,090h,0afh,0ffh,0a3h,050h,05fh,0ffh,0d2h,0a2h,0f7h,0ffh	; 414a  .:U......P_.....
	defb 0e1h,0e1h,07fh,0ffh,0b4h,0cah,0ffh,0ffh,0d1h,095h,0ffh,0ffh,0f9h,02fh,0ffh,0ffh	; 415a  ............./..
	defb 0f7h,055h,0ffh,0ffh,09eh,0efh,0ffh,0ffh,071h,05fh,0ffh,0ffh,0e2h,0bfh,0ffh,0ffh	; 416a  .U......q_......
	defb 0e5h,07fh,0ffh,0ffh,092h,0dfh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh	; 417a  ............O...
	defb 015h,0ffh,0ffh,0ffh,08bh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh	; 418a  ........W.../...
	defb 057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 419a  W......._.......
	defb 030h,030h,038h,078h,030h,038h,078h,078h,038h,078h,078h,078h,078h,078h,078h,078h	; 41aa  008x08xx8xxxxxxx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 41fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 420a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 421a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 422a  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 423a  xxxxxxxxxxxxxxxx
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0eah	; 424a  ................
	defb 0ffh,0ffh,0ffh,0f4h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0a8h	; 425a  ................
	defb 0ffh,0ffh,0ffh,0f2h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0fbh,048h,0ffh,0ffh,0feh,0a5h	; 426a  ...........H....
	defb 0ffh,0ffh,0fdh,040h,0ffh,0ffh,0fah,08ah,0ffh,0ffh,0f7h,055h,0ffh,0ffh,0aah,0afh	; 427a  ...@.......U....
	defb 0ffh,0ffh,0f4h,01fh,0ffh,0ffh,0a9h,04bh,0ffh,0ffh,050h,0adh,0ffh,0feh,085h,087h	; 428a  .......K..P.....
	defb 0ffh,0efh,04bh,04bh,0ffh,0fah,016h,0c5h,0ffh,0f5h,009h,0c2h,0ffh,0aah,05ch,0e5h	; 429a  ..KK..........\.
	defb 0ffh,0d0h,0c4h,076h,0ffh,0aah,03ah,0bbh,0ffh,046h,0f8h,07fh,0fah,0a3h,0f5h,0afh	; 42aa  ...v..:..F......
	defb 0fdh,005h,09bh,0d3h,0f6h,003h,05fh,0e1h,0a8h,017h,0adh,088h,0d4h,02dh,05fh,041h	; 42ba  ......_......-_A
	defb 078h,078h,078h,078h,078h,078h,078h,038h,078h,078h,038h,030h,078h,038h,030h,030h	; 42ca  xxxxxxx8xx80x800
	defb 021h,05ah,097h,098h,080h,0adh,02ah,0f9h,015h,0f7h,097h,0f2h,002h,0ebh,06bh,081h	; 42da  !Z....*.......k.
	defb 049h,0b7h,0cfh,054h,017h,029h,0d6h,0a2h,04dh,0d4h,0eah,054h,02eh,0f0h,0b8h,0aah	; 42ea  I..T.)..M..T....
	defb 0f4h,05ch,0f4h,011h,06ah,0fah,0dah,0a8h,0f5h,0d6h,07ch,014h,07bh,02eh,06ah,08ah	; 42fa  .\..j.....|.{.j.
	defb 0deh,057h,0fdh,015h,076h,00fh,03ah,08ch,0ach,003h,06dh,05eh,05eh,007h,08eh,0b7h	; 430a  .W..v.:...m^^...
	defb 00dh,002h,085h,062h,087h,093h,026h,0ech,043h,069h,037h,0c8h,083h,0b3h,0abh,0d0h	; 431a  ...b..&.Ci7.....
	defb 043h,0f9h,0f3h,062h,095h,0e3h,0fbh,070h,0a9h,0f1h,0d1h,0d1h,081h,0e1h,0adh,0a2h	; 432a  C..b...p........
	defb 0c3h,0d1h,0cbh,0d5h,0e4h,0f4h,0b6h,0a1h,0b9h,078h,087h,041h,0a0h,0fch,0aah,0a3h	; 433a  .........x.A....
	defb 0d1h,07fh,0c3h,043h,0e8h,07ch,0ebh,0a3h,0d0h,0f8h,0efh,027h,0f1h,0e8h,02fh,0e6h	; 434a  ...C.|.....'../.
	defb 038h,030h,030h,078h,030h,070h,078h,078h,070h,078h,078h,078h,038h,078h,078h,078h	; 435a  800x0pxxpxxx8xxx
	defb 09eh,093h,08dh,057h,03bh,02bh,05bh,0afh,0d5h,055h,0f5h,057h,042h,0efh,0f2h,0fbh	; 436a  ...W;+[..U.WB...
	defb 0b6h,0dah,0e4h,0b7h,0ddh,0b7h,056h,05eh,0f5h,0deh,0bfh,0a7h,07bh,0e9h,05dh,06ch	; 437a  ......V^....{.]l
	defb 057h,062h,00bh,0d6h,0a1h,0c5h,05fh,0ech,05bh,013h,0abh,037h,0f3h,0b9h,055h,0b2h	; 438a  Wb...._.[..7..U.
	defb 0a5h,054h,0bfh,0efh,07ah,02bh,056h,0e5h,0b9h,045h,0efh,056h,01ch,0aah,0dbh,0a5h	; 439a  .T..z+V..E.V....
	defb 011h,077h,0f5h,0c6h,0f3h,0edh,05fh,0b7h,0a8h,0fbh,0e7h,06bh,095h,0dfh,05dh,0f2h	; 43aa  .w...._....k..].
	defb 04bh,07fh,0afh,0f3h,0a7h,0ebh,01fh,0beh,055h,055h,0beh,07dh,03ah,0aeh,0feh,08ah	; 43ba  K.......UU.}:...
	defb 06fh,07fh,0f7h,028h,056h,0cbh,0cbh,0b8h,0fdh,0bch,0eeh,0ech,077h,092h,0d3h,078h	; 43ca  o..(V.......w..x
	defb 0bdh,065h,0eah,0aah,0dfh,073h,0f1h,0d4h,07bh,0efh,04bh,081h,0b0h,0bch,061h,006h	; 43da  .e...s..{.K...a.
	defb 060h,060h,060h,020h,060h,060h,020h,030h,060h,020h,020h,030h,020h,020h,030h,038h	; 43ea  ``` `` 0`  0  08
	defb 057h,0fah,03bh,08bh,06ah,0f4h,02dh,015h,0bdh,0bah,01ah,04bh,02fh,0ffh,074h,017h	; 43fa  W.;.j.-....K/.t.
	defb 007h,06bh,0aah,02fh,08bh,0d6h,0e4h,0d7h,0efh,0ebh,0c0h,06fh,057h,0bch,020h,01fh	; 440a  .k./.......oW. .
	defb 06bh,05fh,002h,0bfh,0d7h,0a6h,088h,05fh,0bfh,0d0h,0a0h,0bfh,0ffh,0e8h,0c1h,07fh	; 441a  k_....._........
	defb 0efh,075h,0b4h,0bfh,0b7h,09fh,052h,0ffh,0feh,01fh,085h,0ffh,0fdh,083h,04bh,0ffh	; 442a  .u....R.......K.
	defb 0e7h,043h,097h,0ffh,06ah,0a9h,02ah,0ffh,0a5h,0d7h,017h,0ffh,0d3h,06eh,0afh,0ffh	; 443a  .C..j.*......n..
	defb 0aeh,074h,05fh,0ffh,0fch,02dh,02fh,0ffh,0dah,034h,05fh,0ffh,0ffh,018h,0bfh,0ffh	; 444a  .t_..-/..4_.....
	defb 09ah,0b5h,07fh,0ffh,08dh,06ah,0bfh,0ffh,0cbh,0d1h,07fh,0ffh,0adh,0a4h,0ffh,0ffh	; 445a  .....j..........
	defb 0d7h,041h,07fh,0ffh,0edh,08ah,0ffh,0ffh,07fh,055h,0ffh,0ffh,024h,08bh,0ffh,0ffh	; 446a  .A.......U..$...
	defb 020h,030h,030h,078h,020h,030h,038h,078h,030h,038h,078h,078h,030h,038h,078h,078h	; 447a   00x 08x08xx08xx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh	; 448a  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0d0h	; 449a  ................
	defb 0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,044h	; 44aa  ...............D
	defb 0ffh,0ffh,0feh,0a8h,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0fch,0a5h,0ffh,0ffh,0fdh,003h	; 44ba  ................
	defb 0ffh,0ffh,0fah,00ah,0ffh,0ffh,0fch,005h,0ffh,0ffh,0fbh,01eh,0ffh,0ffh,0f0h,02bh	; 44ca  ...............+
	defb 0ffh,0ffh,0eah,056h,0ffh,0ffh,0f4h,02fh,0ffh,0ffh,0e0h,07bh,0ffh,0ffh,0d4h,09fh	; 44da  ...V.../...{....
	defb 0ffh,0ffh,0a4h,07ah,0ffh,0ffh,0c8h,0a6h,0ffh,0ffh,0a1h,074h,0ffh,0ffh,052h,0aah	; 44ea  ...z.......t..R.
	defb 0ffh,0feh,0a1h,07ch,0ffh,0ffh,046h,07eh,0ffh,0feh,0a2h,0aeh,0ffh,0fdh,049h,054h	; 44fa  ...|..F~......IT
	defb 078h,078h,078h,078h,078h,078h,078h,038h,078h,078h,038h,038h,078h,078h,038h,030h	; 450a  xxxxxxx8xx88xx80
	defb 021h,05ah,097h,080h,080h,0adh,02bh,0c9h,015h,0f7h,093h,0d6h,002h,0ebh,06bh,07dh	; 451a  !Z....+.......k}
	defb 049h,0b7h,0d1h,0f0h,017h,029h,0c3h,0e2h,04dh,0d4h,02ah,0d4h,02eh,0f0h,000h,06ah	; 452a  I....)..M.*....j
	defb 0f4h,05ch,000h,031h,06ah,0fah,080h,0b8h,0f5h,0ddh,040h,014h,07bh,02eh,081h,01ah	; 453a  .\.1j.....@.{...
	defb 0deh,055h,040h,034h,076h,00eh,0d0h,01ah,0ach,005h,0a0h,015h,05eh,006h,050h,03ah	; 454a  .U@4v.......^.P:
	defb 00dh,002h,0a5h,028h,087h,093h,052h,095h,043h,069h,0b1h,0b8h,083h,0b3h,0aah,012h	; 455a  ...(..R.Ci......
	defb 043h,0f9h,0d1h,036h,095h,0a3h,0fah,0f4h,049h,0f1h,0d7h,0e9h,0a1h,0e1h,0adh,036h	; 456a  C..6....I......6
	defb 0c2h,0d1h,0cbh,03dh,0e0h,0f4h,0a6h,00fh,0b1h,078h,087h,017h,0a0h,0ech,0aah,083h	; 457a  ...=.....x......
	defb 0d1h,077h,0c3h,003h,0e8h,07ch,0ebh,043h,0d0h,0f8h,0efh,0a7h,0f1h,0e8h,02fh,0e6h	; 458a  .w...|.C....../.
	defb 038h,030h,070h,038h,030h,038h,078h,078h,070h,038h,078h,078h,038h,078h,078h,078h	; 459a  80p808xxp8xx8xxx
	defb 007h,014h,00ah,000h,03eh,098h,00ch,040h,08fh,01ch,006h,0a0h,0dah,089h,043h,0c3h	; 45aa  ....>..@......C.
	defb 079h,00ah,09bh,0a6h,03ch,00dh,04bh,0c4h,02eh,01fh,0b4h,0eeh,025h,010h,0eah,04ch	; 45ba  y...<.K.....%..L
	defb 046h,025h,03dh,07ah,025h,020h,00ah,03ch,00ah,068h,086h,018h,083h,0d5h,006h,034h	; 45ca  F%=z% .<.h.....4
	defb 005h,08ah,003h,06ah,082h,0e4h,043h,0f4h,005h,0dah,000h,0eah,042h,0f5h,040h,074h	; 45da  ...j..C.....B.@t
	defb 080h,03ah,020h,01ah,080h,075h,05ch,00ch,040h,03ah,00ch,04dh,080h,01dh,010h,037h	; 45ea  .: ..u\.@:.M...7
	defb 054h,01eh,0a0h,01bh,0a0h,039h,0d4h,0a1h,041h,0ffh,0bah,054h,083h,0bfh,04dh,02ah	; 45fa  T....9..A..T..M*
	defb 047h,017h,08ah,051h,096h,083h,04eh,0aah,0edh,011h,09dh,051h,07eh,0a8h,0fah,084h	; 460a  G..Q..N....Q~...
	defb 09dh,013h,0ffh,052h,05ah,007h,06ah,0a9h,00dh,004h,075h,054h,08ah,086h,01ah,0eah	; 461a  ...RZ.j...uT....
	defb 038h,038h,078h,038h,078h,038h,038h,038h,078h,038h,038h,038h,078h,078h,038h,038h	; 462a  88x8x888x888xx88
	defb 007h,014h,01ch,00dh,03eh,09ah,0aeh,044h,08fh,01dh,0d6h,0aah,0dah,08bh,043h,0d5h	; 463a  ....>..D......C.
	defb 07ah,09fh,0d7h,0a2h,03dh,04eh,0b3h,0d4h,06eh,0adh,044h,0e9h,0a5h,05eh,0aeh,045h	; 464a  z...=N..n.D..^.E
	defb 04eh,0b7h,04dh,06ah,0a5h,023h,0aeh,0b5h,01eh,07bh,057h,0c8h,0b7h,0d0h,0a6h,0b5h	; 465a  N.Mj.#...{W.....
	defb 04bh,0aah,0f3h,05ah,0a7h,0f6h,0ebh,0adh,04dh,0d9h,057h,042h,02eh,0f4h,0eeh,094h	; 466a  K..Z....M.WB....
	defb 09fh,0ebh,0f5h,036h,0feh,0fdh,0aah,083h,00eh,0bah,0d2h,041h,086h,0f5h,0ach,052h	; 467a  ...6.......A...R
	defb 053h,05ah,0d2h,008h,0a3h,06ch,04dh,046h,05bh,0d5h,0aah,0aah,0a2h,0a8h,05dh,06ah	; 468a  SZ...lMF[.....]j
	defb 057h,0d1h,092h,095h,0e7h,08ah,0adh,0abh,0adh,015h,054h,014h,07ah,0aah,0a0h,0ach	; 469a  W.........T.z...
	defb 0d5h,001h,041h,05bh,0eah,0c6h,008h,005h,050h,06ch,044h,096h,0aah,0b2h,01ah,00dh	; 46aa  ..A[....PlD.....
	defb 038h,038h,038h,020h,038h,038h,038h,020h,038h,020h,020h,020h,060h,020h,020h,020h	; 46ba  888 888 8   `   
	defb 007h,035h,0cdh,09ah,03eh,0fah,0a7h,05dh,08fh,05dh,016h,0aah,0dah,00bh,0abh,0c7h	; 46ca  .5..>..].]......
	defb 07ah,09fh,0f3h,0a6h,03dh,04eh,0abh,0d5h,04eh,0adh,0d4h,0efh,0a5h,0deh,0eeh,05fh	; 46da  z...=N..N......_
	defb 056h,0b7h,05dh,07ah,0adh,023h,0feh,0bch,0feh,0fbh,077h,09ah,0b7h,0d0h,0aah,0b5h	; 46ea  V.]z.#....w.....
	defb 06bh,0aeh,0f3h,06ah,0b7h,0f2h,0e9h,0fdh,07fh,0d9h,054h,0fah,08eh,0f4h,0eah,0fch	; 46fa  k..j......T.....
	defb 0dfh,06ah,0f4h,066h,0feh,0fch,06eh,0ebh,04fh,07ah,0bfh,0d9h,0a6h,09dh,03dh,0f0h	; 470a  .j.f..n.Oz....=.
	defb 053h,05eh,01ah,0ebh,0a3h,0b9h,05ch,0d6h,053h,0ffh,0fah,0fbh,0ebh,0bfh,0b4h,06ah	; 471a  S^....\.S......j
	defb 057h,0c7h,05ah,075h,0e6h,083h,01dh,07fh,0adh,051h,0b6h,03eh,07eh,0aah,0fah,09dh	; 472a  W.Zu.....Q.>~...
	defb 09fh,057h,0fdh,05ah,05ah,0efh,06bh,09fh,00fh,05ch,077h,04eh,08eh,0b6h,01ah,0adh	; 473a  .W.ZZ.k..\wN....
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,078h,038h,038h,038h	; 474a  888888888888x888
	defb 014h,049h,042h,05eh,02eh,0b6h,0deh,0bdh,05dh,07bh,0adh,07fh,02ah,0bfh,05ah,0ffh	; 475a  .IB^....]{..*.Z.
	defb 09ch,05dh,0b5h,05dh,03ah,0bfh,0aeh,0f8h,0b4h,04dh,05dh,0fch,05dh,03ah,0aah,0f6h	; 476a  .].]:....M].]:..
	defb 0bah,0ech,057h,06eh,071h,0f2h,0bfh,077h,02bh,0f9h,055h,0ffh,095h,0bah,02ah,0fdh	; 477a  ..Wnq..w+.U...*.
	defb 04fh,020h,057h,05ah,01eh,095h,02eh,0f5h,06dh,02ah,047h,078h,05ah,004h,0abh,0bdh	; 478a  O WZ....m*GxZ...
	defb 0ddh,04ah,055h,0ffh,0a8h,095h,04ah,0afh,0d5h,04eh,0a5h,055h,02ah,09dh,07ah,0ebh	; 479a  .JU...J..N.U*.z.
	defb 094h,02eh,09dh,067h,049h,09dh,0cfh,0cdh,095h,0aah,095h,0e6h,04bh,051h,0aah,0b5h	; 47aa  ...gI.......KQ..
	defb 085h,023h,0d5h,0feh,02eh,085h,0a2h,0edh,05dh,02bh,055h,0eah,03ah,05eh,083h,0fdh	; 47ba  .#......]+U.:^..
	defb 0d5h,03dh,024h,0d6h,06ah,05ah,08bh,0eah,0b4h,0bdh,017h,0b4h,05ch,078h,02ah,0e8h	; 47ca  .=$.jZ......\x*.
	defb 060h,060h,020h,030h,060h,060h,020h,030h,060h,060h,020h,030h,060h,020h,020h,038h	; 47da  `` 0`` 0`` 0`  8
	defb 09ah,065h,0ffh,0ffh,05ch,04ah,0ffh,0ffh,0b9h,017h,0ffh,0ffh,0f4h,08bh,0ffh,0ffh	; 47ea  .e..\J..........
	defb 0e9h,017h,0ffh,0ffh,0f0h,02fh,0ffh,0ffh,0b8h,097h,0ffh,0ffh,071h,02fh,0ffh,0ffh	; 47fa  ...../......q/..
	defb 0a8h,05fh,0ffh,0ffh,0f0h,02fh,0ffh,0ffh,0a6h,05fh,0ffh,0ffh,064h,0bfh,0ffh,0ffh	; 480a  ._.../..._..d...
	defb 0d1h,05fh,0ffh,0ffh,0e2h,0bfh,0ffh,0ffh,0d1h,07fh,0ffh,0ffh,0a2h,0ffh,0ffh,0ffh	; 481a  ._..............
	defb 005h,07fh,0ffh,0ffh,012h,0ffh,0ffh,0ffh,0c1h,07fh,0ffh,0ffh,082h,0ffh,0ffh,0ffh	; 482a  ................
	defb 055h,0ffh,0ffh,0ffh,092h,0ffh,0ffh,0ffh,085h,0ffh,0ffh,0ffh,00bh,0ffh,0ffh,0ffh	; 483a  U...............
	defb 015h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh	; 484a  ............o...
	defb 01fh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 485a  ........_.......
	defb 038h,038h,078h,078h,038h,078h,078h,078h,038h,078h,078h,078h,078h,078h,078h,078h	; 486a  88xx8xxx8xxxxxxx
	defb 0ffh,0fdh,089h,0eah,0ffh,0fah,015h,0bch,0ffh,0f5h,02bh,0dfh,0ffh,0fbh,016h,084h	; 487a  ..........+.....
	defb 0ffh,0f4h,02dh,040h,0ffh,0e8h,05eh,0a9h,0ffh,0d0h,03bh,042h,0ffh,0e0h,05dh,0a8h	; 488a  ..-@..^...;B..].
	defb 0ffh,0d0h,02fh,072h,0ffh,0a0h,077h,0b5h,0ffh,0c8h,0bdh,03eh,0ffh,080h,0afh,047h	; 489a  ../r..w....>...G
	defb 0ffh,009h,05eh,021h,0ffh,080h,0adh,040h,0ffh,001h,077h,0a1h,0feh,0c0h,0fch,0e0h	; 48aa  ..^!...@..w.....
	defb 0ffh,005h,06fh,079h,0feh,08ah,0bah,0bfh,0fdh,017h,0f5h,00bh,0fah,00bh,0e3h,025h	; 48ba  ..oy...........%
	defb 0fch,017h,095h,08bh,0fah,02eh,0aah,050h,0f4h,05eh,0f7h,000h,0f8h,02fh,04ah,000h	; 48ca  .......P.^.../J.
	defb 0f2h,05bh,05dh,000h,0e8h,0bdh,0e2h,0a0h,0f4h,07ah,043h,0d4h,0e0h,0bdh,002h,0eah	; 48da  .[]......zC.....
	defb 0d0h,06ah,040h,0beh,0e6h,0fch,0a0h,047h,0c0h,075h,054h,010h,0a0h,07fh,0aah,028h	; 48ea  .j@....G.uT....(
	defb 078h,038h,038h,030h,078h,038h,030h,070h,078h,038h,030h,078h,038h,030h,070h,078h	; 48fa  x880x80px80x80px
	defb 002h,075h,04bh,0c0h,0a1h,03ah,040h,063h,054h,02ch,0a0h,031h,0aah,078h,030h,04eh	; 490a  .uK..:@cT,.1.x0N
	defb 0f5h,0fdh,061h,023h,03fh,097h,0f2h,08bh,09eh,0a9h,0e8h,055h,009h,000h,0f5h,00ah	; 491a  ..a#?......U....
	defb 00eh,083h,03ah,095h,005h,043h,007h,04ah,08eh,081h,001h,0a9h,05dh,000h,021h,052h	; 492a  ..:..C.J....].!R
	defb 09ah,0a0h,00ah,0e9h,0f5h,042h,004h,0feh,0fah,085h,02ah,07fh,0bdh,022h,094h,0c3h	; 493a  .....B....*.."..
	defb 07ah,055h,009h,0a8h,00eh,0a2h,0bfh,051h,007h,040h,072h,0aah,002h,0a8h,049h,014h	; 494a  zU.....Q.@r...I.
	defb 093h,094h,0d2h,0aah,069h,0eah,0e9h,055h,0d0h,079h,0f4h,0a1h,0e8h,03eh,02ah,053h	; 495a  ....i..U.y...>*S
	defb 074h,038h,095h,0a2h,03fh,0f4h,05ah,04eh,02fh,0e8h,0afh,03eh,062h,074h,05bh,0e7h	; 496a  t8..?.ZN/..>bt[.
	defb 080h,038h,0d1h,02ah,0d0h,00fh,0ebh,051h,0aah,00ch,041h,0a8h,077h,0c8h,002h,0d2h	; 497a  .8.*...Q..A.w...
	defb 078h,078h,038h,038h,078h,078h,038h,038h,078h,038h,038h,038h,078h,038h,038h,038h	; 498a  xx88xx88x888x888
	defb 07ch,091h,0dfh,0d1h,0e9h,04fh,01fh,0e8h,054h,0bah,0aeh,0b4h,0bah,035h,017h,0e8h	; 499a  |....O..T....5..
	defb 054h,080h,0abh,0d0h,073h,009h,056h,0e9h,0ebh,094h,02fh,0fch,0d6h,02fh,056h,079h	; 49aa  T...s.V.../../Vy
	defb 0ech,017h,03dh,05eh,0a5h,02bh,05ah,0abh,09ah,096h,0afh,05dh,035h,02dh,07dh,08fh	; 49ba  ..=^.+Z....]5-}.
	defb 05ah,08bh,0abh,057h,02dh,0d5h,050h,0aah,094h,0aah,0b5h,057h,0a0h,075h,052h,02fh	; 49ca  Z..W-.P....W.uR/
	defb 0cdh,028h,0c9h,055h,0fah,059h,0aah,0afh,065h,0b4h,0e5h,067h,0b2h,069h,05ah,0abh	; 49da  .(.U.Y..e..g.iZ.
	defb 06dh,054h,02dh,057h,03ah,010h,0bbh,0abh,0adh,041h,057h,056h,0d2h,022h,0abh,05eh	; 49ea  mT-W:....AWV.".^
	defb 062h,055h,075h,0f9h,0c9h,022h,0dfh,0aah,0eah,085h,02dh,0f9h,0d5h,050h,05bh,050h	; 49fa  bUu.."....-..P[P
	defb 0a6h,0cah,03fh,0aah,0cdh,074h,0abh,0d5h,006h,09ah,057h,0e2h,0a1h,044h,08eh,0f5h	; 4a0a  ..?..t....W..D..
	defb 060h,060h,020h,038h,060h,020h,020h,020h,060h,060h,020h,020h,060h,060h,020h,038h	; 4a1a  `` 8`   ``  `` 8
	defb 05fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4a2a  _...............
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a3a  ................
	defb 0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 4a4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 4a5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 4a6a  ................
	defb 0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a7a  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a9a  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4aaa  xxxxxxxxxxxxxxxx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4aba  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 4aca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 4ada  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 4aea  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 4afa  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; 4b0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh	; 4b1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 4b2a  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4b3a  xxxxxxxxxxxxxxxx
	defb 086h,077h,0feh,051h,045h,03dh,05bh,024h,0a0h,0fah,01eh,080h,041h,06dh,00fh,028h	; 4b4a  .w.QE=[$....Am.(
	defb 080h,0fah,04fh,0d4h,040h,0bch,08dh,0fbh,081h,077h,0dch,03fh,0e0h,0fbh,0b0h,007h	; 4b5a  ..O.@....w.?....
	defb 025h,075h,060h,000h,084h,0bfh,0f8h,080h,000h,05ch,055h,001h,096h,030h,01fh,0a0h	; 4b6a  %u`......\U..0..
	defb 00ah,0b2h,029h,010h,080h,065h,02eh,010h,040h,0f2h,045h,040h,081h,0e5h,02ah,090h	; 4b7a  ..)..e..@.E@..*.
	defb 049h,0c2h,007h,06ah,0a0h,0d0h,04fh,0d4h,042h,0eah,07eh,06bh,081h,055h,0e0h,03dh	; 4b8a  I..j..O.B.~k.U.=
	defb 04ah,0eah,0c2h,09ah,085h,07fh,081h,01fh,020h,0bbh,0a8h,083h,041h,02ch,0d0h,000h	; 4b9a  J....... ...A,..
	defb 0a0h,0b3h,070h,080h,046h,05dh,020h,050h,088h,0efh,0e8h,0a9h,001h,074h,0d4h,040h	; 4baa  ..p.F] P.....t.@
	defb 040h,0aah,04ah,022h,0a1h,074h,034h,000h,040h,060h,061h,048h,0a4h,0d0h,0dch,0b5h	; 4bba  @.J".t4.@`aH....
	defb 038h,030h,030h,078h,038h,030h,070h,078h,038h,030h,078h,078h,038h,030h,078h,078h	; 4bca  800x80px80xx80xx
	defb 01fh,03ch,009h,080h,01dh,0efh,05fh,0a2h,030h,00bh,0aah,0d4h,0f4h,005h,0d5h,0f1h	; 4bda  .<...._.0.......
	defb 0a9h,02ah,06fh,06ah,0f5h,056h,0bfh,0d1h,06ah,025h,057h,0a2h,0f5h,00ah,0bfh,0d5h	; 4bea  .*oj.V..j%W.....
	defb 03ah,0a5h,0f8h,0a2h,04fh,0d2h,0d4h,050h,0a3h,0edh,0b0h,0a4h,003h,0ffh,05dh,0c2h	; 4bfa  :...O..P......].
	defb 02dh,09fh,0bbh,08ch,055h,029h,0ddh,04ah,0a9h,056h,0beh,091h,097h,0a9h,07dh,00ah	; 4c0a  -...U).J.V....}.
	defb 00bh,055h,0afh,017h,015h,0aah,056h,0ach,00ah,0d4h,0afh,045h,0a5h,07fh,05dh,0eah	; 4c1a  .U....V....E..].
	defb 052h,0ffh,0f7h,055h,0adh,0d4h,07fh,0a8h,07bh,089h,01fh,085h,0f5h,082h,08ch,0d0h	; 4c2a  R..U....{.......
	defb 07fh,025h,041h,065h,02fh,052h,0a8h,0cah,057h,0a8h,055h,075h,00bh,0f5h,028h,0a8h	; 4c3a  .%Ae/R..W.Uu..(.
	defb 09bh,03bh,055h,075h,042h,04eh,0abh,0eah,08ah,0a7h,0d7h,0d1h,057h,01fh,0ffh,0aah	; 4c4a  .;UuBN......W...
	defb 038h,038h,038h,020h,078h,078h,060h,060h,038h,038h,038h,060h,078h,038h,038h,020h	; 4c5a  888 xx``888`x88 
	defb 01dh,03ch,011h,080h,014h,0ffh,049h,0a9h,038h,0e3h,0a0h,0d4h,0ffh,081h,0c9h,0fah	; 4c6a  .<....I.8.......
	defb 0b8h,024h,077h,03fh,0ech,050h,03ch,01dh,06ah,000h,03ah,00ch,0f4h,012h,074h,08eh	; 4c7a  .$w?.P<.j.:...t.
	defb 03bh,044h,078h,048h,03ah,0aah,0f4h,08ah,0bdh,07dh,09ah,04ch,003h,0ffh,01ch,00ah	; 4c8a  ;DxH:....}.L....
	defb 085h,09fh,0bah,085h,053h,021h,0fdh,003h,0afh,000h,03eh,081h,07fh,08ah,00dh,053h	; 4c9a  ....S!....>....S
	defb 0e3h,050h,0a7h,0aeh,0c1h,0ach,057h,0ech,008h,0dah,086h,07ah,0a4h,06dh,05ch,018h	; 4caa  .P....W....z.m\.
	defb 070h,07eh,0bdh,015h,0b4h,0ffh,0feh,09ah,069h,080h,0ffh,08fh,0f7h,082h,08ch,0b8h	; 4cba  p~......i.......
	defb 07fh,049h,000h,0e4h,003h,050h,002h,0f0h,053h,0a8h,090h,0e5h,0a3h,0d5h,004h,078h	; 4cca  .I...P..S......x
	defb 0e9h,0fbh,040h,07dh,07bh,00eh,0a4h,0dfh,02eh,087h,0d3h,0c3h,01fh,01fh,0ffh,0a8h	; 4cda  ..@}{...........
	defb 038h,078h,038h,038h,078h,038h,038h,038h,078h,038h,038h,038h,078h,078h,078h,038h	; 4cea  8x88x888x888xxx8
	defb 01dh,03ch,0abh,080h,014h,0ffh,051h,0a9h,038h,0f3h,0aah,0d4h,0ffh,0a9h,0c9h,0fah	; 4cfa  .<....Q.8.......
	defb 099h,034h,077h,03fh,0ech,052h,03ch,05dh,06ah,0a5h,03ah,0ach,0f4h,0eah,075h,05eh	; 4d0a  .4w?.R<]j.:...u^
	defb 07bh,057h,07ah,098h,00ah,0aah,0f7h,04ah,0adh,07dh,09ah,09ch,053h,0ffh,01dh,04ah	; 4d1a  {Wz....J.}..S..J
	defb 0e5h,09fh,0bbh,0a5h,053h,025h,0fdh,06bh,0afh,040h,0beh,0a1h,07fh,0aah,00dh,053h	; 4d2a  ....S%.k.@.....S
	defb 0e5h,07ch,0a7h,0aeh,08bh,0adh,057h,0ech,054h,0dah,086h,07ah,0aah,06dh,05ch,098h	; 4d3a  .|....W.T..z.m\.
	defb 055h,07eh,0bdh,055h,0b2h,0ffh,0feh,09ah,06bh,0c4h,0ffh,08fh,0f7h,092h,08dh,0bah	; 4d4a  U~.U....k.......
	defb 07fh,049h,050h,0edh,003h,055h,06ah,0eeh,053h,0bah,090h,0f5h,0a3h,0d5h,0ech,07ah	; 4d5a  .IP..Uj.S......z
	defb 0e9h,0fbh,070h,07dh,07bh,00eh,0a4h,0dfh,02eh,0a7h,0d3h,0c3h,01fh,05fh,0ffh,0a8h	; 4d6a  ..p}{........_..
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 4d7a  8888888888888888
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 4d8a  ................
	defb 02fh,0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,05dh,07fh,0ffh,0ffh	; 4d9a  /...U.......]...
	defb 02eh,0afh,0ffh,0ffh,075h,01fh,0ffh,0ffh,0bah,0bfh,0ffh,0ffh,0edh,057h,0ffh,0ffh	; 4daa  ....u........W..
	defb 09ah,0ebh,0ffh,0ffh,075h,076h,0ffh,0ffh,0a2h,0ebh,0ffh,0ffh,035h,055h,0ffh,0ffh	; 4dba  ....uv......5U..
	defb 02bh,07bh,0ffh,0ffh,0beh,0a4h,0ffh,0ffh,0dfh,053h,0ffh,0ffh,0aah,0adh,0f3h,0ffh	; 4dca  +{.......S......
	defb 0d5h,02fh,0c5h,0ffh,0a2h,077h,0dah,0ffh,0c6h,0fdh,066h,0ffh,0a0h,05eh,055h,07fh	; 4dda  ./...w....f..^U.
	defb 04dh,02fh,02ah,07fh,085h,05ch,054h,07fh,0ceh,017h,061h,07fh,0f5h,029h,0eah,09fh	; 4dea  M/*..\T...a..)..
	defb 06eh,014h,0b9h,05fh,0dch,02fh,054h,08fh,0fah,036h,0e9h,035h,030h,0dfh,0b6h,02bh	; 4dfa  n.._./T..6.50..+
	defb 060h,078h,078h,078h,020h,060h,078h,078h,020h,020h,060h,078h,020h,020h,020h,060h	; 4e0a  `xxx `xx  `x   `
	defb 0b0h,0ach,027h,07fh,079h,07ch,055h,0efh,0deh,0e2h,033h,0d7h,0efh,068h,0bfh,0aah	; 4e1a  ..'.y|U...3..h..
	defb 0f7h,0d1h,058h,01fh,0bdh,0eah,0fah,04fh,07ah,0d7h,0d4h,095h,0f3h,0adh,09ah,04eh	; 4e2a  ..X....Oz......N
	defb 0e6h,0f7h,04ch,02dh,05dh,07eh,08ah,0a6h,0f8h,0bfh,015h,053h,072h,0ddh,05eh,0eah	; 4e3a  ..L-]~.....Sr.^.
	defb 0d5h,05ah,0a3h,074h,0eah,0b9h,04bh,0aeh,0f4h,074h,050h,0dch,0bah,0b9h,031h,0bdh	; 4e4a  .Z.t..K..tP...1.
	defb 054h,0dah,083h,0e1h,099h,055h,0cah,017h,07ch,03bh,037h,02eh,0bah,05ch,0deh,015h	; 4e5a  T....U..|;7..\..
	defb 0f5h,0a9h,07ch,0a9h,05fh,050h,028h,070h,0aeh,075h,0dah,0a8h,057h,03eh,0cdh,072h	; 4e6a  ..|._P(p.u..W>.r
	defb 07dh,0ebh,07fh,0fch,0f6h,0ddh,0b7h,0a7h,0ddh,0b7h,0ebh,05eh,0b6h,0deh,0c4h,0b7h	; 4e7a  }..........^....
	defb 042h,0fbh,0d2h,05bh,0d5h,056h,0a5h,055h,03bh,02bh,051h,00ch,09eh,093h,0e8h,002h	; 4e8a  B..[.V.U;+Q.....
	defb 020h,060h,020h,020h,060h,060h,060h,020h,060h,060h,060h,060h,060h,060h,060h,020h	; 4e9a   `  ``` ``````` 
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 4eaa  ................
	defb 03fh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,05ch,0ffh,0ffh,0ffh	; 4eba  ?..._.......\...
	defb 03ah,0afh,0ffh,0ffh,06dh,055h,0ffh,0ffh,0bah,00bh,0ffh,0ffh,0d5h,056h,0ffh,0ffh	; 4eca  :...mU.......V..
	defb 0c8h,0a2h,0ffh,0ffh,074h,0d7h,0ffh,0ffh,0aah,0aah,0ffh,0ffh,03dh,055h,0ffh,0ffh	; 4eda  ....t.......=U..
	defb 02bh,06bh,0ffh,0ffh,0beh,0a5h,0ffh,0ffh,0dfh,0d3h,07fh,0ffh,0aah,0adh,0bfh,0ffh	; 4eea  +k..............
	defb 0d5h,02fh,0efh,0ffh,0abh,0f6h,0d6h,0ffh,0c2h,0fdh,0efh,0ffh,0a6h,05eh,0f5h,0ffh	; 4efa  ./...........^..
	defb 04dh,02fh,03bh,0bfh,087h,05ch,056h,0ffh,0ceh,017h,01fh,0afh,0f5h,029h,0ech,097h	; 4f0a  M/;..\V......)..
	defb 06eh,014h,0b9h,053h,0dch,02fh,054h,08fh,0fah,036h,0e9h,035h,030h,0dfh,0b6h,02bh	; 4f1a  n..S./T..6.50..+
	defb 060h,078h,078h,078h,020h,020h,078h,078h,020h,020h,078h,078h,020h,020h,020h,020h	; 4f2a  `xxx  xx  xx    
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0ffh,07fh,0ffh	; 4f4a  ................
	defb 0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh	; 4f5a  ................
	defb 0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh	; 4f6a  ................
	defb 0ffh,0feh,07fh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0ffh,07fh,0ffh	; 4f7a  ................
	defb 0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh,0ffh,0feh,07fh,0ffh	; 4f8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4faa  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4fba  xxxxxxxxxxxxxxxx
	defb 0d4h,02ch,0d5h,083h,0a8h,017h,07ah,051h,0f6h,003h,0cfh,0a1h,0fdh,005h,0a7h,014h	; 4fca  .,....zQ........
	defb 0fah,0a3h,047h,0c8h,0ffh,046h,0fdh,0e3h,0ffh,0aah,030h,0bah,0ffh,0d0h,0c5h,05dh	; 4fda  ..G..F....0....]
	defb 0ffh,0aah,058h,0aeh,0ffh,0f5h,00ch,01bh,0ffh,0fah,01eh,084h,0ffh,0efh,04fh,053h	; 4fea  ..X...........OS
	defb 0ffh,0feh,085h,0fdh,0ffh,0ffh,050h,0aeh,0ffh,0ffh,0a9h,071h,0ffh,0ffh,0f4h,029h	; 4ffa  ......P....q...)
	defb 0ffh,0ffh,0aah,0b5h,0ffh,0ffh,0f7h,05dh,0ffh,0ffh,0fah,08ah,0ffh,0ffh,0fdh,040h	; 500a  .......].......@
	defb 0ffh,0ffh,0feh,0a5h,0ffh,0ffh,0fbh,048h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0ffh,0f2h	; 501a  .......H........
	defb 0ffh,0ffh,0ffh,0a8h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0f4h	; 502a  ................
	defb 0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh	; 503a  ................
	defb 078h,038h,030h,038h,078h,078h,038h,030h,078h,078h,078h,038h,078h,078h,078h,078h	; 504a  x808xx80xxx8xxxx
	defb 021h,05eh,008h,02ah,049h,02dh,081h,050h,02eh,08fh,014h,0edh,04dh,056h,0aah,0d2h	; 505a  !^.*I-.P....MV..
	defb 003h,08bh,057h,0a1h,085h,054h,0abh,04bh,074h,08ah,057h,0bah,0e8h,040h,0fdh,054h	; 506a  ..W..T.Kt.W..@.T
	defb 0bdh,015h,06eh,0a2h,0deh,0a8h,0f7h,074h,075h,05dh,0a9h,070h,0bah,0fbh,054h,048h	; 507a  ..n....tu].p..TH
	defb 015h,0b1h,089h,02ch,04ah,0eah,0d2h,04dh,0c1h,055h,0abh,017h,0f2h,0b3h,0c0h,0afh	; 508a  ...,J..M.U......
	defb 0b9h,0fbh,0a2h,0f6h,05fh,0a1h,0c9h,0a8h,02bh,053h,057h,0d2h,005h,0a9h,0edh,02ch	; 509a  ...._...+SW....,
	defb 040h,0d7h,07eh,0d3h,020h,0eah,0adh,02eh,0c2h,055h,0d7h,04dh,071h,0a8h,06eh,0beh	; 50aa  @.~. ....U.Mq.n.
	defb 0b8h,014h,0b7h,055h,05dh,0bah,03bh,0bah,02fh,06fh,05dh,0ech,05dh,093h,0aah,0fch	; 50ba  ...U].;./o].]...
	defb 00ah,0d5h,075h,06ah,015h,021h,0fbh,0d4h,082h,09ah,0f5h,0a8h,021h,065h,04bh,052h	; 50ca  ..uj.!......!eKR
	defb 020h,020h,020h,020h,038h,020h,020h,020h,030h,020h,020h,020h,038h,030h,020h,020h	; 50da      8   0   80  
	defb 0b1h,092h,00bh,0a8h,07bh,0e9h,085h,045h,0dfh,050h,052h,008h,0bdh,085h,00fh,055h	; 50ea  ....{..E.PR....U
	defb 07bh,052h,03ah,0aah,0f5h,0a9h,055h,055h,05ah,0c0h,027h,0a0h,06dh,0b1h,00ah,0d5h	; 50fa  {R:...UUZ.'.m...
	defb 03ah,0eah,0a7h,028h,055h,052h,05dh,0adh,0aeh,0a8h,0aah,072h,04bh,0d5h,05dh,0b8h	; 510a  :..(UR]....rK.].
	defb 086h,0a8h,0f3h,06ch,0a9h,055h,054h,09ah,0c4h,0a2h,0aah,04fh,011h,055h,010h,0b0h	; 511a  ...l.UT....O.U..
	defb 00ch,0b2h,028h,045h,0b9h,069h,052h,09ah,07ah,094h,085h,04dh,0a5h,061h,010h,097h	; 512a  ..(E.iR.z..M.a..
	defb 0f3h,0d4h,0c5h,06bh,05ah,0ebh,032h,0dfh,0abh,0b4h,025h,0fch,055h,0eah,08bh,0d6h	; 513a  ...kZ.2...%.U...
	defb 06fh,079h,055h,06ch,0feh,0aeh,08eh,0a7h,0edh,017h,05ah,04ah,0d6h,04ah,0b4h,017h	; 514a  oyUl......ZJ.J..
	defb 04ah,027h,0d2h,029h,0d5h,015h,0f5h,005h,022h,02bh,05ah,0abh,094h,093h,08dh,057h	; 515a  J'.)...."+Z....W
	defb 020h,020h,020h,020h,060h,020h,020h,020h,060h,060h,020h,020h,060h,060h,060h,020h	; 516a      `   ``  ``` 
	defb 024h,0abh,0ffh,0ffh,07fh,013h,0ffh,0ffh,0edh,0a7h,0ffh,0ffh,0d7h,053h,0ffh,0ffh	; 517a  $............S..
	defb 0adh,0e9h,0ffh,0ffh,0cah,0d1h,0ffh,0ffh,08dh,0abh,0bfh,0ffh,092h,077h,0ffh,0ffh	; 518a  .............w..
	defb 0efh,02dh,0bfh,0ffh,0dah,057h,05fh,0ffh,0fch,06fh,0afh,0ffh,0afh,03dh,0dfh,0ffh	; 519a  .-...W_..o...=..
	defb 0d2h,0aah,0afh,0ffh,0a5h,057h,0f7h,0ffh,06ah,0a9h,0bbh,0ffh,0e7h,043h,07fh,0ffh	; 51aa  .....W..j....C..
	defb 0fdh,0abh,04bh,0ffh,0feh,055h,0b5h,0ffh,0b6h,00bh,05bh,0ffh,0edh,057h,0b4h,0bfh	; 51ba  ..K..U....[..W..
	defb 0feh,0abh,04eh,0ffh,0bfh,057h,0a5h,0bfh,0d7h,0a6h,08ah,0dfh,06bh,05dh,003h,0bfh	; 51ca  ..N..W......k]..
	defb 057h,0bch,025h,09fh,0efh,0ebh,043h,06fh,08ah,0d7h,0a5h,0d7h,007h,06bh,0cbh,0afh	; 51da  W.%...Co.....k..
	defb 02fh,0ffh,077h,017h,0bdh,0bah,01eh,04bh,06ah,0f4h,02dh,015h,057h,0fah,03bh,08bh	; 51ea  /.w....Kj.-.W.;.
	defb 020h,020h,078h,078h,020h,020h,038h,078h,020h,020h,020h,078h,020h,020h,020h,020h	; 51fa    xx  8x   x    
	defb 0ffh,0fdh,049h,074h,0ffh,0feh,0a2h,0beh,0ffh,0ffh,046h,06eh,0ffh,0ffh,0a1h,077h	; 520a  ..It......Fn...w
	defb 0ffh,0ffh,052h,0abh,0ffh,0ffh,0a1h,045h,0ffh,0ffh,0c8h,0aeh,0ffh,0ffh,0e4h,07ah	; 521a  ..R....E.......z
	defb 0ffh,0ffh,0d4h,09fh,0ffh,0ffh,0e0h,07bh,0ffh,0ffh,0f4h,02fh,0ffh,0ffh,0fah,056h	; 522a  .......{.../...V
	defb 0ffh,0ffh,0f0h,02bh,0ffh,0ffh,0fbh,01eh,0ffh,0ffh,0fch,005h,0ffh,0ffh,0feh,00ah	; 523a  ...+............
	defb 0ffh,0ffh,0fdh,003h,0ffh,0ffh,0feh,0a5h,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,0a8h	; 524a  ................
	defb 0ffh,0ffh,0ffh,044h,0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0e9h	; 525a  ...D............
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fah	; 526a  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 527a  ................
	defb 078h,078h,038h,030h,078h,078h,078h,038h,078h,078h,078h,038h,078h,078h,078h,078h	; 528a  xx80xxx8xxx8xxxx
	defb 0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh	; 529a  ...._......._...
	defb 0ffh,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0bbh,0ffh,0ffh,0ffh,051h,0ffh,0ffh,0ffh	; 52aa  ....o.......Q...
	defb 00bh,0ffh,0ffh,0ffh,095h,07fh,0ffh,0ffh,08eh,0ffh,0ffh,0ffh,055h,07fh,0ffh,0ffh	; 52ba  ............U...
	defb 08ah,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0aeh,0ffh,0ffh,0ffh,05dh,0ffh,0ffh,0ffh	; 52ca  ............]...
	defb 0f3h,0ffh,0ffh,0ffh,0d9h,07fh,0ffh,0ffh,0a7h,0bfh,0ffh,0ffh,0d2h,0dfh,0ffh,0ffh	; 52da  ................
	defb 065h,0bfh,0ffh,0ffh,0a2h,0dfh,0ffh,0ffh,0d1h,0efh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh	; 52ea  e...............
	defb 051h,06fh,0ffh,0ffh,0b8h,097h,0ffh,0ffh,0f1h,06bh,0ffh,0ffh,0e9h,015h,0ffh,0ffh	; 52fa  Qo.......k......
	defb 0f4h,0a9h,0ffh,0ffh,0b9h,015h,0ffh,0ffh,05ch,04ah,0ffh,0ffh,09ah,065h,0ffh,0ffh	; 530a  ........\J...e..
	defb 020h,078h,078h,078h,020h,078h,078h,078h,020h,078h,078h,078h,020h,020h,078h,078h	; 531a   xxx xxx xxx  xx
	defb 0a0h,0ffh,0aah,0a0h,0c1h,075h,05fh,056h,0e6h,0feh,02bh,0bch,0d0h,06eh,005h,0eah	; 532a  .....u_V..+..n..
	defb 0e0h,0bdh,012h,0d5h,0f4h,07fh,080h,0e8h,0e8h,03fh,060h,050h,0f2h,05fh,0b9h,075h	; 533a  .........?`P._.u
	defb 0f8h,02fh,057h,0eeh,0f4h,04eh,0abh,07fh,0fah,016h,085h,0cbh,0fch,00bh,091h,077h	; 534a  ./W..N.........w
	defb 0fah,007h,0c8h,0bdh,0fdh,002h,0f4h,056h,0feh,085h,0a8h,02fh,0ffh,002h,0d9h,017h	; 535a  .......V.../....
	defb 0feh,0c1h,06ch,042h,0ffh,002h,0d7h,023h,0ffh,081h,0abh,086h,0ffh,008h,050h,0fdh	; 536a  ..lB...#......P.
	defb 0ffh,080h,0a1h,04fh,0ffh,0c8h,064h,0bfh,0ffh,0a0h,020h,05ah,0ffh,0d0h,060h,0afh	; 537a  ...O..d... Z..`.
	defb 0ffh,0e0h,018h,056h,0ffh,0d0h,018h,04fh,0ffh,0e8h,01eh,013h,0ffh,0f4h,005h,006h	; 538a  ...V...O........
	defb 0ffh,0fbh,006h,0a0h,0ffh,0f5h,003h,0f9h,0ffh,0fah,001h,0b4h,0ffh,0fdh,085h,0eah	; 539a  ................
	defb 038h,030h,038h,020h,078h,038h,030h,038h,078h,038h,030h,030h,078h,038h,038h,030h	; 53aa  808 x808x800x880
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 53ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 53ca  ................
	defb 0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,08fh,0ffh	; 53da  ................
	defb 0ffh,0ffh,01fh,0ffh,0ffh,0feh,03fh,0ffh,0ffh,0fch,07fh,0ffh,0ffh,0f8h,0ffh,0ffh	; 53ea  ......?.........
	defb 0ffh,0f1h,0ffh,0ffh,0ffh,0e3h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,08fh,0ffh,0ffh	; 53fa  ................
	defb 0ffh,01fh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 540a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 541a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 542a  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 543a  xxxxxxxxxxxxxxxx
	defb 0b0h,0aeh,0a7h,07fh,07dh,07dh,055h,0efh,0deh,0eah,013h,0d7h,0ffh,07dh,0afh,0aah	; 544a  ....}}U......}..
	defb 0f7h,0dah,059h,057h,0bfh,0eeh,0bah,08fh,07bh,0d7h,0f5h,045h,0f5h,0bdh,0dah,08eh	; 545a  ..YW....{..E....
	defb 0e3h,0f7h,061h,05dh,05ch,0feh,0cah,0a6h,0f8h,07fh,0b5h,013h,070h,07dh,0dch,0aah	; 546a  ..a]\.......p}..
	defb 0d5h,0fah,0abh,054h,0e8h,0bfh,05eh,0aeh,0d5h,076h,0fah,0dch,0a2h,0bbh,075h,0bdh	; 547a  ...T..^..v....u.
	defb 054h,0deh,0afh,0e1h,089h,06fh,0dfh,057h,07ch,0fah,0f7h,00eh,0bbh,0d5h,0feh,055h	; 548a  T....o.W|......U
	defb 0f5h,0abh,07eh,08bh,05dh,050h,0aah,055h,0aeh,072h,05ah,0aah,057h,034h,0cdh,057h	; 549a  ..~.]P.U.rZ.W4.W
	defb 07dh,0eah,07fh,0feh,0f6h,055h,0b7h,0a7h,0ddh,0aah,0ebh,04eh,0b7h,0d6h,0d5h,017h	; 54aa  }....U.....N....
	defb 040h,0fbh,07ch,0abh,0d5h,056h,025h,055h,03bh,03bh,04ah,0ach,09eh,09ah,0adh,056h	; 54ba  @.|..V%U;;J....V
	defb 020h,020h,020h,020h,020h,060h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 54ca       `          
	defb 0b0h,0aeh,0a7h,07fh,07dh,0ffh,055h,0efh,0deh,0ebh,0b3h,0d7h,0ffh,07dh,0ffh,0aah	; 54da  ....}.U......}..
	defb 0f7h,0dbh,059h,0dfh,0bfh,0eeh,0fah,06fh,07bh,0dfh,0f5h,075h,0f5h,0bdh,0dah,0ceh	; 54ea  ..Y....o{..u....
	defb 0e3h,0f7h,06dh,0fdh,05dh,0fah,0cbh,0e6h,0fbh,07fh,0b7h,053h,076h,0ffh,0dfh,0aah	; 54fa  ..m.]......Sv...
	defb 0dch,0fah,0abh,075h,0efh,0bfh,077h,0afh,0f5h,0f7h,0fah,0deh,0bbh,0fbh,0f5h,0fdh	; 550a  ...u..w.........
	defb 054h,0deh,0efh,0edh,099h,0ffh,0dfh,057h,07dh,0fbh,0f7h,0aeh,0bbh,0f5h,0ffh,055h	; 551a  T......W}......U
	defb 0f5h,0afh,076h,0abh,05fh,05ah,0efh,075h,0beh,075h,0dbh,0aah,05fh,03eh,0cdh,077h	; 552a  ..v._Z.u.u.._>.w
	defb 07dh,0edh,07fh,0feh,0f7h,0dah,0b7h,0a7h,0deh,0b7h,06fh,05eh,0b7h,0deh,0dfh,0b7h	; 553a  }.........o^....
	defb 043h,0fbh,07ah,0fbh,0d7h,056h,039h,055h,03bh,0bbh,05ah,0ach,09eh,09ah,0adh,056h	; 554a  C.z..V9U;.Z....V
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 555a                  
	defb 02bh,014h,0aah,09ah,046h,0bdh,04dh,03eh,0abh,05ah,0a6h,06ch,0d6h,0adh,043h,0fah	; 556a  +...F.M>.Z.l..C.
	defb 00dh,01ah,0a8h,069h,016h,096h,014h,0d2h,0afh,01ch,0aah,069h,0dah,0adh,050h,073h	; 557a  ...i.......i..Ps
	defb 075h,05ah,0adh,0feh,0beh,0adh,05ah,0cch,077h,07eh,0a4h,06eh,0bdh,06dh,06ah,0cch	; 558a  uZ....Z.w~.n.mj.
	defb 056h,0d7h,0d5h,0dah,02dh,02bh,06bh,0bch,056h,077h,097h,0d8h,08ah,0afh,0e1h,034h	; 559a  V...-+k.Vw.....4
	defb 015h,07ah,0ffh,06ah,08ah,0edh,06fh,0f4h,017h,0aeh,0fah,0eah,04dh,0e5h,0f4h,074h	; 55aa  .z.j..o.....M..t
	defb 097h,027h,060h,01ah,0abh,0f3h,05ch,00ch,055h,07bh,00ch,04dh,0feh,0b5h,010h,037h	; 55ba  .'`...\.U{.M...7
	defb 0dfh,05eh,0a0h,01bh,0abh,039h,0d4h,0a1h,071h,0ffh,0bah,054h,0bbh,0bfh,04dh,02ah	; 55ca  .^...9..q..T..M*
	defb 04fh,017h,08ah,051h,096h,083h,04eh,0aah,0edh,011h,09dh,051h,07eh,0a8h,0fah,084h	; 55da  O..Q..N....Q~...
	defb 020h,020h,020h,020h,020h,020h,020h,038h,020h,030h,038h,038h,070h,078h,038h,038h	; 55ea         8 088px88
	defb 011h,05ah,097h,080h,0ach,0adh,02bh,0c9h,055h,0f7h,093h,056h,0aah,0ebh,06bh,07dh	; 55fa  .Z....+.U..V..k}
	defb 049h,0b7h,0d1h,0f1h,017h,0abh,0c3h,0eah,04dh,055h,02ah,0f7h,02eh,0fah,067h,0bfh	; 560a  I.......MU*...g.
	defb 0f5h,05dh,07fh,0feh,06ah,0fbh,0fdh,06bh,0f5h,0ddh,0eeh,0b5h,07bh,0aah,0f5h,07ah	; 561a  .]..j..k....{..z
	defb 0dfh,055h,0deh,0b4h,076h,08bh,0d6h,05ah,0adh,055h,0abh,03dh,05eh,0b7h,057h,05ah	; 562a  .U..v..Z.U.=^.WZ
	defb 02dh,0ffh,0a5h,02ch,097h,0ffh,053h,0ddh,02bh,0ebh,0b1h,0adh,097h,0b3h,0abh,09ah	; 563a  -..,..S.+.......
	defb 04bh,0f5h,0d1h,0beh,09dh,0a3h,0fah,0f6h,05fh,0f5h,0d7h,0e9h,0feh,0e2h,0adh,036h	; 564a  K......._......6
	defb 0fdh,0d1h,0cbh,03dh,0e2h,0f2h,0a6h,00fh,0b5h,079h,087h,017h,0a2h,0ech,0aah,083h	; 565a  ...=.....y......
	defb 0d1h,077h,0c3h,003h,0e8h,0bch,0ebh,043h,0d1h,078h,0efh,0a7h,0f1h,0a8h,02fh,0e6h	; 566a  .w.....C.x..../.
	defb 020h,020h,020h,020h,020h,020h,070h,070h,020h,030h,078h,078h,030h,070h,078h,078h	; 567a        pp 0xx0pxx
	defb 002h,075h,04bh,0c4h,0a1h,03ah,0c2h,0ebh,068h,02fh,0a9h,055h,0d5h,07dh,074h,0aeh	; 568a  .uK..:..h/.U.}t.
	defb 0eah,0eah,0f9h,043h,055h,0d1h,07eh,0abh,0aah,0aah,0e8h,055h,0f5h,0d5h,0d5h,00eh	; 569a  ...CU.~....U....
	defb 0bfh,0dfh,0feh,0bdh,05dh,07fh,0adh,0fah,0aeh,0cfh,057h,0a9h,05dh,0f5h,0abh,052h	; 56aa  ....].....W.]..R
	defb 09ah,0aeh,0f6h,0a9h,0fdh,0d9h,0e8h,0d6h,0f3h,095h,07eh,06fh,0bdh,0eah,094h,0d7h	; 56ba  ..........~o....
	defb 07ah,05dh,04fh,0a9h,00eh,0abh,0bfh,0d1h,007h,041h,0f5h,0aah,002h,0a8h,04bh,074h	; 56ca  z]O......A....Kt
	defb 093h,094h,0d5h,0bah,069h,0eah,0ffh,05dh,0d0h,079h,0f4h,0a7h,0e8h,03eh,02ah,053h	; 56da  ....i..].y...>*S
	defb 074h,038h,095h,0a2h,03fh,0f4h,05ah,0ceh,02fh,0e8h,0afh,0feh,062h,074h,05bh,0e7h	; 56ea  t8..?.Z./...bt[.
	defb 080h,038h,0d1h,0aah,0d0h,00fh,0ebh,051h,0aah,00ch,041h,0a8h,077h,0c8h,002h,0d2h	; 56fa  .8.....Q..A.w...
	defb 060h,060h,020h,020h,070h,070h,020h,020h,078h,038h,030h,020h,078h,038h,038h,030h	; 570a  ``  pp  x80 x880
	defb 030h,0d4h,096h,02bh,0fah,02ah,00ch,015h,0dch,03dh,058h,06fh,06eh,01ah,0b0h,0bfh	; 571a  0..+.*...=Xon...
	defb 0f5h,02dh,0e5h,05fh,0ceh,017h,062h,0ffh,085h,05ch,055h,0ffh,04eh,023h,00bh,0ffh	; 572a  .-._..b..\U.N#..
	defb 087h,03ah,055h,0ffh,043h,090h,0afh,0ffh,083h,050h,05fh,0ffh,022h,0a2h,0f7h,0ffh	; 573a  .:U.C....P_."...
	defb 041h,0e1h,07fh,0ffh,0a4h,0cah,0ffh,0ffh,041h,095h,0ffh,0ffh,0b9h,02fh,0ffh,0ffh	; 574a  A.......A..../..
	defb 0f7h,055h,0ffh,0ffh,09eh,0efh,0ffh,0ffh,071h,05fh,0ffh,0ffh,0e2h,0bfh,0ffh,0ffh	; 575a  .U......q_......
	defb 0e5h,07fh,0ffh,0ffh,092h,0dfh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh	; 576a  ............O...
	defb 015h,0ffh,0ffh,0ffh,08bh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh	; 577a  ........W.../...
	defb 057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 578a  W......._.......
	defb 038h,038h,038h,078h,038h,038h,078h,078h,038h,078h,078h,078h,078h,078h,078h,078h	; 579a  888x88xx8xxxxxxx
	defb 002h,075h,097h,080h,0a1h,03ah,02bh,0c9h,068h,02fh,093h,056h,0d5h,07dh,06bh,07dh	; 57aa  .u...:+.h/.V.}k}
	defb 0eah,0eah,0d1h,0f1h,055h,0d1h,0c3h,0eah,0aah,0aah,02ah,0f7h,0f5h,0d5h,067h,0bfh	; 57ba  ....U.....*...g.
	defb 0bfh,0dfh,07fh,0feh,05dh,07fh,0fdh,06bh,0aeh,0cfh,0eeh,0b5h,05dh,0f5h,0f5h,06ah	; 57ca  ....]..k....]..j
	defb 09ah,0aeh,0deh,094h,0fdh,0d9h,056h,052h,0f3h,095h,0abh,025h,0bdh,0eah,057h,05ah	; 57da  ......VR...%..WZ
	defb 07ah,05dh,0a5h,02ch,00eh,0abh,053h,0ddh,007h,041h,0b1h,0adh,002h,0a8h,02bh,09ah	; 57ea  z].,..S..A....+.
	defb 093h,091h,051h,0beh,069h,0e2h,0fah,0f6h,0d0h,06bh,0d7h,0e9h,0e8h,037h,00dh,036h	; 57fa  ..Q.i....k...7.6
	defb 074h,038h,01bh,03dh,03fh,0f4h,006h,00fh,02fh,0e8h,007h,017h,062h,074h,02ah,083h	; 580a  t8.=?.../...bt*.
	defb 080h,038h,0d7h,003h,0d0h,00fh,06bh,043h,0aah,00ch,0ffh,0a7h,077h,0c8h,02fh,0e6h	; 581a  .8....kC....w./.
	defb 060h,060h,020h,020h,070h,070h,070h,030h,078h,038h,038h,078h,078h,078h,038h,078h	; 582a  ``  ppp0x88xxx8x
	defb 0abh,009h,0ebh,023h,0d6h,05bh,056h,017h,0ach,0ach,07ch,0afh,058h,059h,05dh,05fh	; 583a  ...#.[V...|.XY]_
	defb 0b2h,0b2h,07eh,0bbh,0fdh,061h,065h,06fh,0dah,0cah,0cfh,0ffh,095h,095h,095h,0d7h	; 584a  ..~..aeo........
	defb 01fh,0afh,007h,0ffh,056h,0deh,056h,0bfh,09ch,08ch,0adh,0ffh,058h,059h,05ah,0ffh	; 585a  ....V.V.....XYZ.
	defb 0b2h,0beh,0b5h,0ffh,064h,0f5h,0efh,0ffh,0c2h,0dah,0ffh,0ffh,095h,095h,0d7h,0ffh	; 586a  ....d...........
	defb 02bh,01bh,0afh,0ffh,076h,05dh,0dfh,0ffh,0ach,013h,0ffh,0ffh,0ddh,05eh,0ffh,0ffh	; 587a  +...v].......^..
	defb 0b6h,0bdh,0ffh,0ffh,07dh,0f1h,0ffh,0ffh,0dah,0ebh,0ffh,0ffh,095h,0b7h,0ffh,0ffh	; 588a  ....}...........
	defb 01fh,0efh,0ffh,0ffh,05fh,07fh,0ffh,0ffh,09ah,0ffh,0ffh,0ffh,05dh,0ffh,0ffh,0ffh	; 589a  ...._.......]...
	defb 0bbh,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 58aa  ....o...........
	defb 070h,030h,030h,070h,030h,030h,070h,078h,030h,070h,078h,078h,070h,078h,078h,078h	; 58ba  p00p00px0pxxpxxx
	defb 0abh,009h,0ebh,07fh,0d6h,05bh,056h,01eh,0ach,0ach,07ch,0ach,058h,059h,05dh,058h	; 58ca  .....[V...|.XY]X
	defb 0b2h,0b2h,07eh,0bah,0fdh,061h,065h,075h,0dah,0cah,0cfh,0cah,095h,095h,095h,08dh	; 58da  ..~..aeu........
	defb 01fh,0afh,007h,02bh,056h,0deh,056h,04eh,09ch,08ch,0ach,0ach,058h,059h,058h,058h	; 58ea  ...+V.VN....XYXX
	defb 0b2h,0beh,0b2h,0b2h,064h,0f5h,0f7h,065h,0c2h,0dah,0eah,0c2h,095h,095h,095h,095h	; 58fa  ....d..e........
	defb 02bh,01bh,02bh,0ebh,076h,05eh,036h,0deh,0ach,01ch,0adh,0ach,0ddh,059h,078h,0d8h	; 590a  +.+.v^6......Yx.
	defb 0b6h,0b2h,032h,0bah,07dh,0e5h,064h,0edh,0dah,0eah,0cah,0eah,095h,0d5h,095h,085h	; 591a  ..2.}.d.........
	defb 01fh,0bbh,02bh,00bh,057h,0d6h,05eh,04eh,098h,0ech,02ch,0ech,058h,0dfh,059h,05bh	; 592a  ..+.W.^N..,.X.Y[
	defb 0b2h,0bah,0b2h,0b6h,060h,0fdh,061h,06dh,0cah,0ebh,0dbh,0cah,095h,0ddh,0b5h,0b5h	; 593a  ....`.am........
	defb 030h,070h,070h,030h,030h,070h,030h,070h,030h,070h,030h,030h,070h,070h,030h,030h	; 594a  0pp00p0p0p00pp00
	defb 085h,002h,014h,003h,046h,092h,018h,05eh,0cfh,048h,00ch,08ch,012h,092h,08ah,058h	; 595a  ....F..^.H.....X
	defb 08bh,0c9h,04dh,03ah,051h,0e1h,086h,075h,087h,0d0h,0c5h,0cah,04dh,074h,00fh,08dh	; 596a  ..M:Q..u....Mt..
	defb 09ah,09ah,078h,0ebh,0f1h,00dh,070h,04eh,0a8h,006h,028h,0ach,0f4h,007h,030h,0d8h	; 597a  ..x...pN..(...0.
	defb 068h,0a2h,0a9h,0b2h,0b4h,013h,053h,065h,05fh,021h,0e6h,0c2h,098h,091h,0bdh,095h	; 598a  h.....Se_!......
	defb 00ah,0c0h,06bh,0ebh,054h,06ch,076h,0deh,01ch,054h,0edh,0ach,09ah,06ah,0f8h,0d8h	; 599a  ..k.Tlv..T...j..
	defb 05dh,0f5h,0b2h,0bah,08eh,06fh,064h,0edh,040h,0eah,0cah,0eah,0e9h,0d5h,095h,085h	; 59aa  ]....od.@.......
	defb 053h,0bbh,02bh,00bh,0efh,0d6h,05eh,04eh,03bh,0ech,02ch,0ech,019h,0dfh,059h,05bh	; 59ba  S.+...^N;.,...Y[
	defb 000h,0bah,0b2h,0b6h,050h,0fdh,061h,06dh,0aah,0ebh,0dbh,0cah,0d5h,0ddh,0b5h,0b5h	; 59ca  ....P.am........
	defb 038h,078h,078h,038h,038h,038h,078h,038h,078h,038h,078h,070h,078h,078h,070h,030h	; 59da  8xx888x8x8xpxxp0
	defb 0b0h,004h,084h,03eh,0c0h,085h,005h,00fh,0a9h,086h,088h,006h,0d5h,04fh,058h,093h	; 59ea  ...>.........OX.
	defb 0eah,09eh,0b9h,043h,07dh,013h,0f0h,0a5h,0efh,061h,0c8h,045h,0b1h,0e9h,080h,021h	; 59fa  ...C}....a.E...!
	defb 05ch,0f1h,0abh,003h,075h,068h,0d5h,017h,09eh,0b4h,0c8h,02fh,05fh,01ch,074h,098h	; 5a0a  \...uh...../_.t.
	defb 0bbh,0aah,02ah,010h,065h,0deh,035h,019h,0c2h,0edh,01fh,0b5h,095h,0f6h,01ch,0fah	; 5a1a  ..*.e.5.........
	defb 02bh,07fh,098h,07ch,076h,0bdh,078h,03ah,0ach,07eh,0b5h,01dh,0ddh,05fh,030h,01ah	; 5a2a  +..|v.x:.~..._0.
	defb 0b6h,0b3h,0aah,08dh,07dh,0e5h,0f5h,00fh,0dah,0eah,0fah,08fh,095h,0d5h,0f6h,01ch	; 5a3a  ....}...........
	defb 01fh,0bbh,0bch,0d8h,057h,0d6h,0dfh,070h,09ch,0ech,02eh,0bah,058h,0dfh,05bh,05dh	; 5a4a  ....W..p....X.[]
	defb 0b2h,0bah,0b7h,08ah,060h,0f9h,061h,0fdh,0cah,0efh,0dbh,0e6h,095h,0ddh,0b5h,0bbh	; 5a5a  ....`.a.........
	defb 038h,038h,078h,078h,070h,038h,078h,038h,030h,030h,038h,038h,030h,030h,030h,038h	; 5a6a  88xxp8x800880008
	defb 0b1h,092h,010h,003h,07bh,0e9h,0b4h,05eh,0dfh,050h,06ah,0aeh,0bdh,085h,01ch,055h	; 5a7a  ....{..^.Pj....U
	defb 07bh,052h,02ah,0aah,0f5h,0a9h,05dh,055h,05ah,0c0h,026h,0ebh,06dh,0b1h,00bh,0aeh	; 5a8a  {R*...]UZ.&.m...
	defb 03ah,0eah,0b9h,0fbh,055h,052h,055h,0deh,0beh,0e8h,0abh,0ech,04bh,0f5h,054h,0d8h	; 5a9a  :...URU.....K.T.
	defb 097h,0a8h,0efh,0b2h,0abh,055h,055h,065h,0d5h,0eah,0abh,0c2h,05bh,0fdh,07fh,095h	; 5aaa  .....UUe....[...
	defb 0cah,0fbh,0dbh,0ebh,095h,06dh,076h,0deh,05ch,0d4h,0edh,0ach,0bbh,0eah,0f8h,0d8h	; 5aba  .....mv.\.......
	defb 05dh,0f5h,0b2h,0bah,08fh,0afh,064h,0edh,045h,0eah,0cah,0eah,02ah,0d5h,095h,085h	; 5aca  ].....d.E...*...
	defb 0d7h,0bbh,02bh,00bh,07fh,0d6h,05eh,04eh,0fah,0ech,02ch,0ech,0ddh,0dfh,059h,05bh	; 5ada  ..+...^N..,...Y[
	defb 0b2h,0bah,0b2h,0b6h,064h,0fdh,061h,06dh,0cah,0ebh,0dbh,0cah,095h,0ddh,0b5h,0b5h	; 5aea  ....d.am........
	defb 020h,020h,020h,020h,060h,020h,020h,030h,060h,030h,070h,070h,070h,070h,030h,030h	; 5afa      `  0`0pppp00
	defb 01dh,03ch,011h,080h,014h,0ffh,049h,0a9h,038h,0e3h,0a0h,0d4h,0ffh,081h,0c9h,0fah	; 5b0a  .<....I.8.......
	defb 0b8h,024h,077h,03fh,0ech,050h,03ch,01dh,06ah,000h,03ah,00ch,0f4h,012h,074h,08eh	; 5b1a  .$w?.P<.j.:...t.
	defb 03bh,044h,048h,048h,03ah,0aah,0d4h,09ah,0bdh,07dh,08ah,04ch,003h,0ffh,0d4h,01ah	; 5b2a  ;DHH:....}.L....
	defb 085h,09fh,0dah,0b5h,053h,021h,0fdh,02bh,0afh,000h,06ah,081h,0bdh,022h,0f4h,003h	; 5b3a  ....S!.+..j.."..
	defb 0feh,055h,032h,0a8h,0eeh,0a2h,05dh,041h,07bh,040h,02ah,0a2h,0aeh,0a8h,049h,040h	; 5b4a  .U2...]A{@*...I@
	defb 0dfh,094h,01ah,000h,045h,0eah,03dh,005h,082h,0f9h,0fah,0a1h,0a5h,07eh,035h,013h	; 5b5a  ....E.=......~5.
	defb 012h,0afh,0fah,0a2h,000h,055h,05eh,04fh,0a0h,02ah,0abh,03eh,045h,055h,047h,0e7h	; 5b6a  .....U^O.*.>EUG.
	defb 0aah,08ah,0f2h,0aeh,051h,00fh,0c8h,01dh,00ah,095h,0a1h,0aah,057h,0cah,042h,0d4h	; 5b7a  ....Q.......W.B.
	defb 038h,078h,038h,038h,038h,038h,078h,078h,020h,038h,038h,078h,060h,020h,020h,060h	; 5b8a  8x8888xx 88x`  `
	defb 0abh,0c9h,0ebh,07fh,0d7h,05bh,056h,01eh,0ach,0ach,07ch,0ach,059h,0d8h,058h,058h	; 5b9a  .....[V...|.Y.XX
	defb 0b2h,0b0h,072h,0bah,0fdh,061h,060h,079h,0dah,0c0h,0c9h,0cah,095h,081h,085h,089h	; 5baa  ..r..a`y........
	defb 01fh,08bh,003h,00bh,056h,0d6h,01eh,00eh,09ch,08ch,066h,02ch,059h,0dch,042h,058h	; 5bba  ....V.....f,Y.BX
	defb 0b0h,07dh,086h,030h,060h,077h,00dh,065h,0c2h,0e6h,018h,0c0h,081h,0cch,035h,085h	; 5bca  .}.0`w.e......5.
	defb 00bh,098h,063h,08bh,057h,030h,0e6h,0deh,0aeh,021h,0adh,08ch,0dch,023h,038h,0d8h	; 5bda  ..c.W0...!...#8.
	defb 0b8h,036h,032h,0bah,07ch,07dh,060h,0edh,0dah,0c8h,0c2h,0eah,095h,081h,085h,085h	; 5bea  .62.|}`.........
	defb 01fh,02bh,00bh,00bh,057h,0c6h,016h,04eh,098h,0ech,02ch,0ech,058h,0ddh,019h,05bh	; 5bfa  .+..W..N..,.X..[
	defb 0b2h,0b8h,0b2h,0b6h,060h,0fdh,061h,06dh,0cah,0ebh,0dbh,0cah,095h,0ddh,0b5h,0b5h	; 5c0a  ....`.am........
	defb 030h,070h,070h,030h,070h,038h,078h,070h,070h,078h,070h,030h,070h,070h,030h,030h	; 5c1a  0pp0p8xppxp0pp00
	defb 00bh,000h,0f2h,0d5h,054h,054h,0efh,06fh,02eh,0a9h,05eh,0fdh,058h,050h,0ffh,0eah	; 5c2a  ....TT.o..^.XP..
	defb 0f4h,009h,0ebh,041h,0d9h,050h,0f5h,0aah,0bah,0a1h,0aah,0cdh,0f5h,0d3h,0d5h,077h	; 5c3a  ...A.P.........w
	defb 0ffh,0aah,0ffh,0ffh,0fdh,0c1h,040h,071h,0bbh,062h,0a8h,02bh,0fdh,0d5h,0f5h,075h	; 5c4a  ......@q.b.+...u
	defb 0eah,0a9h,0eah,03fh,0fdh,0d7h,05dh,03fh,0ffh,0ffh,0fah,0aeh,0d7h,079h,075h,07fh	; 5c5a  ...?..]?.....yu.
	defb 0ffh,0ffh,0ffh,0ffh,0c7h,040h,055h,007h,0a2h,0a8h,07ah,0adh,0d3h,0d5h,07dh,07fh	; 5c6a  .....@U...z...}.
	defb 0ebh,0aah,06ah,0deh,0f3h,0f4h,075h,075h,0bah,0eah,07fh,0ffh,0f3h,0ddh,05dh,0ddh	; 5c7a  ..j...uu......].
	defb 0ffh,0ffh,0ffh,0aeh,0d0h,00ch,017h,04dh,0bah,0aah,0beh,0a7h,0f5h,04fh,07dh,056h	; 5c8a  .......M.....O}V
	defb 0fah,00eh,0feh,0a5h,0edh,04fh,0f7h,0dbh,0bah,08ah,0deh,0adh,0fdh,05dh,0cdh,05fh	; 5c9a  .....O.......]._
	defb 020h,020h,030h,020h,030h,020h,030h,030h,030h,030h,030h,030h,030h,030h,070h,070h	; 5caa    0 0 00000000pp
	defb 040h,0bbh,0fdh,0bch,0e2h,056h,05fh,0d4h,0c5h,0adh,0a7h,0eah,0abh,072h,0eah,09dh	; 5cba  @....V_......r..
	defb 057h,0a9h,0b5h,0d6h,0bdh,077h,0f8h,07dh,07ah,0ebh,0d5h,076h,0d5h,056h,0aah,0fdh	; 5cca  W....w.}z..v.V..
	defb 07bh,0afh,0ffh,0ffh,05fh,050h,055h,057h,0aah,0aah,06fh,0ffh,0f7h,0c1h,0ffh,0d5h	; 5cda  {..._PUW..o.....
	defb 0ebh,05bh,0ebh,0b1h,0d1h,0b3h,053h,0d5h,0eeh,0e2h,0e9h,079h,0ffh,0d3h,0b5h,0d5h	; 5cea  .[....S....y....
	defb 0fdh,0a9h,0e9h,0feh,0e7h,0d5h,05fh,0c0h,0a6h,0e1h,0f0h,0ffh,053h,0d3h,04fh,0ffh	; 5cfa  ......_.....S.O.
	defb 0aah,0ebh,0ffh,0ffh,053h,0fah,0ffh,0ffh,0aah,06bh,0ffh,0ffh,05ch,0eah,0ffh,0ffh	; 5d0a  ....S....k..\...
	defb 0b3h,0fbh,0ffh,0ffh,0cfh,0efh,0ffh,0ffh,0bfh,0fbh,0ffh,0ffh,07fh,0ebh,0ffh,0ffh	; 5d1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh	; 5d2a  ................
	defb 020h,020h,030h,020h,020h,020h,070h,070h,078h,060h,070h,070h,070h,020h,038h,038h	; 5d3a    0   ppx`ppp 88
	defb 062h,0afh,05dh,019h,04dh,07dh,0aah,056h,091h,0eah,056h,0b9h,047h,054h,0a9h,073h	; 5d4a  b.].M}.V..V.GT.s
	defb 0abh,0a9h,04ah,029h,0d6h,0c2h,0b5h,094h,0afh,089h,0ech,0a1h,055h,057h,0d6h,054h	; 5d5a  ..J)........UW.T
	defb 02ah,0abh,0ffh,082h,0d5h,055h,0b5h,055h,0bbh,0a8h,0f9h,0aah,095h,0f5h,0d5h,0d1h	; 5d6a  *....U.U........
	defb 03ah,0e9h,0fah,0fah,074h,0d6h,0dfh,075h,0ebh,0e8h,0abh,0fbh,0edh,0f5h,0d5h,0ffh	; 5d7a  :...t..u........
	defb 0d3h,0a9h,0aah,0afh,06bh,075h,055h,097h,0deh,04fh,0bbh,0bah,0efh,0fah,075h,0f4h	; 5d8a  ....kuU..O....u.
	defb 0dbh,0ffh,0cfh,05ah,0efh,0ffh,0fbh,075h,0ebh,0ffh,0feh,0eah,0ffh,0ffh,0ffh,0fdh	; 5d9a  ...Z...u........
	defb 0efh,0ffh,0ffh,0eeh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 5daa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5dba  ................
	defb 020h,020h,020h,020h,060h,060h,070h,020h,060h,070h,070h,070h,038h,038h,038h,070h	; 5dca      ``p `ppp888p
	defb 043h,005h,0a4h,040h,0dch,042h,008h,0a5h,08ah,094h,024h,052h,095h,050h,04ah,005h	; 5dda  C..@.B....$R.PJ.
	defb 04bh,0aah,094h,0abh,0a5h,0d1h,05ah,057h,043h,0a2h,0b4h,08fh,019h,0d5h,021h,056h	; 5dea  K.....ZWC.....!V
	defb 062h,0fah,08ah,0aah,055h,0ffh,0d5h,05ch,032h,0efh,0a2h,09ah,055h,0c5h,057h,051h	; 5dfa  b...U..\2...U.WQ
	defb 0abh,0a7h,0ebh,0aah,0dfh,057h,075h,0d5h,07bh,0a6h,0ebh,0abh,0f5h,055h,0ffh,07dh	; 5e0a  .....Wu.{....U.}
	defb 0feh,0ffh,0efh,0abh,070h,0d4h,0efh,0f5h,0aah,06ah,03ah,0ebh,075h,07dh,07dh,0d5h	; 5e1a  ....p....j:.u}}.
	defb 0bah,07ah,0aah,0eah,01dh,07dh,055h,0d7h,09eh,0feh,0abh,0bfh,037h,057h,0d5h,0f5h	; 5e2a  .z...}U.....7W..
	defb 0b1h,0ffh,0ffh,0ddh,064h,074h,0d0h,07fh,0cah,038h,06ah,0afh,0d7h,015h,055h,055h	; 5e3a  ....dt...8j...UU
	defb 0beh,08ah,07ah,083h,0dbh,05fh,07dh,057h,0efh,0b3h,0bbh,0ebh,0ffh,061h,0f7h,07eh	; 5e4a  ..z.._}W.....a.~
	defb 020h,020h,020h,020h,020h,030h,020h,020h,030h,030h,030h,020h,078h,030h,030h,030h	; 5e5a       0  000 x000
	defb 0ffh,0ffh,0a7h,0ffh,0c3h,057h,043h,07fh,0e9h,0efh,0a9h,0ffh,0d5h,0deh,0d1h,0ffh	; 5e6a  .....WC.........
	defb 0e9h,0bfh,0abh,0ffh,0f1h,0fdh,077h,0ffh,0fbh,0ffh,0bbh,0ffh,0b5h,073h,0efh,0ffh	; 5e7a  ......w......s..
	defb 0ffh,0e9h,0dfh,0dfh,0d3h,0d0h,0beh,0ffh,0a9h,0eah,07fh,0fbh,0f7h,0d5h,07fh,07fh	; 5e8a  ................
	defb 0ebh,0aah,0fdh,0efh,0ffh,07fh,077h,0ffh,0efh,0adh,0ffh,0bfh,0dfh,0ffh,0f7h,0dfh	; 5e9a  ......w.........
	defb 0feh,07bh,0bfh,0f7h,0cdh,01dh,0ffh,0ffh,0aeh,087h,0dfh,0bfh,0ddh,05fh,07bh,05fh	; 5eaa  .{..........._{_
	defb 09ah,0afh,0efh,0ffh,0dfh,077h,077h,05fh,0ffh,0deh,0efh,0bfh,0fbh,07dh,07dh,05fh	; 5eba  .....ww_.....}}_
	defb 0f1h,0feh,0ffh,0afh,0b4h,07dh,0d7h,07fh,0f8h,0afh,0bfh,0ffh,0f5h,07fh,077h,0dfh	; 5eca  .....}........w.
	defb 0eah,0fbh,0afh,07fh,0f5h,07dh,05dh,0ffh,0eeh,0efh,0bfh,0dfh,0fdh,075h,0f7h,07fh	; 5eda  .....}]......u..
	defb 030h,030h,070h,070h,030h,078h,048h,048h,030h,070h,028h,048h,070h,030h,028h,048h	; 5eea  00pp0xHH0p(Hp0(H
	defb 0ffh,0cah,0ffh,0ffh,0ffh,094h,051h,0edh,0ffh,0eah,028h,0feh,0ffh,0bdh,015h,074h	; 5efa  ......Q...(....t
	defb 0ffh,0fah,09ah,07ah,0ffh,0efh,05dh,074h,0ffh,0ffh,0b6h,0fah,0ffh,0ffh,063h,05dh	; 5f0a  ...z..]t......c]
	defb 0ffh,0fbh,08bh,0feh,0ffh,0fdh,051h,04dh,0ffh,0ffh,0a9h,0a7h,0ffh,0feh,0f0h,0d7h	; 5f1a  ......QM........
	defb 0ffh,0ffh,07ah,0b9h,0ffh,0ffh,0d4h,055h,0ffh,0ffh,0fah,06bh,0ffh,0ffh,0fdh,075h	; 5f2a  ..z....U...k...u
	defb 0ffh,0ffh,0dah,0ffh,0ffh,0ffh,0f7h,0f3h,0ffh,0ffh,0ffh,095h,0ffh,0ffh,0feh,05bh	; 5f3a  ...............[
	defb 0ffh,0ffh,0f4h,089h,0ffh,0ffh,0fdh,04bh,0ffh,0ffh,0fah,0aeh,0ffh,0ffh,0ffh,055h	; 5f4a  .......K.......U
	defb 0ffh,0ffh,0ffh,0a6h,0ffh,0ffh,0fdh,075h,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0f6h	; 5f5a  .......u........
	defb 0ffh,0ffh,0feh,0afh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0a3h,0ffh,0ffh,0ffh,0d5h	; 5f6a  ................
	defb 038h,070h,070h,020h,078h,078h,070h,030h,078h,078h,070h,078h,078h,078h,038h,078h	; 5f7a  8pp xxp0xxpxxx8x
	defb 0ffh,0ebh,0abh,0ffh,0cfh,0d7h,07dh,0ffh,0e1h,0aeh,0abh,0bfh,0d5h,0dfh,0ffh,07fh	; 5f8a  ......}.........
	defb 0ebh,0bah,0ffh,0ffh,0b5h,0fdh,077h,07fh,0ffh,0eah,0feh,0ffh,0d5h,0fdh,0d7h,0ffh	; 5f9a  ......w.........
	defb 0ffh,0abh,0afh,0ffh,081h,07fh,0f7h,0ffh,0abh,0beh,0afh,03fh,0c5h,05fh,0dfh,0ffh	; 5faa  ...........?._..
	defb 0abh,0bah,0bbh,07fh,0f5h,075h,0ffh,0ffh,0bbh,0eeh,0efh,0ffh,0ffh,0f5h,0dfh,0ffh	; 5fba  .....u..........
	defb 0ffh,0abh,0ebh,0ffh,081h,07fh,07fh,0ffh,0a3h,0aeh,0afh,0ffh,0d5h,07fh,0dfh,0ffh	; 5fca  ................
	defb 0bbh,0bah,0ffh,0ffh,0f7h,07fh,07fh,0ffh,0fdh,0eah,0ffh,0ffh,0d7h,0f7h,0ffh,0ffh	; 5fda  ................
	defb 0ffh,0abh,0ffh,0ffh,0c1h,07fh,0ffh,0ffh,0ebh,0afh,0ffh,0ffh,0f5h,05fh,0ffh,0ffh	; 5fea  ............._..
	defb 0abh,0bfh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0bbh,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh	; 5ffa  ................
	defb 070h,030h,028h,048h,070h,030h,028h,048h,070h,030h,028h,078h,070h,038h,078h,078h	; 600a  p0(Hp0(Hp0(xp8xx
	defb 0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,0d2h,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,0d5h	; 601a  ................
	defb 0ffh,0ffh,0ffh,0bah,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh	; 602a  ................
	defb 0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,085h,0ffh,0ffh,0ffh,0d2h	; 603a  ................
	defb 0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0fdh	; 604a  ................
	defb 0ffh,0ffh,0ffh,0bbh,0ffh,0ffh,0ffh,0ddh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0edh	; 605a  ................
	defb 0ffh,0ffh,0ffh,0bbh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,083h,0ffh,0ffh,0ffh,0c1h	; 606a  ................
	defb 0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,0f5h	; 607a  ................
	defb 0ffh,0ffh,0ffh,0dbh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0bbh,0ffh,0ffh,0ffh,0d7h	; 608a  ................
	defb 078h,078h,078h,030h,078h,078h,078h,030h,078h,078h,078h,038h,078h,078h,078h,038h	; 609a  xxx0xxx0xxx8xxx8
	defb 0b1h,092h,010h,003h,07bh,0e9h,0b4h,05eh,0dfh,050h,06ah,0aeh,0bdh,085h,01ch,055h	; 60aa  ....{..^.Pj....U
	defb 07bh,052h,02ah,0aah,0f5h,0a9h,05dh,055h,05ah,0c0h,026h,0ebh,06dh,0b1h,00bh,0aeh	; 60ba  {R*...]UZ.&.m...
	defb 03ah,0eah,0b9h,0fbh,055h,052h,055h,0deh,0beh,0e8h,0abh,0ech,04bh,0f5h,054h,0d8h	; 60ca  :...URU.....K.T.
	defb 097h,0a8h,0efh,0b2h,0abh,055h,055h,065h,0d5h,0eah,0abh,0c2h,05bh,0fdh,077h,095h	; 60da  .....UUe....[.w.
	defb 0cah,0fbh,0fbh,06bh,095h,06dh,055h,0deh,05ch,0d4h,0abh,0ach,0bbh,0eah,055h,0d8h	; 60ea  ...k.mU.\.....U.
	defb 05dh,0f5h,05bh,0bah,08fh,0afh,0afh,0edh,045h,0eah,0eah,0eah,02ah,0feh,0d7h,085h	; 60fa  ].[.....E...*...
	defb 0d7h,0b9h,0b9h,00bh,07fh,0feh,0f3h,04eh,0fah,0edh,0eah,0ech,0ddh,07fh,077h,05bh	; 610a  .......N......w[
	defb 0b2h,0eah,0bfh,0b6h,064h,07dh,0ddh,06dh,0cah,0bfh,0bbh,0cah,095h,07fh,057h,0b5h	; 611a  ....d}.m......W.
	defb 020h,020h,020h,020h,060h,020h,020h,020h,060h,020h,060h,070h,070h,060h,020h,030h	; 612a      `   ` `pp` 0
	defb 0abh,0edh,0ebh,0ffh,0d7h,0fbh,05fh,056h,0adh,0ach,02bh,0ach,059h,0ddh,055h,0d8h	; 613a  ......_V..+.Y.U.
	defb 0b2h,0bah,022h,0bah,0fdh,0ddh,055h,075h,0dah,0ffh,0abh,0cah,095h,0f7h,0f5h,08dh	; 614a  .."...Uu........
	defb 01fh,0abh,0afh,02bh,056h,0d7h,0d7h,04eh,09ch,08fh,0ebh,0ach,058h,05dh,0b7h,058h	; 615a  ...+V..N....X].X
	defb 0b2h,0bbh,06bh,0b2h,064h,0f5h,0cdh,065h,0c2h,0dah,0a7h,0c2h,095h,095h,0dbh,095h	; 616a  ..k.d..e........
	defb 02bh,01bh,0d5h,0ebh,076h,05eh,0fbh,0deh,0ach,01ch,0d4h,0ach,0ddh,059h,07ah,0d8h	; 617a  +...v^.......Yz.
	defb 0b6h,0b2h,0b7h,0bah,07dh,0e5h,076h,0edh,0dah,0eah,0dfh,0eah,095h,0d5h,095h,085h	; 618a  ....}.v.........
	defb 01fh,0bbh,02bh,00bh,057h,0d6h,05eh,04eh,098h,0ech,02ch,0ech,058h,0dfh,059h,05bh	; 619a  ..+.W.^N..,.X.Y[
	defb 0b2h,0bah,0b2h,0b6h,060h,0fdh,061h,06dh,0cah,0ebh,0dbh,0cah,095h,0ddh,0b5h,0b5h	; 61aa  ....`.am........
	defb 030h,060h,060h,070h,030h,070h,060h,030h,030h,070h,060h,030h,070h,070h,030h,030h	; 61ba  0``p0p`00p`0pp00
	defb 0e8h,06ah,0fdh,07fh,0f4h,037h,02eh,0a6h,06ah,05eh,077h,0d3h,034h,02dh,039h,0a1h	; 61ca  .j...7..j^w.4-9.
	defb 0bah,05eh,055h,0d2h,055h,00dh,03ah,0e9h,09bh,0d6h,09ch,074h,04dh,087h,04ah,068h	; 61da  .^U.U.:....tM.Jh
	defb 086h,096h,0a4h,0b4h,045h,0a7h,044h,05ch,0b6h,0d5h,0a2h,0b7h,047h,0afh,074h,052h	; 61ea  ....E.D\....G.tR
	defb 083h,056h,0afh,00fh,063h,0c3h,0feh,0a5h,006h,091h,0dfh,056h,005h,04ch,077h,0a5h	; 61fa  .V..c......V.Lw.
	defb 02ch,09ch,063h,0c6h,09ah,04ch,056h,0f7h,05dh,026h,0adh,06bh,03ah,04bh,052h,0f2h	; 620a  ,.c..LV.]&.k:KR.
	defb 055h,023h,099h,073h,01ah,085h,01ch,0beh,09dh,013h,084h,07dh,05eh,082h,056h,08ah	; 621a  U#.s.......}^.V.
	defb 0abh,0c5h,00bh,028h,04eh,0a2h,087h,0f8h,08dh,046h,006h,0ech,067h,0a2h,093h,078h	; 622a  ...(N....F..g..x
	defb 087h,051h,06ah,0aah,05eh,0f8h,0f1h,0d4h,0f9h,079h,069h,081h,0b0h,0ach,061h,006h	; 623a  .Qj.^....yi...a.
	defb 030h,030h,070h,030h,030h,030h,070h,030h,030h,070h,030h,030h,030h,070h,030h,030h	; 624a  00p000p00p000p00
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 625a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 626a  ................
	defb 0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0bfh,0ffh	; 627a  ................
	defb 0ffh,0ffh,0dfh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,0fdh,07fh,0ffh,0ffh,0fah,0ffh,0ffh	; 628a  ................
	defb 0ffh,0f5h,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,08fh,0ffh,0ffh	; 629a  ................
	defb 0ffh,01fh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 62ca  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 62da  xxxxxxxxxxxxxxxx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0fah	; 62ea  ................
	defb 0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0e8h,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh,0a0h	; 62fa  ................
	defb 0ffh,0ffh,0ffh,011h,0ffh,0ffh,0ffh,086h,0ffh,0ffh,0fch,01ch,0ffh,0ffh,0fah,008h	; 630a  ................
	defb 0ffh,0ffh,0f4h,052h,0ffh,0ffh,0e8h,0a5h,0ffh,0ffh,0d3h,042h,0ffh,0ffh,0ffh,095h	; 631a  ...R.......B....
	defb 0ffh,0ffh,0a3h,0ebh,0ffh,0feh,002h,0deh,0ffh,0fdh,00dh,0ach,0ffh,0fah,038h,0d8h	; 632a  ..............8.
	defb 0ffh,0fch,012h,0bah,0ffh,0e8h,024h,0edh,0ffh,0c0h,0cah,0eah,0ffh,0a8h,095h,085h	; 633a  ......$.........
	defb 0ffh,051h,02bh,00bh,0feh,082h,05eh,04eh,0fch,024h,02ch,0ech,0ffh,0ffh,059h,05bh	; 634a  .Q+...^N.$,...Y[
	defb 0f4h,05ah,0b2h,0b6h,0e9h,03dh,061h,06dh,0d4h,06bh,0dbh,0cah,081h,0ddh,0b5h,0b5h	; 635a  .Z...=am.k......
	defb 078h,078h,078h,070h,078h,078h,070h,030h,078h,070h,030h,070h,070h,030h,070h,070h	; 636a  xxxpxxp0xp0pp0pp
	defb 003h,048h,0feh,06bh,016h,00bh,0ffh,0b6h,0ach,01fh,0efh,0cch,059h,05fh,0ffh,0f9h	; 637a  .H.k........Y_..
	defb 0b2h,0bfh,0d6h,0f4h,075h,07fh,07fh,0fah,0deh,0ffh,0dah,0fch,0b5h,0ffh,05dh,0fdh	; 638a  ....u.........].
	defb 01bh,0bbh,0ffh,0ffh,09dh,0fdh,0d5h,0f6h,03fh,0efh,0beh,0fah,01bh,0ffh,077h,0aeh	; 639a  ........?.....w.
	defb 0b7h,0fbh,0afh,0fbh,067h,077h,05ch,0d7h,0cfh,0fah,0fah,0ebh,09fh,0ffh,0bfh,0ffh	; 63aa  ....gw\.........
	defb 00fh,0fbh,0efh,0abh,05fh,0ffh,0ffh,055h,09fh,0feh,0fah,0abh,05fh,0ddh,0dfh,0f5h	; 63ba  ...._..U...._...
	defb 0bfh,0feh,0feh,0a3h,0ffh,0ffh,0ffh,075h,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0f6h,0f5h	; 63ca  .......u........
	defb 03fh,0fah,0dfh,0ebh,03fh,0ffh,0bbh,075h,0ffh,07fh,0dfh,0fbh,0ffh,0efh,0b5h,0f5h	; 63da  ?...?..u........
	defb 07fh,0feh,0deh,0fbh,07fh,0ffh,0ffh,0ddh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,055h	; 63ea  ...............U
	defb 070h,030h,008h,070h,030h,008h,048h,028h,070h,048h,028h,030h,030h,008h,028h,030h	; 63fa  p0.p0.H(pH(00.(0
	defb 0ffh,0fbh,0aeh,0a1h,0f7h,0b7h,0dbh,0d5h,0fdh,0dfh,0feh,0e9h,0e7h,0fdh,0efh,0d5h	; 640a  ................
	defb 0bfh,05bh,0bbh,0fbh,0ddh,0ffh,0ffh,075h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 641a  .[.....u........
	defb 0ffh,0eeh,0aah,069h,0ebh,0bdh,0d5h,075h,0f7h,0fbh,0fah,0e9h,0fbh,0ffh,0efh,07dh	; 642a  ...i...u.......}
	defb 0dfh,0ebh,0beh,07bh,0ffh,0fdh,0fdh,075h,0fbh,0ffh,0b6h,0ebh,0ffh,0ffh,0ffh,0ffh	; 643a  ...{...u........
	defb 0ffh,0bfh,0ffh,0ffh,0dbh,0fdh,0f5h,051h,0f6h,0deh,0deh,0a9h,0abh,0ffh,0adh,0d5h	; 644a  .......Q........
	defb 0f7h,07eh,0ffh,0a9h,0fdh,0dbh,075h,0d5h,0ffh,0feh,0beh,0ebh,0ffh,0ffh,0ffh,0ffh	; 645a  .~....u.........
	defb 0ffh,0ffh,0ffh,0ffh,0fbh,0feh,0f5h,073h,0efh,0fbh,0aeh,0e9h,0efh,0efh,077h,075h	; 646a  .......s......wu
	defb 0bdh,0fdh,0dfh,0f9h,0f7h,0ffh,0ffh,075h,0ffh,0fah,0bah,0fbh,0ffh,0ffh,0ffh,0ffh	; 647a  .......u........
	defb 048h,028h,068h,030h,048h,028h,068h,030h,048h,028h,068h,030h,048h,028h,068h,030h	; 648a  H(h0H(h0H(h0H(h0
	defb 0abh,089h,0ebh,07fh,0d6h,05bh,056h,01eh,0ach,0aeh,07ch,0ach,059h,05dh,05dh,058h	; 649a  .....[V...|.Y]]X
	defb 0bah,0bah,07eh,0bah,0f5h,075h,075h,075h,0f2h,0fah,0efh,0fah,095h,0d5h,095h,0cdh	; 64aa  ..~..uuu........
	defb 01fh,0afh,03fh,0abh,056h,0deh,057h,05fh,09dh,0aeh,0aeh,0aeh,05ch,05dh,05fh,05ch	; 64ba  ..?.V.W_....\]_\
	defb 0b2h,0beh,0bah,0bah,065h,0f5h,0f7h,075h,0cah,0dah,0eah,0e2h,0d5h,095h,095h,0d5h	; 64ca  ....e..u........
	defb 0abh,0fbh,02bh,0ebh,077h,05eh,076h,0dfh,0aeh,0bch,0adh,0aeh,0ddh,05dh,07eh,0dch	; 64da  ..+.w^v......]~.
	defb 0b6h,0bah,0bah,0bah,07dh,0f5h,074h,0edh,0fah,0eah,0eah,0fah,0d5h,0d5h,0d5h,0d5h	; 64ea  ....}.t.........
	defb 09fh,0bbh,0abh,0abh,057h,0d7h,05fh,04eh,0beh,0eeh,0aeh,0ach,05fh,0dfh,05dh,05bh	; 64fa  ....W._N...._.][
	defb 0bah,0bah,0bah,0b6h,074h,0fdh,061h,06dh,0eah,0ebh,0dbh,0cah,0d5h,0ddh,0b5h,0b5h	; 650a  ....t.am........
	defb 030h,070h,070h,030h,030h,070h,030h,070h,030h,070h,030h,030h,070h,070h,030h,030h	; 651a  0pp00p0p0p00pp00
	defb 0ffh,0bfh,0fbh,0ffh,0ffh,0ffh,0f7h,0feh,0afh,0feh,0feh,0ech,07fh,0ffh,0dfh,0fbh	; 652a  ................
	defb 0ffh,0bbh,07eh,0feh,0ffh,077h,077h,075h,0fbh,0ffh,0efh,0fah,0f5h,0fdh,0f5h,0cdh	; 653a  ..~..wwu........
	defb 0ffh,0bfh,0ffh,0ebh,0f7h,0ffh,077h,0dfh,09fh,0efh,0feh,0eeh,0ffh,07dh,05fh,05ch	; 654a  ......w......}_\
	defb 0ffh,0ffh,0bbh,0fah,07fh,0f5h,0f7h,075h,0feh,0feh,0eah,0eah,0f5h,0f7h,097h,0ddh	; 655a  .......u........
	defb 0bfh,0ffh,0bbh,0ebh,077h,0dfh,0f6h,0dfh,0afh,0feh,0edh,0aeh,0ffh,05dh,07eh,0fch	; 656a  ....w........]~.
	defb 0b7h,0bah,0bah,0bah,07dh,0ffh,074h,0edh,0feh,0eah,0eah,0fah,0d5h,0d7h,0d5h,0d5h	; 657a  ....}.t.........
	defb 09fh,0ffh,0fbh,0abh,057h,0f7h,07fh,04eh,0beh,0feh,0afh,0ech,05fh,0dfh,0fdh,0dbh	; 658a  ....W..N...._...
	defb 0bah,0bbh,0bfh,0b6h,077h,0fdh,065h,06dh,0eah,0ebh,0dbh,0cah,0d5h,0ddh,0b5h,0b5h	; 659a  ....w.em........
	defb 008h,048h,028h,068h,008h,028h,068h,070h,028h,068h,030h,030h,068h,070h,030h,030h	; 65aa  .H(h.(hp(h00hp00
	defb 0abh,009h,0ebh,0e3h,0d6h,05bh,056h,0c9h,0ach,0ach,07ch,0e6h,058h,059h,05dh,04dh	; 65ba  .....[V...|.XY]M
	defb 0b2h,0b2h,07fh,08bh,0fdh,061h,065h,05fh,0dah,0cah,0cfh,0feh,095h,095h,097h,0ebh	; 65ca  .....ae_........
	defb 01fh,0afh,03fh,054h,056h,0deh,0f7h,0a2h,09ch,08ch,0a9h,0f1h,058h,059h,0d3h,0bah	; 65da  ..?TV.......XY..
	defb 0b2h,0bfh,087h,0ddh,064h,0f5h,05bh,03ah,0c2h,0dbh,0f6h,0a9h,095h,096h,0dfh,053h	; 65ea  ....d.[:.......S
	defb 02bh,0deh,03fh,0dah,076h,074h,057h,0abh,0ach,048h,0aah,0d5h,0ddh,0a7h,015h,0e9h	; 65fa  +.?.vtW..H......
	defb 0b7h,09ah,0afh,0d2h,07fh,035h,017h,07dh,0deh,0aah,04ah,0aah,095h,05dh,057h,05ch	; 660a  .....5.}..J..]W\
	defb 01fh,090h,08dh,0b6h,057h,064h,003h,05ah,09ah,0bah,095h,0afh,05dh,054h,04ah,0deh	; 661a  ....Wd.Z....]TJ.
	defb 0bah,038h,0a1h,0bdh,075h,056h,00ah,0fbh,0fah,02dh,097h,0deh,0c0h,008h,049h,08dh	; 662a  .8..uV...-....I.
	defb 030h,070h,070h,060h,030h,070h,060h,060h,030h,060h,060h,060h,060h,060h,060h,060h	; 663a  0pp`0p``0```````
	defb 0ffh,0bfh,0fbh,0ffh,0ffh,0ffh,0f7h,0feh,0ffh,0feh,0feh,0ech,0ffh,0ffh,0ffh,0fbh	; 664a  ................
	defb 0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,077h,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0fdh,0ffh	; 665a  .......w........
	defb 0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0f7h,0dfh,0ffh,0ffh,0feh,0feh,0ffh,0ffh,0dfh,07ch	; 666a  ...............|
	defb 0ffh,0ffh,0fbh,0fah,07fh,0fdh,0ffh,075h,0feh,0feh,0eeh,0eah,0fdh,0f7h,0ffh,0ddh	; 667a  .......u........
	defb 0ffh,0ffh,0fbh,0fbh,0ffh,0ffh,0feh,0ffh,0bfh,0ffh,0fdh,0eeh,0ffh,05fh,07eh,0fch	; 668a  ............._~.
	defb 0b7h,0beh,0fah,0bah,0fdh,0ffh,0f4h,0edh,0feh,0fbh,0ebh,0fah,0fdh,0f7h,0d7h,0d5h	; 669a  ................
	defb 0bfh,0ffh,0ffh,0abh,0f7h,0ffh,0ffh,04eh,0ffh,0feh,0ffh,0ech,0ffh,0ffh,0edh,0dbh	; 66aa  .......N........
	defb 0beh,0fbh,0ffh,0b6h,0ffh,0fdh,0e5h,06dh,0ffh,0ebh,0dbh,0cah,0d7h,0ddh,0b5h,0b5h	; 66ba  .......m........
	defb 008h,048h,008h,048h,008h,008h,048h,048h,008h,048h,048h,028h,048h,048h,028h,028h	; 66ca  .H.H..HH.HH(HH((
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h	; 66da  ................
	defb 0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh	; 66ea  ................
	defb 0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh	; 66fa  ................
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh	; 670a  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh	; 671a  ................
	defb 0ffh,0efh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh	; 672a  ................
	defb 0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh	; 673a  ................
	defb 0efh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 674a  ................
	defb 078h,078h,078h,078h,078h,078h,078h,038h,078h,078h,038h,038h,078h,038h,038h,038h	; 675a  xxxxxxx8xx88x888
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 676a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 677a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 678a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 679a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 67aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 67ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 67ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 67da  ................
	defb 038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h,038h	; 67ea  8888888888888888
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 67fa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 680a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 681a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 682a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 683a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 684a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 685a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 686a  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,060h,060h,060h,060h,060h,060h,060h,060h	; 687a  xxxxxxxx````````

; ======================================================================
; CODIGO 0x688a..0x6b8a  (768 bytes)
; ======================================================================


pinta_la_carretera:		; Las casillas que se ven, en la copia de la memoria
	ld hl,(06b8bh)		;688a   ; la columna del corredor en el mapa
	ld a,(06b8eh)		;688d   ; la linea del corredor en el mapa
	ld h,a			;6890   ; la linea del corredor en el mapa, a H
	ld (06b98h),hl		;6891   ; guarda la esquina de la vista
	push hl			;6894   ; guarda HL, que saldra en DE
	ex de,hl			;6895   ; HL pasa a DE: la esquina de la vista
	ld hl,(06b8eh)		;6896   ; la linea del corredor en el mapa
	srl h		;6899   ; entre 2: la linea del corredor en el mapa
	rr l		;689b   ; la linea del corredor en el mapa, byte bajo: a la derecha, con el acarreo
	srl h		;689d   ; entre 2: la linea del corredor en el mapa
	rr l		;689f   ; la linea del corredor en el mapa, byte bajo: a la derecha, con el acarreo
	ld b,h			;68a1   ; la linea del corredor en el mapa, byte alto, a B
	ld c,l			;68a2   ; la linea del corredor en el mapa, byte bajo, a C
	add hl,hl			;68a3   ; la linea del corredor en el mapa x 2, y quedan 3
	add hl,hl			;68a4   ; la linea del corredor en el mapa x 2, y quedan 2
	add hl,hl			;68a5   ; la linea del corredor en el mapa x 2, y quedan 1
	add hl,hl			;68a6   ; la linea del corredor en el mapa x 2, y ya esta
	and a			;68a7   ; quita el acarreo antes de restar
	sbc hl,bc		;68a8   ; la linea del corredor en el mapa - BC
	ld bc,06d88h		;68aa
	add hl,bc			;68ad   ; la linea del corredor en el mapa + 450 filas de 15 bytes
	push hl			;68ae   ; guarda HL: hace falta para otra cosa (la columna del corredor en el mapa)
	ld a,(06b8bh)		;68af   ; la columna del corredor en el mapa
	srl a		;68b2   ; entre 4: la columna del corredor en el mapa
	srl a		;68b4   ; entre 4: la columna del corredor en el mapa
	exx			;68b6   ; cambia al otro juego de registros: la columna, byte alto
	ld b,a			;68b7   ; la columna del corredor en el mapa, a B
	ld a,(06b8ch)		;68b8   ; la columna, byte alto
	rrca			;68bb   ; los bits bajos, arriba: la columna, byte alto
	rrca			;68bc   ; los bits bajos, arriba: la columna, byte alto
	and 0c0h		;68bd   ; la columna, byte alto: solo los bits de 0xC0
	or b			;68bf   ; la columna, byte alto, junto con la columna del corredor en el mapa
	ld b,a			;68c0   ; la columna, byte alto, a B
	ld c,b			;68c1   ; la columna, byte alto, a C
	pop hl			;68c2   ; HL otra vez, como en 0x68AE
	pop de			;68c3   ; DE, con lo que habia en HL
	push hl			;68c4   ; guarda HL: se saca mas adelante, en otra parte
	exx			;68c5   ; vuelve a los de antes
	ex de,hl			;68c6   ; HL pasa a DE, y al reves
	ld a,h			;68c7
	cpl			;68c8
	and 003h		;68c9   ; A: solo los bits de 3
	inc a			;68cb
	ld c,a			;68cc
	ld a,h			;68cd
	and 003h		;68ce   ; A: solo los bits de 3
	add a,a			;68d0   ; de doble en doble, hasta por 32
	add a,a			;68d1   ; de doble en doble, hasta por 32
	add a,a			;68d2   ; de doble en doble, hasta por 32
	add a,a			;68d3   ; de doble en doble, hasta por 32
	add a,a			;68d4   ; de doble en doble, hasta por 32
	ld b,a			;68d5
	ld de,08b00h		;68d6
	call nz,fila_cortada_de_arriba		;68d9   ; la que solo se ve a medias
	ld iy,pinta_la_carretera_4		;68dc   ; la rutina: sigue en pinta_la_carretera
	exx			;68e0   ; cambia al otro juego de registros
	push de			;68e1   ; guarda DE, que saldra en HL
	exx			;68e2   ; vuelve a los de antes: 5 vueltas
	pop hl			;68e3   ; HL, con lo que habia en DE
	ld a,h			;68e4
	and 003h		;68e5   ; A: solo los bits de 3
	ld b,005h		;68e7   ; 5 vueltas
	jr z,pinta_la_carretera_1		;68e9   ; si: adelante, a 0x68EC
	dec b			;68eb   ; 5 vueltas - 1
pinta_la_carretera_1:
	ld a,l			;68ec
	and 003h		;68ed   ; A: solo los bits de 3
	ld c,006h		;68ef
	jr z,pinta_la_carretera_2		;68f1   ; si: adelante, a 0x68F4
	inc c			;68f3
pinta_la_carretera_2:
	push bc			;68f4   ; guarda BC mientras llama a busca_la_casilla
	exx			;68f5   ; cambia al otro juego de registros
	ld c,b			;68f6   ; 5 vueltas, a C
	push hl			;68f7   ; guarda HL mientras llama a busca_la_casilla
	exx			;68f8   ; vuelve a los de antes: HL, sus puntos, y IX, como se copia
	push de			;68f9   ; guarda DE, que saldra en HL
	ld b,c			;68fa   ; 5 vueltas, a B
pinta_la_carretera_3:
	push bc			;68fb   ; guarda BC mientras llama a busca_la_casilla
	call busca_la_casilla		;68fc   ; HL, sus puntos, y IX, como se copia
	ld bc,0001ch		;68ff
	ld a,004h		;6902
	jp (ix)		;6904
pinta_la_carretera_4:
	exx			;6906   ; cambia al otro juego de registros
	inc c			;6907
	exx			;6908   ; vuelve a los de antes
	pop bc			;6909   ; BC otra vez, como en 0x68FB
	djnz pinta_la_carretera_3		;690a   ; repite desde 0x68FB, B vueltas: HL, sus puntos, y IX, como se copia
	pop hl			;690c   ; HL, con lo que habia en DE
	ld bc,00400h		;690d   ; 1024: para sumarlo
	add hl,bc			;6910   ; HL + 1024
	ex de,hl			;6911   ; HL pasa a DE, y al reves
	exx			;6912   ; cambia al otro juego de registros
	pop hl			;6913   ; HL otra vez, como en 0x68F7
	push bc			;6914   ; guarda BC: hace falta para otra cosa
	ld bc,0000fh		;6915   ; 15: para sumarlo
	add hl,bc			;6918   ; HL + 15
	pop bc			;6919   ; BC otra vez, como en 0x6914
	exx			;691a   ; vuelve a los de antes
	pop bc			;691b   ; BC otra vez, como en 0x68F4
	djnz pinta_la_carretera_2		;691c   ; repite desde 0x68F4, B vueltas
	exx			;691e   ; cambia al otro juego de registros
	ld c,000h		;691f
	ld a,d			;6921   ; 1024, byte alto, a A
	exx			;6922   ; vuelve a los de antes: la que solo se ve a medias
	and 003h		;6923   ; 1024, byte alto: solo los bits de 3
	ld c,a			;6925   ; 1024, byte alto, a C
	ld b,000h		;6926
	call nz,fila_cortada_de_arriba		;6928   ; la que solo se ve a medias
	jp pon_los_colores		;692b   ; dieciseis por casilla, en la tabla de colores de la vista
fila_cortada_de_arriba:		; La que solo se ve a medias
	exx			;692e   ; cambia al otro juego de registros: la rutina: sigue en fila_cortada_de_arriba
	ld c,b			;692f
	exx			;6930   ; vuelve a los de antes: la rutina: sigue en fila_cortada_de_arriba
	ld iy,fila_cortada_de_arriba_2		;6931   ; la rutina: sigue en fila_cortada_de_arriba
	push de			;6935   ; guarda DE mientras llama a busca_la_casilla
	ld a,007h		;6936
fila_cortada_de_arriba_1:
	push af			;6938   ; guarda A y banderas mientras llama a busca_la_casilla
	push bc			;6939   ; guarda BC mientras llama a busca_la_casilla
	call busca_la_casilla		;693a   ; HL, sus puntos, y IX, como se copia
	ld a,c			;693d
	jp (ix)		;693e
fila_cortada_de_arriba_2:
	exx			;6940   ; cambia al otro juego de registros
	inc c			;6941
	exx			;6942   ; vuelve a los de antes
	pop bc			;6943   ; BC otra vez, como en 0x6939
	pop af			;6944   ; A y banderas otra vez, como en 0x6938
	dec a			;6945
	jp nz,fila_cortada_de_arriba_1		;6946   ; no: atras, a 0x6938: HL, sus puntos, y IX, como se copia
	pop de			;6949   ; DE otra vez, como en 0x6935
	ld a,c			;694a
	add a,a			;694b   ; de doble en doble, hasta por 32
	add a,a			;694c   ; de doble en doble, hasta por 32
	add a,a			;694d   ; de doble en doble, hasta por 32
	add a,a			;694e   ; de doble en doble, hasta por 32
	add a,a			;694f   ; de doble en doble, hasta por 32
	ld l,a			;6950
	ld h,000h		;6951   ; H a cero, para multiplicar solo L
	add hl,hl			;6953   ; HL x 2, y quedan 2
	add hl,hl			;6954   ; HL x 2, y quedan 1
	add hl,hl			;6955   ; HL x 2, y ya esta
	add hl,de			;6956   ; HL + DE
	ex de,hl			;6957   ; HL pasa a DE, y al reves
	exx			;6958   ; cambia al otro juego de registros
	push bc			;6959   ; guarda BC: hace falta para otra cosa
	ld bc,0000fh		;695a   ; 15: para sumarlo
	add hl,bc			;695d   ; HL + 15
	pop bc			;695e   ; BC otra vez, como en 0x6959
	exx			;695f   ; vuelve a los de antes
	ret			;6960   ; fin de fila_cortada_de_arriba
copia_una_casilla:		; 32 por 32 puntos
	push de			;6961   ; guarda DE: hace falta para otra cosa
	ex af,af'			;6962   ; guarda A en el otro juego
	ld a,l			;6963
	add a,b			;6964
	ld l,a			;6965
	ld a,h			;6966
	adc a,000h		;6967   ; A + 0, con el acarreo
	ld h,a			;6969
	ex af,af'			;696a   ; recupera el A guardado
	ld bc,0001ch		;696b
copia_una_casilla_1:
	ex af,af'			;696e   ; guarda A en el otro juego
	ld a,c			;696f
	ldi		;6970   ; copia un byte
	ldi		;6972   ; copia un byte
	ldi		;6974   ; copia un byte
	ldi		;6976   ; copia un byte
	ld c,a			;6978
	ex de,hl			;6979   ; HL pasa a DE, y al reves
	add hl,bc			;697a   ; HL + BC
	ex de,hl			;697b   ; HL pasa a DE, y al reves
	ldi		;697c   ; copia un byte
	ldi		;697e   ; copia un byte
	ldi		;6980   ; copia un byte
	ldi		;6982   ; copia un byte
	ld c,a			;6984
	ex de,hl			;6985   ; HL pasa a DE, y al reves
	add hl,bc			;6986   ; HL + BC
	ex de,hl			;6987   ; HL pasa a DE, y al reves
	ldi		;6988   ; copia un byte
	ldi		;698a   ; copia un byte
	ldi		;698c   ; copia un byte
	ldi		;698e   ; copia un byte
	ld c,a			;6990
	ex de,hl			;6991   ; HL pasa a DE, y al reves
	add hl,bc			;6992   ; HL + BC
	ex de,hl			;6993   ; HL pasa a DE, y al reves
	ldi		;6994   ; copia un byte
	ldi		;6996   ; copia un byte
	ldi		;6998   ; copia un byte
	ldi		;699a   ; copia un byte
	ld c,a			;699c
	ex de,hl			;699d   ; HL pasa a DE, y al reves
	add hl,bc			;699e   ; HL + BC
	ex de,hl			;699f   ; HL pasa a DE, y al reves
	ldi		;69a0   ; copia un byte
	ldi		;69a2   ; copia un byte
	ldi		;69a4   ; copia un byte
	ldi		;69a6   ; copia un byte
	ld c,a			;69a8
	ex de,hl			;69a9   ; HL pasa a DE, y al reves
	add hl,bc			;69aa   ; HL + BC
	ex de,hl			;69ab   ; HL pasa a DE, y al reves
	ldi		;69ac   ; copia un byte
	ldi		;69ae   ; copia un byte
	ldi		;69b0   ; copia un byte
	ldi		;69b2   ; copia un byte
	ld c,a			;69b4
	ex de,hl			;69b5   ; HL pasa a DE, y al reves
	add hl,bc			;69b6   ; HL + BC
	ex de,hl			;69b7   ; HL pasa a DE, y al reves
	ldi		;69b8   ; copia un byte
	ldi		;69ba   ; copia un byte
	ldi		;69bc   ; copia un byte
	ldi		;69be   ; copia un byte
	ld c,a			;69c0
	ex de,hl			;69c1   ; HL pasa a DE, y al reves
	add hl,bc			;69c2   ; HL + BC
	ex de,hl			;69c3   ; HL pasa a DE, y al reves
	ldi		;69c4   ; copia un byte
	ldi		;69c6   ; copia un byte
	ldi		;69c8   ; copia un byte
	ldi		;69ca   ; copia un byte
	ld c,a			;69cc
	ex de,hl			;69cd   ; HL pasa a DE, y al reves
	add hl,bc			;69ce   ; HL + BC
	ex de,hl			;69cf   ; HL pasa a DE, y al reves
	ex af,af'			;69d0   ; recupera el A guardado
	dec a			;69d1
	jr nz,copia_una_casilla_1		;69d2   ; no: atras, a 0x696E
	pop de			;69d4   ; DE otra vez, como en 0x6961
	inc de			;69d5   ; DE al byte siguiente, para la proxima
	inc de			;69d6   ; DE al byte siguiente, para la proxima
	inc de			;69d7   ; DE al byte siguiente, para la proxima
	inc de			;69d8   ; DE al byte siguiente, para la proxima
	jp (iy)		;69d9
copia_una_del_reves:		; De abajo arriba
	push bc			;69db   ; guarda BC: hace falta para otra cosa
	ld bc,0ffefh		;69dc   ; 17 menos, al sumarlo
	add hl,bc			;69df   ; HL + 17 menos, al sumarlo
	pop bc			;69e0   ; BC otra vez, como en 0x69DB
	inc de			;69e1   ; DE al byte siguiente, para la proxima
	inc de			;69e2   ; DE al byte siguiente, para la proxima
	inc de			;69e3   ; DE al byte siguiente, para la proxima
	push de			;69e4   ; guarda DE: hace falta para otra cosa
	ex af,af'			;69e5   ; guarda A en el otro juego
	ld a,l			;69e6   ; 17 menos, al sumarlo, byte bajo, a A
	and a			;69e7   ; mira si A es cero
	sbc a,b			;69e8
	ld l,a			;69e9
	ld a,h			;69ea
	sbc a,000h		;69eb   ; A - 0, con el acarreo
	ld h,a			;69ed
	ex af,af'			;69ee   ; recupera el A guardado
	ld bc,00024h		;69ef
copia_una_del_reves_1:
	ex af,af'			;69f2   ; guarda A en el otro juego
	ld a,c			;69f3
	ldd		;69f4
	ldd		;69f6
	ldd		;69f8
	ldd		;69fa
	ld c,a			;69fc
	ex de,hl			;69fd   ; HL pasa a DE, y al reves
	add hl,bc			;69fe   ; HL + BC
	ex de,hl			;69ff   ; HL pasa a DE, y al reves
	ldd		;6a00
	ldd		;6a02
	ldd		;6a04
	ldd		;6a06
	ld c,a			;6a08
	ex de,hl			;6a09   ; HL pasa a DE, y al reves
	add hl,bc			;6a0a   ; HL + BC
	ex de,hl			;6a0b   ; HL pasa a DE, y al reves
	ldd		;6a0c
	ldd		;6a0e
	ldd		;6a10
	ldd		;6a12
	ld c,a			;6a14
	ex de,hl			;6a15   ; HL pasa a DE, y al reves
	add hl,bc			;6a16   ; HL + BC
	ex de,hl			;6a17   ; HL pasa a DE, y al reves
	ldd		;6a18
	ldd		;6a1a
	ldd		;6a1c
	ldd		;6a1e
	ld c,a			;6a20
	ex de,hl			;6a21   ; HL pasa a DE, y al reves
	add hl,bc			;6a22   ; HL + BC
	ex de,hl			;6a23   ; HL pasa a DE, y al reves
	ldd		;6a24
	ldd		;6a26
	ldd		;6a28
	ldd		;6a2a
	ld c,a			;6a2c
	ex de,hl			;6a2d   ; HL pasa a DE, y al reves
	add hl,bc			;6a2e   ; HL + BC
	ex de,hl			;6a2f   ; HL pasa a DE, y al reves
	ldd		;6a30
	ldd		;6a32
	ldd		;6a34
	ldd		;6a36
	ld c,a			;6a38
	ex de,hl			;6a39   ; HL pasa a DE, y al reves
	add hl,bc			;6a3a   ; HL + BC
	ex de,hl			;6a3b   ; HL pasa a DE, y al reves
	ldd		;6a3c
	ldd		;6a3e
	ldd		;6a40
	ldd		;6a42
	ld c,a			;6a44
	ex de,hl			;6a45   ; HL pasa a DE, y al reves
	add hl,bc			;6a46   ; HL + BC
	ex de,hl			;6a47   ; HL pasa a DE, y al reves
	ldd		;6a48
	ldd		;6a4a
	ldd		;6a4c
	ldd		;6a4e
	ld c,a			;6a50
	ex de,hl			;6a51   ; HL pasa a DE, y al reves
	add hl,bc			;6a52   ; HL + BC
	ex de,hl			;6a53   ; HL pasa a DE, y al reves
	ex af,af'			;6a54   ; recupera el A guardado
	dec a			;6a55
	jp nz,copia_una_del_reves_1		;6a56   ; no: atras, a 0x69F2
	pop de			;6a59   ; DE otra vez, como en 0x69E4
	inc de			;6a5a   ; DE al byte siguiente, para la proxima
	jp (iy)		;6a5b
busca_la_casilla:		; HL, sus puntos, y IX, como se copia
	push bc			;6a5d   ; guarda BC: hace falta para otra cosa
	exx			;6a5e   ; cambia al otro juego de registros
	push hl			;6a5f   ; guarda HL: hace falta para otra cosa (si esta dentro del tunel)
	ld a,c			;6a60
	exx			;6a61   ; vuelve a los de antes: si esta dentro del tunel
	pop hl			;6a62   ; HL otra vez: si esta dentro del tunel
	push af			;6a63   ; guarda A y banderas: hace falta para otra cosa (si esta dentro del tunel)
	ld a,(06b9ah)		;6a64   ; si esta dentro del tunel
	and a			;6a67   ; es cero? (si esta dentro del tunel)
	ld b,000h		;6a68
	jr z,busca_la_casilla_1		;6a6a   ; si: adelante, a 0x6A6E
	ld b,046h		;6a6c
busca_la_casilla_1:
	pop af			;6a6e   ; A y banderas otra vez, como en 0x6A63
	sub (hl)			;6a6f
	jr c,busca_la_casilla_2		;6a70   ; si: adelante, a 0x6A7D: la rutina: 32 por 32 puntos
	cp 00eh		;6a72   ; 0x0E?
	jr nc,busca_la_casilla_2		;6a74   ; no: adelante, a 0x6A7D: la rutina: 32 por 32 puntos
	inc a			;6a76
	add a,l			;6a77   ; HL + A, sin tocar otros registros
	ld l,a			;6a78   ; L, ya sumado
	adc a,h			;6a79   ; el acarreo pasa a H
	sub l			;6a7a   ; sin contar L dos veces
	ld h,a			;6a7b   ; H, ya sumado: HL listo
	ld b,(hl)			;6a7c
busca_la_casilla_2:
	ld a,b			;6a7d
	and 07fh		;6a7e   ; A: solo los bits de 0x7F
	bit 7,b		;6a80   ; bit 7 de B?
	ld ix,copia_una_casilla		;6a82   ; la rutina: 32 por 32 puntos
	jr z,busca_la_casilla_3		;6a86   ; si: adelante, a 0x6A8D
	inc a			;6a88
	ld ix,copia_una_del_reves		;6a89   ; la rutina: de abajo arriba
busca_la_casilla_3:
	ld c,000h		;6a8d
	ld l,a			;6a8f
	srl a		;6a90   ; A: entre 2
	rr c		;6a92   ; C: a la derecha, con el acarreo
	ld b,a			;6a94
	ld a,l			;6a95
	add a,a			;6a96   ; de doble en doble, hasta por 2
	ld l,a			;6a97
	ld h,000h		;6a98   ; H a cero, para multiplicar solo L
	add hl,hl			;6a9a   ; HL x 2, y quedan 2
	add hl,hl			;6a9b   ; HL x 2, y quedan 1
	add hl,hl			;6a9c   ; HL x 2, y ya esta
	add hl,bc			;6a9d   ; HL + BC
	ld bc,0400ah		;6a9e
	add hl,bc			;6aa1   ; HL + setenta y dos
	pop bc			;6aa2   ; BC otra vez, como en 0x6A5D
	ret			;6aa3   ; fin de busca_la_casilla
pon_los_colores:		; Dieciseis por casilla, en la tabla de colores de la vista
	exx			;6aa4   ; cambia al otro juego de registros: dos bytes que nadie usa
	pop hl			;6aa5   ; saca HL, que se guardo antes de llegar aqui
	exx			;6aa6   ; vuelve a los de antes: dos bytes que nadie usa
	ld de,087e6h		;6aa7   ; dos bytes que nadie usa
	ld bc,00607h		;6aaa
pon_los_colores_1:
	push bc			;6aad   ; guarda BC: hace falta para otra cosa
	exx			;6aae   ; cambia al otro juego de registros
	ld c,b			;6aaf
	push hl			;6ab0   ; guarda HL: hace falta para otra cosa
	exx			;6ab1   ; vuelve a los de antes
	push de			;6ab2   ; guarda DE, que saldra en HL
	ld b,c			;6ab3
pon_los_colores_2:
	push bc			;6ab4   ; guarda BC: hace falta para otra cosa
	exx			;6ab5   ; cambia al otro juego de registros
	ld a,c			;6ab6
	sub (hl)			;6ab7
	push hl			;6ab8   ; guarda HL: hace falta para otra cosa (si esta dentro del tunel)
	exx			;6ab9   ; vuelve a los de antes: si esta dentro del tunel
	pop hl			;6aba   ; HL otra vez: si esta dentro del tunel
	push af			;6abb   ; guarda A y banderas: hace falta para otra cosa (si esta dentro del tunel)
	ld a,(06b9ah)		;6abc   ; si esta dentro del tunel
	and a			;6abf   ; es cero? (si esta dentro del tunel)
	ld b,000h		;6ac0
	jr z,pon_los_colores_3		;6ac2   ; si: adelante, a 0x6AC6
	ld b,046h		;6ac4
pon_los_colores_3:
	pop af			;6ac6   ; A y banderas otra vez, como en 0x6ABB
	jr c,pon_los_colores_4		;6ac7   ; si: adelante, a 0x6AD4
	cp 00eh		;6ac9   ; 0x0E?
	jr nc,pon_los_colores_4		;6acb   ; no: adelante, a 0x6AD4
	inc a			;6acd
	add a,l			;6ace   ; HL + A, sin tocar otros registros
	ld l,a			;6acf   ; L, ya sumado
	adc a,h			;6ad0   ; el acarreo pasa a H
	sub l			;6ad1   ; sin contar L dos veces
	ld h,a			;6ad2   ; H, ya sumado: HL listo
	ld b,(hl)			;6ad3
pon_los_colores_4:
	ld a,b			;6ad4
	ex af,af'			;6ad5   ; guarda A en el otro juego
	ld a,b			;6ad6
	and 07fh		;6ad7   ; A: solo los bits de 0x7F
	ld c,000h		;6ad9
	ld l,a			;6adb
	srl a		;6adc   ; A: entre 2
	rr c		;6ade   ; C: a la derecha, con el acarreo
	ld b,a			;6ae0
	ld a,l			;6ae1
	add a,a			;6ae2   ; de doble en doble, hasta por 2
	ld l,a			;6ae3
	ld h,000h		;6ae4   ; H a cero, para multiplicar solo L
	add hl,hl			;6ae6   ; HL x 2, y quedan 2
	add hl,hl			;6ae7   ; HL x 2, y quedan 1
	add hl,hl			;6ae8   ; HL x 2, y ya esta
	add hl,bc			;6ae9   ; HL + BC
	ex af,af'			;6aea   ; recupera el A guardado
	bit 7,a		;6aeb   ; bit 7 de A?
	jr z,pon_los_colores_5		;6aed   ; no: adelante, a 0x6B2F
	ld bc,04099h		;6aef   ; 16537: para sumarlo
	add hl,bc			;6af2   ; HL + 16537
	inc de			;6af3   ; DE al byte siguiente, para la proxima
	inc de			;6af4   ; DE al byte siguiente, para la proxima
	inc de			;6af5   ; DE al byte siguiente, para la proxima
	push de			;6af6   ; guarda DE: hace falta para otra cosa
	ld bc,00024h		;6af7
	ld a,c			;6afa
	ldd		;6afb
	ldd		;6afd
	ldd		;6aff
	ldd		;6b01
	ld c,a			;6b03
	ex de,hl			;6b04   ; HL pasa a DE, y al reves
	add hl,bc			;6b05   ; dos bytes que nadie usa + BC
	ex de,hl			;6b06   ; HL pasa a DE, y al reves
	ldd		;6b07
	ldd		;6b09
	ldd		;6b0b
	ldd		;6b0d
	ld c,a			;6b0f
	ex de,hl			;6b10   ; HL pasa a DE, y al reves
	add hl,bc			;6b11   ; dos bytes que nadie usa + BC
	ex de,hl			;6b12   ; HL pasa a DE, y al reves
	ldd		;6b13
	ldd		;6b15
	ldd		;6b17
	ldd		;6b19
	ld c,a			;6b1b
	ex de,hl			;6b1c   ; HL pasa a DE, y al reves
	add hl,bc			;6b1d   ; dos bytes que nadie usa + BC
	ex de,hl			;6b1e   ; HL pasa a DE, y al reves
	ldd		;6b1f
	ldd		;6b21
	ldd		;6b23
	ldd		;6b25
	ld c,a			;6b27
	ex de,hl			;6b28   ; HL pasa a DE, y al reves
	add hl,bc			;6b29   ; dos bytes que nadie usa + BC
	ex de,hl			;6b2a   ; HL pasa a DE, y al reves
	pop de			;6b2b   ; DE otra vez, como en 0x6AF6
	inc de			;6b2c   ; DE al byte siguiente, para la proxima
	jr pon_los_colores_6		;6b2d   ; adelante, a 0x6B6D
pon_los_colores_5:
	ld bc,0408ah		;6b2f   ; 16522: para sumarlo
	add hl,bc			;6b32   ; HL + 16522
	push de			;6b33   ; guarda DE: hace falta para otra cosa
	ld bc,0001ch		;6b34
	ld a,c			;6b37
	ldi		;6b38   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b3a   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b3c   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b3e   ; copia un byte de 16522 a dos bytes que nadie usa
	ld c,a			;6b40
	ex de,hl			;6b41   ; HL pasa a DE, y al reves
	add hl,bc			;6b42   ; dos bytes que nadie usa + BC
	ex de,hl			;6b43   ; HL pasa a DE, y al reves
	ldi		;6b44   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b46   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b48   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b4a   ; copia un byte de 16522 a dos bytes que nadie usa
	ld c,a			;6b4c
	ex de,hl			;6b4d   ; HL pasa a DE, y al reves
	add hl,bc			;6b4e   ; dos bytes que nadie usa + BC
	ex de,hl			;6b4f   ; HL pasa a DE, y al reves
	ldi		;6b50   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b52   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b54   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b56   ; copia un byte de 16522 a dos bytes que nadie usa
	ld c,a			;6b58
	ex de,hl			;6b59   ; HL pasa a DE, y al reves
	add hl,bc			;6b5a   ; dos bytes que nadie usa + BC
	ex de,hl			;6b5b   ; HL pasa a DE, y al reves
	ldi		;6b5c   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b5e   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b60   ; copia un byte de 16522 a dos bytes que nadie usa
	ldi		;6b62   ; copia un byte de 16522 a dos bytes que nadie usa
	ld c,a			;6b64
	ex de,hl			;6b65   ; HL pasa a DE, y al reves
	add hl,bc			;6b66   ; dos bytes que nadie usa + BC
	ex de,hl			;6b67   ; HL pasa a DE, y al reves
	pop de			;6b68   ; DE otra vez, como en 0x6B33
	inc de			;6b69   ; DE al byte siguiente, para la proxima
	inc de			;6b6a   ; DE al byte siguiente, para la proxima
	inc de			;6b6b   ; DE al byte siguiente, para la proxima
	inc de			;6b6c   ; DE al byte siguiente, para la proxima
pon_los_colores_6:
	exx			;6b6d   ; cambia al otro juego de registros
	inc c			;6b6e
	exx			;6b6f   ; vuelve a los de antes
	pop bc			;6b70   ; BC otra vez, como en 0x6AB4
	dec b			;6b71
	jp nz,pon_los_colores_2		;6b72   ; no: atras, a 0x6AB4
	pop hl			;6b75   ; HL, con lo que habia en DE
	ld bc,00080h		;6b76   ; 128: para sumarlo
	add hl,bc			;6b79   ; HL + 128
	ex de,hl			;6b7a   ; HL pasa a DE, y al reves
	exx			;6b7b   ; cambia al otro juego de registros
	pop hl			;6b7c   ; HL otra vez, como en 0x6AB0
	push bc			;6b7d   ; guarda BC: hace falta para otra cosa
	ld bc,0000fh		;6b7e   ; 15: para sumarlo
	add hl,bc			;6b81   ; HL + 15
	pop bc			;6b82   ; BC otra vez, como en 0x6B7D
	exx			;6b83   ; vuelve a los de antes
	pop bc			;6b84   ; BC otra vez, como en 0x6AAD
	dec b			;6b85
	jp nz,pon_los_colores_1		;6b86   ; no: atras, a 0x6AAD
	ret			;6b89   ; fin de pon_los_colores

; ----------------------------------------------------------------------
; DATOS sitio_en_el_mapa: La columna, la linea, el rumbo, lo mismo para lo que
;   se pinta, la esquina de la vista y si es el tunel
;   0x6b8a..0x6b9b  (17 bytes)
DATA_sitio_en_el_mapa:
	defb 000h,0b8h,004h,000h,000h,001h,000h,000h,000h,0b8h,004h,000h,000h,001h,000h,000h	; 6b8a  ................
	defb 000h	; 6b9a

; ======================================================================
; CODIGO 0x6b9b..0x6ba8  (13 bytes)
; ======================================================================


espera_a_la_pantalla:		; Avisa de que la vista esta hecha y espera a que la interrupcion la ensenie
	ld a,001h		;6b9b   ; 1, para si la vista esta hecha
	ld (06ba8h),a		;6b9d   ; guarda si la vista esta hecha
	ei			;6ba0   ; vuelven las interrupciones, y con ellas los relojes
espera_a_la_pantalla_1:
	ld a,(06ba8h)		;6ba1   ; si la vista esta hecha
	and a			;6ba4   ; es cero? (si la vista esta hecha)
	jr nz,espera_a_la_pantalla_1		;6ba5   ; no: atras, a 0x6BA1: si la vista esta hecha
	ret			;6ba7   ; fin de espera_a_la_pantalla

; ----------------------------------------------------------------------
; DATOS var_6BA8: Si la vista esta hecha
;   0x6ba8..0x6ba9  (1 bytes)
DATA_var_6BA8:
	defb 000h	; 6ba8

; ======================================================================
; CODIGO 0x6ba9..0x6d88  (479 bytes)
; ======================================================================


vista_a_la_vram:		; Tres tercios; el de abajo, solo la mitad
	call corredor_de_amarillo		;6ba9   ; nueve casillas de alrededor, si eran blancas
	ld hl,(06b98h)		;6bac   ; la esquina de la vista
	ld a,l			;6baf   ; la esquina de la vista, byte bajo, a A
	and 003h		;6bb0   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;6bb2   ; la esquina de la vista, byte bajo, a B
	ld a,h			;6bb3   ; la esquina de la vista, byte alto, a A
	and 003h		;6bb4   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;6bb6   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;6bb7   ; y otra vez por dos
	add a,a			;6bb8   ; y otra vez por dos
	add a,a			;6bb9   ; y otra vez por dos
	add a,a			;6bba   ; y otra vez por dos
	add a,b			;6bbb   ; y se le suma B, para llegar al sitio
	exx			;6bbc   ; cambia al otro juego de registros: dos bytes que nadie usa
	ld hl,087e6h		;6bbd   ; dos bytes que nadie usa
	add a,l			;6bc0   ; y se le suma L, para llegar al sitio
	ld l,a			;6bc1   ; sigue la cuenta del sitio en la tabla
	ld a,h			;6bc2
	adc a,000h		;6bc3   ; A + 0, con el acarreo
	ld h,a			;6bc5
	ld bc,001e0h		;6bc6
	exx			;6bc9   ; vuelve a los de antes
	ld a,b			;6bca
	ld hl,08b00h		;6bcb
	add a,l			;6bce
	ld l,a			;6bcf
	inc hl			;6bd0   ; HL al byte siguiente, para la proxima
	inc hl			;6bd1   ; HL al byte siguiente, para la proxima
	exx			;6bd2   ; cambia al otro juego de registros
	inc hl			;6bd3   ; HL al byte siguiente, para la proxima
	inc hl			;6bd4   ; HL al byte siguiente, para la proxima
	exx			;6bd5   ; vuelve a los de antes
	push hl			;6bd6   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;6bd7   ; cambia al otro juego de registros
	push hl			;6bd8   ; guarda HL mientras llama a una_columna_de_casillas
	ld de,02080h		;6bd9
	exx			;6bdc   ; vuelve a los de antes: ocho lineas de puntos y luego el color
	ld b,016h		;6bdd
	ld de,00080h		;6bdf
	call una_columna_de_casillas		;6be2   ; ocho lineas de puntos y luego el color
	exx			;6be5   ; cambia al otro juego de registros
	pop hl			;6be6   ; HL otra vez, como en 0x6BD8
	ld de,00100h		;6be7   ; 256: para sumarlo
	add hl,de			;6bea   ; HL + 256
	ld de,02880h		;6beb   ; 10368: para sumarlo
	exx			;6bee   ; vuelve a los de antes
	ld b,016h		;6bef
	pop hl			;6bf1   ; HL otra vez, como en 0x6BD6
	ld de,00800h		;6bf2   ; 2048: para sumarlo
	add hl,de			;6bf5   ; HL + 2048
	ld de,00880h		;6bf6
	push hl			;6bf9   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;6bfa   ; cambia al otro juego de registros: ocho lineas de puntos y luego el color
	push hl			;6bfb   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;6bfc   ; vuelve a los de antes: ocho lineas de puntos y luego el color
	call una_columna_de_casillas		;6bfd   ; ocho lineas de puntos y luego el color
	exx			;6c00   ; cambia al otro juego de registros
	pop hl			;6c01   ; HL otra vez, como en 0x6BFB
	ld de,00100h		;6c02   ; 256: para sumarlo
	add hl,de			;6c05   ; HL + 256
	ld de,03080h		;6c06   ; 12416: para sumarlo
	exx			;6c09   ; vuelve a los de antes
	ld b,016h		;6c0a
	pop hl			;6c0c   ; HL otra vez: las cuatro de abajo
	ld de,00800h		;6c0d   ; 2048: para sumarlo
	add hl,de			;6c10   ; HL + 2048
	ld de,01080h		;6c11
	call media_columna_de_casillas		;6c14   ; las cuatro de abajo
	ret			;6c17   ; fin de vista_a_la_vram
una_columna_de_casillas:		; Ocho lineas de puntos y luego el color
	push bc			;6c18   ; guarda BC: se saca mas adelante, en otra parte
	push de			;6c19   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;6c1a   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;6c1b   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;6c1c   ; HL, la direccion de la VRAM
	ex de,hl			;6c1f   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;6c20   ; 32: para sumarlo
	ld a,008h		;6c23
una_columna_de_casillas_1:
	ex af,af'			;6c25   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;6c26   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c27   ; a la VRAM
	add hl,bc			;6c29   ; HL + 32
	ld a,(hl)			;6c2a   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c2b   ; a la VRAM
	add hl,bc			;6c2d   ; 32 + 32
	ld a,(hl)			;6c2e   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c2f   ; a la VRAM
	add hl,bc			;6c31   ; 32 + 32
	ld a,(hl)			;6c32   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c33   ; a la VRAM
	add hl,bc			;6c35   ; 32 + 32
	ld a,(hl)			;6c36   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c37   ; a la VRAM
	add hl,bc			;6c39   ; 32 + 32
	ld a,(hl)			;6c3a   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c3b   ; a la VRAM
	add hl,bc			;6c3d   ; 32 + 32
	ld a,(hl)			;6c3e   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c3f   ; a la VRAM
	add hl,bc			;6c41   ; 32 + 32
	ld a,(hl)			;6c42   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c43   ; a la VRAM
	add hl,bc			;6c45   ; 32 + 32
	ex af,af'			;6c46   ; recupera el A guardado
	dec a			;6c47
	jp nz,una_columna_de_casillas_1		;6c48   ; no: atras, a 0x6C25: a la VRAM
	exx			;6c4b   ; cambia al otro juego de registros
	push de			;6c4c   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;6c4d   ; guarda HL: se saca mas adelante, en otra parte
	ld a,008h		;6c4e
	jp mira_si_cambia_el_color		;6c50   ; compara con lo que hay en la VRAM
cambia_el_color:		; Ocho lineas iguales
	ex de,hl			;6c53   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;6c54   ; HL, la direccion de la VRAM
	ex de,hl			;6c57   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;6c58   ; guarda A en el otro juego
	ld d,019h		;6c59
	ld bc,00020h		;6c5b   ; 32: para sumarlo
cambia_el_color_1:
	ex af,af'			;6c5e   ; recupera el A guardado
	ld e,(hl)			;6c5f
	add hl,bc			;6c60   ; HL + 32
	ld a,(de)			;6c61   ; lee el byte que toca: a la VRAM
	out (098h),a		;6c62   ; a la VRAM
	nop			;6c64
	nop			;6c65
	nop			;6c66
	out (098h),a		;6c67   ; a la VRAM
	nop			;6c69
	nop			;6c6a
	nop			;6c6b
	out (098h),a		;6c6c   ; a la VRAM
	nop			;6c6e
	nop			;6c6f
	nop			;6c70
	out (098h),a		;6c71   ; a la VRAM
	nop			;6c73
	nop			;6c74
	nop			;6c75
	out (098h),a		;6c76   ; a la VRAM
	nop			;6c78
	nop			;6c79
	nop			;6c7a
	out (098h),a		;6c7b   ; a la VRAM
	nop			;6c7d
	nop			;6c7e
	nop			;6c7f
	out (098h),a		;6c80   ; a la VRAM
	nop			;6c82
	nop			;6c83
	nop			;6c84
	out (098h),a		;6c85   ; a la VRAM
	nop			;6c87
	nop			;6c88
	nop			;6c89
	ex af,af'			;6c8a   ; guarda A en el otro juego
	dec a			;6c8b
	jp nz,cambia_el_color_1		;6c8c   ; no: atras, a 0x6C5E: a la VRAM
casilla_de_la_derecha:		; 64 bytes mas alla en la VRAM
	pop de			;6c8f   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;6c90   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;6c91   ; 64: para sumarlo
	add hl,bc			;6c94   ; HL + 64
	ex de,hl			;6c95   ; HL pasa a DE, y al reves
	inc hl			;6c96   ; HL al byte siguiente, para la proxima
	exx			;6c97   ; cambia al otro juego de registros
	pop de			;6c98   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;6c99   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;6c9a   ; 64: para sumarlo
	add hl,bc			;6c9d   ; HL + 64
	ex de,hl			;6c9e   ; HL pasa a DE, y al reves
	inc hl			;6c9f   ; HL al byte siguiente, para la proxima
	pop bc			;6ca0   ; saca BC, que se guardo antes de llegar aqui
	dec b			;6ca1
	jp nz,una_columna_de_casillas		;6ca2   ; no: ocho lineas de puntos y luego el color
	ret			;6ca5   ; fin de casilla_de_la_derecha
mira_si_cambia_el_color:		; Compara con lo que hay en la VRAM; ver la nota
	ld b,000h		;6ca6
mira_si_cambia_el_color_1:
	ex af,af'			;6ca8   ; guarda A en el otro juego: al VDP
	push hl			;6ca9   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;6caa   ; la direccion de la VRAM, byte bajo
	out (099h),a		;6cab   ; al VDP
	ld a,d			;6cad   ; la direccion de la VRAM, byte alto
	out (099h),a		;6cae   ; al VDP
	ld l,(hl)			;6cb0   ; el color que toca en esta casilla
	ld h,000h		;6cb1   ; aqui tendria que ir 0x19, la pagina de la tabla de colores: con 0 compara con la memoria vacia del principio
	push hl			;6cb3   ; HL pasa a HL
	pop hl			;6cb4   ; y ya esta en HL
	in a,(098h)		;6cb5   ; el color que tiene ahora en la VRAM
	cp (hl)			;6cb7   ; sale distinto casi siempre, y se vuelve a escribir todo
	jp nz,mira_si_cambia_el_color_2		;6cb8   ; no: adelante, a 0x6CCC
	ex de,hl			;6cbb   ; HL pasa a DE, y al reves
	ld c,008h		;6cbc
	add hl,bc			;6cbe   ; HL + BC
	ex de,hl			;6cbf   ; HL pasa a DE, y al reves
	pop hl			;6cc0   ; HL otra vez, como en 0x6CA9
	ld c,020h		;6cc1
	add hl,bc			;6cc3   ; HL + BC
	ex af,af'			;6cc4   ; recupera el A guardado
	dec a			;6cc5
	jp nz,mira_si_cambia_el_color_1		;6cc6   ; no: atras, a 0x6CA8: al VDP
	jp casilla_de_la_derecha		;6cc9   ; 64 bytes mas alla en la VRAM
mira_si_cambia_el_color_2:
	pop hl			;6ccc   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;6ccd   ; ocho lineas iguales
media_columna_de_casillas:		; Las cuatro de abajo
	push bc			;6cd0   ; guarda BC mientras llama a apunta_para_escribir
	push de			;6cd1   ; guarda DE, que saldra en HL
	push hl			;6cd2   ; guarda HL, que saldra en DE
	ex de,hl			;6cd3   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;6cd4   ; HL, la direccion de la VRAM
	ex de,hl			;6cd7   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;6cd8   ; 32: para sumarlo
	ld a,004h		;6cdb
media_columna_de_casillas_1:
	ex af,af'			;6cdd   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;6cde   ; lee el byte que toca: a la VRAM
	out (098h),a		;6cdf   ; a la VRAM
	add hl,bc			;6ce1   ; HL + 32
	ld a,(hl)			;6ce2   ; lee el byte que toca: a la VRAM
	out (098h),a		;6ce3   ; a la VRAM
	add hl,bc			;6ce5   ; 32 + 32
	ld a,(hl)			;6ce6   ; lee el byte que toca: a la VRAM
	out (098h),a		;6ce7   ; a la VRAM
	add hl,bc			;6ce9   ; 32 + 32
	ld a,(hl)			;6cea   ; lee el byte que toca: a la VRAM
	out (098h),a		;6ceb   ; a la VRAM
	add hl,bc			;6ced   ; 32 + 32
	ld a,(hl)			;6cee   ; lee el byte que toca: a la VRAM
	out (098h),a		;6cef   ; a la VRAM
	add hl,bc			;6cf1   ; 32 + 32
	ld a,(hl)			;6cf2   ; lee el byte que toca: a la VRAM
	out (098h),a		;6cf3   ; a la VRAM
	add hl,bc			;6cf5   ; 32 + 32
	ld a,(hl)			;6cf6   ; lee el byte que toca: a la VRAM
	out (098h),a		;6cf7   ; a la VRAM
	add hl,bc			;6cf9   ; 32 + 32
	ld a,(hl)			;6cfa   ; lee el byte que toca: a la VRAM
	out (098h),a		;6cfb   ; a la VRAM
	add hl,bc			;6cfd   ; 32 + 32
	ex af,af'			;6cfe   ; recupera el A guardado
	dec a			;6cff
	jp nz,media_columna_de_casillas_1		;6d00   ; no: atras, a 0x6CDD: a la VRAM
	exx			;6d03   ; cambia al otro juego de registros
	push de			;6d04   ; guarda DE, que saldra en HL
	push hl			;6d05   ; guarda HL, que saldra en DE
	ld a,004h		;6d06
	jp mira_si_cambia_el_color_abajo		;6d08   ; lo mismo para las cuatro de abajo
media_columna_de_casillas_2:
	ex de,hl			;6d0b   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;6d0c   ; HL, la direccion de la VRAM
	ex de,hl			;6d0f   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;6d10   ; guarda A en el otro juego
	ld d,019h		;6d11
	ld bc,00020h		;6d13   ; 32: para sumarlo
media_columna_de_casillas_3:
	ex af,af'			;6d16   ; recupera el A guardado
	ld e,(hl)			;6d17
	add hl,bc			;6d18   ; HL + 32
	ld a,(de)			;6d19   ; lee el byte que toca: a la VRAM
	out (098h),a		;6d1a   ; a la VRAM
	nop			;6d1c
	nop			;6d1d
	nop			;6d1e
	out (098h),a		;6d1f   ; a la VRAM
	nop			;6d21
	nop			;6d22
	nop			;6d23
	out (098h),a		;6d24   ; a la VRAM
	nop			;6d26
	nop			;6d27
	nop			;6d28
	out (098h),a		;6d29   ; a la VRAM
	nop			;6d2b
	nop			;6d2c
	nop			;6d2d
	out (098h),a		;6d2e   ; a la VRAM
	nop			;6d30
	nop			;6d31
	nop			;6d32
	out (098h),a		;6d33   ; a la VRAM
	nop			;6d35
	nop			;6d36
	nop			;6d37
	out (098h),a		;6d38   ; a la VRAM
	nop			;6d3a
	nop			;6d3b
	nop			;6d3c
	out (098h),a		;6d3d   ; a la VRAM
	nop			;6d3f
	nop			;6d40
	nop			;6d41
	ex af,af'			;6d42   ; guarda A en el otro juego
	dec a			;6d43
	jp nz,media_columna_de_casillas_3		;6d44   ; no: atras, a 0x6D16: a la VRAM
media_columna_de_casillas_4:
	pop de			;6d47   ; DE, con lo que habia en HL
	pop hl			;6d48   ; HL, con lo que habia en DE
	ld bc,00040h		;6d49   ; 64: para sumarlo
	add hl,bc			;6d4c   ; HL + 64
	ex de,hl			;6d4d   ; HL pasa a DE, y al reves
	inc hl			;6d4e   ; HL al byte siguiente, para la proxima
	exx			;6d4f   ; vuelve a los de antes
	pop de			;6d50   ; DE, con lo que habia en HL
	pop hl			;6d51   ; HL, con lo que habia en DE
	ld bc,00040h		;6d52   ; 64: para sumarlo
	add hl,bc			;6d55   ; HL + 64
	ex de,hl			;6d56   ; HL pasa a DE, y al reves
	inc hl			;6d57   ; HL al byte siguiente, para la proxima
	pop bc			;6d58   ; BC otra vez, como en 0x6CD0
	dec b			;6d59
	jp nz,media_columna_de_casillas		;6d5a   ; no: las cuatro de abajo
	ret			;6d5d   ; fin de media_columna_de_casillas
mira_si_cambia_el_color_abajo:		; Lo mismo para las cuatro de abajo
	ld b,000h		;6d5e
mira_si_cambia_el_color_abajo_1:
	ex af,af'			;6d60   ; guarda A en el otro juego: al VDP
	push hl			;6d61   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;6d62   ; la direccion de la VRAM, byte bajo
	out (099h),a		;6d63   ; al VDP
	ld a,d			;6d65   ; la direccion de la VRAM, byte alto
	out (099h),a		;6d66   ; al VDP
	ld l,(hl)			;6d68   ; el color que toca en esta casilla
	ld h,000h		;6d69   ; aqui tendria que ir 0x19, la pagina de la tabla de colores: con 0 compara con la memoria vacia del principio
	push hl			;6d6b   ; HL pasa a HL
	pop hl			;6d6c   ; y ya esta en HL
	in a,(098h)		;6d6d   ; el color que tiene ahora en la VRAM
	cp (hl)			;6d6f   ; sale distinto casi siempre, y se vuelve a escribir todo
	jp nz,mira_si_cambia_el_color_abajo_2		;6d70   ; no: adelante, a 0x6D84
	ex de,hl			;6d73   ; HL pasa a DE, y al reves
	ld c,008h		;6d74
	add hl,bc			;6d76   ; HL + BC
	ex de,hl			;6d77   ; HL pasa a DE, y al reves
	pop hl			;6d78   ; HL otra vez, como en 0x6D61
	ld c,020h		;6d79
	add hl,bc			;6d7b   ; HL + BC
	ex af,af'			;6d7c   ; recupera el A guardado
	dec a			;6d7d
	jp nz,mira_si_cambia_el_color_abajo_1		;6d7e   ; no: atras, a 0x6D60: al VDP
	jp media_columna_de_casillas_4		;6d81   ; atras, a 0x6D47
mira_si_cambia_el_color_abajo_2:
	pop hl			;6d84   ; saca HL, que se guardo antes de llegar aqui
	jp media_columna_de_casillas_2		;6d85   ; atras, a 0x6D0B: HL, la direccion de la VRAM

; ----------------------------------------------------------------------
; DATOS mapa: 450 filas de 15 bytes: la columna donde empieza y 14 casillas;
;   son tres vueltas iguales
;   0x6d88..0x87e6  (6750 bytes)
DATA_mapa:
	defb 047h,027h,007h,003h,003h,013h,014h,00ah,005h,00ah,000h,000h,000h,000h,000h,046h	; 6d88  G'.............F
	defb 027h,00ah,00eh,003h,003h,008h,00ah,00ah,00ah,00bh,000h,000h,000h,000h,045h,011h	; 6d98  '.............E.
	defb 009h,029h,003h,003h,003h,00fh,00ah,016h,015h,000h,000h,000h,000h,044h,01eh,011h	; 6da8  .)...........D..
	defb 007h,003h,003h,003h,004h,005h,030h,0a7h,0a8h,000h,000h,000h,044h,019h,011h,00eh	; 6db8  ......0.....D...
	defb 003h,003h,008h,009h,00bh,000h,01eh,000h,000h,000h,000h,044h,01eh,00dh,012h,003h	; 6dc8  ...........D....
	defb 003h,00fh,00ah,000h,01eh,000h,000h,000h,000h,000h,044h,01eh,011h,012h,003h,013h	; 6dd8  ..........D.....
	defb 014h,016h,08bh,01eh,01eh,000h,000h,000h,000h,044h,01eh,011h,003h,003h,013h,014h	; 6de8  .........D......
	defb 016h,00bh,000h,01eh,000h,000h,000h,000h,045h,011h,012h,003h,013h,014h,015h,01eh	; 6df8  ........E.......
	defb 01eh,01eh,000h,000h,000h,000h,000h,045h,00dh,012h,003h,013h,014h,015h,000h,01eh	; 6e08  .......E........
	defb 000h,000h,000h,000h,000h,000h,045h,00dh,012h,003h,013h,009h,00bh,01eh,01eh,000h	; 6e18  ......E.........
	defb 000h,000h,000h,000h,000h,045h,011h,012h,003h,003h,022h,01eh,01eh,01eh,01eh,000h	; 6e28  .....E....".....
	defb 000h,000h,000h,000h,045h,01eh,021h,003h,003h,020h,028h,019h,01eh,000h,000h,000h	; 6e38  ....E.!.. (.....
	defb 000h,000h,000h,045h,01eh,01fh,003h,0a3h,003h,01ch,028h,01eh,000h,000h,000h,000h	; 6e48  ...E......(.....
	defb 000h,000h,045h,01eh,019h,018h,003h,003h,003h,01ch,028h,000h,01eh,000h,000h,000h	; 6e58  ..E.......(.....
	defb 000h,045h,01eh,019h,019h,018h,003h,0a3h,003h,01ch,028h,01eh,01eh,000h,000h,000h	; 6e68  .E........(.....
	defb 046h,01eh,019h,01eh,01ah,003h,003h,003h,08fh,08bh,000h,000h,000h,000h,000h,048h	; 6e78  F..............H
	defb 01eh,01eh,021h,003h,003h,088h,015h,000h,000h,000h,000h,000h,000h,000h,047h,01eh	; 6e88  ..!...........G.
	defb 000h,01eh,01fh,003h,003h,013h,015h,01eh,000h,000h,000h,000h,000h,049h,01eh,00dh	; 6e98  .............I..
	defb 003h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,049h,01eh,011h,003h	; 6ea8  ............I...
	defb 01bh,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,049h,01eh,09fh,003h,003h	; 6eb8  ...........I....
	defb 013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,048h,01eh,01eh,0a1h,003h,003h	; 6ec8  ..........H.....
	defb 008h,009h,00bh,000h,000h,000h,000h,000h,000h,047h,01eh,006h,09ah,003h,023h,003h	; 6ed8  .........G....#.
	defb 00fh,00ah,08dh,000h,000h,000h,000h,000h,045h,01eh,000h,026h,002h,003h,003h,003h	; 6ee8  ........E..&....
	defb 004h,009h,00bh,019h,000h,000h,000h,044h,027h,02ah,02ah,029h,003h,023h,003h,004h	; 6ef8  .......D'**).#..
	defb 009h,00bh,01eh,000h,000h,000h,043h,011h,016h,010h,029h,003h,023h,003h,03eh,005h	; 6f08  ......C...).#.>.
	defb 00bh,01eh,01eh,01eh,000h,043h,02fh,02eh,029h,003h,023h,003h,03eh,02ch,00bh,000h	; 6f18  .....C/.).#.>,..
	defb 000h,000h,000h,000h,042h,02fh,02ch,02bh,003h,023h,003h,03eh,041h,043h,000h,000h	; 6f28  ....B/,+.#.>AC..
	defb 000h,000h,000h,041h,02fh,031h,02bh,003h,023h,003h,004h,03ch,043h,000h,000h,000h	; 6f38  ...A/1+.#..<C...
	defb 000h,000h,041h,086h,02bh,047h,047h,047h,004h,009h,00bh,01eh,019h,000h,000h,000h	; 6f48  ..A.+GGG........
	defb 000h,040h,024h,024h,025h,024h,01eh,019h,086h,0aah,01eh,000h,000h,000h,000h,000h	; 6f58  .@$$%$..........
	defb 040h,01eh,01eh,024h,01eh,019h,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,040h	; 6f68  @..$...........@
	defb 01eh,01eh,01eh,019h,01eh,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,040h,01eh	; 6f78  ..............@.
	defb 01eh,01eh,000h,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,03eh,003h,044h	; 6f88  .............>.D
	defb 042h,031h,02bh,003h,03dh,003h,045h,046h,046h,003h,003h,003h,03dh,046h,044h,042h	; 6f98  B1+.=.EFF...=FDB
	defb 031h,02bh,003h,03dh,003h,045h,046h,046h,046h,003h,003h,03ch,046h,044h,042h,031h	; 6fa8  1+.=.EFFF..<FDB1
	defb 02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,03bh,046h,044h,042h,041h,02bh	; 6fb8  +.=.EFFFF.;FDBA+
	defb 003h,03dh,003h,045h,046h,046h,046h,046h,003h,03ah,003h,044h,042h,031h,02bh,003h	; 6fc8  .=.EFFFF.:.DB1+.
	defb 03dh,003h,045h,046h,046h,046h,046h,003h,039h,003h,044h,042h,02ch,02bh,003h,03dh	; 6fd8  =.EFFFF.9.DB,+.=
	defb 003h,045h,046h,046h,046h,046h,003h,038h,003h,044h,042h,031h,02bh,003h,03dh,003h	; 6fe8  .EFFFF.8.DB1+.=.
	defb 045h,046h,046h,046h,046h,003h,037h,003h,044h,042h,041h,02bh,003h,03dh,003h,045h	; 6ff8  EFFFF.7.DBA+.=.E
	defb 046h,046h,046h,046h,003h,036h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h	; 7008  FFFF.6.DB1+.=.EF
	defb 046h,046h,046h,003h,035h,003h,044h,042h,02ch,02bh,003h,03dh,003h,045h,046h,046h	; 7018  FFF.5.DB,+.=.EFF
	defb 046h,046h,003h,034h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h	; 7028  FF.4.DB1+.=.EFFF
	defb 046h,003h,033h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h	; 7038  F.3.DB1+.=.EFFFF
	defb 003h,032h,003h,044h,042h,02ch,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h	; 7048  .2.DB,+.=.EFFFF.
	defb 031h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,030h	; 7058  1.DB1+.=.EFFFF.0
	defb 046h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,02fh,046h	; 7068  FDB1+.=.EFFFF./F
	defb 044h,042h,02ch,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,02eh,046h,044h	; 7078  DB,+.=.EFFFF..FD
	defb 042h,041h,02bh,003h,023h,003h,045h,046h,046h,003h,046h,003h,02dh,003h,044h,042h	; 7088  BA+.#.EFF.F.-.DB
	defb 041h,02bh,003h,023h,003h,045h,046h,046h,003h,003h,003h,000h,000h,000h,000h,000h	; 7098  A+.#.EFF........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 70a8  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,01eh,019h,01eh,01eh,01eh,000h	; 70b8  .........0......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,02eh,030h,019h,01eh,01eh,01eh,01eh,01eh	; 70c8  .........0......
	defb 000h,000h,000h,000h,000h,000h,000h,02fh,02fh,032h,033h,034h,035h,01eh,01eh,000h	; 70d8  .......//2345...
	defb 000h,000h,000h,000h,000h,000h,02eh,03ah,031h,036h,003h,003h,037h,08bh,01eh,000h	; 70e8  .......:16..7...
	defb 000h,000h,000h,000h,000h,02dh,02fh,03fh,041h,038h,003h,03dh,039h,015h,01eh,000h	; 70f8  .....-/?A8.=9...
	defb 000h,000h,000h,000h,02bh,01eh,02fh,02ch,040h,02bh,003h,023h,003h,004h,005h,02ah	; 7108  ....+./,@+.#...*
	defb 000h,000h,000h,02bh,02fh,03fh,02ch,003h,003h,023h,003h,004h,005h,010h,015h,000h	; 7118  ...+/?,..#......
	defb 000h,000h,02ah,03ah,02ch,040h,02bh,003h,003h,003h,004h,005h,010h,017h,01dh,000h	; 7128  ..*:,@+.........
	defb 000h,029h,03ah,03fh,02ch,003h,003h,023h,003h,004h,009h,00ah,00ah,00bh,000h,000h	; 7138  .):?,..#........
	defb 029h,03bh,040h,02bh,003h,003h,003h,004h,005h,00ah,00bh,000h,000h,000h,000h,029h	; 7148  );@+...........)
	defb 041h,003h,003h,023h,003h,004h,009h,010h,030h,000h,000h,000h,000h,000h,026h,026h	; 7158  A..#....0.....&&
	defb 028h,03ah,02bh,003h,003h,003h,004h,005h,010h,010h,000h,000h,000h,025h,026h,010h	; 7168  (:+..........%&.
	defb 010h,02bh,003h,023h,003h,03eh,02eh,010h,010h,00bh,000h,000h,025h,011h,010h,029h	; 7178  .+.#.>......%..)
	defb 003h,003h,003h,03eh,02ch,02ch,017h,00bh,000h,000h,000h,025h,011h,007h,003h,023h	; 7188  ...>,,.....%...#
	defb 003h,03eh,02ch,03fh,02ch,00bh,000h,000h,000h,000h,024h,01eh,00dh,00eh,003h,003h	; 7198  .>,?,.....$.....
	defb 008h,041h,041h,040h,041h,000h,000h,000h,000h,023h,01eh,01eh,00dh,012h,003h,003h	; 71a8  .AA@A....#......
	defb 00fh,08bh,081h,040h,041h,000h,000h,000h,023h,026h,01dh,00dh,012h,003h,013h,014h	; 71b8  ...@A...#&......
	defb 00ah,08bh,081h,000h,000h,000h,000h,023h,0a8h,024h,011h,012h,01bh,013h,014h,00ah	; 71c8  .......#.$......
	defb 00bh,01eh,000h,000h,000h,000h,022h,01eh,01eh,024h,011h,012h,003h,013h,016h,015h	; 71d8  ......"..$......
	defb 000h,000h,000h,000h,000h,023h,01eh,01eh,00dh,012h,01bh,013h,014h,08bh,000h,000h	; 71e8  .....#..........
	defb 000h,000h,000h,000h,024h,01eh,011h,012h,01bh,013h,010h,015h,000h,000h,000h,000h	; 71f8  ....$...........
	defb 000h,000h,000h,025h,00dh,012h,01bh,013h,016h,00bh,000h,000h,000h,000h,000h,000h	; 7208  ...%............
	defb 000h,000h,025h,011h,012h,01bh,013h,010h,015h,000h,000h,000h,000h,000h,000h,000h	; 7218  ..%.............
	defb 000h,025h,011h,012h,01bh,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,000h	; 7228  .%..............
	defb 025h,011h,012h,01bh,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,000h,025h	; 7238  %..............%
	defb 011h,012h,003h,003h,08fh,015h,000h,000h,000h,000h,000h,000h,000h,000h,026h,021h	; 7248  ..............&!
	defb 003h,003h,020h,085h,000h,000h,000h,000h,000h,000h,000h,000h,000h,025h,01eh,01fh	; 7258  .. ..........%..
	defb 003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,000h,025h,026h,01dh,01ah	; 7268  ............%&..
	defb 003h,003h,003h,01ch,010h,08bh,000h,000h,000h,000h,000h,024h,01eh,0a7h,0a8h,025h	; 7278  ...........$...%
	defb 018h,003h,0a3h,003h,01ch,015h,000h,000h,000h,000h,025h,01eh,024h,024h,024h,01ah	; 7288  ..........%.$$$.
	defb 003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,026h,01eh,01eh,01eh,024h,018h,003h	; 7298  .........&...$..
	defb 0a3h,003h,01ch,01dh,000h,000h,000h,000h,027h,027h,02ah,01dh,024h,018h,003h,0a3h	; 72a8  ........''*.$...
	defb 003h,01ch,01dh,01eh,000h,000h,000h,027h,0a8h,0a7h,09dh,024h,024h,018h,003h,0a3h	; 72b8  .......'...$$...
	defb 003h,01ch,01dh,01eh,01eh,000h,027h,01eh,01eh,024h,01eh,024h,025h,01ah,003h,0a3h	; 72c8  ......'..$.$%...
	defb 003h,01ch,01dh,000h,000h,029h,01eh,000h,01eh,024h,025h,018h,003h,0a3h,003h,01ch	; 72d8  .....)...$%.....
	defb 01dh,000h,01eh,01eh,02ch,01eh,024h,024h,01ah,003h,0a3h,003h,01ch,08bh,01eh,01eh	; 72e8  ....,.$$........
	defb 000h,000h,000h,02dh,01eh,024h,025h,018h,003h,0a3h,003h,01ch,01dh,01eh,01eh,000h	; 72f8  ...-.$%.........
	defb 000h,000h,02eh,01eh,01eh,024h,018h,003h,0a3h,003h,01ch,08bh,01eh,000h,000h,000h	; 7308  .....$..........
	defb 000h,02fh,01eh,024h,024h,018h,003h,0a3h,003h,01ch,028h,01eh,000h,000h,000h,000h	; 7318  ./.$$.....(.....
	defb 030h,01eh,01eh,024h,018h,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h,031h	; 7328  0..$...........1
	defb 01eh,024h,024h,01ah,003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h,032h,01eh	; 7338  .$$...........2.
	defb 01eh,024h,01ah,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,034h,01eh,024h	; 7348  .$...........4.$
	defb 018h,003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,034h,01eh,024h,024h	; 7358  ............4.$$
	defb 01ah,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,035h,01eh,01eh,024h,018h	; 7368  ...........5..$.
	defb 003h,003h,003h,08fh,08bh,000h,000h,000h,000h,000h,037h,01eh,024h,021h,003h,003h	; 7378  ..........7.$!..
	defb 088h,00ah,08bh,000h,000h,000h,000h,000h,000h,038h,01eh,01fh,003h,003h,013h,014h	; 7388  .........8......
	defb 015h,000h,000h,000h,000h,000h,000h,000h,039h,00dh,012h,003h,013h,014h,010h,000h	; 7398  ........9.......
	defb 000h,000h,000h,000h,000h,000h,000h,039h,011h,012h,003h,013h,014h,015h,000h,000h	; 73a8  .......9........
	defb 000h,000h,000h,000h,000h,000h,039h,01eh,012h,003h,013h,014h,015h,000h,000h,000h	; 73b8  ......9.........
	defb 000h,000h,000h,000h,000h,039h,011h,012h,003h,003h,08fh,015h,000h,000h,000h,000h	; 73c8  .....9..........
	defb 000h,000h,000h,000h,039h,01eh,021h,003h,003h,088h,016h,000h,000h,000h,000h,000h	; 73d8  ....9.!.........
	defb 000h,000h,000h,039h,01eh,01fh,003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h	; 73e8  ...9............
	defb 000h,000h,039h,01eh,01eh,01ah,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h	; 73f8  ..9.............
	defb 000h,03ah,01eh,019h,01ah,003h,003h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h	; 7408  .:..............
	defb 03bh,01eh,019h,018h,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,03ch	; 7418  ;..............<
	defb 01eh,01eh,018h,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h,03fh,01ah	; 7428  ..............?.
	defb 003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,000h,000h,03eh,01eh,01eh	; 7438  .............>..
	defb 018h,003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,03fh,01eh,01eh,01ah	; 7448  ............?...
	defb 003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h,040h,01eh,000h,018h,003h	; 7458  ...........@....
	defb 003h,003h,022h,000h,000h,000h,000h,000h,000h,000h,040h,01eh,01eh,01eh,021h,003h	; 7468  ..".......@...!.
	defb 003h,020h,08bh,000h,000h,000h,000h,000h,000h,041h,01eh,01eh,01fh,003h,003h,013h	; 7478  . .......A......
	defb 014h,015h,000h,000h,000h,000h,000h,000h,043h,019h,012h,003h,013h,014h,015h,000h	; 7488  ........C.......
	defb 000h,000h,000h,000h,000h,000h,000h,040h,019h,019h,000h,011h,012h,003h,013h,014h	; 7498  .......@........
	defb 015h,000h,000h,000h,000h,000h,040h,01eh,019h,019h,00dh,012h,003h,013h,00ah,015h	; 74a8  ......@.........
	defb 000h,000h,000h,000h,000h,040h,01eh,01eh,019h,006h,012h,003h,013h,016h,015h,000h	; 74b8  .....@..........
	defb 000h,000h,000h,000h,040h,01eh,024h,006h,007h,003h,003h,013h,014h,015h,000h,000h	; 74c8  ....@.$.........
	defb 000h,000h,000h,040h,01eh,027h,02dh,00eh,003h,003h,008h,03ch,00bh,000h,000h,000h	; 74d8  ...@.'-....<....
	defb 000h,000h,03dh,01eh,01eh,01eh,006h,02dh,02bh,003h,003h,003h,00fh,03ch,000h,000h	; 74e8  ..=....-+....<..
	defb 000h,03dh,01eh,01eh,019h,02fh,02bh,003h,023h,003h,03eh,03ch,03ch,000h,000h,000h	; 74f8  .=.../+.#.><<...
	defb 03ch,01eh,01eh,01eh,02fh,02bh,003h,023h,003h,03eh,02ch,03ch,02ch,000h,000h,03ch	; 7508  <.../+.#.>,<,..<
	defb 01eh,024h,02fh,02bh,003h,003h,003h,03eh,02ch,03fh,02ch,02ch,000h,000h,03ch,024h	; 7518  .$/+...>,?,,..<$
	defb 01eh,007h,003h,003h,003h,03eh,02ch,02ch,040h,041h,02ch,000h,000h,03ch,01eh,024h	; 7528  .....>,,@A,..<.$
	defb 00eh,003h,003h,008h,02ch,03fh,02ch,040h,041h,02ch,000h,000h,03ch,019h,00dh,012h	; 7538  ....,?,@A,..<...
	defb 003h,003h,00fh,03ch,040h,02ch,040h,041h,043h,000h,000h,03dh,011h,012h,003h,013h	; 7548  ...<@,@AC..=....
	defb 014h,005h,040h,02ch,040h,041h,01eh,000h,000h,000h,03ch,019h,00dh,012h,003h,013h	; 7558  ..@,@A....<.....
	defb 014h,015h,086h,041h,040h,041h,000h,000h,000h,03dh,011h,012h,003h,003h,08fh,0a8h	; 7568  ...A@A...=......
	defb 024h,081h,040h,043h,01eh,000h,000h,000h,03dh,019h,021h,003h,003h,088h,01dh,01eh	; 7578  $.@C....=.!.....
	defb 024h,024h,024h,01eh,000h,000h,000h,03dh,01eh,01fh,003h,003h,003h,084h,01dh,024h	; 7588  $$$....=.......$
	defb 01eh,01eh,01eh,000h,000h,000h,03dh,01eh,024h,01ah,003h,003h,003h,084h,01dh,024h	; 7598  ......=.$......$
	defb 01eh,01eh,000h,000h,000h,03dh,01eh,024h,025h,01ah,003h,003h,003h,084h,01dh,000h	; 75a8  .....=.$%.......
	defb 000h,000h,000h,000h,03eh,01eh,025h,025h,01ah,003h,003h,003h,084h,01dh,000h,000h	; 75b8  ....>.%%........
	defb 000h,000h,000h,03eh,01eh,019h,025h,025h,01ah,003h,003h,003h,01ch,028h,026h,028h	; 75c8  ...>..%%.....(&(
	defb 000h,000h,03fh,01eh,024h,01eh,024h,01ah,003h,003h,003h,01ch,009h,010h,08bh,000h	; 75d8  ..?.$.$.........
	defb 000h,03fh,019h,01eh,01eh,01eh,01eh,018h,003h,003h,003h,01ch,010h,010h,000h,000h	; 75e8  .?..............
	defb 042h,01eh,01eh,01eh,01ah,003h,003h,003h,01ch,015h,000h,000h,000h,000h,000h,044h	; 75f8  B..............D
	defb 01eh,024h,018h,003h,003h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h,044h,01eh	; 7608  .$............D.
	defb 027h,02ah,01ah,003h,003h,003h,022h,08bh,000h,000h,000h,000h,000h,044h,024h,0a6h	; 7618  '*...."......D$.
	defb 0a8h,025h,021h,003h,003h,020h,089h,028h,000h,000h,000h,000h,044h,01eh,01eh,024h	; 7628  .%!.. .(....D..$
	defb 025h,01fh,003h,003h,013h,014h,015h,000h,000h,000h,000h,046h,01eh,01eh,00dh,012h	; 7638  %..........F....
	defb 003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,047h,027h,007h,003h,003h,013h	; 7648  ..........G'....
	defb 014h,00ah,005h,00ah,000h,000h,000h,000h,000h,046h,027h,00ah,00eh,003h,003h,008h	; 7658  .........F'.....
	defb 00ah,00ah,00ah,00bh,000h,000h,000h,000h,045h,011h,009h,029h,003h,003h,003h,00fh	; 7668  ........E..)....
	defb 00ah,016h,015h,000h,000h,000h,000h,044h,01eh,011h,007h,003h,003h,003h,004h,005h	; 7678  .......D........
	defb 030h,0a7h,0a8h,000h,000h,000h,044h,019h,011h,00eh,003h,003h,008h,009h,00bh,000h	; 7688  0.....D.........
	defb 01eh,000h,000h,000h,000h,044h,01eh,00dh,012h,003h,003h,00fh,00ah,000h,01eh,000h	; 7698  .....D..........
	defb 000h,000h,000h,000h,044h,01eh,011h,012h,003h,013h,014h,016h,08bh,01eh,01eh,000h	; 76a8  ....D...........
	defb 000h,000h,000h,044h,01eh,011h,003h,003h,013h,014h,016h,00bh,000h,01eh,000h,000h	; 76b8  ...D............
	defb 000h,000h,045h,011h,012h,003h,013h,014h,015h,01eh,01eh,01eh,000h,000h,000h,000h	; 76c8  ..E.............
	defb 000h,045h,00dh,012h,003h,013h,014h,015h,000h,01eh,000h,000h,000h,000h,000h,000h	; 76d8  .E..............
	defb 045h,00dh,012h,003h,013h,009h,00bh,01eh,01eh,000h,000h,000h,000h,000h,000h,045h	; 76e8  E..............E
	defb 011h,012h,003h,003h,022h,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,045h,01eh	; 76f8  ....".........E.
	defb 021h,003h,003h,020h,028h,019h,01eh,000h,000h,000h,000h,000h,000h,045h,01eh,01fh	; 7708  !.. (........E..
	defb 003h,0a3h,003h,01ch,028h,01eh,000h,000h,000h,000h,000h,000h,045h,01eh,019h,018h	; 7718  ....(.......E...
	defb 003h,003h,003h,01ch,028h,000h,01eh,000h,000h,000h,000h,045h,01eh,019h,019h,018h	; 7728  ....(......E....
	defb 003h,0a3h,003h,01ch,028h,01eh,01eh,000h,000h,000h,046h,01eh,019h,01eh,01ah,003h	; 7738  ....(.....F.....
	defb 003h,003h,08fh,08bh,000h,000h,000h,000h,000h,048h,01eh,01eh,021h,003h,003h,088h	; 7748  .........H..!...
	defb 015h,000h,000h,000h,000h,000h,000h,000h,047h,01eh,000h,01eh,01fh,003h,003h,013h	; 7758  ........G.......
	defb 015h,01eh,000h,000h,000h,000h,000h,049h,01eh,00dh,003h,003h,013h,014h,015h,000h	; 7768  .......I........
	defb 000h,000h,000h,000h,000h,000h,049h,01eh,011h,003h,01bh,013h,014h,015h,000h,000h	; 7778  ......I.........
	defb 000h,000h,000h,000h,000h,049h,01eh,09fh,003h,003h,013h,014h,015h,000h,000h,000h	; 7788  .....I..........
	defb 000h,000h,000h,000h,048h,01eh,01eh,0a1h,003h,003h,008h,009h,00bh,000h,000h,000h	; 7798  ....H...........
	defb 000h,000h,000h,047h,01eh,006h,09ah,003h,023h,003h,00fh,00ah,08dh,000h,000h,000h	; 77a8  ...G....#.......
	defb 000h,000h,045h,01eh,000h,026h,002h,003h,003h,003h,004h,009h,00bh,019h,000h,000h	; 77b8  ..E..&..........
	defb 000h,044h,027h,02ah,02ah,029h,003h,023h,003h,004h,009h,00bh,01eh,000h,000h,000h	; 77c8  .D'**).#........
	defb 043h,011h,016h,010h,029h,003h,023h,003h,03eh,005h,00bh,01eh,01eh,01eh,000h,043h	; 77d8  C...).#.>......C
	defb 02fh,02eh,029h,003h,023h,003h,03eh,02ch,00bh,000h,000h,000h,000h,000h,042h,02fh	; 77e8  /.).#.>,......B/
	defb 02ch,02bh,003h,023h,003h,03eh,041h,043h,000h,000h,000h,000h,000h,041h,02fh,031h	; 77f8  ,+.#.>AC.....A/1
	defb 02bh,003h,023h,003h,004h,03ch,043h,000h,000h,000h,000h,000h,041h,086h,02bh,047h	; 7808  +.#..<C.....A.+G
	defb 047h,047h,004h,009h,00bh,01eh,019h,000h,000h,000h,000h,040h,024h,024h,025h,024h	; 7818  GG.........@$$%$
	defb 01eh,019h,086h,0aah,01eh,000h,000h,000h,000h,000h,040h,01eh,01eh,024h,01eh,019h	; 7828  ..........@..$..
	defb 01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,040h,01eh,01eh,01eh,019h,01eh,01eh	; 7838  .........@......
	defb 01eh,01eh,01eh,000h,000h,000h,000h,000h,040h,01eh,01eh,01eh,000h,01eh,01eh,01eh	; 7848  ........@.......
	defb 01eh,000h,000h,000h,000h,000h,000h,03eh,003h,044h,042h,031h,02bh,003h,03dh,003h	; 7858  .......>.DB1+.=.
	defb 045h,046h,046h,003h,003h,003h,03dh,046h,044h,042h,031h,02bh,003h,03dh,003h,045h	; 7868  EFF...=FDB1+.=.E
	defb 046h,046h,046h,003h,003h,03ch,046h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h	; 7878  FFF..<FDB1+.=.EF
	defb 046h,046h,046h,003h,03bh,046h,044h,042h,041h,02bh,003h,03dh,003h,045h,046h,046h	; 7888  FFF.;FDBA+.=.EFF
	defb 046h,046h,003h,03ah,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h	; 7898  FF.:.DB1+.=.EFFF
	defb 046h,003h,039h,003h,044h,042h,02ch,02bh,003h,03dh,003h,045h,046h,046h,046h,046h	; 78a8  F.9.DB,+.=.EFFFF
	defb 003h,038h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h	; 78b8  .8.DB1+.=.EFFFF.
	defb 037h,003h,044h,042h,041h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,036h	; 78c8  7.DBA+.=.EFFFF.6
	defb 003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,035h,003h	; 78d8  .DB1+.=.EFFFF.5.
	defb 044h,042h,02ch,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,034h,003h,044h	; 78e8  DB,+.=.EFFFF.4.D
	defb 042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,033h,003h,044h,042h	; 78f8  B1+.=.EFFFF.3.DB
	defb 031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,032h,003h,044h,042h,02ch	; 7908  1+.=.EFFFF.2.DB,
	defb 02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,031h,003h,044h,042h,031h,02bh	; 7918  +.=.EFFFF.1.DB1+
	defb 003h,03dh,003h,045h,046h,046h,046h,046h,003h,030h,046h,044h,042h,031h,02bh,003h	; 7928  .=.EFFFF.0FDB1+.
	defb 03dh,003h,045h,046h,046h,046h,046h,003h,02fh,046h,044h,042h,02ch,02bh,003h,03dh	; 7938  =.EFFFF./FDB,+.=
	defb 003h,045h,046h,046h,046h,046h,003h,02eh,046h,044h,042h,041h,02bh,003h,023h,003h	; 7948  .EFFFF..FDBA+.#.
	defb 045h,046h,046h,003h,046h,003h,02dh,003h,044h,042h,041h,02bh,003h,023h,003h,045h	; 7958  EFF.F.-.DBA+.#.E
	defb 046h,046h,003h,003h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7968  FF..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7978  ................
	defb 000h,000h,000h,030h,01eh,019h,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h	; 7988  ...0............
	defb 000h,000h,02eh,030h,019h,01eh,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h	; 7998  ...0............
	defb 000h,02fh,02fh,032h,033h,034h,035h,01eh,01eh,000h,000h,000h,000h,000h,000h,000h	; 79a8  .//2345.........
	defb 02eh,03ah,031h,036h,003h,003h,037h,08bh,01eh,000h,000h,000h,000h,000h,000h,02dh	; 79b8  .:16..7........-
	defb 02fh,03fh,041h,038h,003h,03dh,039h,015h,01eh,000h,000h,000h,000h,000h,02bh,01eh	; 79c8  /?A8.=9.......+.
	defb 02fh,02ch,040h,02bh,003h,023h,003h,004h,005h,02ah,000h,000h,000h,02bh,02fh,03fh	; 79d8  /,@+.#...*...+/?
	defb 02ch,003h,003h,023h,003h,004h,005h,010h,015h,000h,000h,000h,02ah,03ah,02ch,040h	; 79e8  ,..#........*:,@
	defb 02bh,003h,003h,003h,004h,005h,010h,017h,01dh,000h,000h,029h,03ah,03fh,02ch,003h	; 79f8  +..........):?,.
	defb 003h,023h,003h,004h,009h,00ah,00ah,00bh,000h,000h,029h,03bh,040h,02bh,003h,003h	; 7a08  .#........);@+..
	defb 003h,004h,005h,00ah,00bh,000h,000h,000h,000h,029h,041h,003h,003h,023h,003h,004h	; 7a18  .........)A..#..
	defb 009h,010h,030h,000h,000h,000h,000h,000h,026h,026h,028h,03ah,02bh,003h,003h,003h	; 7a28  ..0.....&&(:+...
	defb 004h,005h,010h,010h,000h,000h,000h,025h,026h,010h,010h,02bh,003h,023h,003h,03eh	; 7a38  .......%&..+.#.>
	defb 02eh,010h,010h,00bh,000h,000h,025h,011h,010h,029h,003h,003h,003h,03eh,02ch,02ch	; 7a48  ......%..)...>,,
	defb 017h,00bh,000h,000h,000h,025h,011h,007h,003h,023h,003h,03eh,02ch,03fh,02ch,00bh	; 7a58  .....%...#.>,?,.
	defb 000h,000h,000h,000h,024h,01eh,00dh,00eh,003h,003h,008h,041h,041h,040h,041h,000h	; 7a68  ....$......AA@A.
	defb 000h,000h,000h,023h,01eh,01eh,00dh,012h,003h,003h,00fh,08bh,081h,040h,041h,000h	; 7a78  ...#.........@A.
	defb 000h,000h,023h,026h,01dh,00dh,012h,003h,013h,014h,00ah,08bh,081h,000h,000h,000h	; 7a88  ..#&............
	defb 000h,023h,0a8h,024h,011h,012h,01bh,013h,014h,00ah,00bh,01eh,000h,000h,000h,000h	; 7a98  .#.$............
	defb 022h,01eh,01eh,024h,011h,012h,003h,013h,016h,015h,000h,000h,000h,000h,000h,023h	; 7aa8  "..$...........#
	defb 01eh,01eh,00dh,012h,01bh,013h,014h,08bh,000h,000h,000h,000h,000h,000h,024h,01eh	; 7ab8  ..............$.
	defb 011h,012h,01bh,013h,010h,015h,000h,000h,000h,000h,000h,000h,000h,025h,00dh,012h	; 7ac8  .............%..
	defb 01bh,013h,016h,00bh,000h,000h,000h,000h,000h,000h,000h,000h,025h,011h,012h,01bh	; 7ad8  ............%...
	defb 013h,010h,015h,000h,000h,000h,000h,000h,000h,000h,000h,025h,011h,012h,01bh,013h	; 7ae8  ...........%....
	defb 014h,015h,000h,000h,000h,000h,000h,000h,000h,000h,025h,011h,012h,01bh,013h,014h	; 7af8  ..........%.....
	defb 015h,000h,000h,000h,000h,000h,000h,000h,000h,025h,011h,012h,003h,003h,08fh,015h	; 7b08  .........%......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,026h,021h,003h,003h,020h,085h,000h,000h	; 7b18  ........&!.. ...
	defb 000h,000h,000h,000h,000h,000h,000h,025h,01eh,01fh,003h,0a3h,003h,01ch,08bh,000h	; 7b28  .......%........
	defb 000h,000h,000h,000h,000h,000h,025h,026h,01dh,01ah,003h,003h,003h,01ch,010h,08bh	; 7b38  ......%&........
	defb 000h,000h,000h,000h,000h,024h,01eh,0a7h,0a8h,025h,018h,003h,0a3h,003h,01ch,015h	; 7b48  .....$...%......
	defb 000h,000h,000h,000h,025h,01eh,024h,024h,024h,01ah,003h,0a3h,003h,01ch,01dh,000h	; 7b58  ....%.$$$.......
	defb 000h,000h,000h,026h,01eh,01eh,01eh,024h,018h,003h,0a3h,003h,01ch,01dh,000h,000h	; 7b68  ...&...$........
	defb 000h,000h,027h,027h,02ah,01dh,024h,018h,003h,0a3h,003h,01ch,01dh,01eh,000h,000h	; 7b78  ..''*.$.........
	defb 000h,027h,0a8h,0a7h,09dh,024h,024h,018h,003h,0a3h,003h,01ch,01dh,01eh,01eh,000h	; 7b88  .'...$$.........
	defb 027h,01eh,01eh,024h,01eh,024h,025h,01ah,003h,0a3h,003h,01ch,01dh,000h,000h,029h	; 7b98  '..$.$%........)
	defb 01eh,000h,01eh,024h,025h,018h,003h,0a3h,003h,01ch,01dh,000h,01eh,01eh,02ch,01eh	; 7ba8  ...$%.........,.
	defb 024h,024h,01ah,003h,0a3h,003h,01ch,08bh,01eh,01eh,000h,000h,000h,02dh,01eh,024h	; 7bb8  $$...........-.$
	defb 025h,018h,003h,0a3h,003h,01ch,01dh,01eh,01eh,000h,000h,000h,02eh,01eh,01eh,024h	; 7bc8  %..............$
	defb 018h,003h,0a3h,003h,01ch,08bh,01eh,000h,000h,000h,000h,02fh,01eh,024h,024h,018h	; 7bd8  .........../.$$.
	defb 003h,0a3h,003h,01ch,028h,01eh,000h,000h,000h,000h,030h,01eh,01eh,024h,018h,003h	; 7be8  ....(.....0..$..
	defb 0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h,031h,01eh,024h,024h,01ah,003h,003h	; 7bf8  .........1.$$...
	defb 003h,01ch,08bh,000h,000h,000h,000h,000h,032h,01eh,01eh,024h,01ah,003h,0a3h,003h	; 7c08  ........2..$....
	defb 01ch,08bh,000h,000h,000h,000h,000h,034h,01eh,024h,018h,003h,003h,003h,01ch,08bh	; 7c18  .......4.$......
	defb 000h,000h,000h,000h,000h,000h,034h,01eh,024h,024h,01ah,003h,0a3h,003h,01ch,08bh	; 7c28  ......4.$$......
	defb 000h,000h,000h,000h,000h,035h,01eh,01eh,024h,018h,003h,003h,003h,08fh,08bh,000h	; 7c38  .....5..$.......
	defb 000h,000h,000h,000h,037h,01eh,024h,021h,003h,003h,088h,00ah,08bh,000h,000h,000h	; 7c48  ....7.$!........
	defb 000h,000h,000h,038h,01eh,01fh,003h,003h,013h,014h,015h,000h,000h,000h,000h,000h	; 7c58  ...8............
	defb 000h,000h,039h,00dh,012h,003h,013h,014h,010h,000h,000h,000h,000h,000h,000h,000h	; 7c68  ..9.............
	defb 000h,039h,011h,012h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c78  .9..............
	defb 039h,01eh,012h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,000h,039h	; 7c88  9..............9
	defb 011h,012h,003h,003h,08fh,015h,000h,000h,000h,000h,000h,000h,000h,000h,039h,01eh	; 7c98  ..............9.
	defb 021h,003h,003h,088h,016h,000h,000h,000h,000h,000h,000h,000h,000h,039h,01eh,01fh	; 7ca8  !............9..
	defb 003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,000h,039h,01eh,01eh,01ah	; 7cb8  ............9...
	defb 003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h,03ah,01eh,019h,01ah,003h	; 7cc8  ...........:....
	defb 003h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h,03bh,01eh,019h,018h,003h,0a3h	; 7cd8  ..........;.....
	defb 003h,01ch,08bh,000h,000h,000h,000h,000h,000h,03ch,01eh,01eh,018h,003h,0a3h,003h	; 7ce8  .........<......
	defb 01ch,01dh,000h,000h,000h,000h,000h,000h,03fh,01ah,003h,0a3h,003h,01ch,08bh,000h	; 7cf8  ........?.......
	defb 000h,000h,000h,000h,000h,000h,000h,03eh,01eh,01eh,018h,003h,003h,003h,01ch,08bh	; 7d08  .......>........
	defb 000h,000h,000h,000h,000h,000h,03fh,01eh,01eh,01ah,003h,0a3h,003h,01ch,01dh,000h	; 7d18  ......?.........
	defb 000h,000h,000h,000h,000h,040h,01eh,000h,018h,003h,003h,003h,022h,000h,000h,000h	; 7d28  .....@......"...
	defb 000h,000h,000h,000h,040h,01eh,01eh,01eh,021h,003h,003h,020h,08bh,000h,000h,000h	; 7d38  ....@...!.. ....
	defb 000h,000h,000h,041h,01eh,01eh,01fh,003h,003h,013h,014h,015h,000h,000h,000h,000h	; 7d48  ...A............
	defb 000h,000h,043h,019h,012h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h	; 7d58  ..C.............
	defb 000h,040h,019h,019h,000h,011h,012h,003h,013h,014h,015h,000h,000h,000h,000h,000h	; 7d68  .@..............
	defb 040h,01eh,019h,019h,00dh,012h,003h,013h,00ah,015h,000h,000h,000h,000h,000h,040h	; 7d78  @..............@
	defb 01eh,01eh,019h,006h,012h,003h,013h,016h,015h,000h,000h,000h,000h,000h,040h,01eh	; 7d88  ..............@.
	defb 024h,006h,007h,003h,003h,013h,014h,015h,000h,000h,000h,000h,000h,040h,01eh,027h	; 7d98  $............@.'
	defb 02dh,00eh,003h,003h,008h,03ch,00bh,000h,000h,000h,000h,000h,03dh,01eh,01eh,01eh	; 7da8  -....<......=...
	defb 006h,02dh,02bh,003h,003h,003h,00fh,03ch,000h,000h,000h,03dh,01eh,01eh,019h,02fh	; 7db8  .-+....<...=.../
	defb 02bh,003h,023h,003h,03eh,03ch,03ch,000h,000h,000h,03ch,01eh,01eh,01eh,02fh,02bh	; 7dc8  +.#.><<...<.../+
	defb 003h,023h,003h,03eh,02ch,03ch,02ch,000h,000h,03ch,01eh,024h,02fh,02bh,003h,003h	; 7dd8  .#.>,<,..<.$/+..
	defb 003h,03eh,02ch,03fh,02ch,02ch,000h,000h,03ch,024h,01eh,007h,003h,003h,003h,03eh	; 7de8  .>,?,,..<$.....>
	defb 02ch,02ch,040h,041h,02ch,000h,000h,03ch,01eh,024h,00eh,003h,003h,008h,02ch,03fh	; 7df8  ,,@A,..<.$....,?
	defb 02ch,040h,041h,02ch,000h,000h,03ch,019h,00dh,012h,003h,003h,00fh,03ch,040h,02ch	; 7e08  ,@A,..<......<@,
	defb 040h,041h,043h,000h,000h,03dh,011h,012h,003h,013h,014h,005h,040h,02ch,040h,041h	; 7e18  @AC..=......@,@A
	defb 01eh,000h,000h,000h,03ch,019h,00dh,012h,003h,013h,014h,015h,086h,041h,040h,041h	; 7e28  ....<........A@A
	defb 000h,000h,000h,03dh,011h,012h,003h,003h,08fh,0a8h,024h,081h,040h,043h,01eh,000h	; 7e38  ...=......$.@C..
	defb 000h,000h,03dh,019h,021h,003h,003h,088h,01dh,01eh,024h,024h,024h,01eh,000h,000h	; 7e48  ..=.!.....$$$...
	defb 000h,03dh,01eh,01fh,003h,003h,003h,084h,01dh,024h,01eh,01eh,01eh,000h,000h,000h	; 7e58  .=.......$......
	defb 03dh,01eh,024h,01ah,003h,003h,003h,084h,01dh,024h,01eh,01eh,000h,000h,000h,03dh	; 7e68  =.$......$.....=
	defb 01eh,024h,025h,01ah,003h,003h,003h,084h,01dh,000h,000h,000h,000h,000h,03eh,01eh	; 7e78  .$%...........>.
	defb 025h,025h,01ah,003h,003h,003h,084h,01dh,000h,000h,000h,000h,000h,03eh,01eh,019h	; 7e88  %%...........>..
	defb 025h,025h,01ah,003h,003h,003h,01ch,028h,026h,028h,000h,000h,03fh,01eh,024h,01eh	; 7e98  %%.....(&(..?.$.
	defb 024h,01ah,003h,003h,003h,01ch,009h,010h,08bh,000h,000h,03fh,019h,01eh,01eh,01eh	; 7ea8  $..........?....
	defb 01eh,018h,003h,003h,003h,01ch,010h,010h,000h,000h,042h,01eh,01eh,01eh,01ah,003h	; 7eb8  ..........B.....
	defb 003h,003h,01ch,015h,000h,000h,000h,000h,000h,044h,01eh,024h,018h,003h,003h,003h	; 7ec8  .........D.$....
	defb 01ch,01dh,000h,000h,000h,000h,000h,000h,044h,01eh,027h,02ah,01ah,003h,003h,003h	; 7ed8  ........D.'*....
	defb 022h,08bh,000h,000h,000h,000h,000h,044h,024h,0a6h,0a8h,025h,021h,003h,003h,020h	; 7ee8  "......D$..%!.. 
	defb 089h,028h,000h,000h,000h,000h,044h,01eh,01eh,024h,025h,01fh,003h,003h,013h,014h	; 7ef8  .(....D..$%.....
	defb 015h,000h,000h,000h,000h,046h,01eh,01eh,00dh,012h,003h,013h,014h,015h,000h,000h	; 7f08  .....F..........
	defb 000h,000h,000h,000h,047h,027h,007h,003h,003h,013h,014h,00ah,005h,00ah,000h,000h	; 7f18  ....G'..........
	defb 000h,000h,000h,046h,027h,00ah,00eh,003h,003h,008h,00ah,00ah,00ah,00bh,000h,000h	; 7f28  ...F'...........
	defb 000h,000h,045h,011h,009h,029h,003h,003h,003h,00fh,00ah,016h,015h,000h,000h,000h	; 7f38  ..E..)..........
	defb 000h,044h,01eh,011h,007h,003h,003h,003h,004h,005h,030h,0a7h,0a8h,000h,000h,000h	; 7f48  .D........0.....
	defb 044h,019h,011h,00eh,003h,003h,008h,009h,00bh,000h,01eh,000h,000h,000h,000h,044h	; 7f58  D..............D
	defb 01eh,00dh,012h,003h,003h,00fh,00ah,000h,01eh,000h,000h,000h,000h,000h,044h,01eh	; 7f68  ..............D.
	defb 011h,012h,003h,013h,014h,016h,08bh,01eh,01eh,000h,000h,000h,000h,044h,01eh,011h	; 7f78  .............D..
	defb 003h,003h,013h,014h,016h,00bh,000h,01eh,000h,000h,000h,000h,045h,011h,012h,003h	; 7f88  ............E...
	defb 013h,014h,015h,01eh,01eh,01eh,000h,000h,000h,000h,000h,045h,00dh,012h,003h,013h	; 7f98  ...........E....
	defb 014h,015h,000h,01eh,000h,000h,000h,000h,000h,000h,045h,00dh,012h,003h,013h,009h	; 7fa8  ..........E.....
	defb 00bh,01eh,01eh,000h,000h,000h,000h,000h,000h,045h,011h,012h,003h,003h,022h,01eh	; 7fb8  .........E....".
	defb 01eh,01eh,01eh,000h,000h,000h,000h,000h,045h,01eh,021h,003h,003h,020h,028h,019h	; 7fc8  ........E.!.. (.
	defb 01eh,000h,000h,000h,000h,000h,000h,045h,01eh,01fh,003h,0a3h,003h,01ch,028h,01eh	; 7fd8  .......E......(.
	defb 000h,000h,000h,000h,000h,000h,045h,01eh,019h,018h,003h,003h,003h,01ch,028h,000h	; 7fe8  ......E.......(.
	defb 01eh,000h,000h,000h,000h,045h,01eh,019h,019h,018h,003h,0a3h,003h,01ch,028h,01eh	; 7ff8  .....E........(.
	defb 01eh,000h,000h,000h,046h,01eh,019h,01eh,01ah,003h,003h,003h,08fh,08bh,000h,000h	; 8008  ....F...........
	defb 000h,000h,000h,048h,01eh,01eh,021h,003h,003h,088h,015h,000h,000h,000h,000h,000h	; 8018  ...H..!.........
	defb 000h,000h,047h,01eh,000h,01eh,01fh,003h,003h,013h,015h,01eh,000h,000h,000h,000h	; 8028  ..G.............
	defb 000h,049h,01eh,00dh,003h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h	; 8038  .I..............
	defb 049h,01eh,011h,003h,01bh,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,049h	; 8048  I..............I
	defb 01eh,09fh,003h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,048h,01eh	; 8058  ..............H.
	defb 01eh,0a1h,003h,003h,008h,009h,00bh,000h,000h,000h,000h,000h,000h,047h,01eh,006h	; 8068  .............G..
	defb 09ah,003h,023h,003h,00fh,00ah,08dh,000h,000h,000h,000h,000h,045h,01eh,000h,026h	; 8078  ..#.........E..&
	defb 002h,003h,003h,003h,004h,009h,00bh,019h,000h,000h,000h,044h,027h,02ah,02ah,029h	; 8088  ...........D'**)
	defb 003h,023h,003h,004h,009h,00bh,01eh,000h,000h,000h,043h,011h,016h,010h,029h,003h	; 8098  .#........C...).
	defb 023h,003h,03eh,005h,00bh,01eh,01eh,01eh,000h,043h,02fh,02eh,029h,003h,023h,003h	; 80a8  #.>......C/.).#.
	defb 03eh,02ch,00bh,000h,000h,000h,000h,000h,042h,02fh,02ch,02bh,003h,023h,003h,03eh	; 80b8  >,......B/,+.#.>
	defb 041h,043h,000h,000h,000h,000h,000h,041h,02fh,031h,02bh,003h,023h,003h,004h,03ch	; 80c8  AC.....A/1+.#..<
	defb 043h,000h,000h,000h,000h,000h,041h,086h,02bh,047h,047h,047h,004h,009h,00bh,01eh	; 80d8  C.....A.+GGG....
	defb 019h,000h,000h,000h,000h,040h,024h,024h,025h,024h,01eh,019h,086h,0aah,01eh,000h	; 80e8  .....@$$%$......
	defb 000h,000h,000h,000h,040h,01eh,01eh,024h,01eh,019h,01eh,01eh,01eh,01eh,000h,000h	; 80f8  ....@..$........
	defb 000h,000h,000h,040h,01eh,01eh,01eh,019h,01eh,01eh,01eh,01eh,01eh,000h,000h,000h	; 8108  ...@............
	defb 000h,000h,040h,01eh,01eh,01eh,000h,01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h	; 8118  ..@.............
	defb 000h,03eh,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,003h,003h,003h	; 8128  .>.DB1+.=.EFF...
	defb 03dh,046h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,003h,003h,03ch	; 8138  =FDB1+.=.EFFF..<
	defb 046h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,03bh,046h	; 8148  FDB1+.=.EFFFF.;F
	defb 044h,042h,041h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,03ah,003h,044h	; 8158  DBA+.=.EFFFF.:.D
	defb 042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,039h,003h,044h,042h	; 8168  B1+.=.EFFFF.9.DB
	defb 02ch,02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,038h,003h,044h,042h,031h	; 8178  ,+.=.EFFFF.8.DB1
	defb 02bh,003h,03dh,003h,045h,046h,046h,046h,046h,003h,037h,003h,044h,042h,041h,02bh	; 8188  +.=.EFFFF.7.DBA+
	defb 003h,03dh,003h,045h,046h,046h,046h,046h,003h,036h,003h,044h,042h,031h,02bh,003h	; 8198  .=.EFFFF.6.DB1+.
	defb 03dh,003h,045h,046h,046h,046h,046h,003h,035h,003h,044h,042h,02ch,02bh,003h,03dh	; 81a8  =.EFFFF.5.DB,+.=
	defb 003h,045h,046h,046h,046h,046h,003h,034h,003h,044h,042h,031h,02bh,003h,03dh,003h	; 81b8  .EFFFF.4.DB1+.=.
	defb 045h,046h,046h,046h,046h,003h,033h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h	; 81c8  EFFFF.3.DB1+.=.E
	defb 046h,046h,046h,046h,003h,032h,003h,044h,042h,02ch,02bh,003h,03dh,003h,045h,046h	; 81d8  FFFF.2.DB,+.=.EF
	defb 046h,046h,046h,003h,031h,003h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h	; 81e8  FFF.1.DB1+.=.EFF
	defb 046h,046h,003h,030h,046h,044h,042h,031h,02bh,003h,03dh,003h,045h,046h,046h,046h	; 81f8  FF.0FDB1+.=.EFFF
	defb 046h,003h,02fh,046h,044h,042h,02ch,02bh,003h,03dh,003h,045h,046h,046h,046h,046h	; 8208  F./FDB,+.=.EFFFF
	defb 003h,02eh,046h,044h,042h,041h,02bh,003h,023h,003h,045h,046h,046h,003h,046h,003h	; 8218  ..FDBA+.#.EFF.F.
	defb 02dh,003h,044h,042h,041h,02bh,003h,023h,003h,045h,046h,046h,003h,003h,003h,000h	; 8228  -.DBA+.#.EFF....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8238  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,01eh,019h	; 8248  .............0..
	defb 01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,02eh,030h,019h,01eh	; 8258  .............0..
	defb 01eh,01eh,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,02fh,02fh,032h,033h,034h	; 8268  ...........//234
	defb 035h,01eh,01eh,000h,000h,000h,000h,000h,000h,000h,02eh,03ah,031h,036h,003h,003h	; 8278  5..........:16..
	defb 037h,08bh,01eh,000h,000h,000h,000h,000h,000h,02dh,02fh,03fh,041h,038h,003h,03dh	; 8288  7........-/?A8.=
	defb 039h,015h,01eh,000h,000h,000h,000h,000h,02bh,01eh,02fh,02ch,040h,02bh,003h,023h	; 8298  9.......+./,@+.#
	defb 003h,004h,005h,02ah,000h,000h,000h,02bh,02fh,03fh,02ch,003h,003h,023h,003h,004h	; 82a8  ...*...+/?,..#..
	defb 005h,010h,015h,000h,000h,000h,02ah,03ah,02ch,040h,02bh,003h,003h,003h,004h,005h	; 82b8  ......*:,@+.....
	defb 010h,017h,01dh,000h,000h,029h,03ah,03fh,02ch,003h,003h,023h,003h,004h,009h,00ah	; 82c8  .....):?,..#....
	defb 00ah,00bh,000h,000h,029h,03bh,040h,02bh,003h,003h,003h,004h,005h,00ah,00bh,000h	; 82d8  ....);@+........
	defb 000h,000h,000h,029h,041h,003h,003h,023h,003h,004h,009h,010h,030h,000h,000h,000h	; 82e8  ...)A..#....0...
	defb 000h,000h,026h,026h,028h,03ah,02bh,003h,003h,003h,004h,005h,010h,010h,000h,000h	; 82f8  ..&&(:+.........
	defb 000h,025h,026h,010h,010h,02bh,003h,023h,003h,03eh,02eh,010h,010h,00bh,000h,000h	; 8308  .%&..+.#.>......
	defb 025h,011h,010h,029h,003h,003h,003h,03eh,02ch,02ch,017h,00bh,000h,000h,000h,025h	; 8318  %..)...>,,.....%
	defb 011h,007h,003h,023h,003h,03eh,02ch,03fh,02ch,00bh,000h,000h,000h,000h,024h,01eh	; 8328  ...#.>,?,.....$.
	defb 00dh,00eh,003h,003h,008h,041h,041h,040h,041h,000h,000h,000h,000h,023h,01eh,01eh	; 8338  .....AA@A....#..
	defb 00dh,012h,003h,003h,00fh,08bh,081h,040h,041h,000h,000h,000h,023h,026h,01dh,00dh	; 8348  .......@A...#&..
	defb 012h,003h,013h,014h,00ah,08bh,081h,000h,000h,000h,000h,023h,0a8h,024h,011h,012h	; 8358  ...........#.$..
	defb 01bh,013h,014h,00ah,00bh,01eh,000h,000h,000h,000h,022h,01eh,01eh,024h,011h,012h	; 8368  .........."..$..
	defb 003h,013h,016h,015h,000h,000h,000h,000h,000h,023h,01eh,01eh,00dh,012h,01bh,013h	; 8378  .........#......
	defb 014h,08bh,000h,000h,000h,000h,000h,000h,024h,01eh,011h,012h,01bh,013h,010h,015h	; 8388  ........$.......
	defb 000h,000h,000h,000h,000h,000h,000h,025h,00dh,012h,01bh,013h,016h,00bh,000h,000h	; 8398  .......%........
	defb 000h,000h,000h,000h,000h,000h,025h,011h,012h,01bh,013h,010h,015h,000h,000h,000h	; 83a8  ......%.........
	defb 000h,000h,000h,000h,000h,025h,011h,012h,01bh,013h,014h,015h,000h,000h,000h,000h	; 83b8  .....%..........
	defb 000h,000h,000h,000h,025h,011h,012h,01bh,013h,014h,015h,000h,000h,000h,000h,000h	; 83c8  ....%...........
	defb 000h,000h,000h,025h,011h,012h,003h,003h,08fh,015h,000h,000h,000h,000h,000h,000h	; 83d8  ...%............
	defb 000h,000h,026h,021h,003h,003h,020h,085h,000h,000h,000h,000h,000h,000h,000h,000h	; 83e8  ..&!.. .........
	defb 000h,025h,01eh,01fh,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,000h	; 83f8  .%..............
	defb 025h,026h,01dh,01ah,003h,003h,003h,01ch,010h,08bh,000h,000h,000h,000h,000h,024h	; 8408  %&.............$
	defb 01eh,0a7h,0a8h,025h,018h,003h,0a3h,003h,01ch,015h,000h,000h,000h,000h,025h,01eh	; 8418  ...%..........%.
	defb 024h,024h,024h,01ah,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,026h,01eh,01eh	; 8428  $$$..........&..
	defb 01eh,024h,018h,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,027h,027h,02ah,01dh	; 8438  .$..........''*.
	defb 024h,018h,003h,0a3h,003h,01ch,01dh,01eh,000h,000h,000h,027h,0a8h,0a7h,09dh,024h	; 8448  $..........'...$
	defb 024h,018h,003h,0a3h,003h,01ch,01dh,01eh,01eh,000h,027h,01eh,01eh,024h,01eh,024h	; 8458  $.........'..$.$
	defb 025h,01ah,003h,0a3h,003h,01ch,01dh,000h,000h,029h,01eh,000h,01eh,024h,025h,018h	; 8468  %........)...$%.
	defb 003h,0a3h,003h,01ch,01dh,000h,01eh,01eh,02ch,01eh,024h,024h,01ah,003h,0a3h,003h	; 8478  ........,.$$....
	defb 01ch,08bh,01eh,01eh,000h,000h,000h,02dh,01eh,024h,025h,018h,003h,0a3h,003h,01ch	; 8488  .......-.$%.....
	defb 01dh,01eh,01eh,000h,000h,000h,02eh,01eh,01eh,024h,018h,003h,0a3h,003h,01ch,08bh	; 8498  .........$......
	defb 01eh,000h,000h,000h,000h,02fh,01eh,024h,024h,018h,003h,0a3h,003h,01ch,028h,01eh	; 84a8  ...../.$$.....(.
	defb 000h,000h,000h,000h,030h,01eh,01eh,024h,018h,003h,0a3h,003h,01ch,01dh,000h,000h	; 84b8  ....0..$........
	defb 000h,000h,000h,031h,01eh,024h,024h,01ah,003h,003h,003h,01ch,08bh,000h,000h,000h	; 84c8  ...1.$$.........
	defb 000h,000h,032h,01eh,01eh,024h,01ah,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h	; 84d8  ..2..$..........
	defb 000h,034h,01eh,024h,018h,003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h	; 84e8  .4.$............
	defb 034h,01eh,024h,024h,01ah,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,035h	; 84f8  4.$$...........5
	defb 01eh,01eh,024h,018h,003h,003h,003h,08fh,08bh,000h,000h,000h,000h,000h,037h,01eh	; 8508  ..$...........7.
	defb 024h,021h,003h,003h,088h,00ah,08bh,000h,000h,000h,000h,000h,000h,038h,01eh,01fh	; 8518  $!...........8..
	defb 003h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,039h,00dh,012h,003h	; 8528  ............9...
	defb 013h,014h,010h,000h,000h,000h,000h,000h,000h,000h,000h,039h,011h,012h,003h,013h	; 8538  ...........9....
	defb 014h,015h,000h,000h,000h,000h,000h,000h,000h,000h,039h,01eh,012h,003h,013h,014h	; 8548  ..........9.....
	defb 015h,000h,000h,000h,000h,000h,000h,000h,000h,039h,011h,012h,003h,003h,08fh,015h	; 8558  .........9......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,039h,01eh,021h,003h,003h,088h,016h,000h	; 8568  ........9.!.....
	defb 000h,000h,000h,000h,000h,000h,000h,039h,01eh,01fh,003h,003h,003h,01ch,08bh,000h	; 8578  .......9........
	defb 000h,000h,000h,000h,000h,000h,039h,01eh,01eh,01ah,003h,0a3h,003h,01ch,01dh,000h	; 8588  ......9.........
	defb 000h,000h,000h,000h,000h,03ah,01eh,019h,01ah,003h,003h,003h,01ch,01dh,000h,000h	; 8598  .....:..........
	defb 000h,000h,000h,000h,03bh,01eh,019h,018h,003h,0a3h,003h,01ch,08bh,000h,000h,000h	; 85a8  ....;...........
	defb 000h,000h,000h,03ch,01eh,01eh,018h,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h	; 85b8  ...<............
	defb 000h,000h,03fh,01ah,003h,0a3h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h,000h	; 85c8  ..?.............
	defb 000h,03eh,01eh,01eh,018h,003h,003h,003h,01ch,08bh,000h,000h,000h,000h,000h,000h	; 85d8  .>..............
	defb 03fh,01eh,01eh,01ah,003h,0a3h,003h,01ch,01dh,000h,000h,000h,000h,000h,000h,040h	; 85e8  ?..............@
	defb 01eh,000h,018h,003h,003h,003h,022h,000h,000h,000h,000h,000h,000h,000h,040h,01eh	; 85f8  ......".......@.
	defb 01eh,01eh,021h,003h,003h,020h,08bh,000h,000h,000h,000h,000h,000h,041h,01eh,01eh	; 8608  ..!.. .......A..
	defb 01fh,003h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h,043h,019h,012h,003h	; 8618  ............C...
	defb 013h,014h,015h,000h,000h,000h,000h,000h,000h,000h,000h,040h,019h,019h,000h,011h	; 8628  ...........@....
	defb 012h,003h,013h,014h,015h,000h,000h,000h,000h,000h,040h,01eh,019h,019h,00dh,012h	; 8638  ..........@.....
	defb 003h,013h,00ah,015h,000h,000h,000h,000h,000h,040h,01eh,01eh,019h,006h,012h,003h	; 8648  .........@......
	defb 013h,016h,015h,000h,000h,000h,000h,000h,040h,01eh,024h,006h,007h,003h,003h,013h	; 8658  ........@.$.....
	defb 014h,015h,000h,000h,000h,000h,000h,040h,01eh,027h,02dh,00eh,003h,003h,008h,03ch	; 8668  .......@.'-....<
	defb 00bh,000h,000h,000h,000h,000h,03dh,01eh,01eh,01eh,006h,02dh,02bh,003h,003h,003h	; 8678  ......=....-+...
	defb 00fh,03ch,000h,000h,000h,03dh,01eh,01eh,019h,02fh,02bh,003h,023h,003h,03eh,03ch	; 8688  .<...=.../+.#.><
	defb 03ch,000h,000h,000h,03ch,01eh,01eh,01eh,02fh,02bh,003h,023h,003h,03eh,02ch,03ch	; 8698  <...<.../+.#.>,<
	defb 02ch,000h,000h,03ch,01eh,024h,02fh,02bh,003h,003h,003h,03eh,02ch,03fh,02ch,02ch	; 86a8  ,..<.$/+...>,?,,
	defb 000h,000h,03ch,024h,01eh,007h,003h,003h,003h,03eh,02ch,02ch,040h,041h,02ch,000h	; 86b8  ..<$.....>,,@A,.
	defb 000h,03ch,01eh,024h,00eh,003h,003h,008h,02ch,03fh,02ch,040h,041h,02ch,000h,000h	; 86c8  .<.$....,?,@A,..
	defb 03ch,019h,00dh,012h,003h,003h,00fh,03ch,040h,02ch,040h,041h,043h,000h,000h,03dh	; 86d8  <......<@,@AC..=
	defb 011h,012h,003h,013h,014h,005h,040h,02ch,040h,041h,01eh,000h,000h,000h,03ch,019h	; 86e8  ......@,@A....<.
	defb 00dh,012h,003h,013h,014h,015h,086h,041h,040h,041h,000h,000h,000h,03dh,011h,012h	; 86f8  .......A@A...=..
	defb 003h,003h,08fh,0a8h,024h,081h,040h,043h,01eh,000h,000h,000h,03dh,019h,021h,003h	; 8708  ....$.@C....=.!.
	defb 003h,088h,01dh,01eh,024h,024h,024h,01eh,000h,000h,000h,03dh,01eh,01fh,003h,003h	; 8718  ....$$$....=....
	defb 003h,084h,01dh,024h,01eh,01eh,01eh,000h,000h,000h,03dh,01eh,024h,01ah,003h,003h	; 8728  ...$......=.$...
	defb 003h,084h,01dh,024h,01eh,01eh,000h,000h,000h,03dh,01eh,024h,025h,01ah,003h,003h	; 8738  ...$.....=.$%...
	defb 003h,084h,01dh,000h,000h,000h,000h,000h,03eh,01eh,025h,025h,01ah,003h,003h,003h	; 8748  ........>.%%....
	defb 084h,01dh,000h,000h,000h,000h,000h,03eh,01eh,019h,025h,025h,01ah,003h,003h,003h	; 8758  .......>..%%....
	defb 01ch,028h,026h,028h,000h,000h,03fh,01eh,024h,01eh,024h,01ah,003h,003h,003h,01ch	; 8768  .(&(..?.$.$.....
	defb 009h,010h,08bh,000h,000h,03fh,019h,01eh,01eh,01eh,01eh,018h,003h,003h,003h,01ch	; 8778  .....?..........
	defb 010h,010h,000h,000h,042h,01eh,01eh,01eh,01ah,003h,003h,003h,01ch,015h,000h,000h	; 8788  ....B...........
	defb 000h,000h,000h,044h,01eh,024h,018h,003h,003h,003h,01ch,01dh,000h,000h,000h,000h	; 8798  ...D.$..........
	defb 000h,000h,044h,01eh,027h,02ah,01ah,003h,003h,003h,022h,08bh,000h,000h,000h,000h	; 87a8  ..D.'*....".....
	defb 000h,044h,024h,0a6h,0a8h,025h,021h,003h,003h,020h,089h,028h,000h,000h,000h,000h	; 87b8  .D$..%!.. .(....
	defb 044h,01eh,01eh,024h,025h,01fh,003h,003h,013h,014h,015h,000h,000h,000h,000h,046h	; 87c8  D..$%..........F
	defb 01eh,01eh,00dh,012h,003h,013h,014h,015h,000h,000h,000h,000h,000h,000h	; 87d8  ..............

; ----------------------------------------------------------------------
; DATOS suelto_87E6: Dos bytes que nadie usa
;   0x87e6..0x87e8  (2 bytes)
DATA_suelto_87E6:
	defb 000h,000h	; 87e6
