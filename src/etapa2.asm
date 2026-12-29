; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - subida de puertos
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
	jp prepara_la_etapa		;1060   ; hace las tres copias corridas de la carretera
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
	cp 003h		;1097   ; el numero de etapa que se ha leido: 3?
	jr nz,lee_la_etapa		;1099   ; no: se ejecuta en 0xFF00
	ld ix,entra		;109b   ; los primeros 16 KB, encima del menu
	ld de,04000h		;109f
	ld a,0ffh		;10a2
	scf			;10a4   ; acarreo: lee_la_etapa dice que no
	call 00562h		;10a5   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,lee_la_etapa		;10a8   ; no: se ejecuta en 0xFF00
	ld de,03788h		;10aa   ; y lo que quede: cada etapa mide lo suyo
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
	ld (01746h),a		;10fa   ; guarda si los relojes estan en marcha
	ld a,0c3h		;10fd
	ld hl,interrupcion		;10ff   ; la rutina: los relojes, el pedaleo y la figura
	ld (00038h),a		;1102
	ld (00039h),hl		;1105
	im 1		;1108
	ei			;110a   ; vuelven las interrupciones, y con ellas los relojes
	ret			;110b   ; fin de pon_la_interrupcion
interrupcion:		; Los relojes, el pedaleo y la figura
	di			;110c   ; sin interrupciones mientras: al VDP
	push af			;110d   ; guarda A y banderas mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	in a,(099h)		;110e   ; al VDP
	and a			;1110   ; es cero? (al VDP)
	jp p,interrupcion_1		;1111   ; segun el signo, adelante
	push hl			;1114   ; guarda HL mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push de			;1115   ; guarda DE mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push bc			;1116   ; guarda BC mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	exx			;1117   ; cambia al otro juego de registros
	ex af,af'			;1118   ; guarda A en el otro juego
	push af			;1119   ; guarda A y banderas mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push hl			;111a   ; guarda HL mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push de			;111b   ; guarda DE mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push bc			;111c   ; guarda BC mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push ix		;111d   ; guarda IX mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	push iy		;111f   ; guarda IY mientras llama a cuenta_las_pedaladas y ensenia_si_toca
	call cuenta_las_pedaladas		;1121   ; cada vez que cambian izquierda o derecha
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
; DATOS hueco_114D: A cero
;   0x114d..0x114f  (2 bytes)
DATA_hueco_114D:
	defb 000h,000h	; 114d

; ======================================================================
; CODIGO 0x114f..0x1162  (19 bytes)
; ======================================================================


ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(01162h)		;114f   ; lo pone a 1 la vuelta de la carrera cuando acaba de pintar
	ld b,a			;1152   ; si la vista esta hecha, a B
	xor a			;1153   ; A a cero, para si la vista esta hecha
	ld (01162h),a		;1154   ; guarda si la vista esta hecha
	inc a			;1157
	cp b			;1158   ; A, contra si la vista esta hecha
	jr nz,ensenia_si_toca_1		;1159   ; no: adelante, a 0x1161
	call ensenia_la_subida		;115b   ; el ciclista, el cronometro si toca, y la vista a la VRAM
	xor a			;115e   ; A a cero, y sin acarreo
	out (0ffh),a		;115f   ; un puerto que aqui no es nada: en el Spectrum, 0xFE es el borde
ensenia_si_toca_1:
	ret			;1161   ; fin de ensenia_si_toca

; ----------------------------------------------------------------------
; DATOS var_1162: Si la vista esta hecha
;   0x1162..0x1163  (1 bytes)
DATA_var_1162:
	defb 000h	; 1162

; ======================================================================
; CODIGO 0x1163..0x128d  (298 bytes)
; ======================================================================


ensenia_si_toca_2:
	inc l			;1163
	ld a,l			;1164
	and 03fh		;1165   ; A: solo los bits de 0x3F
	ret nz			;1167   ; sale de ensenia_si_toca si no es cero
	ld a,l			;1168
	sub 040h		;1169   ; A - 0x40
	ld l,a			;116b
	ld a,h			;116c
	add a,008h		;116d   ; A + 8
	ld h,a			;116f
	ret			;1170   ; fin de ensenia_si_toca
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;1171   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;1172
	and 0f8h		;1173   ; A: solo los bits de 0xF8
	ld l,a			;1175
	ld h,000h		;1176   ; H a cero, para multiplicar solo L
	add hl,hl			;1178   ; HL x 2, y quedan 2
	add hl,hl			;1179   ; HL x 2, y quedan 1
	add hl,hl			;117a   ; HL x 2, y ya esta
	ld a,b			;117b
	and 03fh		;117c   ; A: solo los bits de 0x3F
	or l			;117e
	ld l,a			;117f
	ld a,b			;1180
	and 0c0h		;1181   ; A: solo los bits de 0xC0
	rrca			;1183   ; A: gira a la derecha
	rrca			;1184   ; A: gira a la derecha
	rrca			;1185   ; A: gira a la derecha
	or h			;1186   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1187
	pop af			;1188   ; A y banderas otra vez, como en 0x1171
	ret			;1189   ; fin de casilla_a_vram
sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia, de 32 bytes por linea
	ld h,b			;118a
	ld a,c			;118b
	srl h		;118c   ; H: entre 2
	rra			;118e   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;118f   ; H: entre 2
	rra			;1191   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;1192   ; H: entre 2
	rra			;1194   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;1195
	ld a,h			;1196
	add a,09ch		;1197   ; A + 0x9C
	ld h,a			;1199
	ret			;119a   ; fin de sitio_en_la_vista
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	di			;119b   ; sin interrupciones mientras: de la linea B y la columna C, en puntos, a HL
	push hl			;119c   ; guarda HL, que saldra en DE
	call casilla_a_vram		;119d   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;11a0
	ld c,e			;11a1
	add a,a			;11a2   ; de doble en doble, hasta por 8
	add a,a			;11a3   ; de doble en doble, hasta por 8
	add a,a			;11a4   ; de doble en doble, hasta por 8
	ld b,a			;11a5
	pop de			;11a6   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;11a7   ; guarda BC mientras llama a un_byte_a_vram
	push hl			;11a8   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;11a9   ; 0 vueltas
ensenia_un_dibujo_2:
	push bc			;11ab   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;11ac   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;11ad   ; A, en HL
	ld c,040h		;11b0
	add hl,bc			;11b2   ; HL + BC
	inc de			;11b3   ; DE al byte siguiente, para la proxima
	pop bc			;11b4   ; BC otra vez, como en 0x11AB
	dec c			;11b5
	jp nz,ensenia_un_dibujo_2		;11b6   ; no: atras, a 0x11AB: A, en HL
	pop hl			;11b9   ; HL otra vez, como en 0x11A8
	call ensenia_si_toca_2		;11ba   ; atras, a 0x1163
	pop bc			;11bd   ; BC otra vez, como en 0x11A7
	djnz ensenia_un_dibujo_1		;11be   ; repite desde 0x11A7, B vueltas: 0 vueltas
	ret			;11c0   ; fin de ensenia_un_dibujo
escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;11c1   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;11c4   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
escribe_en_grande_1:
	ld a,(ix+000h)		;11c5   ; la cifra, o el final
	inc ix		;11c8   ; IX al byte siguiente
	cp 0ffh		;11ca   ; es 0xFF? (la cifra, o el final)
	ret z			;11cc   ; sale de escribe_en_grande si es igual (la cifra, o el final)
	push de			;11cd   ; guarda DE, que saldra en HL
	ld l,a			;11ce   ; la cifra, o el final, a L
	ld h,000h		;11cf   ; H a cero, para multiplicar solo L
	ld bc,013bdh		;11d1
	sub 010h		;11d4   ; la cifra, o el final - 0x10
	ld l,a			;11d6   ; la cifra, o el final, a L
	add hl,hl			;11d7   ; HL x 2, y quedan 3
	add hl,hl			;11d8   ; HL x 2, y quedan 2
	add hl,hl			;11d9   ; HL x 2, y quedan 1
	add hl,hl			;11da   ; HL x 2, y ya esta
	dec h			;11db   ; H a cero, para multiplicar solo L - 1
	dec h			;11dc   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;11dd   ; HL + del 0 al 9 y los dos puntos, de 8 por 16
	ld bc,00010h		;11de
	call copia_a_vram		;11e1   ; BC bytes de HL a DE
	pop hl			;11e4   ; HL, con lo que habia en DE
	ld bc,00040h		;11e5   ; 64: para sumarlo
	add hl,bc			;11e8   ; HL + 64
	ex de,hl			;11e9   ; HL pasa a DE, y al reves
	jr escribe_en_grande_1		;11ea   ; atras, a 0x11C5: la cifra, o el final
mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;11ec   ; el mando, 0 teclado y 1 joystick
	and a			;11ef   ; es cero? (el mando, 0 teclado y 1 joystick)
	jr z,mira_el_teclado		;11f0   ; si: las cinco teclas elegidas
	jp mira_el_joystick		;11f2   ; el registro 14 del PSG, con los bits en el mismo orden que las teclas
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;11f5
	ld e,000h		;11f9
	ld b,005h		;11fb   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;11fd   ; Z si esta pulsada
	jr nz,mira_las_cinco_1		;1200   ; no: adelante, a 0x1208
	scf			;1202   ; acarreo: mira_las_cinco dice que no
	rl e		;1203   ; E: a la izquierda, con el acarreo
	jp mira_las_cinco_2		;1205   ; adelante, a 0x120B: Z si esta pulsada
mira_las_cinco_1:
	and a			;1208   ; mira si A es cero
	rl e		;1209   ; E: a la izquierda, con el acarreo
mira_las_cinco_2:
	inc ix		;120b   ; IX al byte siguiente
	inc ix		;120d   ; IX al byte siguiente
	djnz mira_las_cinco		;120f   ; repite desde 0x11FD, 5 vueltas: Z si esta pulsada
mira_la_pausa:		; La sexta tecla
	ld ix,0100ch		;1211
	call mira_una_tecla		;1215   ; Z si esta pulsada
	jr nz,mira_la_pausa_1		;1218   ; no: adelante, a 0x121C
	set 5,e		;121a   ; pone el bit 5 de E
mira_la_pausa_1:
	ld a,e			;121c
	ret			;121d   ; fin de mira_la_pausa
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;121e   ; la fila de la tecla
	out (0aah),a		;1221   ; que fila del teclado
	in a,(0a9h)		;1223   ; la fila del teclado
	and (ix+001h)		;1225   ; el bit de la tecla
	ret			;1228   ; fin de mira_una_tecla
mira_el_joystick:		; El registro 14 del PSG, con los bits en el mismo orden que las teclas
	ld a,007h		;1229
	out (0a0h),a		;122b   ; elige el registro del PSG
	in a,(0a2h)		;122d   ; lee del PSG
	or 0c0h		;122f   ; los dos bits altos a uno: el conector, de salida
	push af			;1231   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1232
	out (0a0h),a		;1234   ; elige el registro del PSG
	pop af			;1236   ; A y banderas otra vez: su valor
	out (0a1h),a		;1237   ; su valor
	ld a,00eh		;1239
	out (0a0h),a		;123b   ; elige el registro del PSG
	in a,(0a2h)		;123d   ; lee del PSG
	ld e,000h		;123f
	rra			;1241   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_1		;1242   ; si: adelante, a 0x1246
	set 3,e		;1244   ; pone el bit 3 de E
mira_el_joystick_1:
	rra			;1246   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_2		;1247   ; si: adelante, a 0x124B
	set 2,e		;1249   ; pone el bit 2 de E
mira_el_joystick_2:
	rra			;124b   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_3		;124c   ; si: adelante, a 0x1250
	set 1,e		;124e   ; pone el bit 1 de E
mira_el_joystick_3:
	rra			;1250   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_4		;1251   ; si: adelante, a 0x1255
	set 0,e		;1253   ; pone el bit 0 de E
mira_el_joystick_4:
	rra			;1255   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_5		;1256   ; si: adelante, a 0x125A
	set 4,e		;1258   ; pone el bit 4 de E
mira_el_joystick_5:
	ld a,e			;125a
	jr mira_la_pausa		;125b   ; la sexta tecla
espera_una_tecla:		; Cualquiera
	call hay_alguna_tecla		;125d   ; mira las nueve filas
	jr z,espera_una_tecla		;1260   ; si: cualquiera
	ret			;1262   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;1263   ; mira las nueve filas
	jr nz,espera_que_suelten		;1266   ; no: todas
	ret			;1268   ; fin de espera_que_suelten
una_fila_del_teclado:		; La fila A, entera
	push bc			;1269   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;126a
	di			;126b   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;126c   ; que fila del teclado
	and 0f0h		;126e   ; A: solo los bits de 0xF0
	add a,c			;1270
	out (0aah),a		;1271   ; que fila del teclado
	in a,(0a9h)		;1273   ; la fila del teclado
	ei			;1275   ; vuelven las interrupciones, y con ellas los relojes
	pop bc			;1276   ; BC otra vez, como en 0x1269
	ret			;1277   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;1278
hay_alguna_tecla_1:
	in a,(0aah)		;127a   ; que fila del teclado
	and 0f0h		;127c   ; A: solo los bits de 0xF0
	add a,c			;127e
	out (0aah),a		;127f   ; que fila del teclado
	in a,(0a9h)		;1281   ; la fila del teclado
	cp 0ffh		;1283   ; es 0xFF? (la fila del teclado)
	ret nz			;1285   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;1286
	ld a,009h		;1287
	cp c			;1289
	ret z			;128a   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;128b   ; atras, a 0x127A: que fila del teclado

; ----------------------------------------------------------------------
; DATOS cifras: Del 0 al 9, ocho bytes cada una
;   0x128d..0x12dd  (80 bytes)
DATA_cifras:
	defb 000h,038h,044h,044h,000h,044h,044h,038h,000h,000h,010h,010h,000h,010h,010h,000h	; 128d  .8DD.DD8........
	defb 000h,038h,004h,004h,010h,040h,040h,038h,000h,038h,004h,004h,038h,004h,004h,038h	; 129d  .8...@@8.8..8..8
	defb 000h,000h,044h,044h,038h,004h,004h,000h,000h,038h,040h,040h,038h,004h,004h,038h	; 12ad  ..DD8....8@@8..8
	defb 000h,038h,040h,040h,038h,044h,044h,038h,000h,038h,004h,004h,000h,004h,004h,000h	; 12bd  .8@@8DD8.8......
	defb 000h,038h,044h,044h,038h,044h,044h,038h,000h,038h,044h,044h,038h,004h,004h,038h	; 12cd  .8DD8DD8.8DD8..8

; ----------------------------------------------------------------------
; DATOS dos_puntos: El signo
;   0x12dd..0x12e5  (8 bytes)
DATA_dos_puntos:
	defb 000h,000h,000h,010h,000h,010h,000h,000h	; 12dd  ........

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, ocho bytes cada una
;   0x12e5..0x13b5  (208 bytes)
DATA_letras:
	defb 000h,00fh,01fh,036h,07eh,0fch,0cch,000h,000h,00fh,01bh,03eh,07eh,0ech,0fch,000h	; 12e5  ...6~......>~...
	defb 000h,00fh,01fh,038h,070h,0fch,0fch,000h,000h,00fh,01fh,03bh,076h,0feh,0fch,000h	; 12f5  ...8p......;v...
	defb 000h,00fh,01fh,038h,07ch,0e0h,0fch,000h,000h,00fh,01fh,038h,07ch,0f0h,0e0h,000h	; 1305  ...8|......8|...
	defb 000h,00fh,01fh,038h,072h,0feh,0fch,000h,000h,00dh,01bh,03eh,07eh,0f4h,0ech,000h	; 1315  ...8r......>~...
	defb 000h,006h,00eh,01ch,03ch,078h,078h,000h,000h,003h,007h,04eh,0deh,0fch,07ch,000h	; 1325  ....<xx....N..|.
	defb 000h,00dh,01bh,03eh,07ch,0f4h,0c4h,000h,000h,00ch,01ch,038h,078h,0f0h,0fch,000h	; 1335  ...>|......8x...
	defb 000h,009h,01bh,03eh,07eh,0fch,0d4h,000h,000h,00dh,01fh,03eh,07eh,0ech,0dch,000h	; 1345  ...>~......>~...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fch,000h,000h,00fh,01dh,03ah,07ch,0f0h,0e0h,000h	; 1355  ...:v......:|...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fah,000h,000h,00fh,01dh,03ah,07ch,0f8h,0ech,000h	; 1365  ...:v......:|...
	defb 000h,007h,01ch,03eh,00eh,0fch,0f8h,000h,000h,07fh,07fh,03ch,078h,0f0h,0e0h,000h	; 1375  ...>.......<x...
	defb 000h,00dh,01bh,036h,07eh,0fch,0fch,000h,000h,00dh,01bh,016h,03ch,038h,070h,000h	; 1385  ...6~.......<8p.
	defb 000h,009h,015h,03eh,07eh,0fch,0ech,000h,000h,01bh,01eh,01ch,03ch,06ch,0cch,000h	; 1395  ...>~.......<l..
	defb 000h,00dh,01bh,03eh,07ch,0f0h,0e0h,000h,000h,01fh,03fh,00ch,030h,0fch,0fch,000h	; 13a5  ...>|.....?.0...

; ----------------------------------------------------------------------
; DATOS suelto_13B5: Un signo que no se usa
;   0x13b5..0x13bd  (8 bytes)
DATA_suelto_13B5:
	defb 006h,000h,01dh,03fh,07eh,0ech,0dch,000h	; 13b5  ...?~...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Del 0 al 9 y los dos puntos, de 8 por 16; aqui no se
;   usan
;   0x13bd..0x146d  (176 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13bd  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 13cd  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 13dd  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 13ed  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 13fd  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 140d  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 141d  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 142d  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 143d  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 144d  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 145d  ................

; ----------------------------------------------------------------------
; DATOS hueco_146D: A cero
;   0x146d..0x147d  (16 bytes)
DATA_hueco_146D:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 146d  ................

; ======================================================================
; CODIGO 0x147d..0x16a4  (551 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;147d   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;1480
	ld bc,01800h		;1483
	call llena_la_vram		;1486   ; BC bytes con el valor de A
	ld hl,00000h		;1489
	ld a,000h		;148c
	ld bc,01800h		;148e
	call llena_la_vram		;1491   ; BC bytes con el valor de A
	ld hl,01b00h		;1494
	call quita_los_sprites		;1497   ; para el VDP en el primero que toque
	ret			;149a   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;149b
	call un_byte_a_vram		;149d   ; A, en HL
	ret			;14a0   ; fin de quita_los_sprites
pinta_el_paisaje:		; Veinticuatro lineas de una tira de montanias, sin bucle
	ex de,hl			;14a1   ; HL pasa a DE, y al reves
	ld l,000h		;14a2
	sra a		;14a4   ; A: entre 2, con signo
	rr l		;14a6   ; L: a la derecha, con el acarreo
	ld h,a			;14a8
	ld bc,0217ch		;14a9
	add hl,bc			;14ac   ; HL + las montanias, 24 bytes por 128 lineas
	ld b,020h		;14ad
	ld c,0ffh		;14af
	ld a,e			;14b1
	ldi		;14b2   ; copia un byte de las montanias
	ldi		;14b4   ; copia un byte de las montanias
	ldi		;14b6   ; copia un byte de las montanias
	ldi		;14b8   ; copia un byte de las montanias
	add a,b			;14ba
	ld e,a			;14bb
	ldi		;14bc   ; copia un byte de las montanias
	ldi		;14be   ; copia un byte de las montanias
	ldi		;14c0   ; copia un byte de las montanias
	ldi		;14c2   ; copia un byte de las montanias
	add a,b			;14c4
	ld e,a			;14c5
	ldi		;14c6   ; copia un byte de las montanias
	ldi		;14c8   ; copia un byte de las montanias
	ldi		;14ca   ; copia un byte de las montanias
	ldi		;14cc   ; copia un byte de las montanias
	add a,b			;14ce
	ld e,a			;14cf
	ldi		;14d0   ; copia un byte de las montanias
	ldi		;14d2   ; copia un byte de las montanias
	ldi		;14d4   ; copia un byte de las montanias
	ldi		;14d6   ; copia un byte de las montanias
	add a,b			;14d8
	ld e,a			;14d9
	ldi		;14da   ; copia un byte de las montanias
	ldi		;14dc   ; copia un byte de las montanias
	ldi		;14de   ; copia un byte de las montanias
	ldi		;14e0   ; copia un byte de las montanias
	add a,b			;14e2
	ld e,a			;14e3
	ldi		;14e4   ; copia un byte de las montanias
	ldi		;14e6   ; copia un byte de las montanias
	ldi		;14e8   ; copia un byte de las montanias
	ldi		;14ea   ; copia un byte de las montanias
	add a,b			;14ec
	ld e,a			;14ed
	ldi		;14ee   ; copia un byte de las montanias
	ldi		;14f0   ; copia un byte de las montanias
	ldi		;14f2   ; copia un byte de las montanias
	ldi		;14f4   ; copia un byte de las montanias
	add a,b			;14f6
	ld e,a			;14f7
	ldi		;14f8   ; copia un byte de las montanias
	ldi		;14fa   ; copia un byte de las montanias
	ldi		;14fc   ; copia un byte de las montanias
	ldi		;14fe   ; copia un byte de las montanias
	add a,b			;1500
	ld e,a			;1501
	inc d			;1502
	ldi		;1503   ; copia un byte de las montanias
	ldi		;1505   ; copia un byte de las montanias
	ldi		;1507   ; copia un byte de las montanias
	ldi		;1509   ; copia un byte de las montanias
	add a,b			;150b
	ld e,a			;150c
	ldi		;150d   ; copia un byte de las montanias
	ldi		;150f   ; copia un byte de las montanias
	ldi		;1511   ; copia un byte de las montanias
	ldi		;1513   ; copia un byte de las montanias
	add a,b			;1515
	ld e,a			;1516
	ldi		;1517   ; copia un byte de las montanias
	ldi		;1519   ; copia un byte de las montanias
	ldi		;151b   ; copia un byte de las montanias
	ldi		;151d   ; copia un byte de las montanias
	add a,b			;151f
	ld e,a			;1520
	ldi		;1521   ; copia un byte de las montanias
	ldi		;1523   ; copia un byte de las montanias
	ldi		;1525   ; copia un byte de las montanias
	ldi		;1527   ; copia un byte de las montanias
	add a,b			;1529
	ld e,a			;152a
	ldi		;152b   ; copia un byte de las montanias
	ldi		;152d   ; copia un byte de las montanias
	ldi		;152f   ; copia un byte de las montanias
	ldi		;1531   ; copia un byte de las montanias
	add a,b			;1533
	ld e,a			;1534
	ldi		;1535   ; copia un byte de las montanias
	ldi		;1537   ; copia un byte de las montanias
	ldi		;1539   ; copia un byte de las montanias
	ldi		;153b   ; copia un byte de las montanias
	add a,b			;153d
	ld e,a			;153e
	ldi		;153f   ; copia un byte de las montanias
	ldi		;1541   ; copia un byte de las montanias
	ldi		;1543   ; copia un byte de las montanias
	ldi		;1545   ; copia un byte de las montanias
	add a,b			;1547
	ld e,a			;1548
	ldi		;1549   ; copia un byte de las montanias
	ldi		;154b   ; copia un byte de las montanias
	ldi		;154d   ; copia un byte de las montanias
	ldi		;154f   ; copia un byte de las montanias
	add a,b			;1551
	ld e,a			;1552
	inc d			;1553
	ldi		;1554   ; copia un byte de las montanias
	ldi		;1556   ; copia un byte de las montanias
	ldi		;1558   ; copia un byte de las montanias
	ldi		;155a   ; copia un byte de las montanias
	add a,b			;155c
	ld e,a			;155d
	ldi		;155e   ; copia un byte de las montanias
	ldi		;1560   ; copia un byte de las montanias
	ldi		;1562   ; copia un byte de las montanias
	ldi		;1564   ; copia un byte de las montanias
	add a,b			;1566
	ld e,a			;1567
	ldi		;1568   ; copia un byte de las montanias
	ldi		;156a   ; copia un byte de las montanias
	ldi		;156c   ; copia un byte de las montanias
	ldi		;156e   ; copia un byte de las montanias
	add a,b			;1570
	ld e,a			;1571
	ldi		;1572   ; copia un byte de las montanias
	ldi		;1574   ; copia un byte de las montanias
	ldi		;1576   ; copia un byte de las montanias
	ldi		;1578   ; copia un byte de las montanias
	add a,b			;157a
	ld e,a			;157b
	ldi		;157c   ; copia un byte de las montanias
	ldi		;157e   ; copia un byte de las montanias
	ldi		;1580   ; copia un byte de las montanias
	ldi		;1582   ; copia un byte de las montanias
	add a,b			;1584
	ld e,a			;1585
	ldi		;1586   ; copia un byte de las montanias
	ldi		;1588   ; copia un byte de las montanias
	ldi		;158a   ; copia un byte de las montanias
	ldi		;158c   ; copia un byte de las montanias
	add a,b			;158e
	ld e,a			;158f
	ldi		;1590   ; copia un byte de las montanias
	ldi		;1592   ; copia un byte de las montanias
	ldi		;1594   ; copia un byte de las montanias
	ldi		;1596   ; copia un byte de las montanias
	add a,b			;1598
	ld e,a			;1599
	ldi		;159a   ; copia un byte de las montanias
	ldi		;159c   ; copia un byte de las montanias
	ldi		;159e   ; copia un byte de las montanias
	ldi		;15a0   ; copia un byte de las montanias
	add a,b			;15a2
	ld e,a			;15a3
	inc d			;15a4
	ldi		;15a5   ; copia un byte de las montanias
	ldi		;15a7   ; copia un byte de las montanias
	ldi		;15a9   ; copia un byte de las montanias
	ldi		;15ab   ; copia un byte de las montanias
	add a,b			;15ad
	ld e,a			;15ae
	ldi		;15af   ; copia un byte de las montanias
	ldi		;15b1   ; copia un byte de las montanias
	ldi		;15b3   ; copia un byte de las montanias
	ldi		;15b5   ; copia un byte de las montanias
	add a,b			;15b7
	ld e,a			;15b8
	ldi		;15b9   ; copia un byte de las montanias
	ldi		;15bb   ; copia un byte de las montanias
	ldi		;15bd   ; copia un byte de las montanias
	ldi		;15bf   ; copia un byte de las montanias
	add a,b			;15c1
	ld e,a			;15c2
	ldi		;15c3   ; copia un byte de las montanias
	ldi		;15c5   ; copia un byte de las montanias
	ldi		;15c7   ; copia un byte de las montanias
	ldi		;15c9   ; copia un byte de las montanias
	add a,b			;15cb
	ld e,a			;15cc
	ldi		;15cd   ; copia un byte de las montanias
	ldi		;15cf   ; copia un byte de las montanias
	ldi		;15d1   ; copia un byte de las montanias
	ldi		;15d3   ; copia un byte de las montanias
	add a,b			;15d5
	ld e,a			;15d6
	ldi		;15d7   ; copia un byte de las montanias
	ldi		;15d9   ; copia un byte de las montanias
	ldi		;15db   ; copia un byte de las montanias
	ldi		;15dd   ; copia un byte de las montanias
	add a,b			;15df
	ld e,a			;15e0
	ldi		;15e1   ; copia un byte de las montanias
	ldi		;15e3   ; copia un byte de las montanias
	ldi		;15e5   ; copia un byte de las montanias
	ldi		;15e7   ; copia un byte de las montanias
	add a,b			;15e9
	ld e,a			;15ea
	ldi		;15eb   ; copia un byte de las montanias
	ldi		;15ed   ; copia un byte de las montanias
	ldi		;15ef   ; copia un byte de las montanias
	ldi		;15f1   ; copia un byte de las montanias
	add a,b			;15f3
	ld e,a			;15f4
	inc d			;15f5
	ret			;15f6   ; fin de pinta_el_paisaje
copia_corrida:		; Copia un dibujo y lo corre a la derecha, una vez por cada paso
	push af			;15f7   ; guarda A y banderas: el bucle lo gasta
	push de			;15f8   ; guarda DE: el bucle lo gasta
	push bc			;15f9   ; guarda BC: el bucle lo gasta
	ldir		;15fa   ; copia BC bytes de HL a DE
	pop bc			;15fc   ; BC otra vez, como en 0x15F9
	pop de			;15fd   ; DE otra vez, como en 0x15F8
	ex de,hl			;15fe   ; HL pasa a DE, y al reves
	ex af,af'			;15ff   ; guarda A en el otro juego
	push af			;1600   ; guarda A y banderas: el bucle lo gasta
copia_corrida_1:
	push af			;1601   ; guarda A y banderas: el bucle lo gasta
	push hl			;1602   ; guarda HL: el bucle lo gasta
	push bc			;1603   ; guarda BC: el bucle lo gasta
	inc b			;1604
	and a			;1605   ; mira si A es cero
copia_corrida_2:
	rr (hl)		;1606   ; .: a la derecha, con el acarreo
	inc hl			;1608   ; HL al byte siguiente, para la proxima
	dec c			;1609
	jr nz,copia_corrida_2		;160a   ; no: atras, a 0x1606
	djnz copia_corrida_2		;160c   ; repite desde 0x1606, B vueltas
	pop bc			;160e   ; BC otra vez, como en 0x1603
	pop hl			;160f   ; HL otra vez, como en 0x1602
	pop af			;1610   ; A y banderas otra vez, como en 0x1601
	dec a			;1611
	jr nz,copia_corrida_1		;1612   ; no: atras, a 0x1601
	add hl,bc			;1614   ; HL + BC
	pop af			;1615   ; A y banderas otra vez, como en 0x1600
	ex af,af'			;1616   ; recupera el A guardado
	ex de,hl			;1617   ; HL pasa a DE, y al reves
	pop af			;1618   ; A y banderas otra vez, como en 0x15F7
	dec a			;1619
	jr nz,copia_corrida		;161a   ; no: copia un dibujo y lo corre a la derecha, una vez por cada paso
	ret			;161c   ; fin de copia_corrida
pinta_al_ciclista:		; 48 por 48 puntos, con su mascara
	ld a,b			;161d
	add a,a			;161e   ; de doble en doble, hasta por 2
	ld hl,0213ch		;161f   ; ocho inclinaciones por cuatro pedaladas
	add a,l			;1622   ; A + ocho inclinaciones por cuatro pedaladas
	ld l,a			;1623
	ld a,h			;1624
	adc a,000h		;1625   ; A + 0, con el acarreo
	ld h,a			;1627
	ld a,(hl)			;1628   ; lee el byte que toca
	inc hl			;1629   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;162a
	ld l,a			;162b
	ld b,d			;162c
	ld c,e			;162d
	ex de,hl			;162e   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;162f   ; de la linea B y la columna C a su byte en la copia, de 32 bytes por linea
	ex de,hl			;1632   ; HL pasa a DE: de la linea B y la columna C a su byte
	di			;1633   ; sin interrupciones mientras: la pila, mientras se copia con ella
	ld (016a4h),sp		;1634   ; guarda la pila, mientras se copia con ella
	ld sp,hl			;1638
	ex de,hl			;1639   ; HL pasa a DE: la pila, mientras se copia con ella
	ld b,030h		;163a   ; 48 vueltas
pinta_al_ciclista_1:
	pop de			;163c   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;163d   ; lee el byte que toca
	and e			;163e
	or d			;163f
	ld (hl),a			;1640   ; lo guarda donde apunta HL
	inc l			;1641
	pop de			;1642   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;1643   ; lee el byte que toca
	and e			;1644
	or d			;1645
	ld (hl),a			;1646   ; lo guarda donde apunta HL
	inc l			;1647
	pop de			;1648   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;1649   ; lee el byte que toca
	and e			;164a
	or d			;164b
	ld (hl),a			;164c   ; lo guarda donde apunta HL
	inc l			;164d
	pop de			;164e   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;164f   ; lee el byte que toca
	and e			;1650
	or d			;1651
	ld (hl),a			;1652   ; lo guarda donde apunta HL
	inc l			;1653
	pop de			;1654   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;1655   ; lee el byte que toca
	and e			;1656
	or d			;1657
	ld (hl),a			;1658   ; lo guarda donde apunta HL
	inc l			;1659
	pop de			;165a   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;165b   ; lee el byte que toca
	and e			;165c
	or d			;165d
	ld (hl),a			;165e   ; lo guarda donde apunta HL
	inc l			;165f
	ld a,01ah		;1660
	add a,l			;1662
	ld l,a			;1663
	ld a,h			;1664
	adc a,000h		;1665   ; A + 0, con el acarreo
	ld h,a			;1667
	djnz pinta_al_ciclista_1		;1668   ; repite desde 0x163C, 48 vueltas
	ld sp,(016a4h)		;166a   ; la pila, mientras se copia con ella
	ret			;166e   ; fin de pinta_al_ciclista
pinta_una_figura:		; De C bytes por B lineas, con su mascara
	push bc			;166f   ; guarda BC mientras llama a sitio_en_la_vista
	ld b,d			;1670
	ld c,e			;1671
	ex de,hl			;1672   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;1673   ; de la linea B y la columna C a su byte en la copia, de 32 bytes por linea
	ex de,hl			;1676   ; HL pasa a DE: de la linea B y la columna C a su byte
	pop bc			;1677   ; BC otra vez, como en 0x166F
	ld a,c			;1678
	ex af,af'			;1679   ; guarda A en el otro juego
	ld a,020h		;167a   ; 0x20 menos C
	sub c			;167c   ; 0x20 menos C - C
	exx			;167d   ; cambia al otro juego de registros: la pila, mientras se copia con ella
	ld c,a			;167e
	exx			;167f   ; vuelve a los de antes: la pila, mientras se copia con ella
	di			;1680   ; sin interrupciones mientras: la pila, mientras se copia con ella
	ld (016a4h),sp		;1681   ; guarda la pila, mientras se copia con ella
	ld sp,hl			;1685
	ex de,hl			;1686   ; HL pasa a DE: la pila, mientras se copia con ella
pinta_una_figura_1:
	ex af,af'			;1687   ; recupera el A guardado
	ld c,a			;1688
	ex af,af'			;1689   ; guarda A en el otro juego
pinta_una_figura_2:
	pop de			;168a   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;168b   ; lee el byte que toca
	and e			;168c
	or d			;168d
	ld (hl),a			;168e   ; lo guarda donde apunta HL
	inc l			;168f
	dec c			;1690
	jp nz,pinta_una_figura_2		;1691   ; no: atras, a 0x168A
	exx			;1694   ; cambia al otro juego de registros
	ld a,c			;1695
	exx			;1696   ; vuelve a los de antes
	add a,l			;1697
	ld l,a			;1698
	ld a,h			;1699
	adc a,000h		;169a   ; A + 0, con el acarreo
	ld h,a			;169c
	djnz pinta_una_figura_1		;169d   ; repite desde 0x1687, B vueltas
	ld sp,(016a4h)		;169f   ; la pila, mientras se copia con ella
	ret			;16a3   ; fin de pinta_una_figura

; ----------------------------------------------------------------------
; DATOS var_16A4: La pila, mientras se copia con ella
;   0x16a4..0x16a6  (2 bytes)
DATA_var_16A4:
	defb 000h,000h	; 16a4

; ======================================================================
; CODIGO 0x16a6..0x1743  (157 bytes)
; ======================================================================


mueve_los_relojes:		; El parcial y el total, si la carrera esta en marcha
	ld a,(01746h)		;16a6   ; si los relojes estan en marcha
	and a			;16a9   ; es cero? (si los relojes estan en marcha)
	ret z			;16aa   ; sale de mueve_los_relojes si es cero: si los relojes estan en marcha
	ld ix,01747h		;16ab   ; el reloj parcial
	ld b,0b0h		;16af
	ld c,008h		;16b1
	call un_reloj		;16b3   ; cincuenta cuadros, un segundo
	ld ix,01750h		;16b6   ; el reloj total
	ld b,0b0h		;16ba
	ld c,0c8h		;16bc
	call un_reloj		;16be   ; cincuenta cuadros, un segundo
	ret			;16c1   ; fin de mueve_los_relojes
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;16c2   ; cuadros, no centesimas: cincuenta por segundo
	ld a,(ix+000h)		;16c3   ; los cuadros del segundo
	inc a			;16c6   ; los cuadros del segundo + 1
	ld (ix+000h),a		;16c7   ; guarda los cuadros del segundo
	cp 032h		;16ca   ; cincuenta: ha pasado un segundo
	jr nz,un_reloj_3		;16cc   ; no: adelante, a 0x171C
	ld (ix+000h),000h		;16ce   ; los cuadros del segundo, a cero
	inc (ix+007h)		;16d2   ; los segundos en total, que nadie llega a comparar
	jr nz,un_reloj_1		;16d5   ; no: adelante, a 0x16DA: los segundos
	inc (ix+008h)		;16d7   ; los segundos en total, byte alto, uno mas
un_reloj_1:
	ld a,(ix+005h)		;16da   ; los segundos
	inc a			;16dd   ; los segundos + 1
	ld (ix+005h),a		;16de   ; guarda los segundos
	cp 03ah		;16e1   ; los segundos: 0x3A?
	jr c,un_reloj_2		;16e3   ; si: adelante, a 0x1716: cifras de 8 por 16, hasta
	ld (ix+005h),030h		;16e5   ; los segundos: 0x30
	ld a,(ix+004h)		;16e9   ; las decenas de segundo
	inc a			;16ec   ; las decenas de segundo + 1
	ld (ix+004h),a		;16ed   ; guarda las decenas de segundo
	cp 036h		;16f0   ; las decenas de segundo: 0x36?
	jr c,un_reloj_2		;16f2   ; si: adelante, a 0x1716: cifras de 8 por 16, hasta
	ld (ix+004h),030h		;16f4   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;16f8   ; los minutos
	inc a			;16fb   ; los minutos + 1
	ld (ix+002h),a		;16fc   ; guarda los minutos
	cp 03ah		;16ff   ; los minutos: 0x3A?
	jr c,un_reloj_2		;1701   ; si: adelante, a 0x1716: cifras de 8 por 16, hasta
	ld (ix+002h),030h		;1703   ; los minutos: 0x30
	ld a,(ix+001h)		;1707   ; las decenas de minuto
	inc a			;170a   ; las decenas de minuto + 1
	ld (ix+001h),a		;170b   ; guarda las decenas de minuto
	cp 036h		;170e   ; las decenas de minuto: 0x36?
	jr c,un_reloj_2		;1710   ; si: adelante, a 0x1716: cifras de 8 por 16, hasta
	ld (ix+001h),030h		;1712   ; las decenas de minuto: 0x30
un_reloj_2:
	inc ix		;1716   ; IX al byte siguiente
	call escribe_en_grande		;1718   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;171b   ; A a cero, y sin acarreo
un_reloj_3:
	pop bc			;171c   ; BC otra vez, como en 0x16C2
	bit 1,a		;171d   ; bit 1 de A?
	ret nz			;171f   ; sale de un_reloj si no es cero
	add a,a			;1720   ; de doble en doble, hasta por 2
	ld e,0ffh		;1721
un_reloj_4:
	inc e			;1723
	sub 00ah		;1724   ; A - 0x0A
	jr nc,un_reloj_4		;1726   ; no: atras, a 0x1723
	add a,00ah		;1728   ; A + 0x0A
	ld hl,01745h		;172a
	add a,0b0h		;172d   ; A + 0xB0
	ld (hl),a			;172f   ; lo guarda donde apunta HL
	dec hl			;1730   ; HL, al byte de antes
	ld a,e			;1731
	add a,030h		;1732   ; A + 0x30
	ld (hl),a			;1734   ; lo guarda donde apunta HL
	dec hl			;1735   ; HL, al byte de antes
	ex de,hl			;1736   ; HL pasa a DE, y al reves
	ld a,b			;1737
	add a,008h		;1738   ; A + 8
	ld b,a			;173a
	ld a,c			;173b
	add a,028h		;173c   ; A + 0x28
	ld c,a			;173e
	call escribe_un_texto		;173f   ; el color, y letras hasta la que lleva el bit 7
	ret			;1742   ; fin de un_reloj

; ----------------------------------------------------------------------
; DATOS decimas_del_reloj: Color y dos cifras; y si los relojes estan en
;   marcha
;   0x1743..0x1747  (4 bytes)
DATA_decimas_del_reloj:
	defb 004h,041h,0c2h,000h	; 1743

; ----------------------------------------------------------------------
; DATOS reloj_parcial: Cuadros, las cinco letras, un 0xFF y los segundos en
;   total
;   0x1747..0x1750  (9 bytes)
DATA_reloj_parcial:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 1747  .00:00...

; ----------------------------------------------------------------------
; DATOS reloj_total: Lo mismo; aqui se cargan los tiempos de las etapas de
;   antes
;   0x1750..0x1759  (9 bytes)
DATA_reloj_total:
	defb 000h,031h,030h,03ah,030h,030h,0ffh,000h,000h	; 1750  .10:00...

; ======================================================================
; CODIGO 0x1759..0x17b8  (95 bytes)
; ======================================================================


deshace_la_pantalla:		; Apaga casillas al azar y luego las que queden
	exx			;1759   ; cambia al otro juego de registros
	ld d,0ffh		;175a
	exx			;175c   ; vuelve a los de antes
	ld bc,00180h		;175d
deshace_la_pantalla_1:
	push bc			;1760   ; guarda BC, que saldra en A y banderas
deshace_la_pantalla_2:
	exx			;1761   ; cambia al otro juego de registros
	dec d			;1762
	exx			;1763   ; vuelve a los de antes
	jr nz,deshace_la_pantalla_3		;1764   ; no: adelante, a 0x1769: con el registro R
	pop af			;1766   ; A y banderas, con lo que habia en BC
	jr deshace_la_pantalla_5		;1767   ; adelante, a 0x17A4: negro sobre negro
deshace_la_pantalla_3:
	ex af,af'			;1769   ; guarda A en el otro juego: con el registro R
	call al_azar		;176a   ; con el registro R
	and 00fh		;176d   ; A: solo los bits de 0x0F
	ld b,a			;176f
	add a,a			;1770   ; de doble en doble, hasta por 16
	add a,a			;1771   ; de doble en doble, hasta por 16
	add a,a			;1772   ; de doble en doble, hasta por 16
	add a,a			;1773   ; de doble en doble, hasta por 16
	ld l,a			;1774
	ld h,000h		;1775   ; H a cero, para multiplicar solo L
	add hl,hl			;1777   ; HL x 2, y ya esta
	ex de,hl			;1778   ; HL pasa a DE, y al reves
	call al_azar		;1779   ; con el registro R
	and 01fh		;177c   ; A: solo los bits de 0x1F
	cp 017h		;177e   ; 0x17?
	jr c,deshace_la_pantalla_4		;1780   ; si: adelante, a 0x1784: el que tiene ahora en la VRAM
	sub 008h		;1782   ; A - 8
deshace_la_pantalla_4:
	add a,004h		;1784   ; A + 4
	ld c,a			;1786
	call color_de_una_casilla		;1787   ; el que tiene ahora en la VRAM
	cp 011h		;178a   ; 0x11?
	jr z,deshace_la_pantalla_2		;178c   ; si: atras, a 0x1761
	ld ix,017b8h		;178e   ; 5 bytes que nadie usa
	ld (ix+000h),c		;1792   ; guarda la columna de la casilla al azar
	ld (ix+001h),b		;1795   ; guarda su linea
	call apaga_una_casilla		;1798   ; negro sobre negro
	exx			;179b   ; cambia al otro juego de registros
	inc d			;179c
	exx			;179d   ; vuelve a los de antes
	pop bc			;179e   ; saca BC, que se guardo antes de llegar aqui
	dec bc			;179f   ; BC, una vuelta menos
	ld a,b			;17a0   ; queda algo en BC?
	or c			;17a1   ; cero si los dos bytes de BC lo son
	jr nz,deshace_la_pantalla_1		;17a2   ; no: atras, a 0x1760
deshace_la_pantalla_5:
	ld b,00fh		;17a4
deshace_la_pantalla_6:
	push bc			;17a6   ; guarda BC mientras llama a apaga_una_casilla
	ld c,01fh		;17a7
deshace_la_pantalla_7:
	call apaga_una_casilla		;17a9   ; negro sobre negro
	dec c			;17ac
	bit 7,c		;17ad   ; bit 7 de C?
	jr z,deshace_la_pantalla_7		;17af   ; no: atras, a 0x17A9: negro sobre negro
	pop bc			;17b1   ; BC otra vez, como en 0x17A6
	dec b			;17b2
	bit 7,b		;17b3   ; bit 7 de B?
	jr z,deshace_la_pantalla_6		;17b5   ; no: atras, a 0x17A6: negro sobre negro
	ret			;17b7   ; fin de deshace_la_pantalla

; ----------------------------------------------------------------------
; DATOS suelto_17B8: 5 bytes que nadie usa
;   0x17b8..0x17bd  (5 bytes)
DATA_suelto_17B8:
	defb 008h,006h,011h,0a0h,0ffh	; 17b8

; ======================================================================
; CODIGO 0x17bd..0x1803  (70 bytes)
; ======================================================================


apaga_una_casilla:		; Negro sobre negro
	push bc			;17bd   ; guarda BC mientras llama a casilla_a_vram y llena_la_vram
	sla b		;17be   ; B: x 2
	sla b		;17c0   ; B: x 2
	sla b		;17c2   ; B: x 2
	sla c		;17c4   ; C: x 2
	sla c		;17c6   ; C: x 2
	sla c		;17c8   ; C: x 2
	call casilla_a_vram		;17ca   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;17cd
	add a,020h		;17ce   ; A + 0x20
	ld h,a			;17d0
	ld a,011h		;17d1
	ld bc,00008h		;17d3
	call llena_la_vram		;17d6   ; BC bytes con el valor de A
	pop bc			;17d9   ; BC otra vez, como en 0x17BD
	ret			;17da   ; fin de apaga_una_casilla
color_de_una_casilla:		; El que tiene ahora en la VRAM
	push bc			;17db   ; guarda BC mientras llama a casilla_a_vram y un_byte_de_la_vram
	sla b		;17dc   ; B: x 2
	sla b		;17de   ; B: x 2
	sla b		;17e0   ; B: x 2
	sla c		;17e2   ; C: x 2
	sla c		;17e4   ; C: x 2
	sla c		;17e6   ; C: x 2
	call casilla_a_vram		;17e8   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;17eb
	add a,020h		;17ec   ; A + 0x20
	ld h,a			;17ee
	call un_byte_de_la_vram		;17ef   ; el de HL
	pop bc			;17f2   ; BC otra vez, como en 0x17DB
	ret			;17f3   ; fin de color_de_una_casilla
al_azar:		; Con el registro R
	push hl			;17f4   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(01803h)		;17f5   ; la semilla del azar
	ld a,r		;17f8   ; un numero al azar: el registro R
	rrca			;17fa   ; un numero al azar: gira a la derecha
	adc a,l			;17fb   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;17fc   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;17fd   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (01803h),hl		;17fe   ; guarda la semilla del azar
	pop hl			;1801   ; HL otra vez, como en 0x17F4
	ret			;1802   ; fin de al_azar

; ----------------------------------------------------------------------
; DATOS var_1803: La semilla del azar
;   0x1803..0x1805  (2 bytes)
DATA_var_1803:
	defb 000h,09ch	; 1803

; ======================================================================
; CODIGO 0x1805..0x18d1  (204 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;1805   ; guarda HL, que saldra en DE
	ld de,010ddh		;1806
	cp 041h		;1809   ; 0x41?
	jr nc,una_letra_1		;180b   ; no: adelante, a 0x1817
	ld de,0136dh		;180d
	cp 020h		;1810   ; 0x20?
	jr z,una_letra_1		;1812   ; si: adelante, a 0x1817
	ld de,0110dh		;1814   ; 4365: para sumarlo
una_letra_1:
	ld l,a			;1817
	ld h,000h		;1818   ; H a cero, para multiplicar solo L
	add hl,hl			;181a   ; HL x 2, y quedan 2
	add hl,hl			;181b   ; HL x 2, y quedan 1
	add hl,hl			;181c   ; HL x 2, y ya esta
	add hl,de			;181d   ; HL + 4365
	pop de			;181e   ; DE, con lo que habia en HL
	push de			;181f   ; guarda DE, que saldra en HL
	ld bc,00008h		;1820
	call copia_a_vram		;1823   ; BC bytes de HL a DE
	exx			;1826   ; cambia al otro juego de registros
	push bc			;1827   ; guarda BC: hace falta para otra cosa
	exx			;1828   ; vuelve a los de antes
	pop bc			;1829   ; BC otra vez, como en 0x1827
	pop hl			;182a   ; HL, con lo que habia en DE
	ld a,h			;182b
	add a,020h		;182c   ; A + 0x20
	ld h,a			;182e
	ld a,c			;182f
	call color_del_msx		;1830   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1833
	call llena_la_vram		;1836   ; BC bytes con el valor de A
	ret			;1839   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;183a   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;183d   ; lee el byte que toca
	exx			;183e   ; cambia al otro juego de registros
	ld c,a			;183f
	exx			;1840   ; vuelve a los de antes
	inc de			;1841   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;1842   ; lee el byte que toca
	res 7,a		;1843   ; quita el bit 7 de A
	push hl			;1845   ; guarda HL mientras llama a una_letra
	push de			;1846   ; guarda DE mientras llama a una_letra
	call una_letra		;1847   ; sus ocho puntos y su color
	pop de			;184a   ; DE otra vez, como en 0x1846
	pop hl			;184b   ; HL otra vez, como en 0x1845
	ld bc,00040h		;184c   ; 64: para sumarlo
	ld a,h			;184f
	or 007h		;1850   ; A, con los bits de 7 puestos
	add hl,bc			;1852   ; HL + 64
	cp h			;1853   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;1854   ; no: adelante, a 0x1861
	res 6,l		;1856   ; quita el bit 6 de 64, byte bajo
	res 7,l		;1858   ; quita el bit 7 de 64, byte bajo
	and 018h		;185a   ; A: solo los bits de 0x18
	ld h,a			;185c
	ld a,008h		;185d
	add a,l			;185f
	ld l,a			;1860
escribe_un_texto_2:
	ld a,(de)			;1861   ; lee el byte que toca
	inc de			;1862   ; DE al byte siguiente, para la proxima
	bit 7,a		;1863   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1865   ; no: atras, a 0x1842: sus ocho puntos y su color
	ret			;1867   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;1868   ; la columna del texto, o el final
	cp 0ffh		;186b   ; es 0xFF? (la columna del texto, o el final)
	ret z			;186d   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;186e   ; x 8: la columna del texto, o el final
	add a,a			;186f   ; x 8: la columna del texto, o el final
	add a,a			;1870   ; x 8: la columna del texto, o el final
	ld c,a			;1871   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;1872   ; la linea del texto
	add a,a			;1875   ; x 8: la linea del texto
	add a,a			;1876   ; x 8: la linea del texto
	add a,a			;1877   ; x 8: la linea del texto
	ld b,a			;1878   ; sigue la cuenta del sitio en la tabla
	push ix		;1879   ; IX pasa a DE
	pop de			;187b   ; y ya esta en DE
	inc de			;187c   ; DE al byte siguiente, para la proxima
	inc de			;187d   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;187e   ; el color, y letras hasta la que lleva el bit 7
	push de			;1881   ; DE pasa a IX
	pop ix		;1882   ; y ya esta en IX
	jr escribe_los_textos		;1884   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1886   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;1887   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;1888   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;1889   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;188a   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;188d   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;188e
	call llena_la_vram		;1891   ; BC bytes con el valor de A
	ld bc,00040h		;1894   ; 64: para sumarlo
	add hl,bc			;1897   ; HL + 64
	ex de,hl			;1898   ; HL pasa a DE, y al reves
	inc hl			;1899   ; HL al byte siguiente, para la proxima
	pop bc			;189a   ; BC otra vez, como en 0x1888
	dec c			;189b
	jp nz,colores_de_un_dibujo_1		;189c   ; no: atras, a 0x1888: el color del Spectrum que hay en A
	pop de			;189f   ; DE otra vez, como en 0x1887
	ld bc,00007h		;18a0   ; 7: para sumarlo
	ex de,hl			;18a3   ; HL pasa a DE, y al reves
	add hl,bc			;18a4   ; HL + 7
	call ensenia_si_toca_2		;18a5   ; atras, a 0x1163
	ex de,hl			;18a8   ; HL pasa a DE, y al reves
	pop bc			;18a9   ; BC otra vez, como en 0x1886
	djnz colores_de_un_dibujo		;18aa   ; repite desde 0x1886, B vueltas: el color del Spectrum que hay en A
	ret			;18ac   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;18ad   ; los ocho del VDP
	call borra_los_puntos		;18b0   ; los 16 KB
	call llena_los_nombres		;18b3   ; por columnas de ocho casillas
	ld b,0f1h		;18b6
	call llena_los_colores		;18b8   ; todos con el valor de B
	jp enciende_la_pantalla		;18bb   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;18be
	ld hl,018d1h		;18c0   ; los ocho registros
	ld b,008h		;18c3
manda_los_registros_1:
	outi		;18c5
	ld a,b			;18c7
	or 080h		;18c8   ; A, con los bits de 0x80 puestos
	out (c),a		;18ca
	and 07fh		;18cc   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;18ce   ; no: atras, a 0x18C5
	ret			;18d0   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Los ocho registros
;   0x18d1..0x18d9  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 18d1  ..6.....

; ======================================================================
; CODIGO 0x18d9..0x1950  (119 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;18d9
	ld de,04000h		;18dc
	ld b,000h		;18df   ; 0 vueltas
	jr llena_los_colores_1		;18e1   ; adelante, a 0x18E9: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;18e3
	ld de,01800h		;18e6
llena_los_colores_1:
	call apunta_para_escribir		;18e9   ; HL, la direccion de la VRAM
	ld c,098h		;18ec
llena_los_colores_2:
	out (c),b		;18ee
	dec de			;18f0   ; DE, una vuelta menos
	ld a,d			;18f1   ; queda algo en DE?
	or e			;18f2   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;18f3   ; no: atras, a 0x18EE
	ret			;18f5   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas: asi un dibujo se manda seguido de arriba abajo
	ld hl,01800h		;18f6
	call apunta_para_escribir		;18f9   ; HL, la direccion de la VRAM
	ld a,098h		;18fc
	ld b,003h		;18fe   ; 3 vueltas
llena_los_nombres_1:
	xor a			;1900   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;1901
	add a,008h		;1903   ; A + 8
	jr nc,llena_los_nombres_2		;1905   ; no: atras, a 0x1901
	inc a			;1907
	cp 008h		;1908   ; 8?
	jr nz,llena_los_nombres_2		;190a   ; no: atras, a 0x1901
	djnz llena_los_nombres_1		;190c   ; repite desde 0x1900, 3 vueltas
	ret			;190e   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;190f
	ld b,0e2h		;1911
	out (c),b		;1913
	ld b,081h		;1915
	out (c),b		;1917
	ret			;1919   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;191a   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;191b   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;191c   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;191f   ; recupera el A guardado: a la VRAM
	out (098h),a		;1920   ; a la VRAM
	ex af,af'			;1922   ; guarda A en el otro juego
	dec bc			;1923   ; BC, una vuelta menos
	ld a,b			;1924   ; queda algo en BC?
	or c			;1925   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;1926   ; no: atras, a 0x191F: a la VRAM
	ei			;1928   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1929   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	di			;192a   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;192b   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;192c   ; HL, la direccion de la VRAM
	ex af,af'			;192f   ; recupera el A guardado: a la VRAM
	out (098h),a		;1930   ; a la VRAM
	ei			;1932   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1933   ; fin de un_byte_a_vram
un_byte_de_la_vram:		; El de HL
	di			;1934   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1935   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;1936   ; HL, la direccion de la VRAM
	ex af,af'			;1939   ; recupera el A guardado: a la VRAM
	in a,(098h)		;193a   ; a la VRAM
	ei			;193c   ; vuelven las interrupciones, y con ellas los relojes
	ret			;193d   ; fin de un_byte_de_la_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;193e   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;193f   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1940   ; HL, la direccion de la VRAM
	ex de,hl			;1943   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_1:
	ld a,(hl)			;1944   ; lee el byte que toca: a la VRAM
	out (098h),a		;1945   ; a la VRAM
	inc hl			;1947   ; HL al byte siguiente, para la proxima
	dec bc			;1948   ; BC, una vuelta menos
	ld a,b			;1949   ; queda algo en BC?
	or c			;194a   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;194b   ; no: atras, a 0x1944: a la VRAM
	ei			;194e   ; vuelven las interrupciones, y con ellas los relojes
	ret			;194f   ; fin de copia_a_vram

; ----------------------------------------------------------------------
; DATOS resto_1950: Trozo sin uso: copiar a la VRAM
;   0x1950..0x1961  (17 bytes)
DATA_resto_1950:
	defb 0f3h,0ebh,0cdh,061h,019h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,056h,019h	; 1950  ...a..~..#.x..V.
	defb 0c9h	; 1960

; ======================================================================
; CODIGO 0x1961..0x1979  (24 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;1961
	out (099h),a		;1962   ; al VDP
	ld a,h			;1964
	and 03fh		;1965   ; solo 14 bits de direccion
	or 040h		;1967   ; bit 6: es para escribir
	out (099h),a		;1969   ; al VDP
	ex (sp),hl			;196b   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;196c   ; tiempo muerto: el VDP no va mas deprisa
	ret			;196d   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;196e
	out (099h),a		;196f   ; al VDP
	ld a,h			;1971
	and 03fh		;1972   ; solo 14 bits de direccion
	out (099h),a		;1974   ; al VDP
	ex (sp),hl			;1976   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;1977   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1978   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS resto_1979: Trozo sin uso: apuntar a la VRAM
;   0x1979..0x1986  (13 bytes)
DATA_resto_1979:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 1979  {..z.?.@.....

; ======================================================================
; CODIGO 0x1986..0x198f  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;1986   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01a00h		;1987   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;198a   ; A + el byte de color del MSX para cada uno
	ld l,a			;198b
	ld a,(hl)			;198c   ; lee el byte que toca
	pop hl			;198d   ; HL otra vez, como en 0x1986
	ret			;198e   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_198F: Trozo sin uso: poner un punto, y restos del menu
;   0x198f..0x1a00  (113 bytes)
DATA_resto_198F:
	defb 067h,07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h,03ah,055h,01dh,0e6h	; 198f  g~...@ .....:U..
	defb 030h,00fh,00fh,047h,03ah,010h,020h,0e6h,001h,087h,0b0h,021h,02ch,01ah,085h,06fh	; 199f  0..G:. ....!,..o
	defb 08ch,095h,067h,04eh,023h,046h,0edh,043h,03ch,01ah,02ah,026h,01ah,009h,0cbh,07ch	; 19af  ..gN#F.C<.*&...|
	defb 028h,006h,0cdh,0f4h,01fh,021h,000h,000h,07ch,0feh,03ch,038h,003h,021h,0ffh,03bh	; 19bf  (....!..|.<8.!.;
	defb 022h,026h,01ah,0e5h,021h,027h,01ah,022h,061h,01ah,006h,007h,00eh,034h,0edh,043h	; 19cf  "&..!'."a....4.C
	defb 065h,01ah,006h,070h,00eh,0e0h,0edh,043h,063h,01ah,0cdh,059h,01ah,021h,02bh,01ah	; 19df  e..p...Cc..Y.!+.
	defb 034h,04eh,0f1h,0feh,00ah,038h,017h,021h,02ah,01ah,07eh,0a7h,0c8h,036h,000h,021h	; 19ef  4N...8.!*.~..6.!
	defb 06fh	; 19ff

; ----------------------------------------------------------------------
; DATOS colores_del_msx: El byte de color del MSX para cada uno de los 128 del
;   Spectrum
;   0x1a00..0x1a80  (128 bytes)
DATA_colores_del_msx:
	defb 011h,041h,061h,0d1h,0c1h,071h,091h,0e1h,014h,044h,064h,0d4h,0c4h,074h,094h,0e4h	; 1a00  .Aa..q...Dd..t..
	defb 016h,046h,066h,0d6h,0c6h,076h,096h,0e6h,01dh,04dh,06dh,0ddh,0cdh,07dh,09dh,0edh	; 1a10  .Ff..v...Mm..}..
	defb 01ch,04ch,06ch,0dch,0cch,07ch,09ch,0ech,017h,047h,067h,0d7h,0c7h,077h,097h,0e7h	; 1a20  .Ll..|...Gg..w..
	defb 019h,049h,069h,0d9h,0c9h,079h,099h,0e9h,01eh,04eh,06eh,0deh,0ceh,07eh,09eh,0eeh	; 1a30  .Ii..y...Nn..~..
	defb 011h,041h,061h,081h,021h,071h,0a1h,0f1h,014h,044h,064h,084h,024h,074h,0a4h,0f4h	; 1a40  .Aa.!q...Dd.$t..
	defb 016h,046h,066h,086h,026h,076h,0a6h,0f6h,018h,048h,068h,088h,028h,078h,0a8h,0f8h	; 1a50  .Ff.&v...Hh.(x..
	defb 012h,042h,062h,082h,022h,072h,0a2h,0f2h,017h,047h,067h,087h,027h,077h,0a7h,0f7h	; 1a60  .Bb."r...Gg.'w..
	defb 01ah,04ah,06ah,08ah,02ah,07ah,0aah,0fah,01fh,04fh,06fh,08fh,02fh,07fh,0afh,0ffh	; 1a70  .Jj.*z...Oo./...

; ----------------------------------------------------------------------
; DATOS resto_1A80: Trozo sin uso: poner un punto en la pantalla
;   0x1a80..0x1a9b  (27 bytes)
DATA_resto_1A80:
	defb 0cdh,071h,011h,0ebh,079h,0e6h,007h,021h,093h,01ah,085h,06fh,07ch,0ceh,000h,067h	; 1a80  .q..y..!...o|..g
	defb 07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 1a90  ~...@ .....

; ======================================================================
; CODIGO 0x1a9b..0x1ad3  (56 bytes)
; ======================================================================


la_pausa:		; ESPACIO empieza la etapa otra vez; las demas teclas siguen
	xor a			;1a9b   ; A a cero, para si los relojes estan en marcha
	ld (01746h),a		;1a9c   ; guarda si los relojes estan en marcha
	call deshace_la_pantalla		;1a9f   ; apaga casillas al azar y luego las que queden
	ld ix,01ad3h		;1aa2   ; textos
	call escribe_los_textos		;1aa6   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;1aa9   ; todas
	call espera_una_tecla		;1aac   ; cualquiera
	ei			;1aaf   ; vuelven las interrupciones, y con ellas los relojes
	ld a,008h		;1ab0
	call una_fila_del_teclado		;1ab2   ; la fila A, entera
	and 001h		;1ab5   ; A: solo los bits de 1
	jp z,le_toca_a_uno		;1ab7   ; si: su nombre, el marcador y la carretera
	ld a,001h		;1aba   ; 1, para si los relojes estan en marcha
	ld (01746h),a		;1abc   ; guarda si los relojes estan en marcha
	call ensenia_la_subida		;1abf   ; el ciclista, el cronometro si toca, y la vista a la VRAM
	ld hl,07d31h		;1ac2   ; 768, del Spectrum
	ld de,02000h		;1ac5
	ld b,010h		;1ac8
	ld c,020h		;1aca
	call colores_de_un_dibujo		;1acc   ; los del Spectrum, pasados a los del MSX
	xor a			;1acf   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;1ad0   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos
;   0x1ad3..0x1b1d  (74 bytes)
DATA_textos_de_la_pausa:
	defb 008h,004h,004h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,008h,006h,042h,045h,053h	; 1ad3  ...PULSA: ...BES
	defb 050h,041h,043h,049h,04fh,0a0h,008h,007h,002h,050h,041h,052h,041h,020h,052h,045h	; 1ae3  PACIO....PARA RE
	defb 049h,04eh,049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,008h,009h,044h,04fh,054h	; 1af3  INICIALIZA...DOT
	defb 052h,041h,020h,054h,045h,043h,04ch,0c1h,008h,00ah,004h,050h,041h,052h,041h,020h	; 1b03  RA TECL....PARA 
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 1b13  CONTINUA..

; ======================================================================
; CODIGO 0x1b1d..0x1c40  (291 bytes)
; ======================================================================


ensenia_la_subida:		; El ciclista, el cronometro si toca, y la vista a la VRAM
	di			;1b1d   ; sin interrupciones mientras: la figura del ciclista
	ld a,(02e19h)		;1b1e   ; la figura del ciclista
	ld b,a			;1b21   ; la figura del ciclista, a B
	ld de,(02e1ah)		;1b22   ; su linea y su columna
	call pinta_al_ciclista		;1b26   ; 48 por 48 puntos, con su mascara
	ld hl,03363h		;1b29   ; la columna del cronometro
	ld a,(hl)			;1b2c   ; lee la columna del cronometro
	and a			;1b2d   ; mira si A es cero
	jr z,ensenia_la_subida_2		;1b2e   ; si: adelante, a 0x1B48: 24 vueltas
	ld (hl),000h		;1b30   ; 0, en la columna del cronometro
	ld e,a			;1b32
	ld d,048h		;1b33
	ld b,028h		;1b35
	ld c,004h		;1b37
	ld hl,08031h		;1b39   ; 32 por 40 puntos, con su mascara
	ld a,(01746h)		;1b3c   ; si los relojes estan en marcha
	and a			;1b3f   ; es cero? (si los relojes estan en marcha)
	jr nz,ensenia_la_subida_1		;1b40   ; no: adelante, a 0x1B45: de C bytes por B lineas, con su mascara
	ld hl,08171h		;1b42   ; el mismo, cuando ya ha llegado
ensenia_la_subida_1:
	call pinta_una_figura		;1b45   ; de C bytes por B lineas, con su mascara
ensenia_la_subida_2:
	ld b,018h		;1b48   ; 24 vueltas
	ld de,00100h		;1b4a
	ld hl,09c04h		;1b4d
	call una_columna_de_puntos		;1b50   ; ocho lineas por casilla
	ld b,018h		;1b53   ; 24 vueltas
	ld de,00900h		;1b55
	ld hl,0a404h		;1b58
	call una_columna_de_puntos		;1b5b   ; ocho lineas por casilla
	ei			;1b5e   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1b5f   ; fin de ensenia_la_subida
una_columna_de_puntos:		; Ocho lineas por casilla; los colores no cambian
	push bc			;1b60   ; guarda BC mientras llama a apunta_para_escribir
	push de			;1b61   ; guarda DE, que saldra en HL
	push hl			;1b62   ; guarda HL, que saldra en DE
	ex de,hl			;1b63   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1b64   ; HL, la direccion de la VRAM
	ex de,hl			;1b67   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,00020h		;1b68   ; 32: para sumarlo
	ld a,008h		;1b6b
una_columna_de_puntos_1:
	ex af,af'			;1b6d   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;1b6e   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b6f   ; a la VRAM
	add hl,bc			;1b71   ; HL + 32
	ld a,(hl)			;1b72   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b73   ; a la VRAM
	add hl,bc			;1b75   ; 32 + 32
	ld a,(hl)			;1b76   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b77   ; a la VRAM
	add hl,bc			;1b79   ; 32 + 32
	ld a,(hl)			;1b7a   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b7b   ; a la VRAM
	add hl,bc			;1b7d   ; 32 + 32
	ld a,(hl)			;1b7e   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b7f   ; a la VRAM
	add hl,bc			;1b81   ; 32 + 32
	ld a,(hl)			;1b82   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b83   ; a la VRAM
	add hl,bc			;1b85   ; 32 + 32
	ld a,(hl)			;1b86   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b87   ; a la VRAM
	add hl,bc			;1b89   ; 32 + 32
	ld a,(hl)			;1b8a   ; lee el byte que toca: a la VRAM
	out (098h),a		;1b8b   ; a la VRAM
	add hl,bc			;1b8d   ; 32 + 32
	ex af,af'			;1b8e   ; recupera el A guardado
	dec a			;1b8f
	jp nz,una_columna_de_puntos_1		;1b90   ; no: atras, a 0x1B6D: a la VRAM
	pop de			;1b93   ; DE, con lo que habia en HL
	pop hl			;1b94   ; HL, con lo que habia en DE
	ld bc,00040h		;1b95   ; 64: para sumarlo
	add hl,bc			;1b98   ; HL + 64
	ex de,hl			;1b99   ; HL pasa a DE, y al reves
	inc hl			;1b9a   ; HL al byte siguiente, para la proxima
	pop bc			;1b9b   ; BC otra vez, como en 0x1B60
	djnz una_columna_de_puntos		;1b9c   ; repite desde 0x1B60, 24 vueltas: HL, la direccion de la VRAM
	ret			;1b9e   ; fin de una_columna_de_puntos
prepara_la_etapa:		; Hace las tres copias corridas de la carretera
	call prepara_la_pantalla		;1b9f   ; SCREEN 2, con la VRAM limpia
	call pon_la_interrupcion		;1ba2   ; en 0x0038
	ld a,011h		;1ba5
	call valor_al_registro_7		;1ba7   ; el color del borde
	ld a,002h		;1baa
	ex af,af'			;1bac   ; guarda A en el otro juego: dieciseis, de 40 por 16 puntos
	ld a,010h		;1bad
	ld hl,087c1h		;1baf   ; dieciseis, de 40 por 16 puntos
	ld de,08cc1h		;1bb2   ; aqui empieza la copia corrida
	ld bc,00050h		;1bb5
	call copia_corrida		;1bb8   ; copia un dibujo y lo corre a la derecha, una vez por cada paso
	ld a,004h		;1bbb
	ex af,af'			;1bbd   ; recupera el A guardado: dieciseis, de 40 por 16 puntos
	ld a,010h		;1bbe
	ld hl,087c1h		;1bc0   ; dieciseis, de 40 por 16 puntos
	ld de,091c1h		;1bc3
	ld bc,00050h		;1bc6
	call copia_corrida		;1bc9   ; copia un dibujo y lo corre a la derecha, una vez por cada paso
	ld a,006h		;1bcc
	ex af,af'			;1bce   ; guarda A en el otro juego: dieciseis, de 40 por 16 puntos
	ld a,010h		;1bcf
	ld hl,087c1h		;1bd1   ; dieciseis, de 40 por 16 puntos
	ld de,096c1h		;1bd4
	ld bc,00050h		;1bd7
	call copia_corrida		;1bda   ; copia un dibujo y lo corre a la derecha, una vez por cada paso
desde_el_primer_jugador:		; Con los tiempos que traian
	ld a,001h		;1bdd   ; 1, para el jugador al que le toca
	ld (0100fh),a		;1bdf   ; guarda el jugador al que le toca
	ld hl,01010h		;1be2   ; los tiempos que pasan de una etapa a otra
	ld de,0350dh		;1be5   ; los tiempos de los cinco
	ld bc,00024h		;1be8   ; 36 bytes
	ldir		;1beb   ; copia los tiempos que pasan de una etapa en: los tiempos de los cinco
le_toca_a_uno:		; Su nombre, el marcador y la carretera
	call dice_quien_corre		;1bed   ; PRIMER, SEGUNDO
	ld de,01747h		;1bf0   ; el reloj parcial
	ld hl,03504h		;1bf3   ; nueve bytes
	ld bc,00009h		;1bf6   ; 9 bytes
	ldir		;1bf9   ; copia nueve bytes en: el reloj parcial
	ld hl,02080h		;1bfb
	ld (01d90h),hl		;1bfe   ; guarda el sitio en el recorrido, con decimales
	ld hl,03c00h		;1c01
	ld (030b6h),hl		;1c04   ; guarda la energia
	call pinta_el_marcador		;1c07   ; las montanias, los letreros, el perfil y los pedales
	ld hl,0b300h		;1c0a
	ld (032f1h),hl		;1c0d   ; guarda la linea del punto en el perfil
	xor a			;1c10   ; A a cero, para la cuenta del parpadeo del punto
	ld (032d4h),a		;1c11   ; guarda la cuenta del parpadeo del punto
	ld (03362h),a		;1c14   ; guarda lo que falta para el cronometro
	inc a			;1c17
	ld (01746h),a		;1c18   ; guarda si los relojes estan en marcha
vuelta_de_la_subida:		; Los mandos; con la sexta tecla, la pausa
	call mira_el_mando		;1c1b   ; un bit por direccion
	bit 5,a		;1c1e   ; bit 5 de A?
	jp nz,la_pausa		;1c20   ; si: ESPACIO empieza la etapa otra vez
mueve_y_pinta:		; Lo que se hace en cada vuelta
	call pinta_el_fondo		;1c23   ; las montanias, por tiras
	call avanza		;1c26   ; con la marcha, el pedaleo y la cuesta
	call como_esta_la_cuesta		;1c29   ; compara las dos ruedas y elige una de las ocho inclinaciones
	call cambia_de_marcha		;1c2c   ; arriba o abajo, de 0 a 9
	call mira_la_meta		;1c2f   ; al llegar arriba acerca el cronometro y para los relojes
	call ensenia_la_subida		;1c32   ; el ciclista, el cronometro si toca, y la vista a la VRAM
	call sube_en_el_perfil		;1c35   ; el punto que se mueve por el dibujo del recorrido
	call cansancio		;1c38   ; segun el pedaleo y la marcha
	call barra_de_la_velocidad		;1c3b   ; siete casillas
	jr vuelta_de_la_subida		;1c3e   ; los mandos

; ----------------------------------------------------------------------
; DATOS suelto_1C40: Un byte que nadie usa
;   0x1c40..0x1c41  (1 bytes)
DATA_suelto_1C40:
	defb 0c9h	; 1c40

; ======================================================================
; CODIGO 0x1c41..0x1d85  (324 bytes)
; ======================================================================


pinta_el_fondo:		; Las montanias, por tiras
	ld d,000h		;1c41
	ld hl,09c04h		;1c43
	ld bc,00604h		;1c46
pinta_el_fondo_1:
	push bc			;1c49   ; guarda BC mientras llama a pinta_el_paisaje
	push hl			;1c4a   ; guarda HL mientras llama a pinta_el_paisaje
pinta_el_fondo_2:
	push bc			;1c4b   ; guarda BC mientras llama a pinta_el_paisaje
	push de			;1c4c   ; guarda DE mientras llama a pinta_el_paisaje
	push hl			;1c4d   ; guarda HL mientras llama a pinta_el_paisaje
	ld a,d			;1c4e
	call pinta_el_paisaje		;1c4f   ; veinticuatro lineas de una tira de montanias, sin bucle
	ld a,004h		;1c52
	pop hl			;1c54   ; HL otra vez, como en 0x1C4D
	add a,l			;1c55
	ld l,a			;1c56
	pop de			;1c57   ; DE otra vez, como en 0x1C4C
	inc d			;1c58
	pop bc			;1c59   ; BC otra vez, como en 0x1C4B
	djnz pinta_el_fondo_2		;1c5a   ; repite desde 0x1C4B, B vueltas: veinticuatro lineas de una tira
	pop hl			;1c5c   ; HL otra vez, como en 0x1C4A
	ld a,h			;1c5d
	add a,004h		;1c5e   ; A + 4
	ld h,a			;1c60
	pop bc			;1c61   ; BC otra vez, como en 0x1C49
	dec c			;1c62
	jr nz,pinta_el_fondo_1		;1c63   ; no: atras, a 0x1C49
	ret			;1c65   ; fin de pinta_el_fondo
pinta_la_cuesta:		; Siete tramos de la carretera, con su altura
	ld a,(01d8eh)		;1c66   ; el sitio en el recorrido
	cpl			;1c69
	and 003h		;1c6a   ; el sitio en el recorrido: solo los bits de 3
	ld hl,01d85h		;1c6c   ; donde esta cada una de las cuatro
	add a,a			;1c6f   ; el sitio en el recorrido + el sitio en el recorrido
	add a,l			;1c70   ; y se le suma L, para llegar al sitio
	ld l,a			;1c71   ; sigue la cuenta del sitio en la tabla
	ld a,h			;1c72
	adc a,000h		;1c73   ; A + 0, con el acarreo
	ld h,a			;1c75
	ld a,(hl)			;1c76   ; lee el byte que toca
	inc hl			;1c77   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;1c78
	ld l,a			;1c79
	ld (01cfah),hl		;1c7a   ; guarda la carretera corrida que toca
	ld hl,(01d8eh)		;1c7d   ; el sitio en el recorrido
	call tramo_del_recorrido		;1c80   ; DE, el tramo en el que esta X
	ex de,hl			;1c83   ; HL pasa a DE: DE, el tramo en el que esta X
	ld a,(01d8dh)		;1c84   ; la altura de la carretera
	ld b,a			;1c87   ; la altura de la carretera, a B
	ld a,(de)			;1c88   ; lee el byte que toca
	and 007h		;1c89   ; la altura de la carretera: solo los bits de 7
	add a,a			;1c8b   ; la altura de la carretera + la altura de la carretera
	add a,a			;1c8c   ; y otra vez por dos
	add a,a			;1c8d   ; y otra vez por dos
	add a,a			;1c8e   ; y otra vez por dos
	ld l,a			;1c8f   ; sigue la cuenta del sitio en la tabla
	ld a,(01d8eh)		;1c90   ; el sitio en el recorrido
	and 00fh		;1c93   ; el sitio en el recorrido: solo los bits de 0x0F
	add a,l			;1c95   ; y se le suma L, para llegar al sitio
	ld hl,01d9ah		;1c96   ; ocho tramos por dieciseis columnas
	add a,l			;1c99   ; y se le suma L, para llegar al sitio
	ld l,a			;1c9a   ; sigue la cuenta del sitio en la tabla
	ld a,h			;1c9b
	adc a,000h		;1c9c   ; A + 0, con el acarreo
	ld h,a			;1c9e
	ld a,(hl)			;1c9f   ; lee el byte que toca
	neg		;1ca0   ; A, con el signo cambiado
	add a,b			;1ca2   ; A + la altura de la carretera
	ld b,a			;1ca3
	dec de			;1ca4   ; DE, al byte de antes
	ld a,(de)			;1ca5   ; lee el byte que toca: lo que sube o baja
	call desnivel_del_tramo		;1ca6   ; lo que sube o baja
	neg		;1ca9   ; A, con el signo cambiado
	add a,b			;1cab
	ld b,a			;1cac
	dec de			;1cad   ; DE, al byte de antes
	ld a,(de)			;1cae   ; lee el byte que toca: lo que sube o baja
	call desnivel_del_tramo		;1caf   ; lo que sube o baja
	neg		;1cb2   ; A, con el signo cambiado
	add a,b			;1cb4
	ld b,a			;1cb5
	dec de			;1cb6   ; DE, al byte de antes
	ld a,(de)			;1cb7   ; lee el byte que toca: lo que sube o baja
	call desnivel_del_tramo		;1cb8   ; lo que sube o baja
	neg		;1cbb   ; A, con el signo cambiado
	add a,b			;1cbd
	ld b,a			;1cbe
	push de			;1cbf   ; DE pasa a IX
	pop ix		;1cc0   ; y ya esta en IX
	ld a,(01d8eh)		;1cc2   ; el sitio en el recorrido
	cpl			;1cc5
	and 00fh		;1cc6   ; el sitio en el recorrido: solo los bits de 0x0F
	add a,a			;1cc8   ; el sitio en el recorrido + el sitio en el recorrido
	ld c,a			;1cc9   ; el sitio en el recorrido + el sitio en el, a C
	ld a,007h		;1cca
pinta_la_cuesta_1:
	push af			;1ccc   ; guarda A y banderas mientras llama a sitio_en_la_vista y suma_un_tramo
	push bc			;1ccd   ; guarda BC mientras llama a sitio_en_la_vista y suma_un_tramo
	ld a,(ix+000h)		;1cce   ; el tramo que se pinta
	and 007h		;1cd1   ; el tramo que se pinta: solo los bits de 7
	ld hl,02134h		;1cd3   ; donde se pone su dibujo
	add a,l			;1cd6   ; el tramo que se pinta + donde se pone su dibujo, byte bajo
	ld l,a			;1cd7   ; el tramo que se pinta + donde se pone su dibujo, a L
	ld a,h			;1cd8
	adc a,000h		;1cd9   ; A + 0, con el acarreo
	ld h,a			;1cdb
	ld a,(hl)			;1cdc   ; lee el byte que toca
	add a,b			;1cdd
	ld b,a			;1cde
	push bc			;1cdf   ; guarda BC mientras llama a sitio_en_la_vista
	ld a,b			;1ce0
	bit 7,a		;1ce1   ; bit 7 de A?
	jr z,pinta_la_cuesta_2		;1ce3   ; no: adelante, a 0x1CE7: de la linea B y la columna C a su byte
	ld b,000h		;1ce5   ; 0 vueltas
pinta_la_cuesta_2:
	call sitio_en_la_vista		;1ce7   ; de la linea B y la columna C a su byte en la copia, de 32 bytes por linea
	ex de,hl			;1cea   ; HL pasa a DE: de la linea B y la columna C a su byte
	ld l,(ix+000h)		;1ceb   ; el tramo que se pinta
	ld h,000h		;1cee   ; H a cero, para multiplicar solo L
	add hl,hl			;1cf0   ; x 16: el tramo que se pinta
	add hl,hl			;1cf1   ; x 16: el tramo que se pinta
	add hl,hl			;1cf2   ; x 16: el tramo que se pinta
	add hl,hl			;1cf3   ; x 16: el tramo que se pinta
	push hl			;1cf4   ; guarda HL, que saldra en BC
	add hl,hl			;1cf5   ; HL x 2, y quedan 1
	add hl,hl			;1cf6   ; HL x 2, y ya esta
	pop bc			;1cf7   ; BC, con lo que habia en HL
	add hl,bc			;1cf8   ; HL + BC
	ld bc,087c1h		;1cf9   ; el numero se escribe aqui desde 0x1C7A
	add hl,bc			;1cfc   ; HL + dieciseis, de 40 por 16 puntos
	pop bc			;1cfd   ; BC otra vez: un dibujo de 40 por 16 puntos
	call suma_un_tramo		;1cfe   ; un dibujo de 40 por 16 puntos, encima de lo que hay
	ld a,080h		;1d01   ; 0x80 menos B
	sub b			;1d03   ; 0x80 menos B - B
	jp z,pinta_la_cuesta_4		;1d04   ; si: adelante, a 0x1D1D: el tramo que se pinta
	jp m,pinta_la_cuesta_4		;1d07   ; segun el signo, adelante
	ld b,a			;1d0a
	ld c,0ffh		;1d0b
	ex de,hl			;1d0d   ; HL pasa a DE, y al reves
	ld de,0001ch		;1d0e
pinta_la_cuesta_3:
	ld (hl),c			;1d11
	inc l			;1d12
	ld (hl),c			;1d13
	inc l			;1d14
	ld (hl),c			;1d15
	inc l			;1d16
	ld (hl),c			;1d17
	inc l			;1d18
	ld (hl),c			;1d19
	add hl,de			;1d1a   ; HL + DE
	djnz pinta_la_cuesta_3		;1d1b   ; repite desde 0x1D11, B vueltas
pinta_la_cuesta_4:
	pop bc			;1d1d   ; BC otra vez: el tramo que se pinta
	ld a,c			;1d1e
	add a,020h		;1d1f   ; A + 0x20
	ld c,a			;1d21
	ld a,(ix+000h)		;1d22   ; el tramo que se pinta
	call desnivel_del_tramo		;1d25   ; lo que sube o baja
	add a,b			;1d28
	ld b,a			;1d29
	inc ix		;1d2a   ; IX al byte siguiente
	pop af			;1d2c   ; A y banderas otra vez, como en 0x1CCC
	dec a			;1d2d
	jr nz,pinta_la_cuesta_1		;1d2e   ; no: atras, a 0x1CCC: el tramo que se pinta
	ret			;1d30   ; fin de pinta_la_cuesta
suma_un_tramo:		; Un dibujo de 40 por 16 puntos, encima de lo que hay
	ex de,hl			;1d31   ; HL pasa a DE, y al reves
	ld a,b			;1d32
	add a,010h		;1d33   ; A + 0x10
suma_un_tramo_1:
	ex af,af'			;1d35   ; guarda A en el otro juego
	ld a,b			;1d36
	and a			;1d37   ; mira si A es cero
	jp m,suma_un_tramo_2		;1d38   ; segun el signo, adelante
	ld a,(de)			;1d3b   ; lee el byte que toca
	or (hl)			;1d3c
	ld (hl),a			;1d3d   ; lo guarda donde apunta HL
	inc de			;1d3e   ; DE al byte siguiente, que es el que toca
	inc l			;1d3f
	ld a,(de)			;1d40   ; lee el byte que toca
	or (hl)			;1d41
	ld (hl),a			;1d42   ; lo guarda donde apunta HL
	inc de			;1d43   ; DE al byte siguiente, que es el que toca
	inc l			;1d44
	ld a,(de)			;1d45   ; lee el byte que toca
	or (hl)			;1d46
	ld (hl),a			;1d47   ; lo guarda donde apunta HL
	inc de			;1d48   ; DE al byte siguiente, que es el que toca
	inc l			;1d49
	ld a,(de)			;1d4a   ; lee el byte que toca
	or (hl)			;1d4b
	ld (hl),a			;1d4c   ; lo guarda donde apunta HL
	inc de			;1d4d   ; DE al byte siguiente, que es el que toca
	inc l			;1d4e
	ld a,(de)			;1d4f   ; lee el byte que toca
	or (hl)			;1d50
	ld (hl),a			;1d51   ; lo guarda donde apunta HL
	inc de			;1d52   ; DE al byte siguiente, para la proxima
	ld a,01ch		;1d53
	add a,l			;1d55
	ld l,a			;1d56
	ld a,h			;1d57
	adc a,000h		;1d58   ; A + 0, con el acarreo
	ld h,a			;1d5a
suma_un_tramo_2:
	inc b			;1d5b
	ex af,af'			;1d5c   ; recupera el A guardado
	cp b			;1d5d
	jp nz,suma_un_tramo_1		;1d5e   ; no: atras, a 0x1D35
	ex de,hl			;1d61   ; HL pasa a DE, y al reves
	ret			;1d62   ; fin de suma_un_tramo
desnivel_del_tramo:		; Lo que sube o baja
	and 007h		;1d63   ; A: solo los bits de 7
	ld hl,01d92h		;1d65   ; de menos diez a cuatro lineas
	add a,l			;1d68   ; A + de menos diez a cuatro lineas, byte bajo
	ld l,a			;1d69
	ld a,h			;1d6a
	adc a,000h		;1d6b   ; A + 0, con el acarreo
	ld h,a			;1d6d
	ld a,(hl)			;1d6e   ; lee el byte que toca
	ret			;1d6f   ; fin de desnivel_del_tramo
tramo_del_recorrido:		; DE, el tramo en el que esta X
	srl h		;1d70   ; H: entre 2
	rr l		;1d72   ; L: a la derecha, con el acarreo
	srl h		;1d74   ; H: entre 2
	rr l		;1d76   ; L: a la derecha, con el acarreo
	srl h		;1d78   ; H: entre 2
	rr l		;1d7a   ; L: a la derecha, con el acarreo
	srl h		;1d7c   ; H: entre 2
	rr l		;1d7e   ; L: a la derecha, con el acarreo
	ld bc,01e1ah		;1d80
	add hl,bc			;1d83   ; HL + 794 tramos
	ret			;1d84   ; fin de tramo_del_recorrido

; ----------------------------------------------------------------------
; DATOS carreteras_corridas: Donde esta cada una de las cuatro
;   0x1d85..0x1d8d  (8 bytes)
DATA_carreteras_corridas:
	defb 0c1h,087h,0c1h,08ch,0c1h,091h,0c1h,096h	; 1d85  ........

; ----------------------------------------------------------------------
; DATOS variables_1D8D: la altura de la carretera; el sitio en el recorrido;
;   el sitio en el recorrido, con decimales
;   0x1d8d..0x1d92  (5 bytes)
DATA_variables_1D8D:
	defb 050h,080h,000h,000h,001h	; 1d8d

; ----------------------------------------------------------------------
; DATOS desnivel_de_cada_tramo: De menos diez a cuatro lineas
;   0x1d92..0x1d9a  (8 bytes)
DATA_desnivel_de_cada_tramo:
	defb 0f6h,0f8h,0fah,0fch,0feh,000h,002h,004h	; 1d92  ........

; ----------------------------------------------------------------------
; DATOS altura_por_columnas: Ocho tramos por dieciseis columnas
;   0x1d9a..0x1e1a  (128 bytes)
DATA_altura_por_columnas:
	defb 00ch,00bh,00bh,00ah,009h,009h,008h,007h,007h,006h,005h,005h,004h,003h,003h,002h	; 1d9a  ................
	defb 00ch,00ch,00bh,00bh,00ah,00ah,009h,008h,008h,007h,006h,006h,006h,005h,004h,004h	; 1daa  ................
	defb 00ch,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,008h,008h,008h,007h,007h,006h,006h	; 1dba  ................
	defb 00ch,00ch,00ch,00bh,00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h	; 1dca  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah	; 1dda  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; 1dea  ................
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00dh,00dh,00dh,00dh,00dh,00eh,00eh,00eh,00eh,00eh	; 1dfa  ................
	defb 00ch,00ch,00ch,00dh,00dh,00dh,00dh,00eh,00eh,00eh,00fh,00fh,00fh,010h,010h,010h	; 1e0a  ................

; ----------------------------------------------------------------------
; DATOS recorrido: 794 tramos; con el sitio de salida quedan 508 hasta la meta
;   0x1e1a..0x2134  (794 bytes)
DATA_recorrido:
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 1e1a  ................
	defb 004h,003h,002h,001h,000h,000h,001h,002h,003h,004h,005h,006h,007h,006h,006h,005h	; 1e2a  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 1e3a  ................
	defb 004h,004h,006h,006h,004h,006h,005h,005h,005h,005h,006h,005h,005h,005h,004h,003h	; 1e4a  ................
	defb 004h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,004h,004h,003h,003h	; 1e5a  ................
	defb 002h,002h,003h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 1e6a  ................
	defb 005h,005h,006h,007h,007h,007h,007h,006h,005h,006h,007h,007h,007h,005h,006h,006h	; 1e7a  ................
	defb 007h,007h,005h,005h,006h,008h,008h,008h,008h,005h,006h,006h,007h,007h,005h,005h	; 1e8a  ................
	defb 006h,005h,005h,005h,005h,005h,005h,005h,005h,004h,004h,006h,006h,004h,006h,005h	; 1e9a  ................
	defb 005h,005h,005h,006h,005h,005h,005h,004h,003h,005h,005h,005h,005h,005h,005h,005h	; 1eaa  ................
	defb 005h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1eba  ................
	defb 004h,003h,003h,004h,004h,004h,002h,001h,003h,004h,004h,004h,004h,004h,004h,004h	; 1eca  ................
	defb 004h,003h,003h,001h,001h,001h,002h,003h,003h,003h,002h,002h,002h,002h,002h,001h	; 1eda  ................
	defb 002h,003h,002h,002h,003h,002h,001h,004h,005h,005h,004h,004h,003h,003h,004h,004h	; 1eea  ................
	defb 004h,004h,004h,004h,004h,004h,004h,002h,002h,002h,002h,002h,002h,002h,002h,001h	; 1efa  ................
	defb 001h,001h,002h,003h,003h,003h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f0a  ................
	defb 000h,000h,000h,006h,006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,006h	; 1f1a  ................
	defb 005h,006h,007h,007h,007h,007h,007h,007h,007h,006h,005h,005h,005h,005h,006h,006h	; 1f2a  ................
	defb 006h,005h,005h,005h,005h,004h,003h,002h,001h,000h,000h,001h,002h,003h,004h,005h	; 1f3a  ................
	defb 006h,007h,006h,006h,005h,006h,007h,006h,005h,004h,003h,002h,001h,000h,000h,000h	; 1f4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,002h,003h,004h,004h,004h,004h,004h,003h	; 1f5a  ................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1f7a  ................
	defb 000h,000h,000h,002h,002h,002h,002h,002h,002h,001h,002h,003h,002h,002h,003h,002h	; 1f8a  ................
	defb 001h,006h,006h,006h,006h,007h,007h,006h,005h,006h,007h,007h,007h,007h,007h,007h	; 1f9a  ................
	defb 007h,005h,005h,005h,005h,005h,005h,005h,005h,004h,003h,003h,002h,001h,001h,000h	; 1faa  ................
	defb 001h,002h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h	; 1fba  ................
	defb 000h,002h,001h,001h,001h,001h,001h,001h,001h,001h,001h,000h,000h,001h,001h,001h	; 1fca  ................
	defb 003h,003h,001h,000h,001h,002h,000h,000h,000h,001h,000h,000h,000h,001h,001h,000h	; 1fda  ................
	defb 000h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,003h,004h,004h,003h,003h	; 1fea  ................
	defb 002h,002h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,005h,005h,005h	; 1ffa  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 200a  ................
	defb 005h,007h,007h,007h,007h,006h,006h,006h,006h,006h,006h,006h,006h,005h,006h,006h	; 201a  ................
	defb 007h,007h,005h,005h,006h,007h,007h,007h,007h,006h,005h,005h,004h,004h,006h,006h	; 202a  ................
	defb 004h,006h,005h,005h,005h,005h,006h,005h,005h,005h,004h,003h,001h,001h,001h,001h	; 203a  ................
	defb 001h,001h,001h,001h,001h,002h,002h,001h,001h,000h,000h,001h,003h,003h,003h,003h	; 204a  ................
	defb 003h,003h,003h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 205a  ................
	defb 001h,001h,000h,000h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,004h,004h	; 206a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,006h,006h,006h,006h,006h,006h	; 207a  ................
	defb 005h,006h,006h,007h,007h,005h,005h,006h,005h,006h,006h,007h,007h,005h,005h,006h	; 208a  ................
	defb 004h,004h,004h,004h,004h,004h,004h,005h,005h,004h,004h,003h,003h,004h,003h,003h	; 209a  ................
	defb 003h,003h,003h,003h,003h,003h,003h,004h,004h,003h,003h,002h,002h,003h,002h,002h	; 20aa  ................
	defb 002h,002h,001h,001h,001h,002h,003h,003h,003h,002h,001h,001h,001h,001h,001h,001h	; 20ba  ................
	defb 001h,001h,001h,002h,002h,001h,001h,000h,000h,001h,000h,000h,000h,000h,000h,000h	; 20ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h	; 20da  ................
	defb 003h,004h,004h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,004h	; 20ea  ................
	defb 003h,002h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h	; 20fa  ................
	defb 001h,001h,002h,002h,002h,003h,003h,004h,005h,005h,005h,005h,005h,005h,005h,005h	; 210a  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 211a  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 212a  ..........

; ----------------------------------------------------------------------
; DATOS linea_de_cada_tramo: Donde se pone su dibujo
;   0x2134..0x213c  (8 bytes)
DATA_linea_de_cada_tramo:
	defb 002h,004h,006h,008h,00ah,00ch,00ch,00ch	; 2134  ........

; ----------------------------------------------------------------------
; DATOS donde_esta_cada_ciclista: Ocho inclinaciones por cuatro pedaladas
;   0x213c..0x217c  (64 bytes)
DATA_donde_esta_cada_ciclista:
	defb 031h,035h,071h,037h,0b1h,039h,0f1h,03bh,031h,03eh,071h,040h,0b1h,042h,0f1h,044h	; 213c  15q7.9.;1>q@.B.D
	defb 031h,047h,071h,049h,0b1h,04bh,0f1h,04dh,031h,050h,071h,052h,0b1h,054h,0f1h,056h	; 214c  1GqI.K.M1PqR.T.V
	defb 031h,059h,071h,05bh,0b1h,05dh,0f1h,05fh,031h,062h,071h,064h,0b1h,066h,0f1h,068h	; 215c  1Yq[.]._1bqd.f.h
	defb 031h,06bh,071h,06dh,0b1h,06fh,0f1h,071h,031h,074h,071h,076h,0b1h,078h,0f1h,07ah	; 216c  1kqm.o.q1tqv.x.z

; ----------------------------------------------------------------------
; DATOS paisaje: Las montanias, 24 bytes por 128 lineas
;   0x217c..0x2d7c  (3072 bytes)
DATA_paisaje:
	defb 000h,002h,096h,0afh,000h,000h,009h,055h,000h,000h,000h,08ah,000h,000h,000h,000h	; 217c  .......U........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 218c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 219c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f0h,000h,000h,000h,05eh,000h,000h,000h	; 21ac  ............^...
	defb 02bh,000h,000h,000h,057h,08ch,000h,000h,0bfh,0b3h,000h,000h,07fh,04ah,0c0h,000h	; 21bc  +...W........J..
	defb 0feh,085h,060h,000h,0d7h,03bh,0fch,000h,0aeh,0f5h,0eah,080h,0ffh,0ffh,0ffh,054h	; 21cc  ..`..;.........T
	defb 0ffh,0ffh,0adh,0a9h,0d5h,055h,050h,000h,0aah,00ah,000h,000h,000h,001h,044h,000h	; 21dc  .....UP.......D.
	defb 000h,002h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21ec  ................
	defb 0fah,0edh,024h,000h,0d4h,002h,080h,000h,0a0h,000h,000h,000h,04ah,0a0h,000h,000h	; 21fc  ..$.........J...
	defb 004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 220c  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 221c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 222c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 223c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 224c  ................
	defb 050h,000h,000h,000h,029h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 225c  P...)...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 226c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 227c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 228c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 229c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22ac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22bc  ................
	defb 000h,000h,000h,0a2h,000h,000h,00ah,055h,000h,000h,000h,00ah,000h,000h,000h,000h	; 22cc  .......U........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h	; 22dc  ...............`
	defb 000h,000h,003h,0d0h,000h,000h,007h,0ech,000h,000h,00fh,052h,000h,000h,01bh,0a5h	; 22ec  ...........R....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 22fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 230c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 231c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,000h,000h,005h,07fh	; 232c  ................
	defb 000h,000h,02ah,0dfh,000h,001h,057h,07fh,000h,022h,0bfh,0ffh,001h,040h,07fh,0ffh	; 233c  ..*...W.."...@..
	defb 00ah,0aah,0fdh,0ffh,034h,051h,0fbh,0ffh,001h,022h,0f5h,0ffh,002h,055h,0bbh,0ffh	; 234c  ....4Q..."...U..
	defb 000h,00ah,0feh,0feh,000h,005h,055h,055h,000h,000h,02ah,0a8h,000h,000h,000h,040h	; 235c  ......UU..*....@
	defb 000h,000h,000h,002h,000h,000h,000h,000h,060h,000h,000h,000h,0d8h,000h,000h,000h	; 236c  ........`.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 237c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 238c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 239c  ................
	defb 000h,000h,000h,000h,000h,02ah,000h,000h,0f1h,044h,000h,000h,0feh,0b0h,000h,000h	; 23ac  .....*...D......
	defb 0ffh,0feh,000h,000h,0ffh,0fdh,055h,040h,0ffh,0feh,0bbh,0a8h,0ffh,0ffh,0ffh,0d7h	; 23bc  ......U@........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0eeh,0abh,0ebh,0ffh,0f5h,057h,0f7h,0fah,0aah,00ah,0abh	; 23cc  ..........W.....
	defb 0f5h,051h,001h,050h,070h,002h,080h,000h,00ah,000h,000h,000h,005h,020h,000h,000h	; 23dc  .Q.Pp........ ..
	defb 080h,084h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 23fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 240c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 241c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 242c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 243c  ................
	defb 0fch,000h,000h,000h,0ffh,0f8h,000h,000h,0cfh,0c0h,000h,000h,078h,000h,000h,000h	; 244c  ............x...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 245c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,052h,000h	; 246c  ..............R.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h	; 247c  ............ ...
	defb 088h,000h,000h,000h,014h,080h,000h,060h,000h,040h,001h,0d0h,000h,000h,0ceh,080h	; 248c  .......`.@......
	defb 000h,001h,0ffh,078h,000h,003h,0fah,0f8h,000h,003h,0f5h,0fch,000h,00fh,0fah,0fch	; 249c  ...x............
	defb 000h,00fh,0f8h,0feh,080h,01fh,074h,0feh,0e3h,09eh,0fah,0ffh,0f7h,0ffh,0ddh,0ffh	; 24ac  ......t.........
	defb 0beh,0fbh,0ffh,084h,0efh,077h,075h,006h,0fbh,0fah,022h,081h,0f7h,0f5h,049h,000h	; 24bc  .....wu..."...I.
	defb 0ebh,0eah,014h,094h,0d7h,055h,009h,04ah,06eh,0a8h,014h,086h,0d7h,054h,029h,0d3h	; 24cc  .....U.Jn....T).
	defb 06eh,0a8h,003h,0aah,0b6h,052h,005h,055h,050h,0a4h,003h,0aah,000h,040h,007h,005h	; 24dc  n....R.UP....@..
	defb 000h,0a0h,00ah,002h,000h,000h,004h,005h,000h,000h,00ah,000h,010h,000h,004h,000h	; 24ec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 24fc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 250c  ................
	defb 000h,000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,003h,001h,0f8h,000h,003h	; 251c  ................
	defb 00ch,0beh,000h,007h,0d1h,07bh,0fch,007h,06bh,0f5h,060h,00fh,01fh,000h,000h,00fh	; 252c  .....{..k.`.....
	defb 0c0h,000h,000h,01eh,0c0h,000h,000h,01dh,0e0h,000h,000h,03fh,0f0h,000h,004h,03dh	; 253c  ...........?...=
	defb 0fch,000h,032h,07eh,0feh,000h,0eah,0fdh,0feh,003h,0f1h,0fah,0ffh,01fh,0ebh,0ffh	; 254c  ..2~............
	defb 001h,047h,0d7h,0ffh,002h,083h,0ffh,0fdh,0a1h,040h,0ffh,0eah,050h,010h,01fh,0f5h	; 255c  .G.......@..P...
	defb 080h,000h,03fh,0eah,040h,000h,07fh,0d5h,0a0h,060h,07fh,0bah,04ah,0d0h,0ffh,0fdh	; 256c  ..?.@....`..J...
	defb 000h,000h,0f5h,000h,000h,003h,0fah,000h,000h,007h,0f5h,000h,000h,01bh,0e2h,040h	; 257c  ...............@
	defb 000h,075h,0e0h,000h,003h,0feh,0b0h,000h,03fh,0ebh,040h,004h,07fh,0d5h,0c0h,00ah	; 258c  .u......?.@.....
	defb 0efh,0abh,008h,000h,0fdh,0d6h,010h,000h,0bbh,0a8h,018h,000h,0f5h,055h,000h,000h	; 259c  .............U..
	defb 0fah,0aeh,000h,000h,0f5h,04ch,000h,000h,0aah,018h,000h,000h,0d5h,000h,000h,000h	; 25ac  .....L..........
	defb 0e8h,080h,008h,000h,0d4h,040h,048h,000h,0a8h,0a0h,0a0h,000h,052h,041h,040h,000h	; 25bc  .....@H.....RA@.
	defb 0a8h,080h,000h,000h,055h,000h,000h,000h,0a8h,080h,000h,000h,0d5h,000h,000h,000h	; 25cc  ....U...........
	defb 0aah,000h,000h,000h,051h,000h,000h,000h,080h,000h,080h,000h,050h,005h,000h,000h	; 25dc  ....Q.......P...
	defb 0a8h,0aah,080h,000h,051h,015h,040h,000h,0aah,0aah,080h,000h,055h,054h,000h,000h	; 25ec  ....Q.@.....UT..
	defb 0aeh,000h,000h,000h,015h,080h,000h,000h,0aah,0c0h,000h,000h,004h,0c0h,000h,000h	; 25fc  ................
	defb 002h,0e0h,000h,000h,004h,0e0h,000h,000h,000h,0f0h,000h,000h,000h,0f8h,000h,000h	; 260c  ................
	defb 000h,0f8h,000h,000h,004h,0f4h,000h,000h,00ah,0fch,000h,000h,005h,0feh,000h,000h	; 261c  ................
	defb 000h,0feh,000h,000h,000h,0ffh,080h,000h,000h,0ffh,080h,000h,000h,0ffh,066h,000h	; 262c  ..............f.
	defb 000h,001h,05dh,000h,000h,000h,0afh,000h,010h,000h,05ch,080h,028h,000h,02ah,043h	; 263c  ..].......\.(.*C
	defb 010h,000h,017h,0bfh,008h,000h,02bh,0ffh,014h,000h,015h,0fbh,00ah,000h,02ah,0f5h	; 264c  ......+.......*.
	defb 005h,000h,055h,06ch,00ah,080h,02ah,0bch,007h,040h,045h,078h,003h,080h,002h,0b8h	; 265c  ..Ul..*..@Ex....
	defb 005h,040h,005h,070h,002h,000h,002h,0a8h,001h,000h,001h,050h,000h,000h,000h,0aah	; 266c  .@.p.......P....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 267c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,045h,000h,000h,004h,0abh	; 268c  ...........E....
	defb 000h,000h,000h,005h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,003h,080h	; 269c  ................
	defb 000h,000h,00dh,0c0h,000h,000h,00ah,040h,000h,000h,01ch,0e0h,000h,000h,06eh,0e0h	; 26ac  .......@......n.
	defb 000h,000h,0f4h,0f0h,000h,001h,0fah,0f0h,000h,007h,0f4h,0f0h,080h,00fh,0e8h,0f0h	; 26bc  ................
	defb 070h,03fh,0f4h,0f0h,0afh,07fh,0f8h,0f8h,0d6h,0fdh,0f4h,0fah,0feh,0fbh,0eah,0feh	; 26cc  p?..............
	defb 0ffh,0f5h,0d5h,000h,07dh,0fbh,0a2h,000h,01fh,0ffh,0d1h,000h,007h,0ffh,0a8h,080h	; 26dc  ....}...........
	defb 003h,0ffh,054h,000h,001h,0ffh,088h,086h,000h,0ffh,001h,00dh,000h,07eh,000h,009h	; 26ec  ..T..........~..
	defb 000h,000h,005h,04ah,000h,000h,000h,075h,00ah,082h,0e8h,0abh,025h,055h,075h,05fh	; 26fc  ...J...u....%Uu_
	defb 000h,0eah,0e3h,0ffh,055h,0d7h,0d7h,0afh,02fh,0ffh,0ffh,05fh,0d7h,0ffh,0dfh,0f7h	; 270c  ....U.../.._....
	defb 07fh,0ebh,0ffh,0fah,0b5h,045h,07dh,055h,000h,02ah,0aah,0a0h,000h,000h,044h,000h	; 271c  .....E}U.*....D.
	defb 000h,000h,08ah,000h,000h,000h,025h,020h,000h,000h,000h,048h,000h,000h,000h,000h	; 272c  ......% ...H....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 273c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 274c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 275c  ................
	defb 000h,000h,000h,001h,000h,000h,000h,007h,000h,007h,000h,01dh,0e1h,0fdh,000h,0fah	; 276c  ................
	defb 000h,002h,008h,000h,0a0h,000h,000h,001h,040h,000h,020h,002h,000h,000h,000h,005h	; 277c  ........@. .....
	defb 001h,040h,000h,002h,080h,080h,000h,004h,014h,000h,000h,000h,08ah,080h,000h,004h	; 278c  .@..............
	defb 054h,000h,000h,000h,0aah,000h,000h,000h,040h,000h,000h,000h,0a8h,000h,000h,000h	; 279c  T.......@.......
	defb 000h,000h,000h,000h,080h,000h,000h,003h,040h,000h,000h,00eh,080h,000h,000h,03fh	; 27ac  ........@......?
	defb 000h,000h,000h,0ffh,000h,000h,003h,0ffh,000h,038h,00fh,0ffh,003h,076h,03fh,0ffh	; 27bc  .........8...v?.
	defb 0fah,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 27cc  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0f7h,0ffh	; 27dc  ................
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0feh,0afh,0ffh,0ffh,0ffh,07fh,0fdh	; 27ec  ......W.........
	defb 094h,0e9h,0ffh,0feh,00bh,0d7h,0ffh,0f5h,081h,0ffh,0ffh,0eah,003h,0ffh,0ffh,0f5h	; 27fc  ................
	defb 003h,0ffh,0ffh,0aah,003h,0ffh,0ffh,0d5h,007h,0ffh,0ffh,0e8h,00fh,0ffh,0ffh,0d5h	; 280c  ................
	defb 00fh,0ffh,0ffh,0a8h,01fh,0ffh,0ffh,0d4h,03fh,0ffh,0feh,0eah,07fh,0ffh,0ffh,054h	; 281c  ........?......T
	defb 07fh,0ffh,0feh,0aah,0f7h,0ffh,0fdh,055h,0bfh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,055h	; 282c  .......U.......U
	defb 0ffh,0ffh,0feh,0a2h,0ffh,0ddh,0fdh,041h,0ffh,0bfh,0ffh,0a2h,0ffh,05fh,0ffh,041h	; 283c  .......A....._.A
	defb 0ffh,0aeh,0bfh,080h,0ffh,0d5h,07fh,040h,0ffh,0aah,0ffh,0a0h,0ffh,0f5h,05fh,0c0h	; 284c  .......@......_.
	defb 0ffh,0eah,0afh,0e0h,0ffh,0f5h,05fh,050h,0ffh,0fah,0beh,080h,0fdh,075h,07fh,000h	; 285c  ......_P.....u..
	defb 0ebh,0eah,0beh,080h,0f5h,055h,05dh,000h,0eah,0aah,0beh,000h,0d5h,055h,07dh,000h	; 286c  .....U]......U}.
	defb 0aah,088h,000h,000h,055h,050h,000h,000h,0aah,080h,000h,000h,054h,000h,000h,000h	; 287c  ....UP......T...
	defb 0a8h,000h,000h,000h,044h,000h,000h,020h,028h,000h,000h,000h,000h,000h,000h,080h	; 288c  ....D.. (.......
	defb 0a0h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,080h,000h,000h,000h,040h	; 289c  .......@.......@
	defb 000h,000h,000h,080h,000h,000h,001h,040h,080h,000h,000h,0a0h,000h,000h,001h,040h	; 28ac  .......@.......@
	defb 080h,000h,002h,0a0h,000h,000h,005h,040h,080h,000h,002h,0a0h,040h,000h,005h,040h	; 28bc  .......@....@..@
	defb 080h,000h,002h,080h,020h,000h,005h,040h,040h,000h,002h,080h,008h,000h,000h,000h	; 28cc  .... ..@@.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28dc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 28ec  ................
	defb 000h,000h,001h,074h,000h,000h,000h,0eah,000h,000h,001h,075h,000h,000h,000h,0e2h	; 28fc  ...t.......u....
	defb 000h,000h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 290c  ...A............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 291c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 292c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 293c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 294c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 295c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 296c  ................
	defb 000h,07fh,001h,014h,000h,0aeh,080h,099h,000h,055h,000h,010h,080h,082h,082h,020h	; 297c  .........U..... 
	defb 002h,003h,001h,010h,000h,009h,002h,080h,000h,0a1h,080h,040h,000h,054h,080h,080h	; 298c  ...........@.T..
	defb 000h,028h,040h,040h,000h,055h,042h,000h,000h,00ah,0a1h,000h,000h,015h,072h,080h	; 299c  .(@@.UB.......r.
	defb 000h,000h,0afh,000h,000h,001h,057h,000h,000h,000h,0aah,0c0h,000h,000h,055h,071h	; 29ac  ......W.......Uq
	defb 004h,000h,02ah,0afh,001h,000h,005h,057h,002h,000h,002h,0a7h,001h,000h,004h,051h	; 29bc  ..*....W.......Q
	defb 000h,080h,000h,021h,001h,040h,000h,008h,000h,0a0h,000h,010h,000h,050h,000h,028h	; 29cc  ...!.@.......P.(
	defb 000h,0a8h,000h,000h,000h,070h,000h,010h,000h,038h,000h,004h,000h,054h,000h,000h	; 29dc  .....p...8...T..
	defb 000h,038h,000h,000h,000h,05eh,000h,000h,000h,02ch,000h,000h,000h,006h,000h,000h	; 29ec  .8...^...,......
	defb 0ffh,0eah,083h,0d4h,07fh,0f4h,09fh,0a0h,07fh,0e8h,07dh,040h,03fh,0d0h,07eh,004h	; 29fc  ..........}@?.~.
	defb 01fh,0a0h,035h,048h,017h,0d0h,03ah,080h,00ah,080h,01dh,001h,005h,043h,00ah,002h	; 2a0c  ..5H..:......C..
	defb 00ah,0afh,095h,045h,005h,07eh,06ah,0a2h,002h,0fdh,03dh,044h,001h,0fah,001h,0c0h	; 2a1c  ...E.~j...=D....
	defb 007h,0d4h,000h,01ch,00fh,0e8h,000h,003h,03fh,054h,020h,000h,0ffh,0a8h,008h,000h	; 2a2c  ........?T .....
	defb 0ffh,050h,004h,000h,0fah,0a8h,00ah,000h,0fdh,044h,004h,000h,0fah,002h,000h,000h	; 2a3c  .P.......D......
	defb 0f4h,004h,000h,000h,0bah,002h,000h,000h,05ch,000h,000h,000h,028h,000h,000h,000h	; 2a4c  ........\...(...
	defb 050h,000h,000h,000h,028h,000h,000h,000h,010h,000h,000h,000h,004h,000h,000h,000h	; 2a5c  P...(...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2a6c  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh	; 2a7c  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f5h	; 2a8c  ................
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0f4h	; 2a9c  ................
	defb 0ffh,0ffh,0ffh,0e8h,0ffh,0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0fdh,050h	; 2aac  ...............P
	defb 0ffh,0feh,0bah,0a6h,0ffh,0fdh,05dh,010h,0ffh,0feh,0aah,0a0h,0ffh,0fdh,054h,005h	; 2abc  ......].......T.
	defb 0ffh,0fah,0aah,00ah,0ffh,0fdh,054h,004h,0ffh,0fah,0aah,000h,0ffh,0f5h,054h,000h	; 2acc  ......T.......T.
	defb 0ffh,0eah,0a2h,000h,0ffh,0f5h,044h,000h,0ffh,0eah,000h,000h,0ffh,0f1h,000h,000h	; 2adc  ......D.........
	defb 0ffh,0e8h,000h,000h,0ffh,0f0h,000h,000h,0ffh,0e8h,000h,000h,0ffh,0f0h,000h,000h	; 2aec  ................
	defb 0aah,08ah,0feh,000h,055h,051h,07ch,000h,0aah,000h,0bah,008h,051h,040h,05ch,014h	; 2afc  ....UQ|.....Q@\.
	defb 088h,000h,0bah,00ah,051h,001h,055h,014h,082h,000h,0bah,08ah,049h,001h,075h,015h	; 2b0c  ....Q.U.....I.u.
	defb 082h,000h,0b8h,08ah,004h,000h,074h,001h,020h,000h,0e8h,000h,050h,001h,050h,000h	; 2b1c  ......t. ...P.P.
	defb 000h,003h,0e8h,000h,000h,005h,074h,000h,000h,002h,0f8h,000h,040h,005h,0f0h,000h	; 2b2c  ......t.....@...
	defb 000h,00ah,0e8h,000h,000h,005h,0d0h,000h,002h,00bh,0a0h,000h,004h,001h,0d0h,000h	; 2b3c  ................
	defb 00ah,027h,0a8h,000h,005h,001h,0d0h,000h,00ah,002h,084h,000h,005h,004h,044h,000h	; 2b4c  .'............D.
	defb 008h,000h,0a0h,000h,014h,001h,040h,000h,008h,003h,0a0h,000h,000h,005h,050h,000h	; 2b5c  ......@.......P.
	defb 000h,02bh,0a8h,000h,000h,057h,050h,000h,000h,02eh,0a0h,000h,000h,057h,050h,000h	; 2b6c  .+...WP......WP.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b8c  ................
	defb 080h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h	; 2b9c  ....@...........
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bcc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2bfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c6c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c7c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c8c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2c9c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cac  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cbc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ccc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cdc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cec  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2cfc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d0c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d1c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d2c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d3c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d4c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d5c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d6c  ................

; ======================================================================
; CODIGO 0x2d7c..0x2e19  (157 bytes)
; ======================================================================


como_esta_la_cuesta:		; Compara las dos ruedas y elige una de las ocho inclinaciones
	ld hl,(01d8eh)		;2d7c   ; el sitio en el recorrido
	call altura_en_un_punto		;2d7f   ; del tramo, lo que mide en esa columna
	push de			;2d82   ; DE pasa a IX
	pop ix		;2d83   ; y ya esta en IX
	ld d,a			;2d85
	ld a,(ix+000h)		;2d86   ; el tramo de la rueda de atras
	ld e,a			;2d89   ; el tramo de la rueda de atras, a E
	ld a,(ix+001h)		;2d8a   ; el tramo siguiente
	cp e			;2d8d   ; el tramo siguiente, contra el tramo de la rueda de atras
	jr z,como_esta_la_cuesta_2		;2d8e   ; si: adelante, a 0x2DA1: el tramo de la rueda de atras
	jr c,como_esta_la_cuesta_1		;2d90   ; si: adelante, a 0x2D95: el tramo de la rueda de atras
	ld c,a			;2d92   ; el tramo siguiente, a C
	ld a,e			;2d93   ; el tramo de la rueda de atras, a A
	ld e,c			;2d94   ; el tramo siguiente, a E
como_esta_la_cuesta_1:
	inc a			;2d95   ; el tramo de la rueda de atras + 1
	cp e			;2d96   ; el tramo de la rueda de atras, contra el tramo siguiente
	jr nz,como_esta_la_cuesta_2		;2d97   ; no: adelante, a 0x2DA1: el tramo de la rueda de atras
	ld a,(ix+000h)		;2d99   ; el tramo de la rueda de atras
	and 007h		;2d9c   ; el tramo de la rueda de atras: solo los bits de 7
	ld b,a			;2d9e   ; el tramo de la rueda de atras, a B
	jr como_esta_la_cuesta_4		;2d9f   ; adelante, a 0x2DE4: la inclinacion de la cuesta
como_esta_la_cuesta_2:
	ld bc,00010h		;2da1   ; 16: para sumarlo
	add hl,bc			;2da4   ; HL + 16
	ld a,(ix+000h)		;2da5   ; el tramo de la rueda de atras
	push hl			;2da8   ; guarda HL mientras llama a desnivel_del_tramo
	call desnivel_del_tramo		;2da9   ; lo que sube o baja
	pop hl			;2dac   ; HL otra vez: del tramo, lo que mide en esa columna
	ld e,a			;2dad
	push de			;2dae   ; guarda DE mientras llama a altura_en_un_punto
	call altura_en_un_punto		;2daf   ; del tramo, lo que mide en esa columna
	pop de			;2db2   ; DE otra vez, como en 0x2DAE
	add a,e			;2db3
	ld e,a			;2db4
	sub d			;2db5
	jp p,como_esta_la_cuesta_3		;2db6   ; segun el signo, adelante
	neg		;2db9   ; A, con el signo cambiado
	ld b,000h		;2dbb
	cp 00ah		;2dbd   ; 0x0A?
	jr nc,como_esta_la_cuesta_4		;2dbf   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	inc b			;2dc1
	cp 008h		;2dc2   ; 8?
	jr nc,como_esta_la_cuesta_4		;2dc4   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	inc b			;2dc6
	cp 006h		;2dc7   ; 6?
	jr nc,como_esta_la_cuesta_4		;2dc9   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	inc b			;2dcb
	cp 004h		;2dcc   ; 4?
	jr nc,como_esta_la_cuesta_4		;2dce   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	inc b			;2dd0
	cp 002h		;2dd1   ; 2?
	jr nc,como_esta_la_cuesta_4		;2dd3   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	inc b			;2dd5
	jr como_esta_la_cuesta_4		;2dd6   ; adelante, a 0x2DE4: la inclinacion de la cuesta
como_esta_la_cuesta_3:
	ld b,007h		;2dd8
	cp 004h		;2dda   ; 4?
	jr nc,como_esta_la_cuesta_4		;2ddc   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	dec b			;2dde
	cp 002h		;2ddf   ; 2?
	jr nc,como_esta_la_cuesta_4		;2de1   ; no: adelante, a 0x2DE4: la inclinacion de la cuesta
	dec b			;2de3
como_esta_la_cuesta_4:
	push bc			;2de4   ; guarda BC mientras llama a pinta_la_cuesta
	ld a,b			;2de5
	ld (02e3bh),a		;2de6   ; guarda la inclinacion de la cuesta
	ld hl,02e45h		;2de9   ; donde va la carretera en la pantalla
	add a,l			;2dec   ; A + donde va la carretera en la pantalla
	ld l,a			;2ded
	ld a,h			;2dee
	adc a,000h		;2def   ; A + 0, con el acarreo
	ld h,a			;2df1
	ld a,(hl)			;2df2   ; lee el byte que toca: la altura de la carretera
	ld (01d8dh),a		;2df3   ; guarda la altura de la carretera
	call pinta_la_cuesta		;2df6   ; siete tramos de la carretera, con su altura
	pop bc			;2df9   ; BC otra vez, como en 0x2DE4
	ld a,b			;2dfa
	add a,a			;2dfb   ; de doble en doble, hasta por 4
	add a,a			;2dfc   ; de doble en doble, hasta por 4
	ld b,a			;2dfd
	ld a,(02e44h)		;2dfe   ; la cuenta de los pedales
	and 018h		;2e01   ; la cuenta de los pedales: solo los bits de 0x18
	rrca			;2e03   ; la cuenta de los pedales: gira a la derecha
	rrca			;2e04   ; la cuenta de los pedales: gira a la derecha
	rrca			;2e05   ; la cuenta de los pedales: gira a la derecha
	or b			;2e06   ; la cuenta de los pedales, junto con B
	ld (02e19h),a		;2e07   ; guarda la figura del ciclista
	ld e,060h		;2e0a
	ld d,028h		;2e0c
	cp 018h		;2e0e   ; la cuenta de los pedales: 0x18?
	jr c,como_esta_la_cuesta_5		;2e10   ; si: adelante, a 0x2E14: su linea y su columna
	ld d,030h		;2e12
como_esta_la_cuesta_5:
	ld (02e1ah),de		;2e14   ; guarda su linea y su columna
	ret			;2e18   ; fin de como_esta_la_cuesta

; ----------------------------------------------------------------------
; DATOS variables_2E19: la figura del ciclista; su linea y su columna
;   0x2e19..0x2e1c  (3 bytes)
DATA_variables_2E19:
	defb 000h,000h,000h	; 2e19

; ======================================================================
; CODIGO 0x2e1c..0x2e3b  (31 bytes)
; ======================================================================


altura_en_un_punto:		; Del tramo, lo que mide en esa columna
	push hl			;2e1c   ; guarda HL mientras llama a tramo_del_recorrido
	push hl			;2e1d   ; guarda HL mientras llama a tramo_del_recorrido
	call tramo_del_recorrido		;2e1e   ; DE, el tramo en el que esta X
	ex de,hl			;2e21   ; HL pasa a DE: DE, el tramo en el que esta X
	pop hl			;2e22   ; HL otra vez, como en 0x2E1D
	ld a,(de)			;2e23   ; lee el byte que toca
	and 007h		;2e24   ; A: solo los bits de 7
	add a,a			;2e26   ; de doble en doble, hasta por 16
	add a,a			;2e27   ; de doble en doble, hasta por 16
	add a,a			;2e28   ; de doble en doble, hasta por 16
	add a,a			;2e29   ; de doble en doble, hasta por 16
	ld c,a			;2e2a
	ld a,l			;2e2b
	and 00fh		;2e2c   ; A: solo los bits de 0x0F
	add a,c			;2e2e
	ld hl,01d9ah		;2e2f   ; ocho tramos por dieciseis columnas
	add a,l			;2e32   ; A + ocho tramos por dieciseis columnas
	ld l,a			;2e33
	ld a,h			;2e34
	adc a,000h		;2e35   ; A + 0, con el acarreo
	ld h,a			;2e37
	ld a,(hl)			;2e38   ; lee el byte que toca
	pop hl			;2e39   ; HL otra vez, como en 0x2E1C
	ret			;2e3a   ; fin de altura_en_un_punto

; ----------------------------------------------------------------------
; DATOS variables_de_la_subida: La inclinacion, la marcha, el pedaleo, la
;   velocidad y sus cuentas
;   0x2e3b..0x2e45  (10 bytes)
DATA_variables_de_la_subida:
	defb 000h,005h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e3b  ..........

; ----------------------------------------------------------------------
; DATOS altura_por_inclinacion: Donde va la carretera en la pantalla
;   0x2e45..0x2e4d  (8 bytes)
DATA_altura_por_inclinacion:
	defb 04fh,050h,051h,052h,053h,054h,055h,056h	; 2e45  OPQRSTUV

; ======================================================================
; CODIGO 0x2e4d..0x2ee0  (147 bytes)
; ======================================================================


avanza:		; Con la marcha, el pedaleo y la cuesta
	ld a,(02e3bh)		;2e4d   ; la inclinacion de la cuesta
	add a,a			;2e50   ; x 2: la inclinacion de la cuesta
	ld hl,02ee0h		;2e51   ; por inclinacion
	add a,l			;2e54   ; y se le suma L, para llegar al sitio
	ld l,a			;2e55   ; la inclinacion de la cuesta + + por inclinacion, a L
	ld a,h			;2e56
	adc a,000h		;2e57   ; A + 0, con el acarreo
	ld h,a			;2e59
	ld c,(hl)			;2e5a   ; C, byte bajo: el ritmo del pedaleo
	inc hl			;2e5b   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;2e5c   ; B, byte alto: el ritmo del pedaleo
	push bc			;2e5d   ; guarda BC: hace falta para otra cosa (el ritmo del pedaleo)
	ld a,(02e3dh)		;2e5e   ; el ritmo del pedaleo
	add a,a			;2e61   ; x 2: el ritmo del pedaleo
	ld c,a			;2e62   ; el ritmo del pedaleo + el ritmo del pedaleo, a C
	add a,a			;2e63   ; x 4: el ritmo del pedaleo
	add a,a			;2e64   ; x 4: el ritmo del pedaleo
	add a,c			;2e65   ; y se le suma C, para llegar al sitio
	ld c,a			;2e66   ; sigue la cuenta del sitio en la tabla
	ld a,(02e3ch)		;2e67   ; la marcha
	add a,c			;2e6a   ; y se le suma C, para llegar al sitio
	ld hl,02f2dh		;2e6b   ; diez ritmos por diez marchas
	add a,l			;2e6e   ; y se le suma L, para llegar al sitio
	ld l,a			;2e6f   ; sigue la cuenta del sitio en la tabla
	ld a,h			;2e70
	adc a,000h		;2e71   ; A + 0, con el acarreo
	ld h,a			;2e73
	ld a,(hl)			;2e74   ; lee el byte que toca
	ld d,a			;2e75
	ld a,(02e3bh)		;2e76   ; la inclinacion de la cuesta
	ld hl,02ff5h		;2e79   ; por inclinacion
	add a,l			;2e7c   ; la inclinacion de la cuesta + por inclinacion, byte bajo
	ld l,a			;2e7d   ; la inclinacion de la cuesta + por inclinacion, a L
	ld a,h			;2e7e
	adc a,000h		;2e7f   ; A + 0, con el acarreo
	ld h,a			;2e81
	ld e,(hl)			;2e82
	ld hl,(02e42h)		;2e83   ; la velocidad, con decimales
	pop bc			;2e86   ; BC otra vez, como en 0x2E5D
	add hl,bc			;2e87   ; la velocidad, con decimales + BC
	ld a,d			;2e88
	add a,h			;2e89   ; A + la velocidad, con decimales, byte alto
	ld h,a			;2e8a
	jp p,avanza_1		;2e8b   ; segun el signo, adelante
	xor a			;2e8e   ; A a cero, y sin acarreo
	ld l,a			;2e8f
	jr avanza_2		;2e90   ; adelante, a 0x2E9C: la velocidad, con decimales
avanza_1:
	cp e			;2e92
	jr c,avanza_2		;2e93   ; si: adelante, a 0x2E9C: la velocidad, con decimales
	sub d			;2e95
	cp 03bh		;2e96   ; 0x3B, el tope de la tabla de avances
	jr c,avanza_2		;2e98   ; si: adelante, a 0x2E9C: la velocidad, con decimales
	ld a,03bh		;2e9a
avanza_2:
	ld h,a			;2e9c
	ld (02e42h),hl		;2e9d   ; guarda la velocidad, con decimales
	ld c,a			;2ea0
	ld b,000h		;2ea1   ; B a cero: solo cuenta C
	ld hl,02ef1h		;2ea3   ; sesenta
	add hl,bc			;2ea6   ; sesenta + BC
	ld c,(hl)			;2ea7   ; C, de sesenta
	ld hl,(01d90h)		;2ea8   ; el sitio en el recorrido, con decimales
	ld a,h			;2eab   ; el sitio en el recorrido, con decimales, byte alto, a A
	cp 060h		;2eac   ; en la linea de meta empieza a frenar
	jr c,avanza_4		;2eae   ; si: adelante, a 0x2ECE: el sitio en el recorrido, con decimales
	ld a,l			;2eb0   ; el sitio en el recorrido, con decimales, byte bajo, a A
	cp 040h		;2eb1   ; el sitio en el recorrido, con decimales, byte bajo: 0x40?
	jr c,avanza_3		;2eb3   ; si: adelante, a 0x2EC3: lo que falta para el cronometro
	srl c		;2eb5   ; la mitad de avance
	cp 060h		;2eb7   ; el sitio en el recorrido, con decimales, byte bajo: 0x60?
	jr c,avanza_3		;2eb9   ; si: adelante, a 0x2EC3: lo que falta para el cronometro
	srl c		;2ebb   ; entre 2: la mitad de avance
	cp 070h		;2ebd   ; el sitio en el recorrido, con decimales, byte bajo: 0x70?
	jr c,avanza_3		;2ebf   ; si: adelante, a 0x2EC3: lo que falta para el cronometro
	srl c		;2ec1   ; entre 2: la mitad de avance
avanza_3:
	ld a,(03362h)		;2ec3   ; lo que falta para el cronometro
	and a			;2ec6   ; es cero? (lo que falta para el cronometro)
	jr nz,avanza_4		;2ec7   ; no: adelante, a 0x2ECE: el sitio en el recorrido, con decimales
	ld a,01ch		;2ec9   ; veintiocho vueltas hasta cerrar
	ld (03362h),a		;2ecb   ; guarda lo que falta para el cronometro
avanza_4:
	add hl,bc			;2ece   ; el sitio en el recorrido, con decimales + BC
	ld a,c			;2ecf   ; sesenta, a A
	ld (01d90h),hl		;2ed0   ; guarda el sitio en el recorrido, con decimales
	srl h		;2ed3   ; la mitad: el sitio va de dos en dos
	rr l		;2ed5   ; el sitio en el recorrido, con decimales, byte bajo: a la derecha, con el acarreo
	ld (01d8eh),hl		;2ed7   ; guarda el sitio en el recorrido
	ld hl,02e44h		;2eda   ; la cuenta de los pedales
	add a,(hl)			;2edd   ; sesenta + la cuenta de los pedales
	ld (hl),a			;2ede   ; lo guarda en la cuenta de los pedales
	ret			;2edf   ; fin de avanza

; ----------------------------------------------------------------------
; DATOS empuje_de_la_cuesta: Por inclinacion: lo que frena o acelera
;   0x2ee0..0x2ef0  (16 bytes)
DATA_empuje_de_la_cuesta:
	defb 080h,0fch,080h,0fdh,000h,0feh,080h,0feh,000h,0ffh,080h,0ffh,040h,000h,0c0h,000h	; 2ee0  ............@...

; ----------------------------------------------------------------------
; DATOS suelto_2EF0: Un byte que nadie usa
;   0x2ef0..0x2ef1  (1 bytes)
DATA_suelto_2EF0:
	defb 001h	; 2ef0

; ----------------------------------------------------------------------
; DATOS avance_por_velocidad: Sesenta
;   0x2ef1..0x2f2d  (60 bytes)
DATA_avance_por_velocidad:
	defb 001h,002h,002h,003h,003h,003h,003h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 2ef1  ................
	defb 004h,004h,004h,004h,004h,004h,004h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 2f01  ................
	defb 005h,005h,005h,005h,005h,005h,005h,006h,006h,006h,006h,006h,006h,006h,006h,007h	; 2f11  ................
	defb 007h,007h,007h,008h,008h,009h,009h,00ah,00bh,00ch,00dh,00eh	; 2f21  ............

; ----------------------------------------------------------------------
; DATOS empuje_del_pedaleo: Diez ritmos por diez marchas
;   0x2f2d..0x2f91  (100 bytes)
DATA_empuje_del_pedaleo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,003h,002h,002h,001h,001h	; 2f2d  ................
	defb 000h,000h,000h,000h,004h,004h,002h,002h,002h,002h,002h,002h,000h,000h,005h,004h	; 2f3d  ................
	defb 003h,003h,003h,003h,003h,003h,001h,001h,005h,004h,004h,004h,004h,004h,005h,005h	; 2f4d  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,006h,006h,006h,006h,006h,006h,006h,006h	; 2f5d  ................
	defb 006h,006h,007h,007h,008h,008h,006h,006h,006h,006h,007h,007h,008h,008h,009h,009h	; 2f6d  ................
	defb 006h,006h,007h,007h,008h,008h,009h,009h,00ah,00ah,006h,007h,007h,007h,007h,007h	; 2f7d  ................
	defb 009h,009h,00ah,00ah	; 2f8d

; ----------------------------------------------------------------------
; DATOS gasto_del_pedaleo: Diez ritmos por diez marchas; en positivo, descansa
;   0x2f91..0x2ff5  (100 bytes)
DATA_gasto_del_pedaleo:
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,000h,000h,004h,004h,006h,006h	; 2f91  ................
	defb 008h,008h,008h,008h,0fah,0fah,004h,004h,004h,004h,004h,004h,008h,008h,0f6h,0fah	; 2fa1  ................
	defb 000h,000h,000h,000h,000h,000h,006h,006h,0f6h,0fah,0fah,0fah,0fah,0fah,0f6h,0f6h	; 2fb1  ................
	defb 0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f6h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 2fc1  ................
	defb 0f0h,0f0h,0c4h,0c4h,0b0h,0b0h,0f0h,0f0h,0f0h,0f0h,0c4h,0c4h,0b0h,0b0h,0a0h,0a0h	; 2fd1  ................
	defb 0f0h,0f0h,0c4h,0c4h,0b0h,0b0h,0a0h,0a0h,082h,082h,0f0h,0c4h,0c4h,0c4h,0c4h,0c4h	; 2fe1  ................
	defb 0a0h,0a0h,082h,082h	; 2ff1

; ----------------------------------------------------------------------
; DATOS velocidad_maxima: Por inclinacion
;   0x2ff5..0x2ffd  (8 bytes)
DATA_velocidad_maxima:
	defb 016h,026h,02eh,032h,034h,037h,038h,03bh	; 2ff5  .&.2478;

; ======================================================================
; CODIGO 0x2ffd..0x3061  (100 bytes)
; ======================================================================


cuenta_las_pedaladas:		; Cada vez que cambian izquierda o derecha; cada diez cuadros hace la media
	call mira_el_mando		;2ffd   ; un bit por direccion
	ld hl,02e40h		;3000   ; los mandos del cuadro anterior
	ld de,02e3fh		;3003   ; las pedaladas de estos diez cuadros
	ld c,a			;3006   ; izquierda y derecha valen lo mismo
	rrca			;3007   ; entre 2: un bit por direccion
	or c			;3008
	and 001h		;3009   ; A: solo los bits de 1
	cp (hl)			;300b   ; A, contra los mandos del cuadro anterior
	jr z,cuenta_las_pedaladas_1		;300c   ; si: adelante, a 0x3012: la cuenta de los diez cuadros
	ld (hl),a			;300e   ; lo guarda en los mandos del cuadro anterior
	ex de,hl			;300f   ; HL pasa a DE: los mandos del cuadro anterior
	inc (hl)			;3010   ; las pedaladas de estos diez cuadros + 1
	ex de,hl			;3011   ; HL pasa a DE, y al reves
cuenta_las_pedaladas_1:
	ld hl,02e41h		;3012   ; la cuenta de los diez cuadros
	inc (hl)			;3015   ; la cuenta de los diez cuadros + 1
	ld a,(hl)			;3016   ; lee la cuenta de los diez cuadros
	cp 00ah		;3017   ; cada diez cuadros
	jr c,cuenta_las_pedaladas_2		;3019   ; si: adelante, a 0x3029: un bit por direccion
	ld (hl),000h		;301b   ; 0, en la cuenta de los diez cuadros
	ex de,hl			;301d   ; HL pasa a DE: la cuenta de los diez cuadros
	ld c,(hl)			;301e   ; C, de las pedaladas de estos diez cuadros
	ld (hl),000h		;301f   ; 0, en las pedaladas de estos diez cuadros
	ld hl,02e3dh		;3021   ; el ritmo del pedaleo
	ld a,(hl)			;3024   ; lee el ritmo del pedaleo
	add a,c			;3025   ; el ritmo del pedaleo + las pedaladas de estos diez cuadros
	srl a		;3026   ; la media con el ritmo de antes
	ld (hl),a			;3028   ; lo guarda en el ritmo del pedaleo
cuenta_las_pedaladas_2:
	ret			;3029   ; fin de cuenta_las_pedaladas
cambia_de_marcha:		; Arriba o abajo, de 0 a 9
	call mira_el_mando		;302a   ; un bit por direccion
	ld hl,03061h		;302d   ; si sigue pulsada la tecla de la marcha
	and 00ch		;3030   ; A: solo los bits de 0x0C
	jr z,cambia_de_marcha_3		;3032   ; si: adelante, a 0x305E
	ld d,a			;3034
	ld a,(hl)			;3035   ; lee si sigue pulsada la tecla de la marcha
	and a			;3036   ; mira si A es cero
	ret nz			;3037   ; sale de cambia_de_marcha si no es cero
	ld (hl),001h		;3038   ; 1, en si sigue pulsada la tecla de la marcha
	ld hl,02e3ch		;303a   ; la marcha
	ld a,d			;303d
	and 008h		;303e   ; A: solo los bits de 8
	ld a,(hl)			;3040   ; lee la marcha
	jr z,cambia_de_marcha_1		;3041   ; si: adelante, a 0x3049: la cifra de la marcha
	inc a			;3043   ; la marcha + 1
	cp 00ah		;3044   ; la marcha: 0x0A?
	ret nc			;3046   ; sale de cambia_de_marcha si es mayor o igual
	jr cambia_de_marcha_2		;3047   ; adelante, a 0x304C: la cifra de la marcha
cambia_de_marcha_1:
	sub 001h		;3049   ; la marcha - 1
	ret c			;304b   ; sale de cambia_de_marcha si hay acarreo
cambia_de_marcha_2:
	ld (hl),a			;304c   ; lo guarda en la marcha
	add a,030h		;304d   ; la marcha + 0x30
	ld (03062h),a		;304f   ; guarda la cifra de la marcha
	ld ix,03062h		;3052   ; la cifra de la marcha
	ld b,088h		;3056
	ld c,0f0h		;3058
	call escribe_en_grande		;305a   ; cifras de 8 por 16, hasta un 0xFF
	ret			;305d   ; fin de cambia_de_marcha
cambia_de_marcha_3:
	ld (hl),000h		;305e   ; 0, en si sigue pulsada la tecla de la marcha
	ret			;3060   ; fin de cambia_de_marcha

; ----------------------------------------------------------------------
; DATOS variables_3061: si sigue pulsada la tecla de la marcha; la cifra de la
;   marcha
;   0x3061..0x3064  (3 bytes)
DATA_variables_3061:
	defb 000h,035h,0ffh	; 3061

; ======================================================================
; CODIGO 0x3064..0x30b6  (82 bytes)
; ======================================================================


cansancio:		; Segun el pedaleo y la marcha; a cero, deja de pedalear
	ld a,(02e3dh)		;3064   ; el ritmo del pedaleo
	add a,a			;3067   ; el ritmo, por dos
	ld c,a			;3068   ; el ritmo del pedaleo + el ritmo del pedaleo, a C
	add a,a			;3069   ; por cuatro
	add a,a			;306a   ; por ocho
	add a,c			;306b   ; y por diez: diez marchas por fila
	ld c,a			;306c   ; sigue la cuenta del sitio en la tabla
	ld a,(02e3ch)		;306d   ; la marcha
	add a,c			;3070   ; y se le suma C, para llegar al sitio
	ld hl,02f91h		;3071   ; diez ritmos por diez marchas
	add a,l			;3074   ; y se le suma L, para llegar al sitio
	ld l,a			;3075   ; sigue la cuenta del sitio en la tabla
	ld a,h			;3076
	adc a,000h		;3077   ; A + 0, con el acarreo
	ld h,a			;3079
	ld a,(hl)			;307a   ; lee el byte que toca: con el bit 7, gasta; si no, descansa
	ld c,a			;307b   ; con el bit 7, gasta; si no, descansa
	ld b,0ffh		;307c
	ld hl,(030b6h)		;307e   ; la energia
	and a			;3081   ; mira si A es cero
	jp m,cansancio_1		;3082   ; segun el signo, adelante
	ld b,000h		;3085   ; B a cero: solo cuenta C
	ld a,h			;3087   ; la energia, byte alto, a A
	cp 03ch		;3088   ; como mucho, llena
	jr nc,cansancio_2		;308a   ; no: adelante, a 0x308D: agotado
cansancio_1:
	add hl,bc			;308c   ; la energia + BC
cansancio_2:
	bit 7,h		;308d   ; bit 7 de la energia, byte alto?
	jr z,cansancio_3		;308f   ; no: adelante, a 0x3098: la energia
	ld hl,00000h		;3091   ; agotado
	xor a			;3094   ; A a cero, para y deja de pedalear
	ld (02e3dh),a		;3095   ; y deja de pedalear
cansancio_3:
	ld de,030b6h		;3098   ; la energia
	ex de,hl			;309b   ; HL pasa a DE: agotado
	ld (hl),e			;309c   ; guarda agotado, byte bajo en la energia
	inc hl			;309d   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;309e   ; guarda agotado, byte alto en la energia
	ld (030dbh),hl		;309f   ; guarda que valor ensenia la barra
	ld b,007h		;30a2
	ld c,034h		;30a4
	ld (030dfh),bc		;30a6   ; guarda sus casillas y lo que vale la ultima
	ld b,098h		;30aa
	ld c,038h		;30ac
	ld (030ddh),bc		;30ae   ; guarda el sitio de la barra
	call pinta_una_barra		;30b2   ; siete casillas
	ret			;30b5   ; fin de cansancio

; ----------------------------------------------------------------------
; DATOS variables_30B6: la energia; la energia, byte alto
;   0x30b6..0x30b8  (2 bytes)
DATA_variables_30B6:
	defb 000h,010h	; 30b6

; ======================================================================
; CODIGO 0x30b8..0x30db  (35 bytes)
; ======================================================================


barra_de_la_velocidad:		; Siete casillas
	xor a			;30b8   ; A a cero, y sin acarreo
	ld hl,02e43h		;30b9   ; la velocidad
	ld (030dbh),hl		;30bc   ; guarda que valor ensenia la barra
	ld b,007h		;30bf
	ld c,034h		;30c1
	ld (030dfh),bc		;30c3   ; guarda sus casillas y lo que vale la ultima
	ld b,088h		;30c7
	ld c,038h		;30c9
	ld (030ddh),bc		;30cb   ; guarda el sitio de la barra
	call pinta_una_barra		;30cf   ; siete casillas
	ret			;30d2   ; fin de barra_de_la_velocidad
pinta_una_barra:		; Siete casillas
	push hl			;30d3   ; guarda HL mientras llama a una_barra
	push bc			;30d4   ; guarda BC mientras llama a una_barra
	call una_barra		;30d5   ; de la ultima casilla a la primera
	pop bc			;30d8   ; BC otra vez, como en 0x30D4
	pop hl			;30d9   ; HL otra vez, como en 0x30D3
	ret			;30da   ; fin de pinta_una_barra

; ----------------------------------------------------------------------
; DATOS variables_de_la_barra: Que valor ensenia, donde y cuantas casillas
;   0x30db..0x30e1  (6 bytes)
DATA_variables_de_la_barra:
	defb 000h,000h,000h,000h,000h,000h	; 30db

; ======================================================================
; CODIGO 0x30e1..0x3130  (79 bytes)
; ======================================================================


una_barra:		; De la ultima casilla a la primera
	ld bc,(030ddh)		;30e1   ; el sitio de la barra
	call casilla_a_vram		;30e5   ; de la linea B y la columna C, en puntos, a HL
	ld ix,(030dbh)		;30e8   ; que valor ensenia la barra
	ld d,(ix+000h)		;30ec   ; el valor que ensenia
	res 0,d		;30ef   ; quita el bit 0 del valor que ensenia
	ld bc,(030dfh)		;30f1   ; sus casillas y lo que vale la ultima
una_barra_1:
	ld a,d			;30f5   ; el valor que ensenia, a A
	sub c			;30f6   ; el valor que ensenia - sus casillas y lo que vale la ultima
	ld e,a			;30f7   ; el valor que ensenia - sus casillas y lo que vale, a E
	ld a,000h		;30f8
	jr c,una_barra_2		;30fa   ; si: adelante, a 0x3104: una casilla, de vacia a llena en cinco pasos
	ld d,c			;30fc   ; sus casillas y lo que vale la ultima, byte bajo, a D
	ld a,e			;30fd   ; el valor que ensenia - sus casillas y lo que vale, a A
	cp 008h		;30fe   ; el valor que ensenia - sus casillas y lo que vale: 8?
	jr c,una_barra_2		;3100   ; si: adelante, a 0x3104: una casilla, de vacia a llena en cinco pasos
	ld a,008h		;3102
una_barra_2:
	srl a		;3104   ; A: entre 2
	call trozo_de_la_barra		;3106   ; una casilla, de vacia a llena en cinco pasos
	ld a,c			;3109
	sub 008h		;310a   ; A - 8
	ld c,a			;310c
	djnz una_barra_1		;310d   ; repite desde 0x30F5, B vueltas
	ret			;310f   ; fin de una_barra
trozo_de_la_barra:		; Una casilla, de vacia a llena en cinco pasos
	push de			;3110   ; guarda DE mientras llama a copia_a_vram
	push hl			;3111   ; guarda HL mientras llama a copia_a_vram
	push bc			;3112   ; guarda BC mientras llama a copia_a_vram
	add a,a			;3113   ; de doble en doble, hasta por 8
	add a,a			;3114   ; de doble en doble, hasta por 8
	add a,a			;3115   ; de doble en doble, hasta por 8
	ld de,03130h		;3116   ; cinco, de vacio a lleno
	add a,e			;3119   ; A + cinco, de vacio a lleno, byte bajo
	ld e,a			;311a
	ld a,d			;311b
	adc a,000h		;311c   ; A + 0, con el acarreo
	ld d,a			;311e
	ld bc,00006h		;311f
	ex de,hl			;3122   ; HL pasa a DE, y al reves
	call copia_a_vram		;3123   ; BC bytes de HL a DE
	pop bc			;3126   ; BC otra vez, como en 0x3112
	pop hl			;3127   ; HL otra vez, como en 0x3111
	ld de,00040h		;3128   ; 64: para restarlo
	and a			;312b   ; quita el acarreo antes de restar
	sbc hl,de		;312c   ; HL - 64: para restarlo
	pop de			;312e   ; DE otra vez, como en 0x3110
	ret			;312f   ; fin de trozo_de_la_barra

; ----------------------------------------------------------------------
; DATOS trozos_de_las_barras: Cinco, de vacio a lleno
;   0x3130..0x3158  (40 bytes)
DATA_trozos_de_las_barras:
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h	; 3130  ................
	defb 0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech	; 3140  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 3150  ........

; ======================================================================
; CODIGO 0x3158..0x3274  (284 bytes)
; ======================================================================


pinta_el_marcador:		; Las montanias, los letreros, el perfil y los pedales
	ld a,047h		;3158
	call pantalla_de_un_color		;315a   ; borra los puntos y pone el color A
	ld hl,07d31h		;315d   ; 768, del Spectrum
	ld de,02000h		;3160
	ld b,018h		;3163
	ld c,020h		;3165
	call colores_de_un_dibujo		;3167   ; los del Spectrum, pasados a los del MSX
	ld hl,082b1h		;316a   ; 13 por 8 casillas
	ld b,080h		;316d
	ld c,048h		;316f
	ld d,008h		;3171
	ld e,00dh		;3173
	call ensenia_un_dibujo		;3175   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,085f1h		;3178   ; 5 por 2 casillas
	ld b,0a0h		;317b
	ld c,008h		;317d
	ld d,002h		;317f
	ld e,005h		;3181
	call ensenia_un_dibujo		;3183   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08641h		;3186   ; 5 por 2 casillas
	ld b,0a0h		;3189
	ld c,0c8h		;318b
	ld d,002h		;318d
	ld e,005h		;318f
	call ensenia_un_dibujo		;3191   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,086b9h		;3194   ; 7 por 3 casillas
	ld b,088h		;3197
	ld c,0b8h		;3199
	ld d,003h		;319b
	ld e,007h		;319d
	call ensenia_un_dibujo		;319f   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08761h		;31a2   ; 6 casillas
	ld b,080h		;31a5
	ld c,008h		;31a7
	ld d,001h		;31a9
	ld e,006h		;31ab
	call ensenia_un_dibujo		;31ad   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08791h		;31b0   ; 6 casillas
	ld b,090h		;31b3
	ld c,008h		;31b5
	ld d,001h		;31b7
	ld e,006h		;31b9
	call ensenia_un_dibujo		;31bb   ; D filas de E casillas, de la memoria a la VRAM
	ld ix,03505h		;31be
	ld b,0b0h		;31c2
	ld c,008h		;31c4
	call escribe_en_grande		;31c6   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,01751h		;31c9
	ld b,0b0h		;31cd
	ld c,0c8h		;31cf
	call escribe_en_grande		;31d1   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,03062h		;31d4   ; la cifra de la marcha
	ld b,088h		;31d8
	ld c,0f0h		;31da
	call escribe_en_grande		;31dc   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,03274h		;31df   ; tres, de 16 por 16
	ld de,03800h		;31e2
	ld bc,00060h		;31e5
	call copia_a_vram		;31e8   ; BC bytes de HL a DE
	ret			;31eb   ; fin de pinta_el_marcador
sube_en_el_perfil:		; El punto que se mueve por el dibujo del recorrido
	ld hl,(01d8eh)		;31ec   ; el sitio en el recorrido
	call tramo_del_recorrido		;31ef   ; DE, el tramo en el que esta X
	push hl			;31f2   ; guarda HL: hace falta para otra cosa
	and a			;31f3   ; quita el acarreo antes de restar
	sbc hl,bc		;31f4   ; HL - BC
	srl h		;31f6   ; entre 2: DE, el tramo en el que esta X
	rr l		;31f8   ; L: a la derecha, con el acarreo
	srl h		;31fa   ; entre 2: DE, el tramo en el que esta X
	rr l		;31fc   ; L: a la derecha, con el acarreo
	srl h		;31fe   ; entre 2: quita el acarreo antes de restar
	rr l		;3200   ; L: a la derecha, con el acarreo
	ld a,l			;3202
	add a,050h		;3203   ; A + 0x50
	ld c,a			;3205
	ld a,(032f2h)		;3206   ; la linea del punto, byte alto
	ld b,a			;3209   ; la linea del punto, byte alto, a B
	ld a,(032f3h)		;320a   ; la columna del punto
	cp c			;320d   ; la columna del punto, contra C
	pop hl			;320e   ; HL otra vez: la columna del punto
	jr z,pon_el_punto		;320f   ; si: la mitad de las vueltas, de otro color
	ld a,c			;3211
	ld (032f3h),a		;3212   ; guarda la columna del punto
	ld a,(hl)			;3215   ; lee el byte que toca
	inc hl			;3216   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;3217
	inc hl			;3218   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;3219
	inc hl			;321a   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;321b
	rrca			;321c   ; A: gira a la derecha
	rrca			;321d   ; A: gira a la derecha
	and 007h		;321e   ; A: solo los bits de 7
	ld l,a			;3220
	ld h,000h		;3221   ; H a cero, para multiplicar solo L
	add hl,hl			;3223   ; HL x 2, y ya esta
	ld de,032e1h		;3224   ; por inclinacion
	add hl,de			;3227   ; HL + por inclinacion
	ld e,(hl)			;3228   ; E, byte bajo: la linea del punto en el perfil
	inc hl			;3229   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;322a   ; D, byte alto: la linea del punto en el perfil
	ld hl,(032f1h)		;322b   ; la linea del punto en el perfil
	add hl,de			;322e   ; la linea del punto en el perfil + DE
	ld (032f1h),hl		;322f   ; guarda la linea del punto en el perfil
	ld b,h			;3232   ; la linea del punto en el perfil, byte alto, a B
pon_el_punto:		; La mitad de las vueltas, de otro color
	ld hl,032d4h		;3233   ; la cuenta del parpadeo del punto
	inc (hl)			;3236   ; la cuenta del parpadeo del punto + 1
	ld a,(hl)			;3237   ; lee la cuenta del parpadeo del punto
	and 004h		;3238   ; la cuenta del parpadeo del punto: solo los bits de 4
	ld e,00fh		;323a
	jr z,sprites_del_punto		;323c   ; si: dos sprites, uno encima del otro
	ld e,004h		;323e
sprites_del_punto:		; Dos sprites, uno encima del otro
	ld a,b			;3240   ; la linea del punto, byte alto, a A
	sub 009h		;3241   ; la linea del punto, byte alto - 9
	ld b,a			;3243   ; la linea del punto, byte alto, a B
	ld d,000h		;3244
	call pon_un_sprite		;3246   ; uno solo, y corta la lista detras
	ld d,000h		;3249
	ld e,00ah		;324b
	ld d,001h		;324d
	ld e,004h		;324f
	ret			;3251   ; fin de sprites_del_punto
pon_un_sprite:		; Uno solo, y corta la lista detras
	ld hl,01b00h		;3252
	ld a,d			;3255
	add a,a			;3256   ; de doble en doble, hasta por 4
	add a,a			;3257   ; de doble en doble, hasta por 4
	ld l,a			;3258
	ld a,b			;3259
	call un_byte_a_vram		;325a   ; A, en HL
	inc hl			;325d   ; HL al byte siguiente, para la proxima
	ld a,c			;325e
	call un_byte_a_vram		;325f   ; A, en HL
	inc hl			;3262   ; HL al byte siguiente, para la proxima
	ld a,d			;3263
	add a,a			;3264   ; de doble en doble, hasta por 4
	add a,a			;3265   ; de doble en doble, hasta por 4
	call un_byte_a_vram		;3266   ; A, en HL
	inc hl			;3269   ; HL al byte siguiente, para la proxima
	ld a,e			;326a
	call un_byte_a_vram		;326b   ; A, en HL
	ld hl,01b0ch		;326e
	jp quita_los_sprites		;3271   ; para el VDP en el primero que toque

; ----------------------------------------------------------------------
; DATOS sprites_del_punto_dibujos: Tres, de 16 por 16
;   0x3274..0x32d4  (96 bytes)
DATA_sprites_del_punto_dibujos:
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 3274  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3284  ................
	defb 000h,000h,000h,004h,00ch,013h,020h,040h,020h,013h,00ch,004h,000h,000h,000h,000h	; 3294  ...... @ .......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 32a4  ................
	defb 000h,000h,000h,004h,00ch,01fh,03fh,07fh,03fh,01fh,00ch,004h,000h,000h,000h,000h	; 32b4  ......?.?.......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 32c4  ................

; ----------------------------------------------------------------------
; DATOS var_32D4: La cuenta del parpadeo del punto
;   0x32d4..0x32e1  (13 bytes)
DATA_var_32D4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 32d4  .............

; ----------------------------------------------------------------------
; DATOS pendiente_en_el_perfil: Por inclinacion
;   0x32e1..0x32f1  (16 bytes)
DATA_pendiente_en_el_perfil:
	defb 070h,0feh,0c0h,0feh,010h,0ffh,060h,0ffh,0b0h,0ffh,000h,000h,050h,000h,0a0h,000h	; 32e1  p.....`.....P...

; ----------------------------------------------------------------------
; DATOS variables_32F1: la linea del punto en el perfil; la linea del punto,
;   byte alto; la columna del punto
;   0x32f1..0x32f4  (3 bytes)
DATA_variables_32F1:
	defb 000h,0b8h,000h	; 32f1

; ======================================================================
; CODIGO 0x32f4..0x3362  (110 bytes)
; ======================================================================


mira_la_meta:		; Al llegar arriba acerca el cronometro y para los relojes
	ld hl,03362h		;32f4   ; lo que falta para el cronometro
	ld a,(hl)			;32f7   ; lee lo que falta para el cronometro
	and a			;32f8   ; mira si A es cero
	ret z			;32f9   ; sale de mira_la_meta si es cero
	dec (hl)			;32fa   ; lo que falta para el cronometro - 1
	jr z,acaba_la_etapa		;32fb   ; si: guarda el tiempo y pasa al jugador siguiente
	cp 00ch		;32fd   ; a doce vueltas del final
	jr nz,mira_la_meta_1		;32ff   ; no: adelante, a 0x3306: que no se salga por la derecha
	ld hl,01746h		;3301   ; si los relojes estan en marcha
	ld (hl),000h		;3304   ; los relojes se paran
mira_la_meta_1:
	add a,a			;3306   ; de doble en doble, hasta por 8
	add a,a			;3307   ; de doble en doble, hasta por 8
	add a,a			;3308   ; de doble en doble, hasta por 8
	add a,018h		;3309   ; A + 0x18
	cp 0b8h		;330b   ; que no se salga por la derecha
	jr nc,mira_la_meta_2		;330d   ; no: adelante, a 0x3311: la columna del cronometro
	ld a,0b8h		;330f   ; 0xB8, para la columna del cronometro
mira_la_meta_2:
	ld (03363h),a		;3311   ; guarda la columna del cronometro
	ret			;3314   ; fin de mira_la_meta
acaba_la_etapa:		; Guarda el tiempo y pasa al jugador siguiente
	pop hl			;3315   ; saca HL, que se guardo antes de llegar aqui
	call deshace_la_pantalla		;3316   ; apaga casillas al azar y luego las que queden
	call parpadea_hasta_una_tecla		;3319   ; el tiempo y los letreros
	ld a,(0100eh)		;331c   ; cuantos juegan de verdad
	ld hl,0100fh		;331f   ; el jugador al que le toca
	cp (hl)			;3322   ; cuantos jugadores hay, contra el jugador al que le toca
	push af			;3323   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	ld a,(hl)			;3324   ; lee el jugador al que le toca
	inc (hl)			;3325   ; el jugador al que le toca + 1
	call tiempo_de_un_jugador		;3326   ; DE, donde esta el del jugador A
	ld hl,01750h		;3329   ; el reloj total
	ld bc,00009h		;332c   ; 9 bytes
	ldir		;332f   ; copia el reloj total
	pop af			;3331   ; A y banderas otra vez: textos
	jp nz,le_toca_a_uno		;3332   ; no: su nombre, el marcador y la carretera
	ld ix,03364h		;3335   ; textos
	call escribe_los_textos		;3339   ; columna, linea y texto, hasta un 0xFF
acaba_la_etapa_1:
	ld a,005h		;333c
	call una_fila_del_teclado		;333e   ; la fila A, entera
	and 001h		;3341   ; A: solo los bits de 1
	jp z,desde_el_primer_jugador		;3343   ; si: con los tiempos que traian
	ld a,004h		;3346
	call una_fila_del_teclado		;3348   ; la fila A, entera
	and 008h		;334b   ; A: solo los bits de 8
	jp z,espera_o_tecla_3		;334d   ; si: adelante, a 0x3412: cuantos jugadores hay
	jr acaba_la_etapa_1		;3350   ; atras, a 0x333C: la fila A, entera
tiempo_de_un_jugador:		; DE, donde esta el del jugador A
	dec a			;3352
	ld d,a			;3353
	add a,a			;3354   ; de doble en doble, hasta por 8
	add a,a			;3355   ; de doble en doble, hasta por 8
	add a,a			;3356   ; de doble en doble, hasta por 8
	add a,d			;3357
	ld de,0350dh		;3358   ; los tiempos de los cinco
	add a,e			;335b   ; A + los tiempos de los cinco, byte bajo
	ld e,a			;335c
	ld a,d			;335d
	adc a,000h		;335e   ; A + 0, con el acarreo
	ld d,a			;3360
	ret			;3361   ; fin de tiempo_de_un_jugador

; ----------------------------------------------------------------------
; DATOS variables_3362: lo que falta para el cronometro; la columna del
;   cronometro
;   0x3362..0x3364  (2 bytes)
DATA_variables_3362:
	defb 000h,000h	; 3362

; ----------------------------------------------------------------------
; DATOS textos_para_seguir: Textos
;   0x3364..0x33a5  (65 bytes)
DATA_textos_para_seguir:
	defb 000h,002h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,005h,044h,020h,053h,020h	; 3364  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,053h,055h,042h,049h,044h,0c1h	; 3374  REPITE LA SUBID.
	defb 001h,007h,042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h	; 3384  ..B N PASA A LA 
	defb 053h,049h,047h,055h,049h,045h,04eh,054h,045h,020h,050h,052h,055h,045h,042h,0c1h	; 3394  SIGUIENTE PRUEB.
	defb 0ffh	; 33a4

; ======================================================================
; CODIGO 0x33a5..0x3401  (92 bytes)
; ======================================================================


parpadea_hasta_una_tecla:		; El tiempo y los letreros
	ld hl,085f1h		;33a5   ; 5 por 2 casillas
	ld b,0a0h		;33a8
	ld c,008h		;33aa
	ld d,002h		;33ac
	ld e,005h		;33ae
	call ensenia_un_dibujo		;33b0   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08641h		;33b3   ; 5 por 2 casillas
	ld b,0a0h		;33b6
	ld c,0c8h		;33b8
	ld d,002h		;33ba
	ld e,005h		;33bc
	call ensenia_un_dibujo		;33be   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;33c1   ; medio segundo
	ld hl,08691h		;33c4   ; para que parpadeen los demas
	ld b,0a0h		;33c7
	ld c,008h		;33c9
	ld d,001h		;33cb
	ld e,005h		;33cd
	call ensenia_un_dibujo		;33cf   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08691h		;33d2   ; para que parpadeen los demas
	ld b,0a8h		;33d5
	ld c,008h		;33d7
	ld d,001h		;33d9
	ld e,005h		;33db
	call ensenia_un_dibujo		;33dd   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08691h		;33e0   ; para que parpadeen los demas
	ld b,0a0h		;33e3
	ld c,0c8h		;33e5
	ld d,001h		;33e7
	ld e,005h		;33e9
	call ensenia_un_dibujo		;33eb   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,08691h		;33ee   ; para que parpadeen los demas
	ld b,0a8h		;33f1
	ld c,0c8h		;33f3
	ld d,001h		;33f5
	ld e,005h		;33f7
	call ensenia_un_dibujo		;33f9   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;33fc   ; medio segundo
	jr parpadea_hasta_una_tecla		;33ff   ; el tiempo y los letreros

; ----------------------------------------------------------------------
; DATOS suelto_3401: Un byte que nadie usa
;   0x3401..0x3402  (1 bytes)
DATA_suelto_3401:
	defb 0c9h	; 3401

; ======================================================================
; CODIGO 0x3402..0x3438  (54 bytes)
; ======================================================================


espera_o_tecla:		; Medio segundo; con una tecla, sale tambien de la que llama
	ld b,019h		;3402   ; 25 vueltas
	ei			;3404   ; vuelven las interrupciones, y con ellas los relojes
espera_o_tecla_1:
	halt			;3405
	push bc			;3406   ; guarda BC mientras llama a hay_alguna_tecla
	call hay_alguna_tecla		;3407   ; mira las nueve filas
	pop bc			;340a   ; BC otra vez, como en 0x3406
	jr nz,espera_o_tecla_2		;340b   ; no: adelante, a 0x3410
	djnz espera_o_tecla_1		;340d   ; repite desde 0x3405, 25 vueltas: mira las nueve filas
	ret			;340f   ; fin de espera_o_tecla
espera_o_tecla_2:
	pop hl			;3410   ; saca HL, que se guardo antes de llegar aqui
	ret			;3411   ; fin de espera_o_tecla
espera_o_tecla_3:
	ld a,(0100eh)		;3412   ; cuantos jugadores hay
inventa_los_demas:		; Un tiempo de la tabla al azar para cada sitio libre
	cp 004h		;3415   ; aqui son cuatro, sin COMPUTER
	jr z,$+96		;3417   ; si: guarda los tiempos donde la cinta no los pisa
	inc a			;3419
	push af			;341a   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	call tiempo_de_un_jugador		;341b   ; DE, donde esta el del jugador A
	ld a,r		;341e   ; a los que no juegan les toca uno cualquiera
	and 007h		;3420   ; uno de ocho, y la tabla solo tiene siete: el octavo son nueve bytes del programa
	ld h,a			;3422   ; un numero al azar, a H
	add a,a			;3423   ; x 8: uno de ocho
	add a,a			;3424   ; x 8: uno de ocho
	add a,a			;3425   ; x 8: uno de ocho
	add a,h			;3426   ; por nueve bytes
	ld hl,03438h		;3427   ; siete, y se elige entre ocho
	add a,l			;342a   ; y se le suma L, para llegar al sitio
	ld l,a			;342b   ; sigue la cuenta del sitio en la tabla
	ld a,h			;342c
	adc a,000h		;342d   ; A + 0, con el acarreo
	ld h,a			;342f
	ld bc,00009h		;3430   ; 9 bytes
	ldir		;3433   ; copia BC bytes de HL a DE
	pop af			;3435   ; A y banderas otra vez, como en 0x341A
	jr inventa_los_demas		;3436   ; un tiempo de la tabla al azar para cada sitio libre

; ----------------------------------------------------------------------
; DATOS tiempos_inventados: Siete, y se elige entre ocho: el que falta es el
;   programa que hay detras
;   0x3438..0x3477  (63 bytes)
DATA_tiempos_inventados:
	defb 000h,030h,036h,03ah,032h,030h,0ffh,07ch,001h,000h,030h,036h,03ah,032h,031h,0ffh	; 3438  .06:20.|..06:21.
	defb 07dh,001h,000h,030h,036h,03ah,032h,033h,0ffh,07fh,001h,000h,030h,036h,03ah,032h	; 3448  }..06:23....06:2
	defb 035h,0ffh,081h,001h,000h,030h,036h,03ah,032h,037h,0ffh,083h,001h,000h,030h,036h	; 3458  5....06:27....06
	defb 03ah,033h,032h,0ffh,088h,001h,000h,030h,036h,03ah,033h,034h,0ffh,08ah,001h	; 3468  :32....06:34...

; ======================================================================
; CODIGO 0x3477..0x34cc  (85 bytes)
; ======================================================================


a_la_etapa_siguiente:		; Guarda los tiempos donde la cinta no los pisa
	ld hl,0350dh		;3477   ; los tiempos de los cinco
	ld de,01010h		;347a   ; los tiempos que pasan de una etapa a otra
	ld bc,00024h		;347d   ; 36 bytes
	ldir		;3480   ; copia los tiempos de los cinco en: los tiempos que pasan de una etapa
	jp pide_la_cinta		;3482   ; pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo
dice_quien_corre:		; PRIMER, SEGUNDO... y carga su tiempo total
	ld a,(0100fh)		;3485   ; el jugador al que le toca
	push af			;3488   ; guarda A y banderas mientras llama a pantalla_de_un_color
	dec a			;3489   ; el jugador al que le toca - 1
	ld d,a			;348a   ; el jugador al que le toca, a D
	add a,a			;348b   ; el jugador al que le toca + el jugador al que le toca
	add a,a			;348c   ; y otra vez por dos
	add a,a			;348d   ; y otra vez por dos
	add a,d			;348e   ; y se le suma D, para llegar al sitio
	ld hl,01010h		;348f   ; los tiempos que pasan de una etapa a otra
	add a,l			;3492   ; y se le suma L, para llegar al sitio
	ld l,a			;3493   ; sigue la cuenta del sitio en la tabla
	ld a,h			;3494
	adc a,000h		;3495   ; A + 0, con el acarreo
	ld h,a			;3497
	ld de,01750h		;3498   ; el reloj total
	ld bc,00009h		;349b   ; 9 bytes
	ldir		;349e   ; copia BC bytes de HL a DE en: el reloj total
	ld a,000h		;34a0
	call pantalla_de_un_color		;34a2   ; borra los puntos y pone el color A
	pop af			;34a5   ; A y banderas otra vez, como en 0x3488
	dec a			;34a6
	add a,a			;34a7   ; de doble en doble, hasta por 8
	add a,a			;34a8   ; de doble en doble, hasta por 8
	add a,a			;34a9   ; de doble en doble, hasta por 8
	ld hl,034e4h		;34aa
	add a,l			;34ad
	ld l,a			;34ae
	ld a,h			;34af
	adc a,000h		;34b0   ; A + 0, con el acarreo
	ld h,a			;34b2
	ld de,034cfh		;34b3   ; el nombre del que corre
	ld bc,00008h		;34b6   ; 8 bytes
	ldir		;34b9   ; copia BC bytes de HL a DE en: el nombre del que corre
	ld a,(0100eh)		;34bb   ; cuantos jugadores hay
	ld ix,034cch		;34be   ; PRIMER, SEGUNDO, TERCER y CUARTO
	call escribe_los_textos		;34c2   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;34c5   ; todas
	call espera_una_tecla		;34c8   ; cualquiera
	ret			;34cb   ; fin de dice_quien_corre

; ----------------------------------------------------------------------
; DATOS textos_de_quien_corre: PRIMER, SEGUNDO, TERCER y CUARTO
;   0x34cc..0x3504  (56 bytes)
DATA_textos_de_quien_corre:
	defb 006h,006h,045h,020h,020h,050h,052h,049h,04dh,045h,052h,020h,04ah,055h,047h,041h	; 34cc  ..E  PRIMER JUGA
	defb 044h,04fh,052h,020h,020h,020h,0a0h,0ffh,020h,020h,050h,052h,049h,04dh,045h,052h	; 34dc  DOR   ..  PRIMER
	defb 020h,053h,045h,047h,055h,04eh,044h,04fh,020h,020h,054h,045h,052h,043h,045h,052h	; 34ec   SEGUNDO  TERCER
	defb 020h,020h,043h,055h,041h,052h,054h,04fh	; 34fc    CUARTO

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Nueve bytes
;   0x3504..0x350d  (9 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 3504  .00:00...

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_tabla: Los cuatro primeros, de nueve bytes; COMPUTER no
;   tiene sitio en esta etapa
;   0x350d..0x3531  (36 bytes)
DATA_tiempos_de_la_tabla:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0fbh,00ah,0ffh,000h	; 350d  ................
	defb 0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0ffh,0bch,0ffh,000h,0ffh,001h,057h,054h	; 351d  ..............WT
	defb 0ffh,000h,0feh,002h	; 352d

; ----------------------------------------------------------------------
; DATOS ciclistas: Ocho inclinaciones por cuatro pedaladas, de 48 por 48
;   puntos: mascara y dibujo
;   0x3531..0x7d31  (18432 bytes)
DATA_ciclistas:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3531  ................
	defb 0ffh,000h,0ddh,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0aah,02ah	; 3541  ...............*
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,051h,051h,0bfh,080h,0ffh,000h	; 3551  ..........QQ....
	defb 0ffh,000h,0ffh,000h,0f0h,000h,072h,072h,05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h	; 3561  ......rr_@......
	defb 0cfh,00fh,05fh,05fh,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0b7h,037h,0e6h,0e6h	; 3571  ..__.........7..
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,062h,062h,0ffh,000h,0ffh,000h	; 3581  ?.......@@bb....
	defb 0ffh,000h,0feh,000h,080h,080h,01dh,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 3591  ................
	defb 001h,001h,013h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,005h,005h,097h,090h	; 35a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,00bh,00bh,06fh,060h,0ffh,000h,0ffh,000h	; 35b1  ..........o`....
	defb 0ffh,000h,0f6h,006h,02eh,02eh,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 35c1  ....../ ........
	defb 09ah,09ah,04fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f4h,0f4h,0f7h,0f0h	; 35d1  ..O@............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0fch,0fch,05bh,058h,0ffh,000h,0ffh,000h	; 35e1  ..........[X....
	defb 0ffh,000h,0efh,00fh,0feh,0feh,00dh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 35f1  ................
	defb 0afh,0afh,0ddh,0dch,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,043h,043h,0ebh,0e8h	; 3601  ............CC..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,081h,081h,05bh,058h,0ffh,000h,0ffh,000h	; 3611  ..........[X....
	defb 0ffh,000h,0fdh,001h,080h,080h,0fch,0fch,00fh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 3621  ................
	defb 0c0h,0c0h,07bh,07bh,0f3h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,070h,070h,05fh,05fh	; 3631  ..{{........pp__
	defb 00dh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,04ch,04ch,0f5h,0f5h,002h,002h,0ffh,000h	; 3641  ........LL......
	defb 0ffh,000h,0ffh,000h,048h,048h,0a3h,0a3h,001h,001h,07fh,000h,0ffh,000h,0ffh,000h	; 3651  ....HH..........
	defb 0a9h,029h,0c2h,0c2h,084h,084h,0bfh,080h,0ffh,000h,0ffh,000h,0b9h,039h,0c1h,0c1h	; 3661  .)...........9..
	defb 080h,080h,0bfh,080h,0ffh,000h,007h,000h,039h,039h,091h,091h,042h,042h,05fh,040h	; 3671  ........99..BB_@
	defb 0feh,000h,0f8h,0f8h,0ffh,0ffh,090h,090h,0cah,0cah,05fh,040h,0fdh,001h,0ffh,0ffh	; 3681  .........._@....
	defb 0d2h,0d2h,094h,094h,082h,082h,0dfh,0c0h,0feh,000h,0ffh,0ffh,03eh,03eh,090h,090h	; 3691  ............>>..
	defb 000h,000h,0bfh,080h,0fch,000h,059h,059h,0f3h,0f3h,041h,041h,085h,085h,0bfh,080h	; 36a1  ......YY..AA....
	defb 0f3h,003h,0ffh,0ffh,025h,025h,040h,040h,0c1h,0c1h,07fh,000h,0eeh,00eh,053h,053h	; 36b1  ....%%@@......SS
	defb 0feh,0feh,0a0h,0a0h,003h,003h,07fh,000h,0d8h,018h,051h,051h,0e4h,0e4h,090h,090h	; 36c1  ..........QQ....
	defb 0c6h,0c6h,0ffh,000h,0b4h,034h,0e6h,0e6h,071h,071h,0aeh,08eh,01dh,01ch,0ffh,000h	; 36d1  .....4..qq......
	defb 0a8h,028h,0a8h,0a8h,03fh,03fh,077h,007h,0ffh,0f8h,0ffh,000h,0a0h,020h,0b0h,0b0h	; 36e1  .(..??w...... ..
	defb 072h,072h,0ffh,001h,0ffh,0e0h,0ffh,000h,041h,041h,0b1h,0b1h,0bdh,0bch,0ffh,000h	; 36f1  rr......AA......
	defb 0ffh,000h,0ffh,000h,048h,048h,0beh,0beh,063h,060h,0ffh,000h,0ffh,000h,0ffh,000h	; 3701  ....HH..c`......
	defb 048h,048h,070h,070h,05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,000h,000h	; 3711  HHpp_@......@@..
	defb 0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,002h,002h,0bfh,080h,0ffh,000h	; 3721  ......... ......
	defb 0ffh,000h,0ffh,000h,0b2h,032h,001h,001h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 3731  .....2..........
	defb 0d8h,018h,003h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,00fh,00eh	; 3741  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,0fch,0ffh,000h,0ffh,000h	; 3751  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3761  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3771  ................
	defb 0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh	; 3781  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h	; 3791  ............?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0a8h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 37a1  .......(........
	defb 0f8h,000h,039h,039h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,0efh,0efh	; 37b1  ..99/ ..........
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0dbh,01bh,0f3h,0f3h,01fh,000h,0ffh,000h	; 37c1  ................
	defb 0ffh,000h,0ffh,000h,0a0h,020h,0d1h,0d1h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37d1  ..... ..........
	defb 040h,040h,01eh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,081h,081h,011h,010h	; 37e1  @@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,083h,083h,0b7h,0b0h,0ffh,000h,0ffh,000h	; 37f1  ................
	defb 0ffh,000h,0fbh,003h,00ah,00ah,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h	; 3801  ......o`........
	defb 094h,094h,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0ech,0ech,06fh,060h	; 3811  ..o`..........o`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0f8h,0f8h,0d7h,0d0h,0ffh,000h,0ffh,000h	; 3821  ................
	defb 0ffh,000h,0f7h,007h,0fch,0fch,07bh,078h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 3831  ......{x........
	defb 0deh,0deh,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,065h,065h,08bh,088h	; 3841  ............ee..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,042h,042h,058h,058h,01fh,000h,0ffh,000h	; 3851  ........BBXX....
	defb 0ffh,000h,0fdh,001h,081h,081h,07fh,07fh,0e7h,0e0h,0ffh,000h,0ffh,000h,0fdh,001h	; 3861  ................
	defb 080h,080h,0fch,0fch,039h,038h,0ffh,000h,0ffh,000h,0fdh,001h,060h,060h,05ah,05ah	; 3871  ....98......``ZZ
	defb 006h,006h,0ffh,000h,0ffh,000h,0fdh,001h,03ch,03ch,076h,076h,023h,023h,07fh,000h	; 3881  ........<<vv##..
	defb 0ffh,000h,0feh,000h,09eh,09eh,0e5h,0e5h,001h,001h,07fh,000h,0ffh,000h,08eh,000h	; 3891  ................
	defb 08ch,08ch,04bh,04bh,000h,000h,0bfh,080h,0ffh,000h,072h,070h,08ch,08ch,052h,052h	; 38a1  ..KK......rp..RR
	defb 080h,080h,0bfh,080h,0feh,000h,08ch,08ch,0feh,0feh,051h,051h,040h,040h,05fh,040h	; 38b1  ..........QQ@@_@
	defb 0fdh,001h,003h,003h,0feh,0feh,041h,041h,0c0h,0c0h,05fh,040h,0feh,000h,0ffh,0ffh	; 38c1  ......AA.._@....
	defb 08ah,08ah,040h,040h,082h,082h,05fh,040h,0fch,000h,0d7h,0d7h,093h,093h,0c2h,0c2h	; 38d1  ..@@.._@........
	defb 000h,000h,05fh,040h,0f3h,003h,0fch,0fch,0ffh,0ffh,020h,020h,004h,004h,0bfh,080h	; 38e1  .._@......  ....
	defb 0eeh,00eh,0d3h,0d3h,091h,091h,0e4h,0e4h,004h,004h,0bfh,080h,0d9h,019h,054h,054h	; 38f1  ..............TT
	defb 0e1h,0e1h,093h,093h,021h,021h,07fh,000h,0d0h,010h,051h,051h,0e7h,0e7h,028h,028h	; 3901  ....!!....QQ..((
	defb 003h,003h,07fh,000h,0a0h,020h,0e2h,0e2h,060h,060h,0fch,0fch,00eh,00eh,0ffh,000h	; 3911  ..... ..``......
	defb 0a4h,024h,0ach,0ach,0b1h,0b1h,087h,087h,03fh,038h,0ffh,000h,041h,041h,0b0h,0b0h	; 3921  .$......?8..AA..
	defb 03eh,03eh,07fh,001h,0ffh,0e0h,0ffh,000h,040h,040h,0a0h,0a0h,0f1h,0f0h,0ffh,000h	; 3931  >>......@@......
	defb 0ffh,000h,0ffh,000h,041h,041h,0bfh,0bfh,017h,010h,0ffh,000h,0ffh,000h,0ffh,000h	; 3941  ....AA..........
	defb 040h,040h,0e0h,0e0h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,040h,040h	; 3951  @@../ ....... @@
	defb 02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0a4h,024h,000h,000h,05fh,040h,0ffh,000h	; 3961  / .......$.._@..
	defb 0ffh,000h,0ffh,000h,0d0h,010h,008h,008h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 3971  ................
	defb 0d8h,018h,061h,061h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,00fh,007h	; 3981  ..aa............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,09ch,0ffh,000h,0ffh,000h	; 3991  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h	; 39c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h	; 39d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39e1  ........?.......
	defb 0fch,000h,028h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0b9h,0b9h	; 39f1  ..((............
	defb 02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0efh,0efh,0efh,0e0h,0ffh,000h	; 3a01  / ..............
	defb 0ffh,000h,0ffh,000h,0dbh,01bh,0f3h,0f3h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a11  ................
	defb 0a1h,021h,0d1h,0d1h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,0deh,0deh	; 3a21  .!..........@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,082h,082h,031h,030h,0ffh,000h,0ffh,000h	; 3a31  ..........10....
	defb 0ffh,000h,0fdh,001h,006h,006h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h	; 3a41  ....../ ........
	defb 08bh,08bh,077h,070h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0f4h,0f4h,0d7h,0d0h	; 3a51  ..wp............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0fch,0fch,057h,050h,0ffh,000h,0ffh,000h	; 3a61  ..........WP....
	defb 0ffh,000h,0f7h,007h,0fch,0fch,05bh,058h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 3a71  ......[X........
	defb 0d8h,0d8h,0e5h,0e4h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,07ch,07ch,035h,034h	; 3a81  ............||54
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,08fh,08fh,00dh,00ch,0ffh,000h,0ffh,000h	; 3a91  ................
	defb 0ffh,000h,0fbh,003h,007h,007h,0d8h,0d8h,01fh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 3aa1  ................
	defb 003h,003h,0ffh,0ffh,0e7h,0e0h,0ffh,000h,0ffh,000h,0fdh,001h,083h,083h,0dfh,0dfh	; 3ab1  ................
	defb 0f9h,0f8h,0ffh,000h,0ffh,000h,0feh,000h,0c1h,0c1h,0fah,0fah,01eh,01eh,0ffh,000h	; 3ac1  ................
	defb 0ffh,000h,0ffh,000h,060h,060h,0fdh,0fdh,003h,003h,07fh,000h,0ffh,000h,0ffh,000h	; 3ad1  ....``..........
	defb 058h,058h,0e7h,0e7h,019h,019h,07fh,000h,0ffh,000h,08fh,000h,06ch,06ch,0c2h,0c2h	; 3ae1  XX..........ll..
	defb 084h,084h,0bfh,080h,0ffh,000h,073h,070h,079h,079h,0c1h,0c1h,040h,040h,0dfh,0c0h	; 3af1  ......spyy..@@..
	defb 0feh,000h,08ch,08ch,0f8h,0f8h,091h,091h,0c0h,0c0h,05fh,040h,0fdh,001h,003h,003h	; 3b01  .........._@....
	defb 0c8h,0c8h,080h,080h,090h,090h,05fh,040h,0fdh,001h,08fh,08fh,098h,098h,080h,080h	; 3b11  ......_@........
	defb 000h,000h,05fh,040h,0fch,000h,07ch,07ch,0fch,0fch,080h,080h,000h,000h,0bfh,080h	; 3b21  .._@..||........
	defb 0f3h,003h,0d3h,0d3h,09fh,09fh,0c0h,0c0h,004h,004h,0bfh,080h,0eeh,00eh,070h,070h	; 3b31  ..............pp
	defb 0f4h,0f4h,0c2h,0c2h,009h,009h,07fh,000h,0d8h,018h,050h,050h,0e7h,0e7h,0b1h,0b1h	; 3b41  ..........PP....
	defb 003h,003h,07fh,000h,0d2h,012h,063h,063h,064h,064h,0d8h,0d8h,006h,006h,0ffh,000h	; 3b51  ......ccdd......
	defb 0a4h,024h,0ach,0ach,0a9h,0a9h,046h,046h,01fh,018h,0ffh,000h,0a4h,024h,0b0h,0b0h	; 3b61  .$....FF.....$..
	defb 037h,037h,0dbh,0c1h,0ffh,0e0h,0ffh,000h,041h,041h,0b0h,0b0h,07fh,07fh,0bfh,080h	; 3b71  77......AA......
	defb 0ffh,000h,0ffh,000h,040h,040h,0bfh,0bfh,0b0h,0b0h,07fh,000h,0ffh,000h,0ffh,000h	; 3b81  ....@@..........
	defb 040h,040h,070h,070h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,0a0h,0a0h	; 3b91  @@pp/ ......@@..
	defb 05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0a4h,024h,002h,002h,05fh,040h,0ffh,000h	; 3ba1  _@.......$.._@..
	defb 0ffh,000h,0ffh,000h,0b3h,033h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 3bb1  .....3..........
	defb 0d9h,019h,081h,081h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,00fh,00bh	; 3bc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,05ch,0ffh,000h,0ffh,000h	; 3bd1  ...........\....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3be1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3bf1  ................
	defb 0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh	; 3c01  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h	; 3c11  ............?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0a8h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c21  .......(........
	defb 0f8h,000h,039h,039h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,0efh,0efh	; 3c31  ..99/ ..........
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0dbh,01bh,0f3h,0f3h,01fh,000h,0ffh,000h	; 3c41  ................
	defb 0ffh,000h,0ffh,000h,0a0h,020h,0d1h,0d1h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c51  ..... ..........
	defb 040h,040h,01eh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,081h,081h,011h,010h	; 3c61  @@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,003h,003h,0b7h,0b0h,0ffh,000h,0ffh,000h	; 3c71  ................
	defb 0ffh,000h,0fdh,001h,00ah,00ah,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h	; 3c81  ......o`........
	defb 094h,094h,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0ech,0ech,06fh,060h	; 3c91  ..o`..........o`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0f8h,0f8h,0d7h,0d0h,0ffh,000h,0ffh,000h	; 3ca1  ................
	defb 0ffh,000h,0f7h,007h,0fch,0fch,07bh,078h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 3cb1  ......{x........
	defb 0deh,0deh,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,03dh,03dh,08bh,088h	; 3cc1  ............==..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0c8h,0c8h,058h,058h,01fh,000h,0ffh,000h	; 3cd1  ..........XX....
	defb 0ffh,000h,0fbh,003h,084h,084h,077h,077h,0e7h,0e0h,0ffh,000h,0ffh,000h,0fdh,001h	; 3ce1  ......ww........
	defb 005h,005h,0fch,0fch,039h,038h,0ffh,000h,0ffh,000h,0feh,000h,087h,087h,0fah,0fah	; 3cf1  ....98..........
	defb 006h,006h,0ffh,000h,0ffh,000h,0feh,000h,083h,083h,0b6h,0b6h,003h,003h,07fh,000h	; 3d01  ................
	defb 0ffh,000h,0ffh,000h,042h,042h,0e5h,0e5h,009h,009h,07fh,000h,0ffh,000h,08fh,000h	; 3d11  ....BB..........
	defb 063h,063h,043h,043h,004h,004h,0bfh,080h,0ffh,000h,072h,070h,045h,045h,04ah,04ah	; 3d21  ccCC......rpEEJJ
	defb 086h,086h,0bfh,080h,0feh,000h,08dh,08dh,0cfh,0cfh,0c1h,0c1h,042h,042h,05fh,040h	; 3d31  ............BB_@
	defb 0fdh,001h,003h,003h,08eh,08eh,0c1h,0c1h,0c0h,0c0h,05fh,040h,0feh,000h,0ffh,0ffh	; 3d41  .........._@....
	defb 08ah,08ah,0c0h,0c0h,082h,082h,05fh,040h,0fch,000h,0d7h,0d7h,092h,092h,0c8h,0c8h	; 3d51  ......_@........
	defb 000h,000h,05fh,040h,0f3h,003h,0fdh,0fdh,0ffh,0ffh,0ach,0ach,004h,004h,0bfh,080h	; 3d61  .._@............
	defb 0eeh,00eh,0d3h,0d3h,091h,091h,024h,024h,004h,004h,0bfh,080h,0d8h,018h,059h,059h	; 3d71  ......$$......YY
	defb 0f0h,0f0h,090h,090h,001h,001h,07fh,000h,0d0h,010h,050h,050h,09ch,09ch,0e8h,0e8h	; 3d81  ..........PP....
	defb 0c3h,0c3h,07fh,000h,0a0h,020h,0e1h,0e1h,028h,028h,0ech,0ech,00eh,00eh,0ffh,000h	; 3d91  ..... ..((......
	defb 0a0h,020h,0afh,0afh,0f1h,0f1h,097h,087h,03fh,038h,0ffh,000h,041h,041h,0b0h,0b0h	; 3da1  . ......?8..AA..
	defb 03eh,03eh,07bh,001h,0ffh,0e0h,0ffh,000h,040h,040h,0a0h,0a0h,0f1h,0f0h,0ffh,000h	; 3db1  >>{.....@@......
	defb 0ffh,000h,0ffh,000h,051h,051h,0bfh,0bfh,017h,010h,0ffh,000h,0ffh,000h,0ffh,000h	; 3dc1  ....QQ..........
	defb 050h,050h,0e0h,0e0h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,048h,048h	; 3dd1  PP../ ....... HH
	defb 02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0a4h,024h,000h,000h,05fh,040h,0ffh,000h	; 3de1  / .......$.._@..
	defb 0ffh,000h,0ffh,000h,0d2h,012h,000h,000h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 3df1  ................
	defb 0d8h,018h,001h,001h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,007h,007h	; 3e01  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,09ch,09ch,0ffh,000h,0ffh,000h	; 3e11  ................
	defb 0ffh,000h,0ffh,000h,0fch,000h,0f3h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e21  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e31  ................
	defb 0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh	; 3e41  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h	; 3e51  ............?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0a8h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e61  .......(........
	defb 0fch,000h,039h,039h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0afh,0afh	; 3e71  ..99/ ..........
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f3h,0f3h,01fh,000h,0ffh,000h	; 3e81  ................
	defb 0ffh,000h,0ffh,000h,0d8h,018h,031h,031h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e91  ......11........
	defb 0a0h,020h,00eh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,089h,088h	; 3ea1  . ..........@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,0cbh,0c8h,0ffh,000h,0ffh,000h	; 3eb1  ................
	defb 0ffh,000h,0fdh,001h,005h,005h,0b7h,0b0h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 3ec1  ................
	defb 02bh,02bh,017h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,016h,016h,017h,010h	; 3ed1  ++..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0cah,0cah,03bh,038h,0ffh,000h,0ffh,000h	; 3ee1  ..........;8....
	defb 0ffh,000h,0f7h,007h,0fch,0fch,07bh,078h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 3ef1  ......{x........
	defb 0feh,0feh,025h,024h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0efh,0efh,086h,086h	; 3f01  ..%$............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0f6h,0f6h,0eeh,0eeh,0ffh,000h,0ffh,000h	; 3f11  ................
	defb 0ffh,000h,0fbh,003h,0a1h,0a1h,0bdh,0bch,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 3f21  ................
	defb 0a0h,0a0h,05ch,05ch,00fh,000h,0ffh,000h,0ffh,000h,0feh,000h,0c0h,0c0h,03bh,03bh	; 3f31  ..\\..........;;
	defb 0f3h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,078h,078h,03fh,03fh,00ch,00ch,0ffh,000h	; 3f41  ........xx??....
	defb 0ffh,000h,0ffh,000h,04eh,04eh,05dh,05dh,003h,003h,07fh,000h,0ffh,000h,0ffh,000h	; 3f51  ....NN]]........
	defb 04ch,04ch,0fbh,0fbh,091h,091h,0bfh,080h,0ffh,000h,083h,000h,038h,038h,0b0h,0b0h	; 3f61  LL..........88..
	defb 080h,080h,0bfh,080h,0ffh,000h,07ch,07ch,0f9h,0f9h,061h,061h,042h,042h,05fh,040h	; 3f71  ......||..aaBB_@
	defb 0feh,000h,083h,083h,0ffh,0ffh,0e0h,0e0h,0c0h,0c0h,05fh,040h,0ffh,000h,07fh,07fh	; 3f81  .........._@....
	defb 0b2h,0b2h,0c8h,0c8h,0a1h,0a1h,02fh,020h,0fch,000h,0fbh,0fbh,03fh,03fh,048h,048h	; 3f91  ....../ ....??HH
	defb 0e5h,0e5h,02fh,020h,0f3h,003h,05dh,05dh,0a5h,0a5h,04ah,04ah,041h,041h,02fh,020h	; 3fa1  ../ ..]]..JJAA/ 
	defb 0ech,00ch,073h,073h,04bh,04bh,048h,048h,000h,000h,02fh,020h,0d8h,018h,0d1h,0d1h	; 3fb1  ..ssKKHH../ ....
	defb 0b5h,0b5h,020h,020h,0c2h,0c2h,05fh,040h,0d0h,010h,052h,052h,0e4h,0e4h,0a0h,0a0h	; 3fc1  ..  .._@..RR....
	defb 060h,060h,05fh,040h,0a4h,024h,061h,061h,0e4h,0e4h,090h,090h,000h,000h,0bfh,080h	; 3fd1  ``_@.$aa........
	defb 0a8h,028h,0a6h,0a6h,024h,024h,098h,098h,061h,061h,0bfh,080h,040h,040h,0b8h,0b8h	; 3fe1  .(..$$..aa..@@..
	defb 031h,031h,0aeh,08eh,007h,007h,07fh,000h,041h,041h,0b0h,0b0h,07fh,07fh,073h,003h	; 3ff1  11......AA....s.
	defb 0ffh,0fch,0ffh,000h,048h,048h,0b3h,0b3h,0b9h,0b9h,07fh,000h,0ffh,0f0h,0ffh,000h	; 4001  ....HH..........
	defb 048h,048h,07ch,07ch,026h,026h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,000h,000h	; 4011  HH||&&....... ..
	defb 059h,040h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,002h,002h,05fh,040h,0ffh,000h	; 4021  Y@....... .._@..
	defb 0ffh,000h,0ffh,000h,0d2h,012h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 4031  ................
	defb 0d9h,019h,001h,001h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,00fh,00fh	; 4041  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,0fch,0ffh,000h,0ffh,000h	; 4051  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4061  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4071  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h	; 4081  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h	; 4091  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40a1  ........?.......
	defb 0ffh,000h,0a8h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,039h,039h	; 40b1  ...(..........99
	defb 02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0efh,0efh,0efh,0e0h,0ffh,000h	; 40c1  / ..............
	defb 0ffh,000h,0ffh,000h,0cdh,00dh,0f3h,0f3h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40d1  ................
	defb 0b0h,030h,0d1h,0d1h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,00eh,00eh	; 40e1  .0..........@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,089h,088h,0ffh,000h,0ffh,000h	; 40f1  ................
	defb 0ffh,000h,0fdh,001h,000h,000h,0cbh,0c8h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 4101  ................
	defb 003h,003h,037h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,015h,015h,017h,010h	; 4111  ..70............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0cah,0cah,02fh,020h,0ffh,000h,0ffh,000h	; 4121  ........../ ....
	defb 0ffh,000h,0f7h,007h,0feh,0feh,047h,040h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 4131  ......G@........
	defb 0fch,0fch,0fbh,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0fch,0fch,025h,024h	; 4141  ..............%$
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0b7h,0b7h,00eh,00eh,0ffh,000h,0ffh,000h	; 4151  ................
	defb 0ffh,000h,0fbh,003h,043h,043h,0fdh,0fch,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 4161  ....CC..........
	defb 0c1h,0c1h,036h,036h,00fh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,0fbh,0fbh	; 4171  ..66............
	defb 0f3h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,060h,060h,0cah,0cah,00ch,00ch,0ffh,000h	; 4181  ........``......
	defb 0ffh,000h,0fdh,000h,0b8h,038h,04dh,04dh,003h,003h,07fh,000h,0ffh,000h,0c7h,000h	; 4191  .....8MM........
	defb 0deh,01eh,05dh,05dh,011h,011h,0bfh,080h,0ffh,000h,0b9h,038h,03ch,03ch,0d3h,0d3h	; 41a1  ..]].......8<<..
	defb 080h,080h,0bfh,080h,0ffh,000h,07eh,07eh,0fah,0fah,065h,065h,000h,000h,05fh,040h	; 41b1  ......~~..ee.._@
	defb 0feh,000h,081h,081h,0cah,0cah,069h,069h,040h,040h,05fh,040h,0ffh,000h,07fh,07fh	; 41c1  ......ii@@_@....
	defb 02ah,00ah,048h,048h,0a0h,0a0h,02fh,020h,0fch,000h,0fbh,0fbh,052h,012h,040h,040h	; 41d1  *.HH../ ....R.@@
	defb 0a0h,0a0h,02fh,020h,0f3h,003h,05ch,05ch,09eh,09eh,040h,040h,061h,061h,02fh,020h	; 41e1  ../ ..\\..@@aa/ 
	defb 0ech,00ch,0d3h,0d3h,067h,067h,0e1h,0e1h,000h,000h,02fh,020h,0d9h,019h,051h,051h	; 41f1  ....gg..../ ..QQ
	defb 0bfh,0bfh,020h,020h,082h,082h,05fh,040h,0d0h,010h,052h,052h,0f1h,0f1h,0e0h,0e0h	; 4201  ..  .._@..RR....
	defb 002h,002h,05fh,040h,0a0h,020h,050h,050h,0e1h,0e1h,092h,092h,010h,010h,0bfh,080h	; 4211  .._@. PP........
	defb 0a4h,024h,0a7h,0a7h,027h,027h,029h,029h,081h,081h,0bfh,080h,041h,041h,0b8h,0b8h	; 4221  .$..''))....AA..
	defb 0a0h,0a0h,0fch,0fch,003h,003h,07fh,000h,040h,040h,0b0h,0b0h,031h,031h,083h,083h	; 4231  ........@@..11..
	defb 00fh,00ch,0ffh,000h,041h,041h,0b0h,0b0h,0feh,0feh,07fh,000h,0ffh,0f0h,0ffh,000h	; 4241  ....AA..........
	defb 040h,040h,0ffh,0ffh,021h,020h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,040h,040h	; 4251  @@..! ....... @@
	defb 05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0a4h,024h,000h,000h,05fh,040h,0ffh,000h	; 4261  _@.......$.._@..
	defb 0ffh,000h,0ffh,000h,0d0h,010h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 4271  ................
	defb 0d8h,018h,009h,009h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,063h,063h	; 4281  ..............cc
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 4291  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 42a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 42b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 42c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,0ffh,000h,0ffh,000h	; 42d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 42e1  ................
	defb 0ffh,000h,0eah,00ah,09fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,014h,014h	; 42f1  ................
	defb 06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0dch,0dch,097h,090h,0ffh,000h	; 4301  o`..............
	defb 0ffh,000h,0ffh,000h,0efh,00fh,0f7h,0f7h,0f7h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h	; 4311  ................
	defb 0d1h,011h,0f1h,0f1h,08fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,0f8h,0f8h	; 4321  ............. ..
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,041h,041h,04fh,04fh,07fh,000h,0ffh,000h	; 4331  ........AAOO....
	defb 0ffh,000h,0feh,000h,081h,081h,008h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 4341  ................
	defb 083h,083h,097h,090h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,015h,015h,077h,070h	; 4351  ..............wp
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,08ah,08ah,037h,030h,0ffh,000h,0ffh,000h	; 4361  ..........70....
	defb 0ffh,000h,0fbh,003h,0feh,0feh,02bh,028h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 4371  ......+(........
	defb 0feh,0feh,06dh,06ch,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0fch,0fch,0f6h,0f6h	; 4381  ..ml............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0e4h,0e4h,03eh,03eh,0ffh,000h,0ffh,000h	; 4391  ..........>>....
	defb 0ffh,000h,0fbh,003h,0dfh,0dfh,005h,004h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h	; 43a1  ................
	defb 0f2h,0f2h,0c6h,0c6h,01fh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0e2h,0e2h,02bh,02bh	; 43b1  ..............++
	defb 0e7h,0e0h,0ffh,000h,0ffh,000h,0fdh,001h,041h,041h,07bh,07bh,0f9h,0f8h,0ffh,000h	; 43c1  ........AA{{....
	defb 0ffh,000h,0fdh,001h,041h,041h,0edh,0edh,006h,006h,0ffh,000h,0ffh,000h,0feh,000h	; 43d1  ....AA..........
	defb 0e1h,0e1h,0dfh,0dfh,001h,001h,07fh,000h,0ffh,000h,0c7h,000h,050h,050h,091h,091h	; 43e1  ............PP..
	defb 08ch,08ch,0bfh,080h,0ffh,000h,0b8h,038h,0f8h,0f8h,0a1h,0a1h,002h,002h,05fh,040h	; 43f1  .......8......_@
	defb 0ffh,000h,047h,047h,0fch,0fch,060h,060h,0c0h,0c0h,05fh,040h,0feh,000h,081h,081h	; 4401  ..GG..``.._@....
	defb 0d8h,0d8h,048h,048h,0a0h,0a0h,02fh,020h,0fch,000h,0ffh,0ffh,018h,018h,0c0h,0c0h	; 4411  ..HH../ ........
	defb 060h,060h,02fh,020h,0f3h,003h,0fbh,0fbh,018h,018h,0c0h,0c0h,050h,050h,02fh,020h	; 4421  ``/ ........PP/ 
	defb 0eeh,00eh,02eh,02eh,0cch,0cch,0e0h,0e0h,024h,024h,02fh,020h,0d8h,018h,03bh,03bh	; 4431  ........$$/ ..;;
	defb 0bch,0bch,0a0h,0a0h,000h,000h,05fh,040h,0d0h,010h,050h,050h,0ech,0ech,0e4h,0e4h	; 4441  ......_@..PP....
	defb 000h,000h,05fh,040h,0a2h,022h,050h,050h,0f7h,0f7h,092h,092h,004h,004h,0bfh,080h	; 4451  .._@."PP........
	defb 0a4h,024h,067h,067h,024h,024h,0a8h,0a8h,009h,009h,0bfh,080h,044h,044h,0b8h,0b8h	; 4461  .$gg$$......DD..
	defb 027h,027h,0fch,0fch,003h,003h,07fh,000h,041h,041h,0b0h,0b0h,024h,024h,0c3h,0c3h	; 4471  ''......AA..$$..
	defb 01fh,00ch,0ffh,000h,040h,040h,0b0h,0b0h,079h,079h,06ch,060h,0ffh,0f0h,0ffh,000h	; 4481  ....@@..yyl`....
	defb 040h,040h,07fh,07fh,0afh,0afh,0dfh,0c0h,0ffh,000h,0ffh,000h,0a0h,020h,0a0h,0a0h	; 4491  @@........... ..
	defb 050h,040h,03fh,000h,0ffh,000h,0ffh,000h,0a4h,024h,002h,002h,05fh,040h,0ffh,000h	; 44a1  P@?......$.._@..
	defb 0ffh,000h,0ffh,000h,0d3h,013h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 44b1  ................
	defb 0d9h,019h,081h,081h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,00fh,003h	; 44c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 44d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h	; 4501  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h	; 4511  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4521  ........?.......
	defb 0fch,000h,028h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0b9h,0b9h	; 4531  ..((............
	defb 02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0efh,0efh,0efh,0e0h,0ffh,000h	; 4541  / ..............
	defb 0ffh,000h,0ffh,000h,0dbh,01bh,0f3h,0f3h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4551  ................
	defb 0a0h,020h,091h,091h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,00eh,00eh	; 4561  . ..........@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,089h,088h,0ffh,000h,0ffh,000h	; 4571  ................
	defb 0ffh,000h,0fdh,001h,080h,080h,0cbh,0c8h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 4581  ................
	defb 003h,003h,037h,030h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,015h,015h,017h,010h	; 4591  ..70............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0cah,0cah,02fh,020h,0ffh,000h,0ffh,000h	; 45a1  ........../ ....
	defb 0ffh,000h,0f7h,007h,0feh,0feh,047h,040h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 45b1  ......G@........
	defb 0fch,0fch,0fbh,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0fch,0fch,025h,024h	; 45c1  ..............%$
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0efh,0efh,00eh,00eh,0ffh,000h,0ffh,000h	; 45d1  ................
	defb 0ffh,000h,0fbh,003h,0b7h,0b7h,0fdh,0fch,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 45e1  ................
	defb 045h,045h,036h,036h,00fh,000h,0ffh,000h,0ffh,000h,0fdh,001h,086h,086h,0fbh,0fbh	; 45f1  EE66............
	defb 0f3h,0f0h,0ffh,000h,0ffh,000h,0feh,000h,082h,082h,0fah,0fah,00ch,00ch,0ffh,000h	; 4601  ................
	defb 0ffh,000h,0ffh,000h,043h,043h,02dh,02dh,003h,003h,07fh,000h,0ffh,000h,0c7h,000h	; 4611  ....CC--........
	defb 061h,061h,05dh,05dh,001h,001h,0bfh,080h,0ffh,000h,0b9h,038h,031h,031h,073h,073h	; 4621  aa]].......811ss
	defb 084h,084h,0bfh,080h,0ffh,000h,07eh,07eh,0e2h,0e2h,0a1h,0a1h,002h,002h,05fh,040h	; 4631  ......~~......_@
	defb 0feh,000h,081h,081h,0c5h,0c5h,065h,065h,043h,043h,05fh,040h,0ffh,000h,07fh,07fh	; 4641  ......eeCC_@....
	defb 045h,045h,0c0h,0c0h,0a1h,0a1h,02fh,020h,0fch,000h,0fbh,0fbh,04ah,04ah,0c0h,0c0h	; 4651  EE..../ ....JJ..
	defb 0a0h,0a0h,02fh,020h,0f3h,003h,05ch,05ch,08bh,08bh,0c0h,0c0h,061h,061h,02fh,020h	; 4661  ../ ..\\....aa/ 
	defb 0ech,00ch,0d3h,0d3h,095h,095h,048h,048h,010h,010h,02fh,020h,0d8h,018h,059h,059h	; 4671  ......HH../ ..YY
	defb 0ffh,0ffh,02ch,02ch,062h,062h,05fh,040h,0d0h,010h,050h,050h,091h,091h,024h,024h	; 4681  ..,,bb_@..PP..$$
	defb 002h,002h,05fh,040h,0a0h,020h,050h,050h,0e0h,0e0h,090h,090h,000h,000h,0bfh,080h	; 4691  .._@. PP........
	defb 0a0h,020h,0a7h,0a7h,03ch,03ch,0f8h,0f8h,001h,001h,0bfh,080h,041h,041h,0bah,0bah	; 46a1  . ..<<......AA..
	defb 058h,058h,0ech,0ech,063h,063h,07fh,000h,040h,040h,0b3h,0b3h,0f1h,0f1h,093h,083h	; 46b1  XX..cc..@@......
	defb 00fh,00ch,0ffh,000h,051h,051h,0b0h,0b0h,0feh,0feh,07fh,000h,0ffh,0f0h,0ffh,000h	; 46c1  ....QQ..........
	defb 050h,050h,0ffh,0ffh,021h,020h,0ffh,000h,0ffh,000h,0ffh,000h,0a0h,020h,040h,040h	; 46d1  PP..! ....... @@
	defb 05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0a4h,024h,010h,010h,05fh,040h,0ffh,000h	; 46e1  _@.......$.._@..
	defb 0ffh,000h,0ffh,000h,0d2h,012h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 46f1  ................
	defb 0d8h,018h,001h,001h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 4701  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 4711  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4721  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4731  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4741  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h	; 4751  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ddh,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4761  ................
	defb 0ffh,000h,0aah,02ah,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,051h,051h	; 4771  ...*..........QQ
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,072h,072h,05fh,040h,0ffh,000h	; 4781  ..........rr_@..
	defb 0ffh,000h,0ffh,000h,0e7h,007h,05fh,05fh,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 4791  ......__........
	defb 0dfh,01fh,0e6h,0e6h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0b3h,033h,062h,062h	; 47a1  ....?........3bb
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,03dh,03ch,0ffh,000h,0ffh,000h	; 47b1  ........@@=<....
	defb 0ffh,000h,0feh,000h,082h,082h,013h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 47c1  ................
	defb 000h,000h,017h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,001h,001h,077h,070h	; 47d1  ..............wp
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h,00bh,00bh,097h,090h,0ffh,000h,0ffh,000h	; 47e1  ................
	defb 0ffh,000h,0f6h,006h,015h,015h,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 47f1  ................
	defb 0aah,0a8h,09bh,098h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f6h,0f0h,08dh,08ch	; 4801  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0d9h,0d8h,046h,046h,0ffh,000h,0ffh,000h	; 4811  ..........FF....
	defb 0ffh,000h,0efh,00fh,0f6h,0f6h,031h,031h,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 4821  ......11........
	defb 0a1h,0a1h,0bbh,0bbh,07fh,000h,0ffh,000h,0ffh,000h,0f7h,007h,060h,060h,04eh,04eh	; 4831  ............``NN
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f9h,001h,0c0h,0c0h,07eh,07eh,00fh,000h,0ffh,000h	; 4841  ..........~~....
	defb 0ffh,000h,0feh,000h,0bch,0bch,05bh,05bh,0f3h,0f0h,0ffh,000h,0ffh,000h,0e2h,000h	; 4851  ......[[........
	defb 088h,088h,0aeh,0aeh,00ch,00ch,0ffh,000h,0ffh,000h,0dch,01ch,058h,058h,0f5h,0f5h	; 4861  ............XX..
	defb 003h,003h,07fh,000h,0ffh,000h,0a3h,023h,0f1h,0f1h,05bh,05bh,011h,011h,0bfh,080h	; 4871  .......#..[[....
	defb 0ffh,000h,040h,040h,0f1h,0f1h,0f2h,0f2h,080h,080h,0bfh,080h,0ffh,000h,03fh,03fh	; 4881  ..@@..........??
	defb 03eh,03eh,0a1h,0a1h,082h,082h,05fh,040h,0fch,000h,0fbh,0fbh,053h,013h,0e1h,0e1h	; 4891  >>...._@....S...
	defb 040h,040h,05fh,040h,0f3h,003h,02dh,02dh,09fh,09fh,048h,048h,0c1h,0c1h,02fh,020h	; 48a1  @@_@..--..HH../ 
	defb 0ech,00ch,052h,052h,053h,053h,0cah,0cah,0a5h,0a5h,02fh,020h,0d8h,018h,0d1h,0d1h	; 48b1  ..RRSS..../ ....
	defb 0a5h,0a5h,0cah,0cah,061h,061h,02fh,020h,0d0h,010h,052h,052h,0dfh,0dfh,0c8h,0c8h	; 48c1  ....aa/ ..RR....
	defb 000h,000h,02fh,020h,0a4h,024h,050h,050h,0f5h,0f5h,0a0h,0a0h,0c2h,0c2h,05fh,040h	; 48d1  ../ .$PP......_@
	defb 0a8h,028h,0a7h,0a7h,024h,024h,0a0h,0a0h,060h,060h,05fh,040h,040h,040h,0b8h,0b8h	; 48e1  .(..$$..``_@@@..
	defb 024h,024h,090h,090h,000h,000h,0bfh,080h,040h,040h,0b0h,0b0h,020h,020h,098h,098h	; 48f1  $$......@@..  ..
	defb 061h,061h,0bfh,080h,049h,049h,0b0h,0b0h,031h,031h,0ach,08ch,003h,003h,07fh,000h	; 4901  aa..II..11......
	defb 048h,048h,0ffh,0ffh,0ffh,0ffh,07fh,003h,0ffh,00ch,0ffh,000h,0a0h,020h,020h,020h	; 4911  HH...........   
	defb 072h,072h,0ffh,000h,0ffh,0f0h,0ffh,000h,0a0h,020h,002h,002h,05dh,05ch,0ffh,000h	; 4921  rr....... ..]\..
	defb 0ffh,000h,0ffh,000h,0d2h,012h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 4931  ................
	defb 0d9h,019h,001h,001h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 4941  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 4951  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4961  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4971  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4981  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4991  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 49a1  ................
	defb 0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h	; 49b1  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0a8h,028h,0dfh,0c0h,0ffh,000h	; 49c1  ?..........(....
	defb 0ffh,000h,0ffh,000h,0f8h,000h,039h,039h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h	; 49d1  ......99/ ......
	defb 0e7h,007h,0afh,0afh,0efh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh,01fh,0f3h,0f3h	; 49e1  ................
	defb 01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0a1h,021h,0f1h,0f1h,07fh,000h,0ffh,000h	; 49f1  .........!......
	defb 0ffh,000h,0ffh,000h,040h,040h,0beh,0beh,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 4a01  ....@@..........
	defb 080h,080h,011h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,002h,002h,017h,010h	; 4a11  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,001h,001h,077h,070h,0ffh,000h,0ffh,000h	; 4a21  ..........wp....
	defb 0ffh,000h,0fbh,003h,005h,005h,09bh,098h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h	; 4a31  ................
	defb 0cbh,0cbh,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0f5h,0f5h,03dh,03ch	; 4a41  ..............=<
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0f9h,0f9h,00ah,00ah,0ffh,000h,0ffh,000h	; 4a51  ................
	defb 0ffh,000h,0f7h,007h,0f4h,0f4h,0c1h,0c1h,07fh,000h,0ffh,000h,0ffh,000h,0fbh,003h	; 4a61  ................
	defb 0ebh,0ebh,03bh,03bh,07fh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0f8h,0f8h,08eh,08eh	; 4a71  ..;;............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,0d0h,0d0h,07eh,07eh,00fh,000h,0ffh,000h	; 4a81  ..........~~....
	defb 0ffh,000h,0feh,000h,0f0h,0f0h,03bh,03bh,0f3h,0f0h,0ffh,000h,0ffh,000h,0e2h,000h	; 4a91  ......;;........
	defb 098h,098h,01eh,01eh,00ch,00ch,0ffh,000h,0ffh,000h,0dch,01ch,046h,046h,015h,015h	; 4aa1  ............FF..
	defb 003h,003h,07fh,000h,0ffh,000h,0a3h,023h,05fh,05fh,09bh,09bh,011h,011h,0bfh,080h	; 4ab1  .......#__......
	defb 0ffh,000h,040h,040h,0fdh,0fdh,032h,032h,080h,080h,0bfh,080h,0ffh,000h,03fh,03fh	; 4ac1  ..@@..22......??
	defb 0e3h,0e3h,025h,025h,080h,080h,05fh,040h,0fch,000h,0fbh,0fbh,033h,033h,029h,029h	; 4ad1  ..%%.._@....33))
	defb 040h,040h,05fh,040h,0f3h,003h,02dh,02dh,0e5h,0e5h,028h,028h,0c0h,0c0h,02fh,020h	; 4ae1  @@_@..--..((../ 
	defb 0ech,00ch,0d2h,0d2h,045h,045h,020h,020h,0a0h,0a0h,02fh,020h,0d9h,019h,051h,051h	; 4af1  ....EE  ../ ..QQ
	defb 0a9h,0a9h,0e8h,0e8h,061h,061h,02fh,020h,0d0h,010h,050h,050h,0dfh,0dfh,021h,021h	; 4b01  ....aa/ ..PP..!!
	defb 000h,000h,02fh,020h,0a0h,020h,050h,050h,0f1h,0f1h,0e0h,0e0h,082h,082h,05fh,040h	; 4b11  ../ . PP......_@
	defb 0a4h,024h,0a7h,0a7h,021h,021h,098h,098h,002h,002h,05fh,040h,041h,041h,0b8h,0b8h	; 4b21  .$..!!...._@AA..
	defb 027h,027h,02ah,02ah,010h,010h,0bfh,080h,040h,040h,0b0h,0b0h,0a0h,0a0h,0f9h,0f9h	; 4b31  ''**....@@......
	defb 081h,081h,0bfh,080h,041h,041h,0b0h,0b0h,031h,031h,08ch,08ch,003h,003h,07fh,000h	; 4b41  ....AA..11......
	defb 040h,040h,0ffh,0ffh,0ffh,0ffh,07fh,003h,0ffh,00ch,0ffh,000h,0a0h,020h,040h,040h	; 4b51  @@........... @@
	defb 060h,060h,0ffh,000h,0ffh,0f0h,0ffh,000h,0a4h,024h,000h,000h,05fh,040h,0ffh,000h	; 4b61  ``.......$.._@..
	defb 0ffh,000h,0ffh,000h,0d0h,010h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 4b71  ................
	defb 0d8h,018h,009h,009h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,063h,063h	; 4b81  ..............cc
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 4b91  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ba1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bb1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4bd1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4be1  ................
	defb 0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh	; 4bf1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h,03fh,000h,0ffh,000h	; 4c01  ............?...
	defb 0ffh,000h,0ffh,000h,0fch,000h,028h,028h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 4c11  ......((........
	defb 0f3h,003h,0b9h,0b9h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0efh,0efh	; 4c21  ..../ ..........
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0d7h,017h,0e3h,0e3h,01fh,000h,0ffh,000h	; 4c31  ................
	defb 0ffh,000h,0ffh,000h,0a1h,021h,0f1h,0f1h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4c41  .....!..........
	defb 040h,040h,09eh,09eh,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,011h,010h	; 4c51  @@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,001h,001h,017h,010h,0ffh,000h,0ffh,000h	; 4c61  ................
	defb 0ffh,000h,0fdh,001h,005h,005h,0f7h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 4c71  ................
	defb 00bh,00bh,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,095h,095h,039h,038h	; 4c81  ..............98
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0e9h,0e9h,01eh,01eh,0ffh,000h,0ffh,000h	; 4c91  ................
	defb 0ffh,000h,0f7h,007h,0fah,0f8h,085h,085h,07fh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 4ca1  ................
	defb 0fbh,0f8h,07bh,07bh,07fh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0edh,0ech,08eh,00eh	; 4cb1  ..{{............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0d2h,0d2h,03eh,03eh,00fh,000h,0ffh,000h	; 4cc1  ..........>>....
	defb 0ffh,000h,0fbh,003h,0d1h,0d1h,0fbh,0fbh,0f3h,0f0h,0ffh,000h,0ffh,000h,0e1h,001h	; 4cd1  ................
	defb 0e1h,0e1h,0f6h,0f6h,00ch,00ch,0ffh,000h,0ffh,000h,0dch,01ch,060h,060h,0adh,0adh	; 4ce1  ............``..
	defb 003h,003h,07fh,000h,0ffh,000h,0a3h,023h,050h,050h,0abh,0abh,019h,019h,0bfh,080h	; 4cf1  .......#PP......
	defb 0ffh,000h,040h,040h,0e8h,0e8h,052h,052h,084h,084h,0bfh,080h,0ffh,000h,03fh,03fh	; 4d01  ..@@..RR......??
	defb 0ech,0ech,069h,069h,080h,080h,05fh,040h,0fch,000h,0fbh,0fbh,016h,016h,061h,061h	; 4d11  ..ii.._@......aa
	defb 040h,040h,05fh,040h,0f3h,003h,02dh,02dh,094h,094h,050h,050h,0c0h,0c0h,02fh,020h	; 4d21  @@_@..--..PP../ 
	defb 0ech,00ch,052h,052h,05ch,05ch,0c0h,0c0h,0a0h,0a0h,02fh,020h,0d8h,018h,051h,051h	; 4d31  ..RR\\..../ ..QQ
	defb 0b4h,0b4h,0c1h,0c1h,060h,060h,02fh,020h,0d0h,010h,058h,058h,0dch,0dch,0c8h,0c8h	; 4d41  ....``/ ..XX....
	defb 004h,004h,02fh,020h,0a2h,022h,050h,050h,0f4h,0f4h,0a0h,0a0h,000h,000h,05fh,040h	; 4d51  ../ ."PP......_@
	defb 0a4h,024h,0a7h,0a7h,024h,024h,0a4h,0a4h,000h,000h,05fh,040h,044h,044h,0b8h,0b8h	; 4d61  .$..$$...._@DD..
	defb 027h,027h,092h,092h,004h,004h,0bfh,080h,041h,041h,0b0h,0b0h,024h,024h,098h,098h	; 4d71  ''......AA..$$..
	defb 009h,009h,0bfh,080h,040h,040h,0b0h,0b0h,037h,037h,0ach,08ch,003h,003h,07fh,000h	; 4d81  ....@@..77......
	defb 040h,040h,07fh,07fh,0fch,0fch,0d3h,0c3h,0ffh,00ch,0ffh,000h,0a0h,020h,0a0h,0a0h	; 4d91  @@........... ..
	defb 079h,079h,06fh,060h,0ffh,0f0h,0ffh,000h,0a4h,024h,002h,002h,047h,047h,0dfh,0c0h	; 4da1  yyo`.....$..GG..
	defb 0ffh,000h,0ffh,000h,0d3h,013h,000h,000h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 4db1  ................
	defb 0d9h,019h,081h,081h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 4dc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 4dd1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4de1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4df1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e01  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e11  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e21  ................
	defb 0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d5h,015h	; 4e31  ................
	defb 03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0a8h,028h,0dfh,0c0h,0ffh,000h	; 4e41  ?..........(....
	defb 0ffh,000h,0ffh,000h,0fch,000h,039h,039h,02fh,020h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e51  ......99/ ......
	defb 0f3h,003h,0afh,0afh,0efh,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0e3h,0e3h	; 4e61  ................
	defb 01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0d3h,013h,0f1h,0f1h,07fh,000h,0ffh,000h	; 4e71  ................
	defb 0ffh,000h,0ffh,000h,0a0h,020h,0beh,0beh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 4e81  ..... ..........
	defb 042h,042h,011h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,081h,081h,037h,030h	; 4e91  BB............70
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,003h,003h,0d7h,0d0h,0ffh,000h,0ffh,000h	; 4ea1  ................
	defb 0ffh,000h,0fah,002h,005h,005h,017h,010h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 4eb1  ................
	defb 00bh,00bh,03bh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,017h,017h,019h,018h	; 4ec1  ..;8............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0ech,0ech,08eh,08eh,0ffh,000h,0ffh,000h	; 4ed1  ................
	defb 0ffh,000h,0f7h,007h,0fbh,0f8h,065h,065h,07fh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 4ee1  ......ee........
	defb 0fbh,0f8h,09bh,01bh,07fh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0edh,0ech,0ceh,00eh	; 4ef1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,0d2h,0d2h,03eh,03eh,00fh,000h,0ffh,000h	; 4f01  ..........>>....
	defb 0ffh,000h,0fdh,001h,0d1h,0d1h,0fbh,0fbh,0f3h,0f0h,0ffh,000h,0ffh,000h,0e2h,000h	; 4f11  ................
	defb 0a1h,0a1h,0f6h,0f6h,00ch,00ch,0ffh,000h,0ffh,000h,0dch,01ch,060h,060h,0ddh,0ddh	; 4f21  ............``..
	defb 003h,003h,07fh,000h,0ffh,000h,0a3h,023h,050h,050h,0dbh,0dbh,001h,001h,0bfh,080h	; 4f31  .......#PP......
	defb 0ffh,000h,040h,040h,0ech,0ech,0b2h,0b2h,084h,084h,0bfh,080h,0ffh,000h,03fh,03fh	; 4f41  ..@@..........??
	defb 0f1h,0f1h,0e1h,0e1h,082h,082h,05fh,040h,0fch,000h,0fbh,0fbh,031h,031h,065h,065h	; 4f51  ......_@....11ee
	defb 043h,043h,05fh,040h,0f3h,003h,02dh,02dh,0a2h,0a2h,0c0h,0c0h,0c1h,0c1h,02fh,020h	; 4f61  CC_@..--....../ 
	defb 0ech,00ch,0d2h,0d2h,066h,066h,0c0h,0c0h,0a0h,0a0h,02fh,020h,0d8h,018h,051h,051h	; 4f71  ....ff..../ ..QQ
	defb 0cdh,0cdh,041h,041h,060h,060h,02fh,020h,0d0h,010h,058h,058h,0ffh,0ffh,048h,048h	; 4f81  ..AA``/ ..XX..HH
	defb 010h,010h,02fh,020h,0a0h,020h,050h,050h,091h,091h,02ch,02ch,064h,064h,05fh,040h	; 4f91  ../ . PP..,,dd_@
	defb 0a0h,020h,0a7h,0a7h,0f0h,0f0h,0a4h,0a4h,000h,000h,05fh,040h,041h,041h,0b9h,0b9h	; 4fa1  . ........_@AA..
	defb 03ch,03ch,0f2h,0f2h,000h,000h,0bfh,080h,040h,040h,0b2h,0b2h,058h,058h,0d8h,0d8h	; 4fb1  <<......@@..XX..
	defb 001h,001h,0bfh,080h,051h,051h,0b3h,0b3h,0f1h,0f1h,02ch,00ch,063h,063h,07fh,000h	; 4fc1  ....QQ....,.cc..
	defb 050h,050h,07fh,07fh,0feh,0feh,0ffh,003h,0ffh,00ch,0ffh,000h,0a0h,020h,040h,040h	; 4fd1  PP........... @@
	defb 041h,040h,0ffh,000h,0ffh,0f0h,0ffh,000h,0a0h,020h,010h,010h,05fh,040h,0ffh,000h	; 4fe1  A@....... .._@..
	defb 0ffh,000h,0ffh,000h,0d2h,012h,002h,002h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 4ff1  ................
	defb 0d9h,019h,005h,005h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 5001  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5011  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5021  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5031  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5041  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5051  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5061  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h	; 5071  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ddh,01ch,0ffh,000h,0ffh,000h	; 5081  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0aah,02ah,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5091  .......*........
	defb 0ffh,000h,051h,051h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,071h,071h	; 50a1  ..QQ..........qq
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,0deh,0deh,05fh,040h,0ffh,000h	; 50b1  ............_@..
	defb 0ffh,000h,0ffh,000h,09bh,01bh,0e7h,0e7h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 50c1  ................
	defb 061h,061h,0a2h,0a2h,03fh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,01dh,01ch	; 50d1  aa..?...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,013h,010h,0ffh,000h,0ffh,000h	; 50e1  ................
	defb 0ffh,000h,0fah,002h,002h,002h,03bh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 50f1  ......;8........
	defb 00bh,00bh,07bh,078h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,017h,017h,0d5h,0d4h	; 5101  ..{x............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0edh,0edh,01dh,01ch,0ffh,000h,0ffh,000h	; 5111  ................
	defb 0ffh,000h,0efh,00fh,0f9h,0f9h,032h,032h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 5121  ......22........
	defb 0fch,0fch,09bh,09bh,07fh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0d3h,0d3h,0ceh,0ceh	; 5131  ................
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,0d0h,0d0h,076h,076h,0bfh,080h,0ffh,000h	; 5141  ..........vv....
	defb 0ffh,000h,0fbh,003h,0f0h,0f0h,029h,029h,07fh,000h,0ffh,000h,0ffh,000h,0e1h,001h	; 5151  ......))........
	defb 0a1h,0a1h,013h,013h,007h,000h,0ffh,000h,0ffh,000h,0dch,01ch,07eh,07eh,01fh,01fh	; 5161  ............~~..
	defb 0f9h,0f8h,0ffh,000h,0ffh,000h,0a3h,023h,09eh,09eh,02ah,02ah,086h,086h,07fh,000h	; 5171  .......#..**....
	defb 0ffh,000h,040h,040h,0fch,0fch,077h,077h,081h,081h,0bfh,080h,0ffh,000h,03fh,03fh	; 5181  ..@@..ww......??
	defb 0f4h,0f4h,0ddh,0ddh,048h,048h,0dfh,0c0h,0fch,000h,0fdh,0fdh,027h,027h,0a8h,0a8h	; 5191  ....HH......''..
	defb 0c0h,0c0h,05fh,040h,0f3h,003h,02eh,02eh,099h,099h,0d0h,0d0h,0a1h,0a1h,02fh,020h	; 51a1  .._@........../ 
	defb 0ech,00ch,02bh,02bh,05fh,05fh,050h,050h,060h,060h,02fh,020h,0d8h,018h,0a9h,0a9h	; 51b1  ..++__PP``/ ....
	defb 0a9h,0a9h,0a4h,0a4h,050h,050h,097h,090h,0d0h,010h,05ah,05ah,0d2h,0d2h,0a5h,0a5h	; 51c1  ....PP....ZZ....
	defb 032h,032h,097h,090h,0a4h,024h,050h,050h,07fh,07fh,0a5h,0a5h,030h,030h,097h,090h	; 51d1  22...$PP....00..
	defb 0a8h,028h,051h,051h,0a4h,0a4h,0a4h,0a4h,000h,000h,017h,010h,040h,040h,0beh,0beh	; 51e1  .(QQ........@@..
	defb 024h,024h,090h,090h,061h,061h,02fh,020h,041h,041h,0b0h,0b0h,020h,020h,090h,090h	; 51f1  $$..aa/ AA..  ..
	defb 030h,030h,02fh,020h,048h,048h,0b0h,0b0h,031h,031h,0a8h,088h,000h,000h,05fh,040h	; 5201  00/ HH..11...._@
	defb 048h,048h,0ffh,0ffh,0ffh,0ffh,06ch,00ch,030h,030h,0dfh,0c0h,0a0h,020h,010h,010h	; 5211  HH....l.00... ..
	defb 069h,069h,076h,006h,001h,001h,0bfh,080h,0a0h,020h,042h,042h,04eh,04eh,0f9h,001h	; 5221  iiv...... BBNN..
	defb 086h,086h,07fh,000h,0d2h,012h,000h,000h,0b1h,080h,0ffh,000h,0ffh,078h,0ffh,000h	; 5231  .............x..
	defb 0d9h,019h,001h,001h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 5241  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5251  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5261  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5271  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5281  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5291  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 52a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 52b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h	; 52c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ddh,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 52d1  ................
	defb 0ffh,000h,0aah,02ah,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,051h,051h	; 52e1  ...*..........QQ
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0f1h,0f1h,0bfh,080h,0ffh,000h	; 52f1  ................
	defb 0ffh,000h,0ffh,000h,0cfh,00fh,0deh,0deh,05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h	; 5301  ........_@......
	defb 0b1h,031h,0e7h,0e7h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,041h,041h,0e2h,0e2h	; 5311  .1..........AA..
	defb 03fh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,0ddh,0dch,0ffh,000h,0ffh,000h	; 5321  ?...............
	defb 0ffh,000h,0fdh,001h,002h,002h,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 5331  ................
	defb 006h,006h,03bh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,02bh,02bh,02bh,028h	; 5341  ..;8........+++(
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,097h,097h,0fbh,0f8h,0ffh,000h,0ffh,000h	; 5351  ................
	defb 0ffh,000h,0f7h,007h,0fdh,0fdh,014h,014h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 5361  ................
	defb 0fdh,0fdh,01bh,01bh,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0eah,0eah,0beh,0beh	; 5371  ................
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0efh,00fh,0e9h,0e9h,0c6h,0c6h,0bfh,080h,0ffh,000h	; 5381  ................
	defb 0ffh,000h,0f7h,007h,0d0h,0d0h,069h,069h,07fh,000h,0ffh,000h,0ffh,000h,0e3h,003h	; 5391  ......ii........
	defb 0e0h,0e0h,033h,033h,007h,000h,0ffh,000h,0ffh,000h,0dch,01ch,0f0h,0f0h,01fh,01fh	; 53a1  ..33............
	defb 0f9h,0f8h,0ffh,000h,0ffh,000h,0a3h,023h,09ch,09ch,01ah,01ah,086h,086h,07fh,000h	; 53b1  .......#........
	defb 0ffh,000h,040h,040h,0ffh,0ffh,097h,097h,081h,081h,0bfh,080h,0ffh,000h,03fh,03fh	; 53c1  ..@@..........??
	defb 0fdh,0fdh,01dh,01dh,048h,048h,0dfh,0c0h,0fch,000h,0fdh,0fdh,089h,089h,028h,028h	; 53d1  ....HH........((
	defb 0c0h,0c0h,05fh,040h,0f3h,003h,02eh,02eh,089h,089h,032h,032h,0a0h,0a0h,02fh,020h	; 53e1  .._@......22../ 
	defb 0ech,00ch,0ebh,0ebh,051h,051h,034h,034h,060h,060h,02fh,020h,0d8h,018h,0a9h,0a9h	; 53f1  ....QQ44``/ ....
	defb 0b1h,0b1h,0e4h,0e4h,050h,050h,017h,010h,0d1h,011h,058h,058h,0dfh,0dfh,020h,020h	; 5401  ....PP....XX..  
	defb 030h,030h,017h,010h,0a0h,020h,050h,050h,071h,071h,0e4h,0e4h,0b0h,0b0h,097h,090h	; 5411  00... PPqq......
	defb 0a4h,024h,051h,051h,0a1h,0a1h,090h,090h,080h,080h,017h,010h,041h,041h,0beh,0beh	; 5421  .$QQ........AA..
	defb 027h,027h,028h,028h,041h,041h,02fh,020h,040h,040h,0b0h,0b0h,0a1h,0a1h,0f8h,0f8h	; 5431  ''((AA/ @@......
	defb 001h,001h,02fh,020h,041h,041h,0b0h,0b0h,031h,031h,009h,009h,008h,008h,05fh,040h	; 5441  ../ AA..11...._@
	defb 040h,040h,07fh,07fh,0feh,0feh,0ech,00ch,0c0h,0c0h,0dfh,0c0h,0a0h,020h,040h,040h	; 5451  @@........... @@
	defb 061h,060h,0f6h,006h,001h,001h,0bfh,080h,0a4h,024h,000h,000h,05fh,040h,0f9h,001h	; 5461  a`.......$.._@..
	defb 086h,086h,07fh,000h,0d0h,010h,000h,000h,0bfh,080h,0ffh,000h,0ffh,078h,0ffh,000h	; 5471  .............x..
	defb 0d8h,018h,009h,009h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,063h,063h	; 5481  ..............cc
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5491  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 54f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5501  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5511  ................
	defb 0ffh,000h,0ddh,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,02ah,02ah	; 5521  ..............**
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,0d1h,0d1h,07fh,000h,0ffh,000h	; 5531  ................
	defb 0ffh,000h,0ffh,000h,0e7h,007h,0f1h,0f1h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 5541  ................
	defb 0dfh,01fh,0deh,0deh,05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0a7h,027h,0e7h,0e7h	; 5551  ...._@.......'..
	defb 0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,043h,043h,0a2h,0a2h,03fh,000h,0ffh,000h	; 5561  ........CC..?...
	defb 0ffh,000h,0feh,000h,085h,085h,09dh,09ch,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,001h	; 5571  ................
	defb 004h,004h,03bh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,02ah,02ah,02bh,028h	; 5581  ..;8........**+(
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,017h,017h,07bh,078h,0ffh,000h,0ffh,000h	; 5591  ..........{x....
	defb 0ffh,000h,0f6h,006h,02fh,02fh,0d4h,0d4h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h	; 55a1  ....//..........
	defb 0ddh,0ddh,013h,013h,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f9h,0f9h,03eh,03eh	; 55b1  ..............>>
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0efh,00fh,0fch,0fch,09eh,09eh,0bfh,080h,0ffh,000h	; 55c1  ................
	defb 0ffh,000h,0efh,00fh,0eah,0eah,085h,085h,07fh,000h,0ffh,000h,0ffh,000h,0e7h,007h	; 55d1  ................
	defb 0e9h,0e9h,0e3h,0e3h,007h,000h,0ffh,000h,0ffh,000h,0ddh,01dh,0f0h,0f0h,0dfh,0dfh	; 55e1  ................
	defb 0f9h,0f8h,0ffh,000h,0ffh,000h,0a3h,023h,0d0h,0d0h,07ah,07ah,086h,086h,07fh,000h	; 55f1  .......#..zz....
	defb 0ffh,000h,040h,040h,0f0h,0f0h,067h,067h,081h,081h,0bfh,080h,0ffh,000h,03fh,03fh	; 5601  ..@@..gg......??
	defb 0ech,0ech,02dh,02dh,04ch,04ch,0dfh,0c0h,0fch,000h,0fdh,0fdh,027h,027h,02ah,02ah	; 5611  ..--LL......''**
	defb 0c2h,0c2h,05fh,040h,0f3h,003h,02eh,02eh,0a4h,0a4h,054h,054h,0a0h,0a0h,02fh,020h	; 5621  .._@......TT../ 
	defb 0ech,00ch,02bh,02bh,054h,054h,050h,050h,060h,060h,02fh,020h,0d8h,018h,029h,029h	; 5631  ..++TTPP``/ ..))
	defb 0b4h,0b4h,060h,060h,050h,050h,017h,010h,0d0h,010h,05ch,05ch,0dch,0dch,0a0h,0a0h	; 5641  ..``PP....\\....
	defb 0b0h,0b0h,017h,010h,0a2h,022h,050h,050h,074h,074h,0a0h,0a0h,030h,030h,017h,010h	; 5651  ....."PPtt..00..
	defb 0a4h,024h,051h,051h,0a4h,0a4h,0a4h,0a4h,002h,002h,017h,010h,044h,044h,0beh,0beh	; 5661  .$QQ........DD..
	defb 027h,027h,090h,090h,000h,000h,02fh,020h,041h,041h,0b0h,0b0h,024h,024h,092h,092h	; 5671  ''..../ AA..$$..
	defb 000h,000h,02fh,020h,040h,040h,0b0h,0b0h,037h,037h,0a9h,089h,002h,002h,05fh,040h	; 5681  ../ @@..77...._@
	defb 040h,040h,07fh,07fh,0fch,0fch,0cch,0cch,004h,004h,0dfh,0c0h,0a0h,020h,090h,090h	; 5691  @@........... ..
	defb 049h,049h,066h,066h,001h,001h,0bfh,080h,0a4h,024h,002h,002h,057h,047h,0d9h,0c1h	; 56a1  IIff.....$..WG..
	defb 086h,086h,07fh,000h,0d3h,013h,000h,000h,0b8h,080h,03fh,000h,0ffh,078h,0ffh,000h	; 56b1  ..........?..x..
	defb 0d9h,019h,081h,081h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 56c1  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 56d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 56e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 56f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5701  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5711  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5721  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5731  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h	; 5741  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ddh,01ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5751  ................
	defb 0ffh,000h,0aah,02ah,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,051h,051h	; 5761  ...*..........QQ
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0f1h,0f1h,0bfh,080h,0ffh,000h	; 5771  ................
	defb 0ffh,000h,0ffh,000h,0cfh,00fh,0deh,0deh,05fh,040h,0ffh,000h,0ffh,000h,0ffh,000h	; 5781  ........_@......
	defb 0b1h,031h,0e7h,0e7h,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,041h,041h,0e2h,0e2h	; 5791  .1..........AA..
	defb 03fh,000h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,0ddh,0dch,0ffh,000h,0ffh,000h	; 57a1  ?...............
	defb 0ffh,000h,0fdh,001h,002h,002h,01bh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 57b1  ................
	defb 006h,006h,03bh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,02bh,02bh,02bh,028h	; 57c1  ..;8........+++(
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,097h,097h,0fbh,0f8h,0ffh,000h,0ffh,000h	; 57d1  ................
	defb 0ffh,000h,0f7h,007h,0edh,0edh,034h,034h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 57e1  ......44........
	defb 0f9h,0f9h,01bh,01bh,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0fdh,0fdh,03eh,03eh	; 57f1  ..............>>
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0efh,00fh,0ebh,0ebh,086h,086h,0bfh,080h,0ffh,000h	; 5801  ................
	defb 0ffh,000h,0f7h,007h,0d1h,0d1h,0e9h,0e9h,07fh,000h,0ffh,000h,0ffh,000h,0e3h,003h	; 5811  ................
	defb 0d1h,0d1h,0b3h,0b3h,007h,000h,0ffh,000h,0ffh,000h,0dch,01ch,0e0h,0e0h,0afh,0afh	; 5821  ................
	defb 0f9h,0f8h,0ffh,000h,0ffh,000h,0a3h,023h,090h,090h,0cah,0cah,086h,086h,07fh,000h	; 5831  .......#........
	defb 0ffh,000h,040h,040h,0f8h,0f8h,057h,057h,081h,081h,0bfh,080h,0ffh,000h,03fh,03fh	; 5841  ..@@..WW......??
	defb 0fch,0fch,05dh,05dh,040h,040h,0dfh,0c0h,0fch,000h,0fdh,0fdh,090h,090h,0a8h,0a8h	; 5851  ..]]@@..........
	defb 0c2h,0c2h,05fh,040h,0f3h,003h,02eh,02eh,091h,091h,0d2h,0d2h,0a1h,0a1h,02fh,020h	; 5861  .._@........../ 
	defb 0ech,00ch,0ebh,0ebh,063h,063h,050h,050h,061h,061h,0afh,0a0h,0d8h,018h,02dh,02dh	; 5871  ....ccPPaa....--
	defb 0c5h,0c5h,060h,060h,050h,050h,097h,090h,0d0h,010h,058h,058h,0cfh,0cfh,0a0h,0a0h	; 5881  ..``PP....XX....
	defb 030h,030h,017h,010h,0a0h,020h,050h,050h,079h,079h,0a0h,0a0h,030h,030h,017h,010h	; 5891  00... PPyy..00..
	defb 0a0h,020h,051h,051h,090h,090h,0a4h,0a4h,008h,008h,017h,010h,041h,041h,0beh,0beh	; 58a1  . QQ........AA..
	defb 0ech,0ech,096h,096h,032h,032h,02fh,020h,040h,040h,0b1h,0b1h,038h,038h,092h,092h	; 58b1  ....22/ @@..88..
	defb 000h,000h,02fh,020h,051h,051h,0b2h,0b2h,051h,051h,069h,009h,000h,000h,05fh,040h	; 58c1  ../ QQ..QQi..._@
	defb 050h,050h,07fh,07fh,0feh,0feh,0ech,00ch,000h,000h,0dfh,0c0h,0a0h,020h,040h,040h	; 58d1  PP........... @@
	defb 071h,070h,0f6h,006h,031h,031h,0bfh,080h,0a4h,024h,008h,008h,04fh,040h,0f9h,001h	; 58e1  qp..11...$..O@..
	defb 086h,086h,07fh,000h,0d2h,012h,002h,002h,0bfh,080h,0ffh,000h,0ffh,078h,0ffh,000h	; 58f1  .............x..
	defb 0d8h,018h,005h,005h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,003h,003h	; 5901  ................
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5911  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5921  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5931  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5941  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5951  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5961  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5971  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5981  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5991  ................
	defb 0ffh,000h,0bbh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,055h,054h	; 59a1  ...8..........UT
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f3h,003h,0a2h,0a2h,0ffh,000h,0ffh,000h	; 59b1  ................
	defb 0ffh,000h,0ffh,000h,0cfh,00fh,0e3h,0e3h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 59c1  ................
	defb 0b7h,037h,0bch,0bch,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,040h,040h,0cfh,0cfh	; 59d1  .7..........@@..
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,044h,044h,07fh,000h,0ffh,000h	; 59e1  ..........DD....
	defb 0ffh,000h,0fdh,001h,008h,008h,07bh,078h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 59f1  ......{x........
	defb 004h,004h,0e7h,0e0h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,007h,007h,0efh,0e0h	; 5a01  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h,02eh,02eh,057h,050h,0ffh,000h,0ffh,000h	; 5a11  ..........WP....
	defb 0ffh,000h,0ech,00ch,014h,014h,057h,050h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 5a21  ......WP........
	defb 02ch,02ch,07ah,078h,07fh,000h,0ffh,000h,0ffh,000h,0dfh,01fh,0dah,0dah,0edh,0edh	; 5a31  ,,zx............
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0dfh,01fh,0beh,0beh,033h,033h,05fh,040h,0ffh,000h	; 5a41  ..........33_@..
	defb 0ffh,000h,0dfh,01fh,0a1h,0a1h,01eh,01eh,0afh,0a0h,0ffh,000h,0ffh,000h,0efh,00fh	; 5a51  ................
	defb 0e0h,0e0h,0cfh,0cfh,0afh,0a0h,0ffh,000h,0ffh,000h,0efh,00fh,040h,040h,02ah,02ah	; 5a61  ............@@**
	defb 05fh,040h,0ffh,000h,0ffh,000h,0d3h,013h,0c6h,0c6h,031h,031h,083h,080h,0ffh,000h	; 5a71  _@........11....
	defb 0ffh,000h,0a1h,021h,0fch,0fch,05eh,05eh,0fch,0fch,0ffh,000h,0ffh,000h,01fh,01fh	; 5a81  ...!..^^........
	defb 0fch,0fch,06dh,06dh,0c3h,0c3h,03fh,000h,0fch,000h,0feh,0feh,0e7h,0e7h,0b3h,0b3h	; 5a91  ..mm..?.........
	defb 0a0h,0a0h,0dfh,0c0h,0f3h,003h,015h,015h,044h,044h,0d6h,0d6h,0a4h,0a4h,06fh,060h	; 5aa1  ........DD....o`
	defb 0ech,00ch,017h,017h,067h,067h,0a4h,0a4h,050h,050h,02fh,020h,0d8h,018h,0a9h,0a9h	; 5ab1  ....gg..PP/ ....
	defb 0ach,0ach,0e8h,0e8h,010h,010h,097h,090h,0d0h,010h,02ah,02ah,0d9h,0d9h,048h,048h	; 5ac1  ..........**..HH
	defb 030h,030h,017h,010h,0a4h,024h,068h,068h,07fh,07fh,092h,092h,028h,028h,04bh,048h	; 5ad1  00...$hh....((KH
	defb 0a8h,028h,051h,051h,0f5h,0f5h,092h,092h,099h,099h,04bh,048h,040h,040h,0deh,0deh	; 5ae1  .(QQ......KH@@..
	defb 024h,024h,092h,092h,098h,098h,04bh,048h,041h,041h,0b0h,0b0h,024h,024h,092h,092h	; 5af1  $$....KHAA..$$..
	defb 000h,000h,00bh,008h,048h,048h,0b0h,0b0h,020h,020h,0a8h,088h,030h,030h,097h,090h	; 5b01  ....HH..  ..00..
	defb 048h,048h,0ffh,0ffh,0f1h,0f1h,0a8h,088h,018h,018h,017h,010h,0a0h,020h,010h,010h	; 5b11  HH........... ..
	defb 07fh,07fh,074h,004h,040h,040h,02fh,020h,0a0h,020h,042h,042h,052h,052h,0f6h,006h	; 5b21  ..t.@@/ . BBRR..
	defb 018h,018h,06fh,060h,0d2h,012h,000h,000h,09dh,09ch,0fbh,003h,000h,000h,0dfh,0c0h	; 5b31  ..o`............
	defb 0d9h,019h,001h,001h,0a3h,080h,0ffh,000h,0ffh,0c3h,0ffh,000h,0ech,00ch,003h,003h	; 5b41  ................
	defb 07fh,000h,0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5b51  .....<..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5b61  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5b71  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5b81  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5b91  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5ba1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5bb1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5bc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5bd1  ................
	defb 0ffh,000h,0bbh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,055h,054h	; 5be1  ...8..........UT
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0a2h,0a2h,0ffh,000h,0ffh,000h	; 5bf1  ................
	defb 0ffh,000h,0ffh,000h,0ceh,00eh,0f3h,0f3h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5c01  ................
	defb 0bfh,03fh,0bch,0bch,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,04fh,04fh,0cfh,0cfh	; 5c11  .?..........OO..
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h,083h,083h,044h,044h,07fh,000h,0ffh,000h	; 5c21  ..........DD....
	defb 0ffh,000h,0fdh,001h,008h,008h,07bh,078h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h	; 5c31  ......{x........
	defb 000h,000h,067h,060h,0ffh,000h,0ffh,000h,0ffh,000h,0fah,002h,004h,004h,0f7h,0f0h	; 5c41  ..g`............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h,02fh,02fh,057h,050h,0ffh,000h,0ffh,000h	; 5c51  ........//WP....
	defb 0ffh,000h,0ech,00ch,014h,014h,057h,050h,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 5c61  ......WP........
	defb 02ch,02ch,07ah,078h,07fh,000h,0ffh,000h,0ffh,000h,0dfh,01fh,0fah,0fah,0edh,0edh	; 5c71  ,,zx............
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0dfh,01fh,0f6h,0f6h,07bh,07bh,05fh,040h,0ffh,000h	; 5c81  ..........{{_@..
	defb 0ffh,000h,0dfh,01fh,0d2h,0d2h,01eh,01eh,0afh,0a0h,0ffh,000h,0ffh,000h,0dfh,01fh	; 5c91  ................
	defb 0a1h,0a1h,08fh,08fh,0afh,0a0h,0ffh,000h,0ffh,000h,0efh,00fh,0a0h,0a0h,0eah,0eah	; 5ca1  ................
	defb 05fh,040h,0ffh,000h,0ffh,000h,0d7h,017h,042h,042h,031h,031h,083h,080h,0ffh,000h	; 5cb1  _@......BB11....
	defb 0ffh,000h,0a3h,023h,0f4h,0f4h,03eh,03eh,0fch,0fch,0ffh,000h,0ffh,000h,01fh,01fh	; 5cc1  ...#..>>........
	defb 0fch,0fch,06dh,06dh,0c3h,0c3h,03fh,000h,0fch,000h,0feh,0feh,0e4h,0e4h,073h,073h	; 5cd1  ..mm..?.......ss
	defb 0a0h,0a0h,0dfh,0c0h,0f3h,003h,015h,015h,054h,044h,056h,056h,0a4h,0a4h,06fh,060h	; 5ce1  ........TDVV..o`
	defb 0ech,00ch,0d7h,0d7h,066h,066h,064h,064h,050h,050h,02fh,020h,0d8h,018h,0a9h,0a9h	; 5cf1  ....ffddPP/ ....
	defb 0aeh,0aeh,069h,069h,010h,010h,017h,010h,0d1h,011h,028h,028h,0dfh,0dfh,0cah,0cah	; 5d01  ..ii......((....
	defb 030h,030h,017h,010h,0a0h,020h,068h,068h,07eh,07eh,052h,052h,028h,028h,00bh,008h	; 5d11  00... hh~~RR((..
	defb 0a0h,020h,051h,051h,0f1h,0f1h,0d0h,0d0h,018h,018h,00bh,008h,041h,041h,05eh,05eh	; 5d21  . QQ........AA^^
	defb 021h,021h,032h,032h,058h,058h,04bh,048h,040h,040h,0b0h,0b0h,0a6h,0a6h,050h,050h	; 5d31  !!22XXKH@@....PP
	defb 040h,040h,00bh,008h,041h,041h,0b0h,0b0h,021h,021h,0f8h,0f8h,020h,020h,097h,090h	; 5d41  @@..AA..!!..  ..
	defb 040h,040h,0ffh,0ffh,0f1h,0f1h,008h,008h,000h,000h,097h,090h,0a0h,020h,090h,090h	; 5d51  @@........... ..
	defb 07eh,07eh,0f4h,004h,084h,084h,02fh,020h,0a4h,024h,000h,000h,041h,040h,0f6h,006h	; 5d61  ~~..../ .$..A@..
	defb 060h,060h,06fh,060h,0d0h,010h,000h,000h,0bfh,080h,0fbh,003h,000h,000h,0dfh,0c0h	; 5d71  ``o`............
	defb 0d8h,018h,009h,009h,0bfh,080h,0ffh,000h,0ffh,0c3h,0ffh,000h,0ech,00ch,063h,063h	; 5d81  ..............cc
	defb 07fh,000h,0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5d91  .....<..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5da1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5db1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5dc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5dd1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5de1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5df1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h,0ffh,000h	; 5e01  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0bbh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5e11  .......8........
	defb 0ffh,000h,055h,054h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0a2h,0a2h	; 5e21  ..UT............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0f3h,0f3h,07fh,000h,0ffh,000h	; 5e31  ................
	defb 0ffh,000h,0ffh,000h,0ceh,00eh,0bch,0bch,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 5e41  ................
	defb 03fh,03fh,0cfh,0cfh,0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h,0dfh,0dfh,0c4h,0c4h	; 5e51  ??..............
	defb 07fh,000h,0ffh,000h,0ffh,000h,0fdh,001h,00fh,00fh,0fbh,0f8h,0ffh,000h,0ffh,000h	; 5e61  ................
	defb 0ffh,000h,0fah,002h,016h,016h,0f7h,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h	; 5e71  ................
	defb 000h,000h,077h,070h,0ffh,000h,0ffh,000h,0ffh,000h,0e8h,008h,008h,008h,057h,050h	; 5e81  ..wp..........WP
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e8h,008h,01ch,01ch,0d7h,0d0h,0ffh,000h,0ffh,000h	; 5e91  ................
	defb 0ffh,000h,0d0h,010h,02fh,02fh,057h,050h,0ffh,000h,0ffh,000h,0ffh,000h,0d8h,018h	; 5ea1  ....//WP........
	defb 05ch,05ch,07ah,078h,07fh,000h,0ffh,000h,0ffh,000h,0beh,03eh,0a4h,0a4h,06dh,06dh	; 5eb1  \\zx.......>..mm
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0bfh,03fh,0f2h,0f2h,0f3h,0f3h,05fh,040h,0ffh,000h	; 5ec1  .......?...._@..
	defb 0ffh,000h,0bfh,03fh,0fah,0fah,01eh,01eh,0afh,0a0h,0ffh,000h,0ffh,000h,0bfh,03fh	; 5ed1  ...?...........?
	defb 0d7h,0d7h,00fh,00fh,0afh,0a0h,0ffh,000h,0ffh,000h,0dfh,01fh,0d3h,0d3h,0cah,0cah	; 5ee1  ................
	defb 05fh,040h,0ffh,000h,0ffh,000h,0dfh,01fh,0e1h,0e1h,0f1h,0f1h,083h,080h,0ffh,000h	; 5ef1  _@..............
	defb 0ffh,000h,0a3h,023h,0a0h,0a0h,0feh,0feh,0fch,0fch,0ffh,000h,0ffh,000h,01fh,01fh	; 5f01  ...#............
	defb 0e0h,0e0h,069h,069h,0c3h,0c3h,03fh,000h,0fch,000h,0feh,0feh,0f8h,0f8h,033h,033h	; 5f11  ..ii..?.......33
	defb 0a0h,0a0h,0dfh,0c0h,0f3h,003h,015h,015h,046h,046h,036h,036h,0a6h,0a6h,06fh,060h	; 5f21  ........FF66..o`
	defb 0ech,00ch,017h,017h,064h,064h,065h,065h,051h,051h,02fh,020h,0d8h,018h,029h,029h	; 5f31  ....ddeeQQ/ ..))
	defb 0ach,0ach,06ah,06ah,010h,010h,017h,010h,0d0h,010h,02ch,02ch,0dch,0dch,0c8h,0c8h	; 5f41  ..jj......,,....
	defb 030h,030h,017h,010h,0a2h,022h,068h,068h,07ch,07ch,090h,090h,028h,028h,00bh,008h	; 5f51  00..."hh||..((..
	defb 0a4h,024h,051h,051h,0f4h,0f4h,090h,090h,058h,058h,00bh,008h,044h,044h,0deh,0deh	; 5f61  .$QQ....XX..DD..
	defb 027h,027h,090h,090h,018h,018h,00bh,008h,040h,040h,0b0h,0b0h,024h,024h,092h,092h	; 5f71  ''......@@..$$..
	defb 001h,001h,00bh,008h,041h,041h,0b0h,0b0h,027h,027h,088h,088h,000h,000h,017h,010h	; 5f81  ....AA..''......
	defb 040h,040h,0ffh,0ffh,0fch,0fch,0c9h,0c9h,000h,000h,017h,010h,0a0h,020h,022h,022h	; 5f91  @@........... ""
	defb 079h,079h,064h,064h,081h,081h,02fh,020h,0a4h,024h,000h,000h,04fh,04fh,0d6h,0c6h	; 5fa1  yydd../ .$..OO..
	defb 002h,002h,06fh,060h,0d3h,013h,000h,000h,0b0h,080h,03bh,003h,000h,000h,0dfh,0c0h	; 5fb1  ..o`......;.....
	defb 0d9h,019h,081h,081h,0bfh,080h,0ffh,000h,0ffh,0c3h,0ffh,000h,0ech,00ch,003h,003h	; 5fc1  ................
	defb 07fh,000h,0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 5fd1  .....<..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5fe1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 5ff1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6001  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6011  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6021  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6031  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h,0ffh,000h	; 6041  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0bbh,038h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6051  .......8........
	defb 0ffh,000h,055h,054h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,0a2h,0a2h	; 6061  ..UT............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0f3h,0f3h,07fh,000h,0ffh,000h	; 6071  ................
	defb 0ffh,000h,0ffh,000h,0ceh,00eh,0bch,0bch,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 6081  ................
	defb 03fh,03fh,0cfh,0cfh,0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h,0deh,0deh,0c4h,0c4h	; 6091  ??..............
	defb 07fh,000h,0ffh,000h,0ffh,000h,0fdh,001h,007h,007h,07bh,078h,0ffh,000h,0ffh,000h	; 60a1  ..........{x....
	defb 0ffh,000h,0fah,002h,000h,000h,067h,060h,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h	; 60b1  ......g`........
	defb 008h,008h,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0e8h,008h,004h,004h,077h,070h	; 60c1  ..o`..........wp
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e8h,008h,02ch,02ch,0d7h,0d0h,0ffh,000h,0ffh,000h	; 60d1  ........,,......
	defb 0ffh,000h,0d8h,018h,05fh,05fh,057h,050h,0ffh,000h,0ffh,000h,0ffh,000h,0dch,01ch	; 60e1  ....__WP........
	defb 0bch,0bch,07ah,078h,07fh,000h,0ffh,000h,0ffh,000h,0bfh,03fh,064h,064h,06dh,06dh	; 60f1  ..zx.......?ddmm
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0bfh,03fh,0f2h,0f2h,0f3h,0f3h,05fh,040h,0ffh,000h	; 6101  .......?...._@..
	defb 0ffh,000h,0bfh,03fh,0fah,0fah,01eh,01eh,0afh,0a0h,0ffh,000h,0ffh,000h,0dfh,01fh	; 6111  ...?............
	defb 0d7h,0d7h,00fh,00fh,0afh,0a0h,0ffh,000h,0ffh,000h,0dfh,01fh,0e1h,0e1h,0cah,0cah	; 6121  ................
	defb 05fh,040h,0ffh,000h,0ffh,000h,0d7h,017h,0a0h,0a0h,0f1h,0f1h,083h,080h,0ffh,000h	; 6131  _@..............
	defb 0ffh,000h,0a1h,021h,0c0h,0c0h,07eh,07eh,0fch,0fch,0ffh,000h,0ffh,000h,01fh,01fh	; 6141  ...!..~~........
	defb 0f0h,0f0h,069h,069h,0c3h,0c3h,03fh,000h,0fch,000h,0feh,0feh,0f8h,0f8h,0d3h,0d3h	; 6151  ..ii..?.........
	defb 0a0h,0a0h,0dfh,0c0h,0f3h,003h,015h,015h,061h,061h,056h,056h,0a0h,0a0h,06fh,060h	; 6161  ........aaVV..o`
	defb 0ech,00ch,0d7h,0d7h,062h,062h,0a4h,0a4h,051h,051h,02fh,020h,0d8h,018h,029h,029h	; 6171  ....bb..QQ/ ..))
	defb 0c4h,0c4h,0a9h,0a9h,010h,010h,097h,090h,0d0h,010h,02ch,02ch,0c9h,0c9h,048h,048h	; 6181  ..........,,..HH
	defb 030h,030h,0d7h,0d0h,0a0h,020h,068h,068h,0ffh,0ffh,090h,090h,028h,028h,04bh,048h	; 6191  00... hh....((KH
	defb 0a0h,020h,051h,051h,091h,091h,090h,090h,018h,018h,00bh,008h,040h,040h,0deh,0deh	; 61a1  . QQ........@@..
	defb 0e0h,0e0h,0f0h,0f0h,018h,018h,00bh,008h,041h,041h,0b1h,0b1h,03ch,03ch,0f2h,0f2h	; 61b1  ........AA..<<..
	defb 004h,004h,00bh,008h,050h,050h,0b2h,0b2h,058h,058h,08bh,08bh,019h,019h,017h,010h	; 61c1  ....PP..XX......
	defb 050h,050h,0ffh,0ffh,0f1h,0f1h,069h,009h,000h,000h,017h,010h,0a0h,020h,080h,080h	; 61d1  PP....i...... ..
	defb 07eh,07eh,0f4h,004h,080h,080h,02fh,020h,0a4h,024h,010h,010h,041h,040h,0f6h,006h	; 61e1  ~~..../ .$..A@..
	defb 000h,000h,06fh,060h,0d2h,012h,002h,002h,0bfh,080h,0fbh,003h,018h,018h,0dfh,0c0h	; 61f1  ..o`............
	defb 0d8h,018h,005h,005h,0bfh,080h,0ffh,000h,0ffh,0c3h,0ffh,000h,0ech,00ch,003h,003h	; 6201  ................
	defb 07fh,000h,0ffh,000h,0ffh,03ch,0ffh,000h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 6211  .....<..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6221  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6231  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6241  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6251  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6261  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6271  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6281  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6291  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 62a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h	; 62b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 62c1  ................
	defb 0f8h,000h,0d5h,015h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,028h,028h	; 62d1  ..............((
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,09fh,01fh,0fch,0fch,0dfh,0c0h,0ffh,000h	; 62e1  ................
	defb 0ffh,000h,0ffh,000h,063h,063h,02fh,02fh,02fh,020h,0ffh,000h,0ffh,000h,0feh,000h	; 62f1  ....cc/// ......
	defb 080h,080h,073h,073h,0efh,0e0h,0ffh,000h,0ffh,000h,0fdh,001h,004h,004h,031h,031h	; 6301  ..ss..........11
	defb 01fh,000h,0ffh,000h,0ffh,000h,0fah,002h,002h,002h,07eh,07eh,0ffh,000h,0ffh,000h	; 6311  ..........~~....
	defb 0ffh,000h,0f4h,004h,00bh,00bh,0b9h,0b8h,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h	; 6321  ................
	defb 017h,017h,015h,014h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,02dh,02dh,015h,014h	; 6331  ............--..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0ffh,0ffh,08dh,08ch,01fh,000h,0ffh,000h	; 6341  ................
	defb 0ffh,000h,0dfh,01fh,0d0h,0d0h,08ah,08ah,0efh,0e0h,0ffh,000h,0ffh,000h,0dfh,01fh	; 6351  ................
	defb 0f0h,0f0h,05dh,05dh,0b7h,0b0h,0ffh,000h,0ffh,000h,0dfh,01fh,0d0h,0d0h,064h,064h	; 6361  ..]]..........dd
	defb 0d7h,0d0h,0ffh,000h,0ffh,000h,0dfh,01fh,0d1h,0d1h,013h,013h,0d7h,0d0h,0ffh,000h	; 6371  ................
	defb 0ffh,000h,0efh,00fh,0feh,0feh,03dh,03dh,02fh,020h,0ffh,000h,0ffh,000h,00ch,00ch	; 6381  ......==/ ......
	defb 0fch,0fch,038h,038h,0e1h,0e0h,0ffh,000h,0fch,000h,0ffh,0ffh,0fch,0fch,07fh,07fh	; 6391  ..88............
	defb 0beh,0beh,07fh,000h,0f3h,003h,00bh,00bh,047h,047h,047h,047h,0e1h,0e1h,09fh,080h	; 63a1  ........GGGG....
	defb 0ech,00ch,014h,014h,0ach,0ach,0adh,08dh,0d0h,0d0h,06fh,060h,0d8h,018h,094h,094h	; 63b1  ..........o`....
	defb 06fh,06fh,097h,097h,012h,012h,037h,030h,0d0h,010h,029h,029h,05eh,05eh,06ah,06ah	; 63c1  oo....70..))^^jj
	defb 028h,028h,017h,010h,0a4h,024h,028h,028h,02ch,02ch,0b4h,0b4h,028h,028h,04bh,048h	; 63d1  ((...$((,,..((KH
	defb 0a8h,028h,058h,058h,07fh,07fh,0e4h,0e4h,018h,018h,00bh,008h,041h,041h,0ffh,0ffh	; 63e1  .(XX........AA..
	defb 09ah,09ah,0c9h,0c9h,014h,014h,025h,024h,040h,040h,090h,090h,012h,012h,049h,049h	; 63f1  ......%$@@....II
	defb 04ch,04ch,0a5h,0a4h,049h,049h,0b0h,0b0h,012h,012h,049h,049h,04ch,04ch,025h,024h	; 6401  LL..II....IILL%$
	defb 048h,048h,0fch,0fch,010h,010h,049h,049h,000h,000h,005h,004h,0a0h,020h,003h,003h	; 6411  HH....II..... ..
	defb 0c8h,0c8h,0b4h,084h,030h,030h,04bh,048h,0a0h,020h,040h,040h,03fh,03fh,074h,004h	; 6421  ....00KH. @@??t.
	defb 018h,018h,00bh,008h,0d2h,012h,004h,004h,092h,092h,0fah,002h,040h,040h,017h,010h	; 6431  ............@@..
	defb 0d9h,019h,001h,001h,09dh,09ch,0fbh,003h,018h,018h,037h,030h,0ech,00ch,003h,003h	; 6441  ..........70....
	defb 063h,000h,0fdh,001h,080h,080h,06fh,060h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 6451  c.....o`........
	defb 0ffh,061h,0ffh,080h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 6461  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6471  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6481  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6491  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 64f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6501  ................
	defb 0f8h,000h,06eh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,095h,095h	; 6511  ..n.............
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09fh,01fh,0e8h,0e8h,0bfh,080h,0ffh,000h	; 6521  ................
	defb 0ffh,000h,0ffh,000h,063h,063h,0fch,0fch,0dfh,0c0h,0ffh,000h,0ffh,000h,0feh,000h	; 6531  ....cc..........
	defb 080h,080h,0bfh,0bfh,02fh,020h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,033h,033h	; 6541  ..../ ........33
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0fah,002h,002h,002h,011h,011h,01fh,000h,0ffh,000h	; 6551  ................
	defb 0ffh,000h,0f6h,006h,003h,003h,03eh,03eh,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h	; 6561  ......>>........
	defb 015h,015h,0d9h,0d8h,0ffh,000h,0ffh,000h,0ffh,000h,0eeh,00eh,02fh,02fh,015h,014h	; 6571  ............//..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0ddh,0ddh,01dh,01ch,01fh,000h,0ffh,000h	; 6581  ................
	defb 0ffh,000h,0dfh,01fh,0feh,0feh,08eh,08eh,0efh,0e0h,0ffh,000h,0ffh,000h,0dfh,01fh	; 6591  ................
	defb 0d9h,0d9h,0dbh,0dbh,0b7h,0b0h,0ffh,000h,0ffh,000h,0dfh,01fh,0d0h,0d0h,064h,064h	; 65a1  ..............dd
	defb 0d7h,0d0h,0ffh,000h,0ffh,000h,0dfh,01fh,0f0h,0f0h,023h,023h,0d7h,0d0h,0ffh,000h	; 65b1  ..........##....
	defb 0ffh,000h,0efh,00fh,0a0h,0a0h,03dh,03dh,02fh,020h,0ffh,000h,0ffh,000h,00ch,00ch	; 65c1  ......==/ ......
	defb 0f1h,0f1h,018h,018h,0e1h,0e0h,0ffh,000h,0fch,000h,0ffh,0ffh,0feh,0feh,01fh,01fh	; 65d1  ................
	defb 0beh,0beh,07fh,000h,0f3h,003h,00bh,00bh,042h,042h,027h,027h,0e1h,0e1h,09fh,080h	; 65e1  ........BB''....
	defb 0ech,00ch,0d4h,0d4h,0aah,0a2h,02dh,02dh,0d0h,0d0h,06fh,060h,0d8h,018h,094h,094h	; 65f1  ......--..o`....
	defb 06dh,061h,037h,037h,012h,012h,037h,030h,0d1h,011h,028h,028h,051h,051h,02ah,02ah	; 6601  ma77..70..((QQ**
	defb 028h,028h,017h,010h,0a0h,020h,028h,028h,02dh,02dh,0f4h,0f4h,0a8h,0a8h,00bh,008h	; 6611  ((... ((--......
	defb 0a0h,020h,059h,059h,07fh,07fh,03dh,03dh,018h,018h,00bh,008h,040h,040h,0ffh,0ffh	; 6621  . YY..==....@@..
	defb 09bh,09bh,0f9h,0f9h,014h,014h,005h,004h,041h,041h,090h,090h,011h,011h,098h,098h	; 6631  ........AA......
	defb 00ch,00ch,005h,004h,040h,040h,0b0h,0b0h,013h,013h,029h,029h,02ch,02ch,025h,024h	; 6641  ....@@....)),,%$
	defb 041h,041h,07ch,07ch,010h,010h,0f8h,0f8h,020h,020h,005h,004h,0a0h,020h,043h,043h	; 6651  AA||....  ... CC
	defb 0f8h,0f8h,08ch,08ch,010h,010h,04bh,048h,0a4h,024h,000h,000h,03fh,03fh,074h,004h	; 6661  ......KH.$..??t.
	defb 000h,000h,04bh,048h,0d0h,010h,000h,000h,080h,080h,0fah,002h,042h,042h,017h,010h	; 6671  ..KH........BB..
	defb 0d8h,018h,009h,009h,0bfh,080h,0fbh,003h,030h,030h,037h,030h,0ech,00ch,063h,063h	; 6681  ........0070..cc
	defb 07fh,000h,0fdh,001h,080h,080h,06fh,060h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 6691  ......o`........
	defb 0ffh,061h,0ffh,080h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 66a1  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 66f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6701  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6711  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6721  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6731  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6741  ................
	defb 0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,06eh,00eh	; 6751  ..............n.
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,095h,095h,07fh,000h,0ffh,000h	; 6761  ................
	defb 0ffh,000h,0ffh,000h,09fh,01fh,0e8h,0e8h,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 6771  ................
	defb 067h,067h,0bch,0bch,0dfh,0c0h,0ffh,000h,0ffh,000h,0feh,000h,083h,083h,09fh,09fh	; 6781  gg..............
	defb 02fh,020h,0ffh,000h,0ffh,000h,0fdh,001h,001h,001h,033h,033h,0efh,0e0h,0ffh,000h	; 6791  / ........33....
	defb 0ffh,000h,0fah,002h,004h,004h,031h,031h,01fh,000h,0ffh,000h,0ffh,000h,0f4h,004h	; 67a1  ......11........
	defb 012h,012h,03eh,03eh,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h,02eh,02eh,079h,078h	; 67b1  ..>>..........yx
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ech,00ch,05fh,05fh,0ddh,0dch,01fh,000h,0ffh,000h	; 67c1  ........__......
	defb 0ffh,000h,0eeh,00eh,0bbh,0bbh,01ch,01ch,0efh,0e0h,0ffh,000h,0ffh,000h,0dfh,01fh	; 67d1  ................
	defb 0f5h,0f1h,01bh,01bh,0b7h,0b0h,0ffh,000h,0ffh,000h,0dfh,01fh,0d6h,0d0h,085h,085h	; 67e1  ................
	defb 0d7h,0d0h,0ffh,000h,0ffh,000h,0dfh,01fh,0bbh,0b8h,043h,043h,0d7h,0d0h,0ffh,000h	; 67f1  ..........CC....
	defb 0ffh,000h,0dfh,01fh,064h,064h,035h,035h,02fh,020h,0ffh,000h,0ffh,000h,00fh,00fh	; 6801  ....dd55/ ......
	defb 043h,043h,0f8h,0f8h,0e1h,0e0h,0ffh,000h,0fch,000h,0ffh,0ffh,081h,081h,0ffh,0ffh	; 6811  CC..............
	defb 0beh,0beh,07fh,000h,0f3h,003h,00bh,00bh,061h,061h,007h,007h,0e1h,0e1h,09fh,080h	; 6821  ........aa......
	defb 0ech,00ch,034h,034h,0bch,0bch,0adh,08dh,0d0h,0d0h,06fh,060h,0d8h,018h,014h,014h	; 6831  ..44......o`....
	defb 078h,078h,097h,097h,013h,013h,037h,030h,0d0h,010h,02ah,02ah,058h,058h,0aah,0aah	; 6841  xx....70..**XX..
	defb 0a8h,0a8h,097h,090h,0a2h,022h,028h,028h,028h,028h,0d5h,0d5h,028h,028h,00bh,008h	; 6851  ....."((((..((..
	defb 0a4h,024h,058h,058h,078h,078h,0e4h,0e4h,018h,018h,00bh,008h,044h,044h,0ffh,0ffh	; 6861  .$XXxx......DD..
	defb 09ch,09ch,0c8h,0c8h,014h,014h,005h,004h,041h,041h,090h,090h,014h,014h,0c8h,0c8h	; 6871  ........AA......
	defb 02ch,02ch,005h,004h,040h,040h,0b0h,0b0h,017h,017h,0c8h,0c8h,00ch,00ch,005h,004h	; 6881  ,,..@@..........
	defb 040h,040h,07ch,07ch,014h,014h,0c9h,0c9h,000h,000h,085h,084h,0a0h,020h,0a3h,0a3h	; 6891  @@||......... ..
	defb 0fbh,0fbh,0b4h,084h,000h,000h,00bh,008h,0a4h,024h,002h,002h,01ch,01ch,0d4h,0c4h	; 68a1  .........$......
	defb 080h,080h,00bh,008h,0d3h,013h,000h,000h,0a9h,089h,06ah,062h,040h,040h,097h,090h	; 68b1  ..........jb@@..
	defb 0d9h,019h,081h,081h,0afh,08fh,0dbh,0c3h,001h,001h,037h,030h,0ech,00ch,003h,003h	; 68c1  ..........70....
	defb 050h,000h,025h,001h,080h,080h,06fh,060h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 68d1  P.%...o`........
	defb 0ffh,061h,0ffh,080h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 68e1  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 68f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6901  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6911  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6921  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6931  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6941  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6951  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6961  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6971  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6981  ................
	defb 0ffh,000h,0eeh,00eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,055h,015h	; 6991  ..............U.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e7h,007h,098h,0a8h,0bfh,080h,0ffh,000h	; 69a1  ................
	defb 0ffh,000h,0ffh,000h,09fh,01fh,0ech,0fch,0dfh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h	; 69b1  ................
	defb 067h,067h,0bfh,0bfh,02fh,020h,0ffh,000h,0ffh,000h,0feh,000h,083h,083h,053h,053h	; 69c1  gg../ ........SS
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,031h,031h,01fh,000h,0ffh,000h	; 69d1  ..........11....
	defb 0ffh,000h,0fah,002h,000h,000h,01eh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h	; 69e1  ................
	defb 012h,012h,07dh,07ch,0ffh,000h,0ffh,000h,0ffh,000h,0f4h,004h,02eh,02eh,095h,094h	; 69f1  ..}|............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0e8h,008h,05fh,05fh,01dh,01ch,01fh,000h,0ffh,000h	; 6a01  ........__......
	defb 0ffh,000h,0eeh,00eh,0bbh,0bbh,03ah,03ah,0efh,0e0h,0ffh,000h,0ffh,000h,0dfh,01fh	; 6a11  ......::........
	defb 0f1h,0f1h,01dh,01dh,0b7h,0b0h,0ffh,000h,0ffh,000h,0dfh,01fh,0dch,0dch,08ch,08ch	; 6a21  ................
	defb 0d7h,0d0h,0ffh,000h,0ffh,000h,0dfh,01fh,0a3h,0a3h,043h,043h,0d7h,0d0h,0ffh,000h	; 6a31  ..........CC....
	defb 0ffh,000h,0dfh,01fh,0e0h,0e0h,0b5h,0b5h,02fh,020h,0ffh,000h,0ffh,000h,00fh,00fh	; 6a41  ......../ ......
	defb 040h,040h,078h,078h,0e1h,0e0h,0ffh,000h,0fch,000h,0ffh,0ffh,0e0h,0e0h,07fh,07fh	; 6a51  @@xx............
	defb 0beh,0beh,07fh,000h,0f3h,003h,00bh,00bh,07ch,07ch,0c7h,0c7h,0e1h,0e1h,09fh,080h	; 6a61  ........||......
	defb 0ech,00ch,0d4h,0d4h,0b0h,0b0h,0adh,08dh,0d0h,0d0h,06fh,060h,0d8h,018h,014h,014h	; 6a71  ..........o`....
	defb 061h,061h,057h,017h,010h,010h,037h,030h,0d0h,010h,028h,028h,062h,062h,0aah,02ah	; 6a81  aaW...70..((bb.*
	defb 0a8h,0a8h,097h,090h,0a0h,020h,028h,028h,024h,024h,054h,054h,028h,028h,04bh,048h	; 6a91  ..... (($$TT((KH
	defb 0a0h,020h,058h,058h,0ffh,0ffh,0a4h,0a4h,018h,018h,06bh,068h,040h,040h,0ffh,0ffh	; 6aa1  . XX......kh@@..
	defb 048h,048h,0c8h,0c8h,014h,014h,025h,024h,041h,041h,090h,090h,0f0h,0f0h,078h,078h	; 6ab1  HH....%$AA....xx
	defb 00ch,00ch,005h,004h,050h,050h,0b1h,0b1h,09eh,09eh,078h,078h,00ch,00ch,005h,004h	; 6ac1  ....PP....xx....
	defb 051h,051h,07dh,07dh,028h,028h,049h,049h,002h,002h,005h,004h,0a0h,020h,043h,043h	; 6ad1  QQ}}((II..... CC
	defb 0f8h,0f8h,0d5h,0c5h,08ch,08ch,08bh,088h,0a4h,024h,010h,010h,047h,047h,034h,004h	; 6ae1  .........$..GG4.
	defb 080h,080h,00bh,008h,0d2h,012h,002h,002h,0b8h,080h,0fah,002h,040h,040h,017h,010h	; 6af1  ............@@..
	defb 0d8h,018h,005h,005h,0bfh,080h,0fbh,003h,000h,000h,037h,030h,0ech,00ch,003h,003h	; 6b01  ..........70....
	defb 07fh,000h,0fdh,001h,08ch,08ch,06fh,060h,0ffh,003h,0ffh,00ch,0ffh,000h,0ffh,000h	; 6b11  ......o`........
	defb 0ffh,061h,0ffh,080h,0ffh,000h,0ffh,0f0h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 6b21  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6b31  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6b41  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6b51  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6b61  ................
	defb 0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,02fh,00fh	; 6b71  ............../.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,00fh,0dah,0dah,0bfh,080h,0ffh,000h	; 6b81  ................
	defb 0ffh,000h,0ffh,000h,033h,033h,0f4h,0f4h,0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h	; 6b91  ....33..........
	defb 0c0h,0c0h,0beh,0beh,05fh,040h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,03fh,03fh	; 6ba1  ...._@........??
	defb 05fh,040h,0ffh,000h,0ffh,000h,0fah,002h,000h,000h,013h,013h,0afh,0a0h,0ffh,000h	; 6bb1  _@..............
	defb 0ffh,000h,0fah,002h,002h,002h,011h,011h,0efh,0e0h,0ffh,000h,0ffh,000h,0f4h,004h	; 6bc1  ................
	defb 015h,015h,03fh,03fh,01fh,000h,0ffh,000h,0ffh,000h,0f6h,006h,02fh,02fh,0d8h,0d8h	; 6bd1  ..??........//..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0ddh,0ddh,01dh,01ch,0ffh,000h,0ffh,000h	; 6be1  ................
	defb 0ffh,000h,0efh,00fh,0feh,0feh,08dh,08ch,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 6bf1  ................
	defb 0d3h,0d3h,08ah,08ah,01fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f0h,0f0h,0ddh,0ddh	; 6c01  ................
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0efh,00fh,0a0h,0a0h,04fh,04fh,0b7h,0b0h,0ffh,000h	; 6c11  ..........OO....
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,027h,027h,0d7h,0d0h,0ffh,000h,0ffh,000h,00ch,00ch	; 6c21  ......''........
	defb 0f0h,0f0h,01dh,01dh,0d7h,0d0h,0ffh,000h,0fch,000h,0ffh,0ffh,0ffh,0ffh,018h,018h	; 6c31  ................
	defb 0afh,0a0h,0ffh,000h,0f3h,003h,00fh,00fh,0a2h,0a2h,03fh,03fh,0e1h,0e0h,0ffh,000h	; 6c41  ..........??....
	defb 0ech,00ch,00ah,00ah,0eah,0e2h,026h,026h,07eh,07eh,07fh,000h,0d8h,018h,094h,094h	; 6c51  ......&&~~......
	defb 055h,051h,02dh,02dh,0d1h,0d1h,09fh,080h,0d0h,010h,015h,015h,011h,011h,033h,033h	; 6c61  UQ--..........33
	defb 0f0h,0f0h,06fh,060h,0a4h,024h,028h,028h,02dh,02dh,0efh,0efh,02ah,02ah,037h,030h	; 6c71  ..o`.$((--..**70
	defb 0a8h,028h,058h,058h,07fh,07fh,03ah,03ah,028h,028h,017h,010h,041h,041h,0ffh,0ffh	; 6c81  .(XX..::((..AA..
	defb 09bh,09bh,0f4h,0f4h,018h,018h,04bh,048h,040h,040h,090h,090h,011h,011h,09ch,09ch	; 6c91  ......KH@@......
	defb 01ch,01ch,00bh,008h,049h,049h,0b0h,0b0h,053h,053h,029h,029h,014h,014h,025h,024h	; 6ca1  ....II..SS))..%$
	defb 048h,048h,0fch,0fch,010h,010h,0f9h,0f9h,04ch,04ch,0a5h,0a4h,0a0h,020h,003h,003h	; 6cb1  HH......LL... ..
	defb 0f8h,0f8h,089h,089h,04ch,04ch,025h,024h,0a0h,020h,040h,040h,00fh,00fh,069h,009h	; 6cc1  ....LL%$. @@..i.
	defb 000h,000h,005h,004h,0d2h,012h,004h,004h,0b0h,080h,0f4h,004h,030h,030h,04bh,048h	; 6cd1  ............00KH
	defb 0d9h,019h,001h,001h,0bfh,080h,0f4h,004h,018h,018h,00bh,008h,0ech,00ch,003h,003h	; 6ce1  ................
	defb 07fh,000h,0fah,002h,040h,040h,017h,010h,0f3h,003h,00ch,00ch,0ffh,000h,0fbh,003h	; 6cf1  ....@@..........
	defb 018h,018h,037h,030h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fdh,001h,080h,080h,06fh,060h	; 6d01  ..70..........o`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e1h,061h,09fh,080h,0ffh,000h,0ffh,000h	; 6d11  .........a......
	defb 0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d21  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d31  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d41  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d51  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d61  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d71  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d81  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6d91  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6da1  ................
	defb 0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,02fh,00fh	; 6db1  ............../.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,00fh,0dah,0dah,0bfh,080h,0ffh,000h	; 6dc1  ................
	defb 0ffh,000h,0ffh,000h,033h,033h,0f4h,0f4h,0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h	; 6dd1  ....33..........
	defb 0c0h,0c0h,0beh,0beh,05fh,040h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,03fh,03fh	; 6de1  ...._@........??
	defb 05fh,040h,0ffh,000h,0ffh,000h,0fah,002h,000h,000h,013h,013h,0afh,0a0h,0ffh,000h	; 6df1  _@..............
	defb 0ffh,000h,0fah,002h,002h,002h,011h,011h,0efh,0e0h,0ffh,000h,0ffh,000h,0f4h,004h	; 6e01  ................
	defb 015h,015h,03fh,03fh,01fh,000h,0ffh,000h,0ffh,000h,0f6h,006h,02fh,02fh,0d8h,0d8h	; 6e11  ..??........//..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0ddh,0ddh,01dh,01ch,0ffh,000h,0ffh,000h	; 6e21  ................
	defb 0ffh,000h,0efh,00fh,0feh,0feh,08dh,08ch,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 6e31  ................
	defb 0d3h,0d3h,08ah,08ah,01fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f0h,0f0h,0ddh,0ddh	; 6e41  ................
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0efh,00fh,0a0h,0a0h,04fh,04fh,0b7h,0b0h,0ffh,000h	; 6e51  ..........OO....
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,027h,027h,0d7h,0d0h,0ffh,000h,0ffh,000h,00ch,00ch	; 6e61  ......''........
	defb 0f0h,0f0h,01dh,01dh,0d7h,0d0h,0ffh,000h,0fch,000h,0ffh,0ffh,0ffh,0ffh,018h,018h	; 6e71  ................
	defb 0afh,0a0h,0ffh,000h,0f3h,003h,00fh,00fh,0a2h,0a2h,03fh,03fh,0e1h,0e0h,0ffh,000h	; 6e81  ..........??....
	defb 0ech,00ch,0cah,0cah,0eah,0e2h,026h,026h,07eh,07eh,07fh,000h,0d8h,018h,094h,094h	; 6e91  ......&&~~......
	defb 055h,051h,02dh,02dh,0d1h,0d1h,09fh,080h,0d1h,011h,014h,014h,011h,011h,033h,033h	; 6ea1  UQ--..........33
	defb 0f0h,0f0h,06fh,060h,0a0h,020h,028h,028h,02dh,02dh,0efh,0efh,02ah,02ah,037h,030h	; 6eb1  ..o`. ((--..**70
	defb 0a0h,020h,059h,059h,07fh,07fh,03ah,03ah,028h,028h,017h,010h,040h,040h,0ffh,0ffh	; 6ec1  . YY..::((..@@..
	defb 09bh,09bh,0f4h,0f4h,098h,098h,00bh,008h,041h,041h,090h,090h,011h,011h,09dh,09dh	; 6ed1  ........AA......
	defb 01ch,01ch,00bh,008h,040h,040h,0b0h,0b0h,013h,013h,029h,029h,014h,014h,005h,004h	; 6ee1  ....@@....))....
	defb 041h,041h,07ch,07ch,010h,010h,0f8h,0f8h,00ch,00ch,005h,004h,0a0h,020h,043h,043h	; 6ef1  AA||......... CC
	defb 0f8h,0f8h,089h,089h,02ch,02ch,025h,024h,0a4h,024h,000h,000h,00fh,00fh,068h,008h	; 6f01  ....,,%$.$....h.
	defb 020h,020h,005h,004h,0d0h,010h,000h,000h,0b0h,080h,0f4h,004h,010h,010h,04bh,048h	; 6f11    ............KH
	defb 0d8h,018h,009h,009h,0bfh,080h,0f4h,004h,000h,000h,04bh,048h,0ech,00ch,063h,063h	; 6f21  ..........KH..cc
	defb 07fh,000h,0fah,002h,042h,042h,017h,010h,0f3h,003h,00ch,00ch,0ffh,000h,0fbh,003h	; 6f31  ....BB..........
	defb 030h,030h,037h,030h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fdh,001h,080h,080h,06fh,060h	; 6f41  0070..........o`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e1h,061h,09fh,080h,0ffh,000h,0ffh,000h	; 6f51  .........a......
	defb 0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f61  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f71  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f81  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6f91  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6fa1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6fb1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6fc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6fd1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 6fe1  ................
	defb 0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,02fh,00fh	; 6ff1  ............../.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,00fh,0dah,0dah,0bfh,080h,0ffh,000h	; 7001  ................
	defb 0ffh,000h,0ffh,000h,033h,033h,0f4h,0f4h,0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h	; 7011  ....33..........
	defb 0c0h,0c0h,0beh,0beh,05fh,040h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,03fh,03fh	; 7021  ...._@........??
	defb 05fh,040h,0ffh,000h,0ffh,000h,0fah,002h,000h,000h,013h,013h,0afh,0a0h,0ffh,000h	; 7031  _@..............
	defb 0ffh,000h,0fah,002h,002h,002h,011h,011h,0efh,0e0h,0ffh,000h,0ffh,000h,0f4h,004h	; 7041  ................
	defb 015h,015h,03fh,03fh,01fh,000h,0ffh,000h,0ffh,000h,0f6h,006h,02fh,02fh,0d8h,0d8h	; 7051  ..??........//..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0ddh,0ddh,01dh,01ch,0ffh,000h,0ffh,000h	; 7061  ................
	defb 0ffh,000h,0efh,00fh,0feh,0feh,08dh,08ch,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 7071  ................
	defb 0d3h,0d3h,08ah,08ah,01fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f0h,0f0h,0ddh,0ddh	; 7081  ................
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0efh,00fh,0a0h,0a0h,04fh,04fh,0b7h,0b0h,0ffh,000h	; 7091  ..........OO....
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,027h,027h,0d7h,0d0h,0ffh,000h,0ffh,000h,00ch,00ch	; 70a1  ......''........
	defb 0f0h,0f0h,01dh,01dh,0d7h,0d0h,0ffh,000h,0fch,000h,0ffh,0ffh,0ffh,0ffh,018h,018h	; 70b1  ................
	defb 0afh,0a0h,0ffh,000h,0f3h,003h,00fh,00fh,0a2h,0a2h,03fh,03fh,0e1h,0e0h,0ffh,000h	; 70c1  ..........??....
	defb 0ech,00ch,00ah,00ah,0eah,0e2h,026h,026h,07eh,07eh,07fh,000h,0d8h,018h,034h,034h	; 70d1  ......&&~~....44
	defb 055h,051h,02dh,02dh,0d1h,0d1h,09fh,080h,0d0h,010h,014h,014h,011h,011h,033h,033h	; 70e1  UQ--..........33
	defb 0f0h,0f0h,06fh,060h,0a2h,022h,02ah,02ah,02dh,02dh,0efh,0efh,02bh,02bh,037h,030h	; 70f1  ..o`."**--..++70
	defb 0a4h,024h,058h,058h,07fh,07fh,03ah,03ah,0a8h,0a8h,097h,090h,044h,044h,0ffh,0ffh	; 7101  .$XX..::....DD..
	defb 09bh,09bh,0f5h,0f5h,018h,018h,00bh,008h,041h,041h,090h,090h,011h,011h,09ch,09ch	; 7111  ........AA......
	defb 01ch,01ch,00bh,008h,040h,040h,0b0h,0b0h,013h,013h,028h,028h,014h,014h,005h,004h	; 7121  ....@@....((....
	defb 040h,040h,07ch,07ch,010h,010h,0f8h,0f8h,02ch,02ch,005h,004h,0a0h,020h,0a3h,0a3h	; 7131  @@||....,,... ..
	defb 0f8h,0f8h,088h,088h,00ch,00ch,005h,004h,0a4h,024h,002h,002h,00fh,00fh,069h,009h	; 7141  .........$....i.
	defb 000h,000h,085h,084h,0d3h,013h,000h,000h,0b0h,080h,0f4h,004h,000h,000h,00bh,008h	; 7151  ................
	defb 0d9h,019h,081h,081h,0bfh,080h,0f4h,004h,080h,080h,00bh,008h,0ech,00ch,003h,003h	; 7161  ................
	defb 07fh,000h,0fah,002h,040h,040h,097h,090h,0f3h,003h,00ch,00ch,0ffh,000h,0fbh,003h	; 7171  ....@@..........
	defb 001h,001h,037h,030h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fdh,001h,080h,080h,06fh,060h	; 7181  ..70..........o`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e1h,061h,09fh,080h,0ffh,000h,0ffh,000h	; 7191  .........a......
	defb 0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 71f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7201  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7211  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7221  ................
	defb 0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,02fh,00fh	; 7231  ............../.
	defb 07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,00fh,0dah,0dah,0bfh,080h,0ffh,000h	; 7241  ................
	defb 0ffh,000h,0ffh,000h,033h,033h,0f4h,0f4h,0bfh,080h,0ffh,000h,0ffh,000h,0feh,000h	; 7251  ....33..........
	defb 0c0h,0c0h,0beh,0beh,05fh,040h,0ffh,000h,0ffh,000h,0fdh,001h,000h,000h,03fh,03fh	; 7261  ...._@........??
	defb 05fh,040h,0ffh,000h,0ffh,000h,0fah,002h,000h,000h,013h,013h,0afh,0a0h,0ffh,000h	; 7271  _@..............
	defb 0ffh,000h,0fah,002h,002h,002h,011h,011h,0efh,0e0h,0ffh,000h,0ffh,000h,0f4h,004h	; 7281  ................
	defb 015h,015h,03fh,03fh,01fh,000h,0ffh,000h,0ffh,000h,0f6h,006h,02fh,02fh,0d8h,0d8h	; 7291  ..??........//..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0ddh,0ddh,01dh,01ch,0ffh,000h,0ffh,000h	; 72a1  ................
	defb 0ffh,000h,0efh,00fh,0feh,0feh,08dh,08ch,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 72b1  ................
	defb 0d3h,0d3h,08ah,08ah,01fh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0f0h,0f0h,0ddh,0ddh	; 72c1  ................
	defb 0efh,0e0h,0ffh,000h,0ffh,000h,0efh,00fh,0a0h,0a0h,04fh,04fh,0b7h,0b0h,0ffh,000h	; 72d1  ..........OO....
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,027h,027h,0d7h,0d0h,0ffh,000h,0ffh,000h,00ch,00ch	; 72e1  ......''........
	defb 0f0h,0f0h,01dh,01dh,0d7h,0d0h,0ffh,000h,0fch,000h,0ffh,0ffh,0ffh,0ffh,018h,018h	; 72f1  ................
	defb 0afh,0a0h,0ffh,000h,0f3h,003h,00fh,00fh,0a2h,0a2h,03fh,03fh,0e1h,0e0h,0ffh,000h	; 7301  ..........??....
	defb 0ech,00ch,0cah,0cah,0eah,0e2h,026h,026h,07eh,07eh,07fh,000h,0d8h,018h,014h,014h	; 7311  ......&&~~......
	defb 055h,051h,02dh,02dh,0d1h,0d1h,09fh,080h,0d0h,010h,014h,014h,011h,011h,033h,033h	; 7321  UQ--..........33
	defb 0f0h,0f0h,06fh,060h,0a0h,020h,028h,028h,02dh,02dh,0efh,0efh,028h,028h,037h,030h	; 7331  ..o`. ((--..((70
	defb 0a0h,020h,058h,058h,07fh,07fh,03ah,03ah,0a8h,0a8h,097h,090h,040h,040h,0ffh,0ffh	; 7341  . XX..::....@@..
	defb 09bh,09bh,0f4h,0f4h,018h,018h,04bh,048h,041h,041h,090h,090h,011h,011h,09ch,09ch	; 7351  ......KHAA......
	defb 01ch,01ch,06bh,068h,050h,050h,0b0h,0b0h,053h,053h,028h,028h,014h,014h,025h,024h	; 7361  ..khPP..SS((..%$
	defb 051h,051h,07ch,07ch,010h,010h,0f8h,0f8h,00ch,00ch,005h,004h,0a0h,020h,043h,043h	; 7371  QQ||......... CC
	defb 0f8h,0f8h,088h,088h,00ch,00ch,005h,004h,0a4h,024h,010h,010h,00fh,00fh,069h,009h	; 7381  .........$....i.
	defb 002h,002h,005h,004h,0d2h,012h,002h,002h,0b0h,080h,0f5h,005h,08ch,08ch,08bh,088h	; 7391  ................
	defb 0d8h,018h,005h,005h,0bfh,080h,0f4h,004h,080h,080h,00bh,008h,0ech,00ch,003h,003h	; 73a1  ................
	defb 07fh,000h,0fah,002h,040h,040h,017h,010h,0f3h,003h,00ch,00ch,0ffh,000h,0fbh,003h	; 73b1  ....@@..........
	defb 000h,000h,037h,030h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fdh,001h,08ch,08ch,06fh,060h	; 73c1  ..70..........o`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e1h,061h,09fh,080h,0ffh,000h,0ffh,000h	; 73d1  .........a......
	defb 0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 73f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7401  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7411  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7421  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7431  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7441  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7451  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7461  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7471  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,038h,000h,0ffh,000h,0ffh,000h	; 7481  ..........8.....
	defb 0ffh,000h,0ffh,000h,0e7h,007h,0c7h,0c7h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7491  ................
	defb 099h,019h,0fah,0fah,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,060h,060h,07ch,07ch	; 74a1  ............``||
	defb 05fh,040h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,01ch,01ch,05fh,040h,0ffh,000h	; 74b1  _@.........._@..
	defb 0ffh,000h,0fdh,001h,000h,000h,01fh,01fh,05fh,040h,0ffh,000h,0ffh,000h,0fah,002h	; 74c1  ........_@......
	defb 001h,001h,016h,016h,0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,005h,005h,032h,032h	; 74d1  ..............22
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,0ebh,0ebh,0dbh,0dbh,0bfh,080h,0ffh,000h	; 74e1  ................
	defb 0ffh,000h,0efh,00fh,0fch,0fch,08ch,08ch,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 74f1  ................
	defb 0deh,0deh,08ah,08ah,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0b1h,0b1h,08ah,08ah	; 7501  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0e0h,0e0h,0ddh,0ddh,01fh,000h,0ffh,000h	; 7511  ................
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,047h,047h,0efh,0e0h,0ffh,000h,0ffh,000h,00ch,00ch	; 7521  ......GG........
	defb 0e0h,0e0h,023h,023h,0b7h,0b0h,0ffh,000h,0fch,000h,0ffh,0ffh,0fch,0fch,01dh,01dh	; 7531  ..##............
	defb 0d7h,0d0h,0ffh,000h,0f3h,003h,007h,007h,0afh,0afh,019h,019h,0d7h,0d0h,0ffh,000h	; 7541  ................
	defb 0ech,00ch,00bh,00bh,0d2h,0d2h,03eh,03eh,0afh,0a0h,0ffh,000h,0d8h,018h,08ah,08ah	; 7551  ......>>........
	defb 055h,051h,03fh,03fh,0d1h,0d0h,0ffh,000h,0d0h,010h,015h,015h,029h,029h,026h,026h	; 7561  UQ??........))&&
	defb 0deh,0deh,07fh,000h,0a4h,024h,028h,028h,039h,039h,02dh,02dh,0f1h,0f1h,09fh,080h	; 7571  .....$((99--....
	defb 0a8h,028h,058h,058h,031h,031h,0f6h,0f6h,0f8h,0f8h,06fh,060h,041h,041h,0ffh,0ffh	; 7581  .(XX11....o`AA..
	defb 0ffh,0ffh,029h,029h,02ah,02ah,037h,030h,040h,040h,090h,090h,00bh,00bh,0f2h,0f2h	; 7591  ..))**70@@......
	defb 018h,018h,017h,010h,049h,049h,0b0h,0b0h,051h,051h,09ch,09ch,014h,014h,04bh,048h	; 75a1  ....II..QQ....KH
	defb 048h,048h,0fch,0fch,013h,013h,02ch,02ch,014h,014h,00bh,008h,0a0h,020h,003h,003h	; 75b1  HH....,,..... ..
	defb 0f0h,0f0h,0f9h,0f9h,00ch,00ch,025h,024h,0a0h,020h,040h,040h,038h,038h,049h,049h	; 75c1  ......%$. @@88II
	defb 04ch,04ch,0a5h,0a4h,0d2h,012h,004h,004h,08fh,08fh,0a9h,089h,04ch,04ch,025h,024h	; 75d1  LL..........LL%$
	defb 0d9h,019h,001h,001h,0b0h,080h,069h,009h,000h,000h,005h,004h,0ech,00ch,003h,003h	; 75e1  ......i.........
	defb 07fh,000h,0f4h,004h,030h,030h,04bh,048h,0f3h,003h,00ch,00ch,0ffh,000h,0f4h,004h	; 75f1  ....00KH........
	defb 018h,018h,00bh,008h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fah,002h,040h,040h,017h,010h	; 7601  ............@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,018h,018h,037h,030h,0ffh,000h,0ffh,000h	; 7611  ..........70....
	defb 0ffh,000h,0ffh,001h,080h,080h,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7621  ......o`........
	defb 0f1h,061h,09fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 7631  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7641  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7651  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7661  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7671  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7681  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7691  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,038h,000h,0ffh,000h,0ffh,000h	; 76c1  ..........8.....
	defb 0ffh,000h,0ffh,000h,0e7h,007h,0c7h,0c7h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 76d1  ................
	defb 099h,019h,0fah,0fah,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,060h,060h,07ch,07ch	; 76e1  ............``||
	defb 05fh,040h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,01ch,01ch,05fh,040h,0ffh,000h	; 76f1  _@.........._@..
	defb 0ffh,000h,0fdh,001h,000h,000h,01fh,01fh,05fh,040h,0ffh,000h,0ffh,000h,0fah,002h	; 7701  ........_@......
	defb 001h,001h,016h,016h,0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,005h,005h,032h,032h	; 7711  ..............22
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,0ebh,0ebh,0dbh,0dbh,0bfh,080h,0ffh,000h	; 7721  ................
	defb 0ffh,000h,0efh,00fh,0fch,0fch,08ch,08ch,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 7731  ................
	defb 0deh,0deh,08ah,08ah,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0b1h,0b1h,08ah,08ah	; 7741  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0e0h,0e0h,0ddh,0ddh,01fh,000h,0ffh,000h	; 7751  ................
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,047h,047h,0efh,0e0h,0ffh,000h,0ffh,000h,00ch,00ch	; 7761  ......GG........
	defb 0e0h,0e0h,023h,023h,0b7h,0b0h,0ffh,000h,0fch,000h,0ffh,0ffh,0fch,0fch,01dh,01dh	; 7771  ..##............
	defb 0d7h,0d0h,0ffh,000h,0f3h,003h,007h,007h,0afh,0afh,019h,019h,0d7h,0d0h,0ffh,000h	; 7781  ................
	defb 0ech,00ch,0cbh,0cbh,0d2h,0d2h,03eh,03eh,0afh,0a0h,0ffh,000h,0d8h,018h,08ah,08ah	; 7791  ......>>........
	defb 055h,051h,03fh,03fh,0d1h,0d0h,0ffh,000h,0d1h,011h,014h,014h,029h,029h,026h,026h	; 77a1  UQ??........))&&
	defb 0deh,0deh,07fh,000h,0a0h,020h,028h,028h,039h,039h,02dh,02dh,0f1h,0f1h,09fh,080h	; 77b1  ..... ((99--....
	defb 0a0h,020h,058h,058h,0b1h,0b1h,0f6h,0f6h,0f8h,0f8h,06fh,060h,040h,040h,0ffh,0ffh	; 77c1  . XX......o`@@..
	defb 0ffh,0ffh,029h,029h,02ah,02ah,037h,030h,041h,041h,090h,090h,00bh,00bh,0f2h,0f2h	; 77d1  ..))**70AA......
	defb 018h,018h,017h,010h,040h,040h,0b0h,0b0h,051h,051h,09ch,09ch,094h,094h,00bh,008h	; 77e1  ....@@..QQ......
	defb 041h,041h,07ch,07ch,013h,013h,02dh,02dh,014h,014h,00bh,008h,0a0h,020h,023h,023h	; 77f1  AA||..--..... ##
	defb 0f0h,0f0h,0f9h,0f9h,00ch,00ch,005h,004h,0a4h,024h,000h,000h,038h,038h,048h,048h	; 7801  .........$..88HH
	defb 00ch,00ch,005h,004h,0d0h,010h,000h,000h,08fh,08fh,0a9h,089h,02ch,02ch,025h,024h	; 7811  ............,,%$
	defb 0d8h,018h,009h,009h,0b0h,080h,068h,008h,020h,020h,005h,004h,0ech,00ch,063h,063h	; 7821  ......h.  ....cc
	defb 07fh,000h,0f4h,004h,010h,010h,04bh,048h,0f3h,003h,00ch,00ch,0ffh,000h,0f4h,004h	; 7831  ......KH........
	defb 000h,000h,04bh,048h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fah,002h,042h,042h,017h,010h	; 7841  ..KH........BB..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,030h,030h,037h,030h,0ffh,000h,0ffh,000h	; 7851  ........0070....
	defb 0ffh,000h,0ffh,001h,080h,080h,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7861  ......o`........
	defb 0f1h,061h,09fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 7871  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7881  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7891  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78a1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78c1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78d1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 78f1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,038h,000h,0ffh,000h,0ffh,000h	; 7901  ..........8.....
	defb 0ffh,000h,0ffh,000h,0e7h,007h,0c7h,0c7h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7911  ................
	defb 099h,019h,0fah,0fah,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,060h,060h,07ch,07ch	; 7921  ............``||
	defb 05fh,040h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,01ch,01ch,05fh,040h,0ffh,000h	; 7931  _@.........._@..
	defb 0ffh,000h,0fdh,001h,000h,000h,01fh,01fh,05fh,040h,0ffh,000h,0ffh,000h,0fah,002h	; 7941  ........_@......
	defb 001h,001h,016h,016h,0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,005h,005h,032h,032h	; 7951  ..............22
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,0ebh,0ebh,0dbh,0dbh,0bfh,080h,0ffh,000h	; 7961  ................
	defb 0ffh,000h,0efh,00fh,0fch,0fch,08ch,08ch,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 7971  ................
	defb 0deh,0deh,08ah,08ah,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0b1h,0b1h,08ah,08ah	; 7981  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0e0h,0e0h,0ddh,0ddh,01fh,000h,0ffh,000h	; 7991  ................
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,047h,047h,0efh,0e0h,0ffh,000h,0ffh,000h,00ch,00ch	; 79a1  ......GG........
	defb 0e0h,0e0h,023h,023h,0b7h,0b0h,0ffh,000h,0fch,000h,0ffh,0ffh,0fch,0fch,01dh,01dh	; 79b1  ..##............
	defb 0d7h,0d0h,0ffh,000h,0f3h,003h,007h,007h,0afh,0afh,019h,019h,0d7h,0d0h,0ffh,000h	; 79c1  ................
	defb 0ech,00ch,00bh,00bh,0d2h,0d2h,03eh,03eh,0afh,0a0h,0ffh,000h,0d8h,018h,03ah,03ah	; 79d1  ......>>......::
	defb 051h,051h,03fh,03fh,0d1h,0d0h,0ffh,000h,0d0h,010h,014h,014h,029h,029h,026h,026h	; 79e1  QQ??........))&&
	defb 0deh,0deh,07fh,000h,0a2h,022h,02ah,02ah,039h,039h,02dh,02dh,0f1h,0f1h,09fh,080h	; 79f1  ....."**99--....
	defb 0a4h,024h,058h,058h,031h,031h,0f6h,0f6h,0f8h,0f8h,06fh,060h,045h,045h,0ffh,0ffh	; 7a01  .$XX11....o`EE..
	defb 0ffh,0ffh,029h,029h,02bh,02bh,037h,030h,040h,040h,090h,090h,00bh,00bh,0f2h,0f2h	; 7a11  ..))++70@@......
	defb 098h,098h,097h,090h,041h,041h,0b0h,0b0h,051h,051h,09dh,09dh,014h,014h,00bh,008h	; 7a21  ....AA..QQ......
	defb 040h,040h,0fch,0fch,013h,013h,02ch,02ch,014h,014h,00bh,008h,0a0h,020h,043h,043h	; 7a31  @@....,,..... CC
	defb 0f0h,0f0h,0f8h,0f8h,00ch,00ch,005h,004h,0a4h,024h,002h,002h,038h,038h,048h,048h	; 7a41  .........$..88HH
	defb 02ch,02ch,005h,004h,0d3h,013h,000h,000h,08fh,08fh,0a8h,088h,00ch,00ch,005h,004h	; 7a51  ,,..............
	defb 0d9h,019h,081h,081h,0b0h,080h,069h,009h,000h,000h,085h,084h,0ech,00ch,003h,003h	; 7a61  ......i.........
	defb 07fh,000h,0f4h,004h,000h,000h,00bh,008h,0f3h,003h,00ch,00ch,0ffh,000h,0f4h,004h	; 7a71  ................
	defb 080h,080h,00bh,008h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fah,002h,040h,040h,097h,090h	; 7a81  ............@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,001h,001h,037h,030h,0ffh,000h,0ffh,000h	; 7a91  ..........70....
	defb 0ffh,000h,0ffh,001h,080h,080h,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7aa1  ......o`........
	defb 0f1h,061h,09fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 7ab1  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7ac1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7ad1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7ae1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7af1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b01  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b11  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b21  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b31  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,038h,000h,0ffh,000h,0ffh,000h	; 7b41  ..........8.....
	defb 0ffh,000h,0ffh,000h,0e7h,007h,0c7h,0c7h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7b51  ................
	defb 099h,019h,0fah,0fah,0bfh,080h,0ffh,000h,0ffh,000h,0ffh,000h,060h,060h,07ch,07ch	; 7b61  ............``||
	defb 05fh,040h,0ffh,000h,0ffh,000h,0feh,000h,080h,080h,01ch,01ch,05fh,040h,0ffh,000h	; 7b71  _@.........._@..
	defb 0ffh,000h,0fdh,001h,000h,000h,01fh,01fh,05fh,040h,0ffh,000h,0ffh,000h,0fah,002h	; 7b81  ........_@......
	defb 001h,001h,016h,016h,0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,005h,005h,032h,032h	; 7b91  ..............22
	defb 0bfh,080h,0ffh,000h,0ffh,000h,0f7h,007h,0ebh,0ebh,0dbh,0dbh,0bfh,080h,0ffh,000h	; 7ba1  ................
	defb 0ffh,000h,0efh,00fh,0fch,0fch,08ch,08ch,07fh,000h,0ffh,000h,0ffh,000h,0efh,00fh	; 7bb1  ................
	defb 0deh,0deh,08ah,08ah,0ffh,000h,0ffh,000h,0ffh,000h,0efh,00fh,0b1h,0b1h,08ah,08ah	; 7bc1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0e0h,0e0h,0ddh,0ddh,01fh,000h,0ffh,000h	; 7bd1  ................
	defb 0ffh,000h,0f7h,007h,0a0h,0a0h,047h,047h,0efh,0e0h,0ffh,000h,0ffh,000h,00ch,00ch	; 7be1  ......GG........
	defb 0e0h,0e0h,023h,023h,0b7h,0b0h,0ffh,000h,0fch,000h,0ffh,0ffh,0fch,0fch,01dh,01dh	; 7bf1  ..##............
	defb 0d7h,0d0h,0ffh,000h,0f3h,003h,007h,007h,0afh,0afh,019h,019h,0d7h,0d0h,0ffh,000h	; 7c01  ................
	defb 0ech,00ch,04bh,04bh,0d2h,0d2h,03eh,03eh,0afh,0a0h,0ffh,000h,0d8h,018h,00ah,00ah	; 7c11  ..KK..>>........
	defb 055h,051h,03fh,03fh,0d1h,0d0h,0ffh,000h,0d0h,010h,014h,014h,029h,029h,026h,026h	; 7c21  UQ??........))&&
	defb 0deh,0deh,07fh,000h,0a0h,020h,028h,028h,039h,039h,02dh,02dh,0f1h,0f1h,09fh,080h	; 7c31  ..... ((99--....
	defb 0a0h,020h,058h,058h,0b1h,0b1h,0f6h,0f6h,0f8h,0f8h,06fh,060h,041h,041h,0ffh,0ffh	; 7c41  . XX......o`AA..
	defb 0ffh,0ffh,029h,029h,028h,028h,037h,030h,040h,040h,090h,090h,00bh,00bh,0f2h,0f2h	; 7c51  ..))((70@@......
	defb 098h,098h,097h,090h,051h,051h,0b0h,0b0h,051h,051h,09ch,09ch,014h,014h,04bh,048h	; 7c61  ....QQ..QQ....KH
	defb 050h,050h,0fch,0fch,013h,013h,02ch,02ch,014h,014h,06bh,068h,0a0h,020h,053h,053h	; 7c71  PP....,,..kh. SS
	defb 0f0h,0f0h,0f8h,0f8h,00ch,00ch,025h,024h,0a4h,024h,000h,000h,038h,038h,048h,048h	; 7c81  ......%$.$..88HH
	defb 00ch,00ch,005h,004h,0d2h,012h,002h,002h,08fh,08fh,0a8h,088h,00ch,00ch,005h,004h	; 7c91  ................
	defb 0d8h,018h,005h,005h,0b0h,080h,069h,009h,002h,002h,005h,004h,0ech,00ch,003h,003h	; 7ca1  ......i.........
	defb 07fh,000h,0f5h,005h,08ch,08ch,08bh,088h,0f3h,003h,00ch,00ch,0ffh,000h,0f4h,004h	; 7cb1  ................
	defb 080h,080h,00bh,008h,0ffh,000h,0ffh,0f0h,0ffh,000h,0fah,002h,040h,040h,017h,010h	; 7cc1  ............@@..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0fbh,003h,000h,000h,037h,030h,0ffh,000h,0ffh,000h	; 7cd1  ..........70....
	defb 0ffh,000h,0ffh,001h,08ch,08ch,06fh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7ce1  ......o`........
	defb 0f1h,061h,09fh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,01eh,0ffh,000h	; 7cf1  .a..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d01  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d11  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7d21  ................

; ----------------------------------------------------------------------
; DATOS colores_de_la_pantalla: 768, del Spectrum
;   0x7d31..0x8031  (768 bytes)
DATA_colores_de_la_pantalla:
	defb 007h,007h,007h,007h,068h,06fh,06fh,06fh,06fh,06fh,06fh,068h,068h,068h,068h,068h	; 7d31  ....hoooooohhhhh
	defb 068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,007h,007h,007h,007h	; 7d41  hhhhhhhhhhhh....
	defb 007h,007h,007h,007h,06fh,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; 7d51  ....ohhhhhhhhhhh
	defb 068h,068h,06fh,06fh,06fh,06fh,06fh,068h,068h,068h,068h,068h,007h,007h,007h,007h	; 7d61  hhooooohhhhh....
	defb 007h,007h,007h,007h,06fh,06fh,06fh,06fh,06fh,06fh,068h,068h,068h,068h,06fh,06fh	; 7d71  ....oooooohhhhoo
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,068h,068h,007h,007h,007h,007h	; 7d81  oooooooooohh....
	defb 007h,007h,007h,007h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,068h,068h,068h	; 7d91  ....ooooooooohhh
	defb 068h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,068h,068h,06fh,06fh,007h,007h,007h,007h	; 7da1  hooooooohhoo....
	defb 007h,007h,007h,007h,06fh,06fh,068h,068h,06fh,068h,068h,068h,068h,068h,078h,078h	; 7db1  ....oohhohhhhhxx
	defb 078h,06fh,068h,068h,068h,068h,06fh,06fh,06fh,06fh,06fh,06fh,007h,007h,007h,007h	; 7dc1  xohhhhoooooo....
	defb 007h,007h,007h,007h,068h,068h,078h,06fh,06fh,06fh,06fh,068h,078h,078h,078h,078h	; 7dd1  ....hhxoooohxxxx
	defb 078h,06fh,068h,068h,068h,068h,068h,06fh,06fh,06fh,06fh,06fh,007h,007h,007h,007h	; 7de1  xohhhhhooooo....
	defb 007h,007h,007h,007h,038h,038h,038h,078h,06fh,068h,068h,068h,078h,078h,078h,078h	; 7df1  ....888xohhhxxxx
	defb 078h,078h,078h,068h,068h,068h,078h,06fh,068h,068h,068h,068h,007h,007h,007h,007h	; 7e01  xxxhhhxohhhh....
	defb 007h,007h,007h,007h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h,078h,078h	; 7e11  ....8888xxxxxxxx
	defb 078h,078h,078h,078h,078h,038h,038h,078h,068h,068h,068h,068h,007h,007h,007h,007h	; 7e21  xxxxx88xhhhh....
	defb 007h,044h,007h,007h,038h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h	; 7e31  .D..8888888xxxxx
	defb 078h,078h,078h,078h,078h,078h,038h,078h,078h,038h,038h,038h,007h,007h,007h,007h	; 7e41  xxxxxx8xx888....
	defb 044h,007h,007h,007h,038h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h	; 7e51  D...8888888xxxxx
	defb 078h,078h,078h,078h,078h,078h,038h,078h,078h,078h,078h,078h,007h,007h,007h,007h	; 7e61  xxxxxx8xxxxx....
	defb 007h,044h,007h,007h,038h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h	; 7e71  .D..8888888xxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,007h,007h,007h,007h	; 7e81  xxxxxxxxxxxx....
	defb 044h,007h,007h,007h,078h,038h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h	; 7e91  D...x888888xxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,007h,007h,007h,007h	; 7ea1  xxxxxxxxxxxx....
	defb 007h,044h,007h,007h,078h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h	; 7eb1  .D..x88888xxxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,007h,007h,007h,007h	; 7ec1  xxxxxxxxxxxx....
	defb 007h,044h,007h,007h,078h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h	; 7ed1  .D..x88888xxxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,007h,007h,007h,007h	; 7ee1  xxxxxxxxxxxx....
	defb 044h,007h,007h,007h,078h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h	; 7ef1  D...x88888xxxxxx
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,007h,007h,007h,007h	; 7f01  xxxxxxxxxxxx....
	defb 007h,044h,007h,007h,078h,038h,038h,038h,038h,038h,078h,078h,078h,078h,078h,078h	; 7f11  .D..x88888xxxxxx
	defb 078h,078h,078h,078h,078h,038h,078h,040h,040h,078h,078h,078h,007h,007h,007h,007h	; 7f21  xxxxx8x@@xxx....
	defb 044h,005h,045h,006h,046h,047h,047h,047h,044h,004h,004h,004h,004h,004h,004h,004h	; 7f31  D.E.FGGGD.......
	defb 004h,004h,004h,004h,004h,044h,004h,007h,007h,007h,007h,007h,007h,047h,047h,047h	; 7f41  .....D.......GGG
	defb 047h,047h,007h,045h,005h,043h,001h,041h,044h,004h,004h,004h,004h,004h,004h,004h	; 7f51  GG.E.C.AD.......
	defb 004h,004h,004h,004h,044h,004h,004h,047h,047h,007h,007h,007h,047h,007h,046h,047h	; 7f61  ....D..GG...G.FG
	defb 043h,043h,043h,003h,042h,007h,047h,047h,044h,004h,004h,004h,004h,004h,004h,004h	; 7f71  CCC.B.GGD.......
	defb 004h,004h,004h,044h,004h,004h,004h,007h,007h,047h,047h,047h,007h,047h,046h,047h	; 7f81  ...D.....GGG.GFG
	defb 047h,046h,006h,044h,004h,043h,042h,002h,044h,004h,004h,004h,004h,004h,004h,004h	; 7f91  GF.D.CB.D.......
	defb 004h,044h,044h,004h,004h,004h,004h,007h,007h,007h,007h,007h,047h,047h,046h,047h	; 7fa1  .DD.........GGFG
	defb 004h,004h,004h,004h,004h,044h,047h,047h,044h,004h,004h,004h,004h,004h,004h,004h	; 7fb1  .....DGGD.......
	defb 044h,004h,004h,004h,004h,004h,004h,047h,047h,004h,004h,004h,004h,004h,047h,047h	; 7fc1  D......GG.....GG
	defb 004h,004h,004h,004h,004h,044h,047h,047h,044h,004h,004h,004h,004h,004h,004h,044h	; 7fd1  .....DGGD......D
	defb 044h,004h,004h,004h,004h,004h,004h,047h,047h,044h,004h,004h,004h,004h,047h,047h	; 7fe1  D......GGD....GG
	defb 044h,044h,044h,044h,044h,044h,047h,047h,044h,004h,004h,004h,004h,044h,044h,044h	; 7ff1  DDDDDDGGD....DDD
	defb 004h,004h,004h,004h,004h,004h,004h,047h,047h,044h,044h,044h,044h,044h,047h,047h	; 8001  .......GGDDDDDGG
	defb 044h,044h,044h,044h,044h,044h,044h,047h,044h,004h,044h,044h,044h,044h,004h,004h	; 8011  DDDDDDDGD.DDDD..
	defb 004h,004h,004h,004h,004h,004h,004h,047h,047h,044h,044h,044h,044h,044h,044h,044h	; 8021  .......GGDDDDDDD

; ----------------------------------------------------------------------
; DATOS cronometro: 32 por 40 puntos, con su mascara
;   0x8031..0x8171  (320 bytes)
DATA_cronometro:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8031  ................
	defb 0ffh,000h,0f8h,000h,01fh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0efh,0e0h,0ffh,000h	; 8041  ................
	defb 0ffh,000h,0edh,00dh,017h,010h,0ffh,000h,0ffh,000h,0efh,00fh,0f7h,0f0h,0ffh,000h	; 8051  ................
	defb 0ffh,000h,0f3h,003h,04fh,040h,0ffh,000h,0ffh,000h,0fbh,003h,05fh,040h,0ffh,000h	; 8061  ....O@......_@..
	defb 0ffh,000h,0c7h,007h,0e3h,0e0h,0ffh,000h,0f9h,000h,03dh,03dh,01ch,01ch,09fh,000h	; 8071  ..........==....
	defb 0f6h,006h,0d7h,0d7h,0e3h,0e3h,06fh,060h,0edh,00dh,0b8h,0b8h,01ch,01ch,0b7h,0b0h	; 8081  ......o`........
	defb 0dbh,01bh,0c0h,0c0h,083h,083h,05bh,058h,0d7h,017h,013h,013h,0c8h,0c8h,0abh,0a8h	; 8091  ......[X........
	defb 0eeh,00eh,008h,008h,010h,010h,057h,050h,0dch,01ch,0a0h,0a0h,085h,085h,027h,020h	; 80a1  ......WP......' 
	defb 0d4h,014h,040h,040h,082h,082h,02bh,028h,0b8h,038h,080h,080h,001h,001h,013h,010h	; 80b1  ..@@..+(.8......
	defb 0bah,03ah,038h,038h,09dh,09dh,055h,054h,0b9h,039h,044h,044h,0a2h,0a2h,095h,094h	; 80c1  .:88..UT.9DD....
	defb 070h,070h,092h,092h,085h,085h,089h,088h,072h,072h,092h,092h,099h,099h,04ah,04ah	; 80d1  pp......rr....JJ
	defb 052h,052h,091h,091h,041h,041h,06ah,06ah,076h,076h,045h,045h,0a2h,0a2h,04ah,04ah	; 80e1  RR..AAjjvvEE..JJ
	defb 072h,072h,03bh,03bh,01ch,01ch,04ah,04ah,050h,050h,006h,006h,000h,000h,009h,008h	; 80f1  rr;;..JJPP......
	defb 0b9h,039h,00ch,00ch,000h,000h,095h,094h,0b8h,038h,019h,019h,060h,060h,055h,054h	; 8101  .9.......8..``UT
	defb 0b8h,038h,0b2h,0b2h,0a1h,0a1h,013h,010h,0d5h,015h,040h,040h,002h,002h,02bh,028h	; 8111  .8........@@..+(
	defb 0dch,01ch,020h,020h,005h,005h,02bh,028h,0eeh,00eh,008h,008h,010h,010h,057h,050h	; 8121  ..  ..+(......WP
	defb 0f7h,007h,003h,003h,0c8h,0c8h,0afh,0a0h,0fbh,003h,0c1h,0c1h,003h,003h,05fh,040h	; 8131  .............._@
	defb 0fdh,001h,0b8h,0b8h,01ch,01ch,0bfh,080h,0feh,000h,0efh,0efh,0e7h,0e7h,07fh,000h	; 8141  ................
	defb 0ffh,000h,03ah,03ah,05ch,05ch,0ffh,000h,0ffh,000h,0c7h,007h,0e3h,0e0h,0ffh,000h	; 8151  ..::\\..........
	defb 0ffh,000h,0f8h,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8161  ................

; ----------------------------------------------------------------------
; DATOS cronometro_parado: El mismo, cuando ya ha llegado
;   0x8171..0x82b1  (320 bytes)
DATA_cronometro_parado:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8171  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 8181  ................
	defb 0ffh,000h,0f8h,000h,01fh,000h,0ffh,000h,0ffh,000h,0f7h,007h,0efh,0e0h,0ffh,000h	; 8191  ................
	defb 0ffh,000h,0edh,00dh,017h,010h,0ffh,000h,0ffh,000h,0efh,00fh,0f7h,0f0h,0ffh,000h	; 81a1  ................
	defb 0ffh,000h,0c7h,007h,0e3h,0e0h,0ffh,000h,0f9h,000h,03dh,03dh,01ch,01ch,09fh,000h	; 81b1  ..........==....
	defb 0f6h,006h,0d7h,0d7h,0e3h,0e3h,06fh,060h,0edh,00dh,0b8h,0b8h,01ch,01ch,0b7h,0b0h	; 81c1  ......o`........
	defb 0dbh,01bh,0c0h,0c0h,083h,083h,05bh,058h,0d7h,017h,013h,013h,0c8h,0c8h,0abh,0a8h	; 81d1  ......[X........
	defb 0eeh,00eh,008h,008h,010h,010h,057h,050h,0dch,01ch,0a0h,0a0h,085h,085h,027h,020h	; 81e1  ......WP......' 
	defb 0d4h,014h,040h,040h,082h,082h,02bh,028h,0b8h,038h,080h,080h,001h,001h,013h,010h	; 81f1  ..@@..+(.8......
	defb 0bah,03ah,038h,038h,09dh,09dh,055h,054h,0b9h,039h,044h,044h,0a2h,0a2h,095h,094h	; 8201  .:88..UT.9DD....
	defb 070h,070h,092h,092h,085h,085h,089h,088h,072h,072h,092h,092h,099h,099h,04ah,04ah	; 8211  pp......rr....JJ
	defb 052h,052h,091h,091h,041h,041h,06ah,06ah,076h,076h,045h,045h,0a2h,0a2h,04ah,04ah	; 8221  RR..AAjjvvEE..JJ
	defb 072h,072h,03bh,03bh,01ch,01ch,04ah,04ah,050h,050h,006h,006h,000h,000h,009h,008h	; 8231  rr;;..JJPP......
	defb 0b9h,039h,00ch,00ch,000h,000h,095h,094h,0b8h,038h,019h,019h,060h,060h,055h,054h	; 8241  .9.......8..``UT
	defb 0b8h,038h,0b2h,0b2h,0a1h,0a1h,013h,010h,0d5h,015h,040h,040h,002h,002h,02bh,028h	; 8251  .8........@@..+(
	defb 0dch,01ch,020h,020h,005h,005h,02bh,028h,0eeh,00eh,008h,008h,010h,010h,057h,050h	; 8261  ..  ..+(......WP
	defb 0f7h,007h,003h,003h,0c8h,0c8h,0afh,0a0h,0fbh,003h,0c1h,0c1h,003h,003h,05fh,040h	; 8271  .............._@
	defb 0fdh,001h,0b8h,0b8h,01ch,01ch,0bfh,080h,0feh,000h,0efh,0efh,0e7h,0e7h,07fh,000h	; 8281  ................
	defb 0ffh,000h,03ah,03ah,05ch,05ch,0ffh,000h,0ffh,000h,0c7h,007h,0e3h,0e0h,0ffh,000h	; 8291  ..::\\..........
	defb 0ffh,000h,0f8h,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 82a1  ................

; ----------------------------------------------------------------------
; DATOS dibujo_del_perfil: 13 por 8 casillas
;   0x82b1..0x85f1  (832 bytes)
DATA_dibujo_del_perfil:
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,000h,000h	; 82b1  ?............ ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,020h,000h,000h,000h,000h,000h	; 82c1  .......... .....
	defb 000h,000h,000h,000h,000h,000h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 82d1  ....... ........
	defb 000h,000h,000h,003h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 82e1  .... ...........
	defb 007h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,020h,000h	; 82f1  . ............ .
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,020h,000h,000h,000h,000h	; 8301  ........... ....
	defb 000h,000h,000h,000h,000h,000h,000h,079h,020h,000h,000h,000h,000h,000h,000h,000h	; 8311  .......y .......
	defb 000h,000h,000h,000h,071h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8321  ....q?..........
	defb 0ffh,0ffh,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0a1h,020h	; 8331  .. ............ 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,021h,020h,000h,000h,000h	; 8341  ...........! ...
	defb 000h,000h,000h,000h,000h,000h,000h,003h,001h,020h,000h,000h,000h,000h,000h,000h	; 8351  ......... ......
	defb 000h,000h,000h,000h,006h,021h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8361  .....! .........
	defb 000h,00ch,021h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,001h	; 8371  ..! ............
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,021h,020h,000h,000h	; 8381   ..........0! ..
	defb 000h,000h,000h,000h,000h,000h,000h,01fh,0e0h,021h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8391  .........!?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 83a1  ....... ........
	defb 000h,038h,000h,001h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,060h,000h	; 83b1  .8.. .........`.
	defb 021h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,048h,000h,021h,020h,000h	; 83c1  ! .........H.! .
	defb 000h,000h,000h,000h,000h,000h,000h,001h,0c8h,000h,001h,020h,000h,000h,000h,000h	; 83d1  ........... ....
	defb 000h,000h,000h,000h,001h,080h,000h,021h,020h,000h,000h,000h,000h,000h,000h,000h	; 83e1  .......! .......
	defb 007h,003h,008h,000h,021h,020h,000h,000h,000h,000h,000h,000h,000h,00dh,0feh,008h	; 83f1  ....! ..........
	defb 000h,001h,020h,000h,000h,000h,000h,000h,000h,000h,01ah,000h,000h,000h,021h,03fh	; 8401  .. ...........!?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,000h,000h,000h	; 8411  ............ ...
	defb 000h,000h,000h,000h,032h,000h,008h,000h,001h,020h,000h,000h,000h,000h,000h,000h	; 8421  ....2.... ......
	defb 000h,060h,000h,000h,000h,021h,020h,000h,000h,000h,000h,000h,000h,000h,042h,000h	; 8431  .`...! .......B.
	defb 008h,000h,021h,020h,000h,000h,000h,000h,000h,000h,000h,0c2h,000h,008h,000h,001h	; 8441  ..! ............
	defb 020h,000h,000h,000h,000h,000h,000h,001h,080h,000h,000h,000h,021h,020h,000h,000h	; 8451   ...........! ..
	defb 000h,000h,000h,000h,001h,002h,000h,008h,000h,021h,020h,000h,000h,000h,000h,000h	; 8461  .........! .....
	defb 000h,003h,002h,000h,008h,000h,001h,020h,000h,000h,000h,000h,000h,000h,006h,000h	; 8471  ....... ........
	defb 000h,000h,000h,021h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8481  ...!?...........
	defb 0ffh,020h,000h,000h,000h,000h,000h,000h,008h,002h,000h,008h,000h,001h,020h,000h	; 8491  . ............ .
	defb 000h,000h,000h,000h,000h,098h,002h,000h,008h,000h,021h,020h,000h,000h,000h,000h	; 84a1  ..........! ....
	defb 000h,003h,0f0h,000h,000h,000h,000h,021h,020h,000h,000h,000h,000h,000h,003h,000h	; 84b1  .......! .......
	defb 002h,000h,008h,000h,001h,020h,000h,000h,000h,000h,000h,006h,000h,002h,000h,008h	; 84c1  ..... ..........
	defb 000h,021h,020h,000h,000h,000h,000h,000h,005h,000h,000h,000h,000h,000h,021h,020h	; 84d1  .! ...........! 
	defb 000h,000h,000h,000h,000h,00dh,000h,002h,000h,008h,000h,001h,020h,000h,000h,000h	; 84e1  ............ ...
	defb 000h,000h,018h,000h,002h,000h,008h,000h,021h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 84f1  ........!?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,000h,000h,000h,000h,000h,031h,000h,000h,000h	; 8501  ...... .....1...
	defb 000h,000h,001h,020h,000h,000h,000h,000h,000h,061h,000h,002h,000h,008h,000h,021h	; 8511  ... .....a.....!
	defb 020h,000h,000h,000h,000h,000h,0c0h,000h,002h,000h,008h,000h,021h,020h,000h,000h	; 8521   ...........! ..
	defb 000h,000h,001h,081h,000h,000h,000h,000h,000h,001h,020h,000h,000h,000h,000h,087h	; 8531  .......... .....
	defb 001h,000h,002h,000h,008h,000h,021h,020h,000h,000h,000h,000h,0fch,000h,000h,002h	; 8541  ......! ........
	defb 000h,008h,000h,021h,020h,000h,000h,000h,001h,080h,001h,000h,000h,000h,000h,000h	; 8551  ...! ...........
	defb 001h,020h,000h,000h,000h,003h,040h,001h,000h,002h,000h,008h,000h,021h,03fh,0ffh	; 8561  . ....@......!?.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,020h,000h,000h,000h,00ch	; 8571  ........... ....
	defb 040h,000h,000h,002h,000h,000h,000h,001h,020h,000h,000h,000h,038h,000h,001h,000h	; 8581  @....... ...8...
	defb 000h,000h,008h,000h,021h,020h,000h,000h,000h,060h,040h,001h,000h,002h,000h,008h	; 8591  ....! ...`@.....
	defb 000h,021h,020h,000h,000h,000h,0c0h,040h,000h,000h,002h,000h,000h,000h,001h,020h	; 85a1  .! ....@....... 
	defb 000h,000h,003h,080h,000h,001h,000h,000h,000h,008h,000h,021h,020h,000h,038h,00eh	; 85b1  ...........! .8.
	defb 000h,040h,001h,000h,002h,000h,008h,000h,021h,020h,000h,067h,0f8h,000h,040h,000h	; 85c1  .@......! .g..@.
	defb 000h,002h,000h,000h,000h,001h,020h,01fh,0d0h,000h,001h,010h,005h,040h,008h,080h	; 85d1  ...... ......@..
	defb 029h,001h,021h,035h,07fh,0fah,0aah,0abh,0b5h,056h,0ebh,05dh,0d5h,073h,0d5h,0bfh	; 85e1  ).!5.....V.].s..

; ----------------------------------------------------------------------
; DATOS letrero_tiempo_parcial: 5 por 2 casillas
;   0x85f1..0x8641  (80 bytes)
DATA_letrero_tiempo_parcial:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 85f1  ................
	defb 0ebh,0d1h,071h,0c0h,000h,08ah,01bh,04ah,020h,000h,08bh,015h,07ah,020h,000h,000h	; 8601  ..q....J ...z ..
	defb 000h,000h,000h,000h,08bh,0d1h,041h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 8611  ......A.........
	defb 000h,000h,003h,08ch,0e3h,04ch,080h,000h,000h,000h,000h,000h,003h,09eh,0e4h,05eh	; 8621  .....L.........^
	defb 080h,002h,012h,094h,052h,080h,002h,012h,093h,052h,0e0h,000h,000h,000h,000h,000h	; 8631  ....R....R......

; ----------------------------------------------------------------------
; DATOS letrero_tiempo_total: 5 por 2 casillas
;   0x8641..0x8691  (80 bytes)
DATA_letrero_tiempo_total:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 8641  ................
	defb 0ebh,0d1h,071h,0c0h,000h,08ah,01bh,04ah,020h,000h,08bh,015h,07ah,020h,000h,000h	; 8651  ..q....J ...z ..
	defb 000h,000h,000h,000h,08bh,0d1h,041h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 8661  ......A.........
	defb 000h,000h,000h,07ch,0e7h,0cch,080h,000h,000h,000h,000h,000h,000h,011h,011h,01eh	; 8671  ...|............
	defb 080h,000h,011h,011h,012h,080h,000h,010h,0e1h,012h,0e0h,000h,000h,000h,000h,000h	; 8681  ................

; ----------------------------------------------------------------------
; DATOS letrero_en_blanco: Para que parpadeen los demas
;   0x8691..0x86b9  (40 bytes)
DATA_letrero_en_blanco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8691  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86a1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 86b1  ........

; ----------------------------------------------------------------------
; DATOS pedales: 7 por 3 casillas
;   0x86b9..0x8761  (168 bytes)
DATA_pedales:
	defb 00ch,0aah,0aah,0aah,0aah,03ch,000h,03bh,000h,000h,000h,000h,0e7h,000h,02dh,000h	; 86b9  .....<.;......-.
	defb 000h,000h,003h,076h,0c0h,053h,080h,000h,000h,004h,03ch,020h,072h,080h,000h,000h	; 86c9  ...v.S....< r...
	defb 009h,018h,090h,029h,000h,000h,000h,00ah,018h,050h,003h,000h,000h,000h,014h,018h	; 86d9  ...).....P......
	defb 028h,018h,080h,000h,000h,014h,000h,028h,01ah,020h,000h,000h,028h,018h,014h,007h	; 86e9  (......(. ..(...
	defb 0c0h,000h,000h,028h,018h,014h,003h,0b0h,000h,000h,020h,0c3h,014h,000h,0b0h,000h	; 86f9  ...(...... .....
	defb 000h,013h,081h,0c8h,000h,050h,000h,000h,01eh,000h,0f8h,000h,060h,000h,000h,009h	; 8709  .....P......`...
	defb 000h,090h,000h,060h,000h,000h,00ah,000h,050h,000h,040h,000h,000h,007h,042h,0e0h	; 8719  ...`....P.@...B.
	defb 001h,020h,000h,000h,003h,03ch,0c0h,001h,060h,000h,000h,000h,0c3h,000h,000h,0cah	; 8729  . ...<..`.......
	defb 0aah,0aah,0aah,03ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8739  ...<............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8749  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8759  ........

; ----------------------------------------------------------------------
; DATOS letrero_velocidad: 6 casillas
;   0x8761..0x8791  (48 bytes)
DATA_letrero_velocidad:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,08bh,0d0h,0e3h,02eh	; 8761  ................
	defb 033h,080h,08ah,011h,014h,029h,04ah,040h,08bh,011h,014h,029h,07ah,040h,000h,000h	; 8771  3....)J@...)z@..
	defb 000h,000h,000h,000h,073h,0dch,0e3h,02eh,04bh,080h,000h,000h,000h,000h,000h,000h	; 8781  ....s...K.......

; ----------------------------------------------------------------------
; DATOS letrero_energia: 6 casillas
;   0x8791..0x87c1  (48 bytes)
DATA_letrero_energia:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,05eh,0e3h,0a6h	; 8791  .............^..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c5h,058h,095h,0afh,000h,000h,084h,0d0h	; 87a1  .........X......
	defb 0e4h,0a9h,000h,000h,0f4h,05eh,093h,0a9h,000h,000h,000h,000h,000h,000h,000h,000h	; 87b1  .....^..........

; ----------------------------------------------------------------------
; DATOS trozos_de_la_carretera: Dieciseis, de 40 por 16 puntos
;   0x87c1..0x8cc1  (1280 bytes)
DATA_trozos_de_la_carretera:
	defb 000h,000h,000h,005h,000h,000h,000h,000h,03ah,000h,000h,000h,001h,051h,000h,000h	; 87c1  ........:....Q..
	defb 000h,006h,0aeh,000h,000h,000h,06bh,0ffh,000h,000h,003h,056h,0ebh,000h,000h,01dh	; 87d1  ......k....V....
	defb 0bfh,0ffh,000h,000h,0b2h,0ffh,0ffh,000h,007h,067h,0dfh,0ffh,000h,035h,0ffh,0fdh	; 87e1  .........g...5..
	defb 0ffh,000h,0ebh,0bfh,0ffh,0ffh,000h,07fh,0f7h,0ffh,0ffh,000h,0bfh,0ffh,0ffh,0ffh	; 87f1  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8801  ................
	defb 000h,000h,000h,003h,000h,000h,000h,000h,075h,000h,000h,000h,005h,0dbh,000h,000h	; 8811  ........u.......
	defb 000h,02ah,0adh,000h,000h,002h,0f7h,07fh,000h,000h,01dh,05fh,0ffh,000h,001h,0eah	; 8821  .*........._....
	defb 0fbh,0efh,000h,00fh,04fh,0bfh,0ffh,000h,076h,0f5h,0fdh,0ffh,000h,0abh,0ffh,0ffh	; 8831  ....O...v.......
	defb 0ffh,000h,0dfh,0bfh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8841  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8851  ................
	defb 000h,000h,000h,017h,000h,000h,000h,001h,0eah,000h,000h,000h,036h,0b7h,000h,000h	; 8861  ............6...
	defb 002h,0cbh,06dh,000h,000h,06dh,097h,0ffh,000h,005h,0dah,0fdh,09fh,000h,0dah,0afh	; 8871  ..m..m..........
	defb 05fh,0dfh,000h,06dh,0feh,0ffh,0ffh,000h,0dfh,0b7h,0ffh,0ffh,000h,0fbh,0ffh,0ffh	; 8881  _..m............
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8891  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 88a1  ................
	defb 000h,000h,000h,03ah,000h,000h,000h,017h,055h,000h,000h,005h,0eah,0abh,000h,002h	; 88b1  ...:....U.......
	defb 0bah,0b5h,0f9h,000h,05dh,05eh,05eh,0efh,000h,0abh,0b7h,0f7h,0ffh,000h,0ffh,0fdh	; 88c1  ....]^^.........
	defb 0ffh,0bfh,000h,0dfh,0ffh,0ffh,0feh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 88d1  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 88e1  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 88f1  ................
	defb 000h,000h,002h,0ebh,000h,000h,01ch,0fdh,055h,000h,05bh,0abh,05bh,0afh,000h,0aeh	; 8901  ........U.[.[...
	defb 0f7h,0afh,03dh,000h,0fbh,0dfh,0fdh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh	; 8911  ..=.............
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8921  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8931  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8941  ................
	defb 0abh,06dh,00eh,0cbh,000h,0d1h,0d6h,0b7h,0a5h,000h,0ffh,0ffh,07dh,0fbh,000h,0ffh	; 8951  .m..........}...
	defb 07fh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh	; 8961  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8971  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8981  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8991  ................
	defb 0d9h,060h,000h,000h,000h,0aeh,0d7h,068h,000h,000h,0d5h,0eah,0b7h,06ah,000h,0ffh	; 89a1  .`.....h.....j..
	defb 0bfh,07bh,0d5h,000h,07fh,0ffh,0ffh,0beh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh	; 89b1  .{..............
	defb 0ffh,0fbh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 89c1  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 89d1  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 89e1  ................
	defb 06ch,000h,000h,000h,000h,0d7h,0a0h,000h,000h,000h,0bdh,05dh,0a0h,000h,000h,0ffh	; 89f1  l..........]....
	defb 0b6h,0d7h,048h,000h,0ffh,0ffh,0ffh,0b6h,000h,0ffh,0ffh,0bdh,0edh,000h,0ffh,0ffh	; 8a01  ..H.............
	defb 0ffh,0feh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8a11  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8a21  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8a31  ................
	defb 000h,000h,000h,005h,000h,000h,000h,000h,01ah,000h,000h,000h,001h,0afh,000h,000h	; 8a41  ................
	defb 000h,00bh,05dh,000h,000h,000h,06eh,0b7h,000h,000h,003h,055h,0ffh,000h,000h,01ah	; 8a51  ..]...n....U....
	defb 0bbh,07fh,000h,000h,0f5h,0dfh,0ffh,000h,007h,02fh,077h,0ffh,000h,03ah,057h,0ffh	; 8a61  ........./w..:W.
	defb 0ffh,000h,0d5h,0ffh,0bfh,0ffh,000h,0afh,0bfh,07fh,0ffh,000h,067h,0ffh,0ffh,0ffh	; 8a71  ............g...
	defb 000h,0feh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8a81  ................
	defb 000h,000h,000h,00dh,000h,000h,000h,000h,077h,000h,000h,000h,005h,0aeh,000h,000h	; 8a91  ........w.......
	defb 000h,02ah,0dbh,000h,000h,002h,0d7h,0efh,000h,000h,01dh,06bh,07fh,000h,001h,0aah	; 8aa1  .*.........k....
	defb 0ffh,0ffh,000h,00ah,0f7h,0adh,0fdh,000h,0adh,05bh,09fh,0ffh,000h,0d7h,0ffh,0ffh	; 8ab1  .........[......
	defb 0ffh,000h,07fh,07fh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8ac1  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8ad1  ................
	defb 000h,000h,000h,01bh,000h,000h,000h,001h,06dh,000h,000h,000h,03ah,0bbh,000h,000h	; 8ae1  ........m...:...
	defb 002h,0d5h,09eh,000h,000h,06dh,0aeh,0f7h,000h,005h,0d7h,07bh,0ffh,000h,0abh,073h	; 8af1  .....m.....{...s
	defb 0dfh,0ffh,000h,0dfh,0deh,0ffh,0ffh,000h,0edh,0ffh,0ffh,0ffh,000h,07fh,0ffh,0ffh	; 8b01  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8b11  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8b21  ................
	defb 000h,000h,000h,035h,000h,000h,000h,01bh,05bh,000h,000h,006h,0adh,09dh,000h,002h	; 8b31  ...5....[.......
	defb 0edh,07ah,0ebh,000h,0d5h,05fh,037h,0bfh,000h,0abh,0afh,0feh,07eh,000h,05fh,0fbh	; 8b41  .z..._7.....~._.
	defb 0ffh,0ffh,000h,0feh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8b51  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8b61  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8b71  ................
	defb 000h,000h,003h,0bbh,000h,000h,015h,0cdh,069h,000h,0adh,0ebh,02ah,0b6h,000h,0dah	; 8b81  ........i...*...
	defb 0b5h,0d7h,0ffh,000h,0ffh,07fh,07fh,0edh,000h,0bfh,0ffh,0ffh,0ffh,000h,0ffh,0ffh	; 8b91  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8ba1  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8bb1  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8bc1  ................
	defb 0b5h,0b5h,081h,017h,000h,0fah,0eeh,05ah,0adh,000h,0dfh,0f6h,0fdh,0fbh,000h,0ffh	; 8bd1  .......Z........
	defb 0bfh,0bfh,0dfh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh	; 8be1  ................
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8bf1  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8c01  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8c11  ................
	defb 0b2h,0e0h,000h,000h,000h,069h,056h,0b8h,000h,000h,0deh,0abh,056h,0d5h,000h,0ffh	; 8c21  .....iV.....V...
	defb 0f7h,0efh,06ah,000h,0ffh,0ffh,0fdh,0ddh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh	; 8c31  ..j.............
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8c41  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8c51  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8c61  ................
	defb 0a8h,000h,000h,000h,000h,05ah,0e8h,000h,000h,000h,0b5h,055h,0a0h,000h,000h,0efh	; 8c71  .....Z.....U....
	defb 0bah,0dbh,040h,000h,0feh,0ffh,076h,0b5h,000h,0ffh,0ffh,0ffh,07bh,000h,0ffh,0ffh	; 8c81  ..@...v.....{...
	defb 0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 8c91  ................
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 8ca1  ................
	defb 000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h	; 8cb1  ................

; ----------------------------------------------------------------------
; DATOS hueco_8CC1: Aqui empieza la copia corrida: se hace al arrancar
;   0x8cc1..0x8d60  (159 bytes)
DATA_hueco_8CC1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8cc1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8cd1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ce1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8cf1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d01  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d11  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d31  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d41  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d51  ...............
