; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - terreno llano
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
	cp 002h		;1097   ; el numero de etapa que se ha leido: 2?
	jr nz,lee_la_etapa		;1099   ; no: se ejecuta en 0xFF00
	ld ix,entra		;109b   ; los primeros 16 KB, encima del menu
	ld de,04000h		;109f
	ld a,0ffh		;10a2
	scf			;10a4   ; acarreo: lee_la_etapa dice que no
	call 00562h		;10a5   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,lee_la_etapa		;10a8   ; no: se ejecuta en 0xFF00
	ld de,03d00h		;10aa   ; y lo que quede: cada etapa mide lo suyo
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
; CODIGO 0x10f9..0x1142  (73 bytes)
; ======================================================================


pon_la_interrupcion:		; En 0x0038
	xor a			;10f9   ; A a cero, para si los relojes estan en marcha
	ld (01621h),a		;10fa   ; guarda si los relojes estan en marcha
	ld a,0c3h		;10fd
	ld hl,interrupcion		;10ff   ; la rutina: ensenia la vista cuando esta hecha y mueve los relojes
	ld (00038h),a		;1102
	ld (00039h),hl		;1105
	im 1		;1108
	ei			;110a   ; vuelven las interrupciones, y con ellas los relojes
	ret			;110b   ; fin de pon_la_interrupcion
interrupcion:		; Ensenia la vista cuando esta hecha y mueve los relojes
	di			;110c   ; sin interrupciones mientras: al VDP
	push af			;110d   ; guarda A y banderas mientras llama a ensenia_si_toca y mueve_los_relojes
	in a,(099h)		;110e   ; al VDP
	and a			;1110   ; es cero? (al VDP)
	jp p,interrupcion_1		;1111   ; segun el signo, adelante
	push hl			;1114   ; guarda HL mientras llama a ensenia_si_toca y mueve_los_relojes
	push de			;1115   ; guarda DE mientras llama a ensenia_si_toca y mueve_los_relojes
	push bc			;1116   ; guarda BC mientras llama a ensenia_si_toca y mueve_los_relojes
	exx			;1117   ; cambia al otro juego de registros
	ex af,af'			;1118   ; guarda A en el otro juego
	push af			;1119   ; guarda A y banderas mientras llama a ensenia_si_toca y mueve_los_relojes
	push hl			;111a   ; guarda HL mientras llama a ensenia_si_toca y mueve_los_relojes
	push de			;111b   ; guarda DE mientras llama a ensenia_si_toca y mueve_los_relojes
	push bc			;111c   ; guarda BC mientras llama a ensenia_si_toca y mueve_los_relojes
	push ix		;111d   ; guarda IX mientras llama a ensenia_si_toca y mueve_los_relojes
	push iy		;111f   ; guarda IY mientras llama a ensenia_si_toca y mueve_los_relojes
	call ensenia_si_toca		;1121   ; si la vista nueva esta lista, a la pantalla
	call mueve_los_relojes		;1124   ; el parcial y el total, si la carrera esta en marcha
	pop iy		;1127   ; IY otra vez, como en 0x111F
	pop ix		;1129   ; IX otra vez, como en 0x111D
	pop bc			;112b   ; BC otra vez, como en 0x111C
	pop de			;112c   ; DE otra vez, como en 0x111B
	pop hl			;112d   ; HL otra vez, como en 0x111A
	pop af			;112e   ; A y banderas otra vez, como en 0x1119
	ex af,af'			;112f   ; recupera el A guardado
	exx			;1130   ; vuelve a los de antes: al VDP
	pop bc			;1131   ; BC otra vez: al VDP
	pop de			;1132   ; DE otra vez: al VDP
	pop hl			;1133   ; HL otra vez: al VDP
	in a,(099h)		;1134   ; al VDP
	ld a,(01142h)		;1136   ; pantalla encendida, con interrupcion y sprites de 16 por 16
	out (099h),a		;1139   ; al VDP
	ld a,081h		;113b
	out (099h),a		;113d   ; al VDP
interrupcion_1:
	pop af			;113f   ; A y banderas otra vez, como en 0x110D
	ei			;1140   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1141   ; fin de interrupcion

; ----------------------------------------------------------------------
; DATOS valor_del_registro_1: Pantalla encendida, con interrupcion y sprites
;   de 16 por 16
;   0x1142..0x1143  (1 bytes)
DATA_valor_del_registro_1:
	defb 0e2h	; 1142

; ======================================================================
; CODIGO 0x1143..0x114a  (7 bytes)
; ======================================================================


valor_al_registro_7:		; El color del borde
	out (099h),a		;1143   ; al VDP
	ld a,087h		;1145
	out (099h),a		;1147   ; al VDP
	ret			;1149   ; fin de valor_al_registro_7

; ----------------------------------------------------------------------
; DATOS sonidos_que_no_suenan: Se apuntan, y nadie los lee
;   0x114a..0x114c  (2 bytes)
DATA_sonidos_que_no_suenan:
	defb 000h,000h	; 114a

; ======================================================================
; CODIGO 0x114c..0x11f8  (172 bytes)
; ======================================================================


ensenia_si_toca:		; Si la vista nueva esta lista, a la pantalla
	ld a,(07203h)		;114c   ; lo pone a 1 la vuelta de la carrera cuando acaba de pintar
	ld b,a			;114f   ; si la vista esta hecha, a B
	xor a			;1150   ; A a cero, para si la vista esta hecha
	ld (07203h),a		;1151   ; guarda si la vista esta hecha
	inc a			;1154
	cp b			;1155   ; A, contra si la vista esta hecha
	jr nz,ensenia_si_toca_1		;1156   ; no: adelante, a 0x115E
	call vista_a_la_vram		;1158   ; veinticuatro casillas de arriba abajo, en tres tercios
	xor a			;115b   ; A a cero, y sin acarreo
	out (0ffh),a		;115c   ; un puerto que aqui no es nada: en el Spectrum, 0xFE es el borde
ensenia_si_toca_1:
	ret			;115e   ; fin de ensenia_si_toca
ensenia_si_toca_2:
	inc l			;115f
	ld a,l			;1160
	and 03fh		;1161   ; A: solo los bits de 0x3F
	ret nz			;1163   ; sale de ensenia_si_toca si no es cero
	ld a,l			;1164
	sub 040h		;1165   ; A - 0x40
	ld l,a			;1167
	ld a,h			;1168
	add a,008h		;1169   ; A + 8
	ld h,a			;116b
	ret			;116c   ; fin de ensenia_si_toca
casilla_a_vram:		; De la linea B y la columna C, en puntos, a HL
	push af			;116d   ; guarda A y banderas: hace falta para otra cosa
	ld a,c			;116e
	and 0f8h		;116f   ; A: solo los bits de 0xF8
	ld l,a			;1171
	ld h,000h		;1172   ; H a cero, para multiplicar solo L
	add hl,hl			;1174   ; HL x 2, y quedan 2
	add hl,hl			;1175   ; HL x 2, y quedan 1
	add hl,hl			;1176   ; HL x 2, y ya esta
	ld a,b			;1177
	and 03fh		;1178   ; A: solo los bits de 0x3F
	or l			;117a
	ld l,a			;117b
	ld a,b			;117c
	and 0c0h		;117d   ; A: solo los bits de 0xC0
	rrca			;117f   ; A: gira a la derecha
	rrca			;1180   ; A: gira a la derecha
	rrca			;1181   ; A: gira a la derecha
	or h			;1182   ; A, junto con H a cero, para multiplicar solo L
	ld h,a			;1183
	pop af			;1184   ; A y banderas otra vez, como en 0x116D
	ret			;1185   ; fin de casilla_a_vram
sitio_en_la_vista:		; De la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ld a,c			;1186
	and 0f8h		;1187   ; A: solo los bits de 0xF8
	rrca			;1189   ; A: gira a la derecha
	rrca			;118a   ; A: gira a la derecha
	rrca			;118b   ; A: gira a la derecha
	ld l,b			;118c
	ld h,000h		;118d   ; H a cero, para multiplicar solo L
	add hl,hl			;118f   ; HL x 2, y quedan 1
	add hl,hl			;1190   ; HL x 2, y ya esta
	push hl			;1191   ; guarda HL, que saldra en BC
	add hl,hl			;1192   ; HL x 2, y ya esta
	push hl			;1193   ; guarda HL, que saldra en BC
	add hl,hl			;1194   ; HL x 2, y ya esta
	pop bc			;1195   ; BC, con lo que habia en HL
	add hl,bc			;1196   ; HL + BC
	pop bc			;1197   ; BC, con lo que habia en HL
	add hl,bc			;1198   ; HL + BC
	ld c,a			;1199
	ld a,(071ebh)		;119a   ; la esquina de la vista
	and 003h		;119d   ; la esquina de la vista: solo los bits de 3
	add a,c			;119f   ; la esquina de la vista + C
	add a,l			;11a0
	ld l,a			;11a1
	ld a,h			;11a2
	adc a,098h		;11a3   ; A + 0x98, con el acarreo
	ld h,a			;11a5
	ret			;11a6   ; fin de sitio_en_la_vista
ensenia_un_dibujo:		; D filas de E casillas, de la memoria a la VRAM
	di			;11a7   ; sin interrupciones mientras: de la linea B y la columna C, en puntos, a HL
	push hl			;11a8   ; guarda HL, que saldra en DE
	call casilla_a_vram		;11a9   ; de la linea B y la columna C, en puntos, a HL
	ld a,d			;11ac
	ld c,e			;11ad
	add a,a			;11ae   ; de doble en doble, hasta por 8
	add a,a			;11af   ; de doble en doble, hasta por 8
	add a,a			;11b0   ; de doble en doble, hasta por 8
	ld b,a			;11b1
	pop de			;11b2   ; DE, con lo que habia en HL
ensenia_un_dibujo_1:
	push bc			;11b3   ; guarda BC mientras llama a un_byte_a_vram
	push hl			;11b4   ; guarda HL mientras llama a un_byte_a_vram
	ld b,000h		;11b5
ensenia_un_dibujo_2:
	push bc			;11b7   ; guarda BC mientras llama a un_byte_a_vram
	ld a,(de)			;11b8   ; lee el byte que toca: A, en HL
	call un_byte_a_vram		;11b9   ; A, en HL
	ld c,040h		;11bc
	add hl,bc			;11be   ; HL + BC
	inc de			;11bf   ; DE al byte siguiente, para la proxima
	pop bc			;11c0   ; BC otra vez, como en 0x11B7
	dec c			;11c1
	jp nz,ensenia_un_dibujo_2		;11c2   ; no: atras, a 0x11B7: A, en HL
	pop hl			;11c5   ; HL otra vez, como en 0x11B4
	call ensenia_si_toca_2		;11c6   ; atras, a 0x115F
	pop bc			;11c9   ; BC otra vez, como en 0x11B3
	djnz ensenia_un_dibujo_1		;11ca   ; repite desde 0x11B3, B vueltas
	ret			;11cc   ; fin de ensenia_un_dibujo
escribe_en_grande:		; Cifras de 8 por 16, hasta un 0xFF
	call casilla_a_vram		;11cd   ; de la linea B y la columna C, en puntos, a HL
	ex de,hl			;11d0   ; HL pasa a DE: de la linea B y la columna C, en puntos, a HL
escribe_en_grande_1:
	ld a,(ix+000h)		;11d1   ; la cifra, o el final
	inc ix		;11d4   ; IX al byte siguiente
	cp 0ffh		;11d6   ; es 0xFF? (la cifra, o el final)
	ret z			;11d8   ; sale de escribe_en_grande si es igual (la cifra, o el final)
	push de			;11d9   ; guarda DE, que saldra en HL
	ld l,a			;11da   ; la cifra, o el final, a L
	ld h,000h		;11db   ; H a cero, para multiplicar solo L
	ld bc,013d1h		;11dd
	sub 010h		;11e0   ; la cifra, o el final - 0x10
	ld l,a			;11e2   ; la cifra, o el final, a L
	add hl,hl			;11e3   ; HL x 2, y quedan 3
	add hl,hl			;11e4   ; HL x 2, y quedan 2
	add hl,hl			;11e5   ; HL x 2, y quedan 1
	add hl,hl			;11e6   ; HL x 2, y ya esta
	dec h			;11e7   ; H a cero, para multiplicar solo L - 1
	dec h			;11e8   ; H a cero, para multiplicar solo L - 1
	add hl,bc			;11e9   ; HL + del 0 al 9 y los dos puntos, de 8 por 16
	ld bc,00010h		;11ea
	call copia_a_vram		;11ed   ; BC bytes de HL a DE
	pop hl			;11f0   ; HL, con lo que habia en DE
	ld bc,00040h		;11f1   ; 64: para sumarlo
	add hl,bc			;11f4   ; HL + 64
	ex de,hl			;11f5   ; HL pasa a DE, y al reves
	jr escribe_en_grande_1		;11f6   ; atras, a 0x11D1: la cifra, o el final

; ----------------------------------------------------------------------
; DATOS resto_11F8: Trozo sin uso: apunta los mandos
;   0x11f8..0x1200  (8 bytes)
DATA_resto_11F8:
	defb 0cdh,000h,012h,032h,0ffh,011h,0c9h,000h	; 11f8  ...2....

; ======================================================================
; CODIGO 0x1200..0x12a1  (161 bytes)
; ======================================================================


mira_el_mando:		; Un bit por direccion: derecha, izquierda, abajo, arriba, fuego y pausa
	ld a,(01000h)		;1200   ; el mando, 0 teclado y 1 joystick
	and a			;1203   ; es cero? (el mando, 0 teclado y 1 joystick)
	jr z,mira_el_teclado		;1204   ; si: las cinco teclas elegidas
	jp mira_el_joystick		;1206   ; el registro 14 del PSG, con los bits en el mismo orden que las teclas
mira_el_teclado:		; Las cinco teclas elegidas
	ld ix,01002h		;1209
	ld e,000h		;120d
	ld b,005h		;120f   ; 5 vueltas
mira_las_cinco:		; B parejas de fila y bit
	call mira_una_tecla		;1211   ; Z si esta pulsada
	jr nz,mira_las_cinco_1		;1214   ; no: adelante, a 0x121C
	scf			;1216   ; acarreo: mira_las_cinco dice que no
	rl e		;1217   ; E: a la izquierda, con el acarreo
	jp mira_las_cinco_2		;1219   ; adelante, a 0x121F: Z si esta pulsada
mira_las_cinco_1:
	and a			;121c   ; mira si A es cero
	rl e		;121d   ; E: a la izquierda, con el acarreo
mira_las_cinco_2:
	inc ix		;121f   ; IX al byte siguiente
	inc ix		;1221   ; IX al byte siguiente
	djnz mira_las_cinco		;1223   ; repite desde 0x1211, 5 vueltas: Z si esta pulsada
mira_la_pausa:		; La sexta tecla
	ld ix,0100ch		;1225
	call mira_una_tecla		;1229   ; Z si esta pulsada
	jr nz,mira_la_pausa_1		;122c   ; no: adelante, a 0x1230
	set 5,e		;122e   ; pone el bit 5 de E
mira_la_pausa_1:
	ld a,e			;1230
	ret			;1231   ; fin de mira_la_pausa
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;1232   ; la fila de la tecla
	out (0aah),a		;1235   ; que fila del teclado
	in a,(0a9h)		;1237   ; la fila del teclado
	and (ix+001h)		;1239   ; el bit de la tecla
	ret			;123c   ; fin de mira_una_tecla
mira_el_joystick:		; El registro 14 del PSG, con los bits en el mismo orden que las teclas
	ld a,007h		;123d
	out (0a0h),a		;123f   ; elige el registro del PSG
	in a,(0a2h)		;1241   ; lee del PSG
	or 0c0h		;1243   ; los dos bits altos a uno: el conector, de salida
	push af			;1245   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;1246
	out (0a0h),a		;1248   ; elige el registro del PSG
	pop af			;124a   ; A y banderas otra vez: su valor
	out (0a1h),a		;124b   ; su valor
	ld a,00eh		;124d
	out (0a0h),a		;124f   ; elige el registro del PSG
	in a,(0a2h)		;1251   ; lee del PSG
	ld e,000h		;1253
	rra			;1255   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_1		;1256   ; si: adelante, a 0x125A
	set 3,e		;1258   ; pone el bit 3 de E
mira_el_joystick_1:
	rra			;125a   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_2		;125b   ; si: adelante, a 0x125F
	set 2,e		;125d   ; pone el bit 2 de E
mira_el_joystick_2:
	rra			;125f   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_3		;1260   ; si: adelante, a 0x1264
	set 1,e		;1262   ; pone el bit 1 de E
mira_el_joystick_3:
	rra			;1264   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_4		;1265   ; si: adelante, a 0x1269
	set 0,e		;1267   ; pone el bit 0 de E
mira_el_joystick_4:
	rra			;1269   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,mira_el_joystick_5		;126a   ; si: adelante, a 0x126E
	set 4,e		;126c   ; pone el bit 4 de E
mira_el_joystick_5:
	ld a,e			;126e
	jr mira_la_pausa		;126f   ; la sexta tecla
espera_una_tecla:		; Cualquiera
	call hay_alguna_tecla		;1271   ; mira las nueve filas
	jr z,espera_una_tecla		;1274   ; si: cualquiera
	ret			;1276   ; fin de espera_una_tecla
espera_que_suelten:		; Todas
	call hay_alguna_tecla		;1277   ; mira las nueve filas
	jr nz,espera_que_suelten		;127a   ; no: todas
	ret			;127c   ; fin de espera_que_suelten
una_fila_del_teclado:		; La fila A, entera
	push bc			;127d   ; guarda BC: hace falta para otra cosa (que fila del teclado)
	ld c,a			;127e
	di			;127f   ; sin interrupciones mientras: que fila del teclado
	in a,(0aah)		;1280   ; que fila del teclado
	and 0f0h		;1282   ; A: solo los bits de 0xF0
	add a,c			;1284
	out (0aah),a		;1285   ; que fila del teclado
	in a,(0a9h)		;1287   ; la fila del teclado
	ei			;1289   ; vuelven las interrupciones, y con ellas los relojes
	pop bc			;128a   ; BC otra vez, como en 0x127D
	ret			;128b   ; fin de una_fila_del_teclado
hay_alguna_tecla:		; Mira las nueve filas; Z si no hay ninguna
	ld c,000h		;128c
hay_alguna_tecla_1:
	in a,(0aah)		;128e   ; que fila del teclado
	and 0f0h		;1290   ; A: solo los bits de 0xF0
	add a,c			;1292
	out (0aah),a		;1293   ; que fila del teclado
	in a,(0a9h)		;1295   ; la fila del teclado
	cp 0ffh		;1297   ; es 0xFF? (la fila del teclado)
	ret nz			;1299   ; sale de hay_alguna_tecla si no es igual (la fila del teclado)
	inc c			;129a
	ld a,009h		;129b
	cp c			;129d
	ret z			;129e   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;129f   ; atras, a 0x128E: que fila del teclado

; ----------------------------------------------------------------------
; DATOS cifras: Del 0 al 9, ocho bytes cada una
;   0x12a1..0x12f1  (80 bytes)
DATA_cifras:
	defb 000h,038h,044h,044h,000h,044h,044h,038h,000h,000h,010h,010h,000h,010h,010h,000h	; 12a1  .8DD.DD8........
	defb 000h,038h,004h,004h,010h,040h,040h,038h,000h,038h,004h,004h,038h,004h,004h,038h	; 12b1  .8...@@8.8..8..8
	defb 000h,000h,044h,044h,038h,004h,004h,000h,000h,038h,040h,040h,038h,004h,004h,038h	; 12c1  ..DD8....8@@8..8
	defb 000h,038h,040h,040h,038h,044h,044h,038h,000h,038h,004h,004h,000h,004h,004h,000h	; 12d1  .8@@8DD8.8......
	defb 000h,038h,044h,044h,038h,044h,044h,038h,000h,038h,044h,044h,038h,004h,004h,038h	; 12e1  .8DD8DD8.8DD8..8

; ----------------------------------------------------------------------
; DATOS dos_puntos: El signo
;   0x12f1..0x12f9  (8 bytes)
DATA_dos_puntos:
	defb 000h,000h,000h,010h,000h,010h,000h,000h	; 12f1  ........

; ----------------------------------------------------------------------
; DATOS letras: De la A a la Z, ocho bytes cada una
;   0x12f9..0x13c9  (208 bytes)
DATA_letras:
	defb 000h,00fh,01fh,036h,07eh,0fch,0cch,000h,000h,00fh,01bh,03eh,07eh,0ech,0fch,000h	; 12f9  ...6~......>~...
	defb 000h,00fh,01fh,038h,070h,0fch,0fch,000h,000h,00fh,01fh,03bh,076h,0feh,0fch,000h	; 1309  ...8p......;v...
	defb 000h,00fh,01fh,038h,07ch,0e0h,0fch,000h,000h,00fh,01fh,038h,07ch,0f0h,0e0h,000h	; 1319  ...8|......8|...
	defb 000h,00fh,01fh,038h,072h,0feh,0fch,000h,000h,00dh,01bh,03eh,07eh,0f4h,0ech,000h	; 1329  ...8r......>~...
	defb 000h,006h,00eh,01ch,03ch,078h,078h,000h,000h,003h,007h,04eh,0deh,0fch,07ch,000h	; 1339  ....<xx....N..|.
	defb 000h,00dh,01bh,03eh,07ch,0f4h,0c4h,000h,000h,00ch,01ch,038h,078h,0f0h,0fch,000h	; 1349  ...>|......8x...
	defb 000h,009h,01bh,03eh,07eh,0fch,0d4h,000h,000h,00dh,01fh,03eh,07eh,0ech,0dch,000h	; 1359  ...>~......>~...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fch,000h,000h,00fh,01dh,03ah,07ch,0f0h,0e0h,000h	; 1369  ...:v......:|...
	defb 000h,00fh,01fh,03ah,076h,0fch,0fah,000h,000h,00fh,01dh,03ah,07ch,0f8h,0ech,000h	; 1379  ...:v......:|...
	defb 000h,007h,01ch,03eh,00eh,0fch,0f8h,000h,000h,07fh,07fh,03ch,078h,0f0h,0e0h,000h	; 1389  ...>.......<x...
	defb 000h,00dh,01bh,036h,07eh,0fch,0fch,000h,000h,00dh,01bh,016h,03ch,038h,070h,000h	; 1399  ...6~.......<8p.
	defb 000h,009h,015h,03eh,07eh,0fch,0ech,000h,000h,01bh,01eh,01ch,03ch,06ch,0cch,000h	; 13a9  ...>~.......<l..
	defb 000h,00dh,01bh,03eh,07ch,0f0h,0e0h,000h,000h,01fh,03fh,00ch,030h,0fch,0fch,000h	; 13b9  ...>|.....?.0...

; ----------------------------------------------------------------------
; DATOS suelto_13C9: Un signo que no se usa
;   0x13c9..0x13d1  (8 bytes)
DATA_suelto_13C9:
	defb 006h,000h,01dh,03fh,07eh,0ech,0dch,000h	; 13c9  ...?~...

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Del 0 al 9 y los dos puntos, de 8 por 16
;   0x13d1..0x1481  (176 bytes)
DATA_cifras_grandes:
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,082h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 13d1  .|.............|
	defb 000h,000h,010h,030h,030h,030h,030h,010h,000h,010h,030h,030h,030h,030h,010h,000h	; 13e1  ...0000...0000..
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch	; 13f1  .|:....:|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,03ah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1401  .|:....:|:....:|
	defb 000h,000h,082h,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,002h,000h	; 1411  ........|:......
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1421  .|......|:....:|
	defb 000h,07ch,0b8h,0c0h,0c0h,0c0h,0c0h,0b8h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1431  .|......|......|
	defb 000h,07ch,03ah,006h,006h,006h,006h,002h,000h,002h,006h,006h,006h,006h,002h,000h	; 1441  .|:.............
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch	; 1451  .|......|......|
	defb 000h,07ch,0bah,0c6h,0c6h,0c6h,0c6h,0bah,07ch,03ah,006h,006h,006h,006h,03ah,07ch	; 1461  .|......|:....:|
	defb 000h,000h,000h,000h,018h,018h,000h,000h,000h,000h,018h,018h,000h,000h,000h,000h	; 1471  ................

; ----------------------------------------------------------------------
; DATOS espacio: En blanco
;   0x1481..0x1491  (16 bytes)
DATA_espacio:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1481  ................

; ======================================================================
; CODIGO 0x1491..0x157b  (234 bytes)
; ======================================================================


pantalla_de_un_color:		; Borra los puntos y pone el color A
	call color_del_msx		;1491   ; el color del Spectrum que hay en A, traducido
	ld hl,02000h		;1494
	ld bc,01800h		;1497
	call llena_la_vram		;149a   ; BC bytes con el valor de A
	ld hl,00000h		;149d
	ld a,h			;14a0
	ld bc,01800h		;14a1
	call llena_la_vram		;14a4   ; BC bytes con el valor de A
	ld hl,01b00h		;14a7
	call quita_los_sprites		;14aa   ; para el VDP en el primero que toque
	ret			;14ad   ; fin de pantalla_de_un_color
quita_los_sprites:		; Para el VDP en el primero que toque
	ld a,0d0h		;14ae
	call un_byte_a_vram		;14b0   ; A, en HL
	ret			;14b3   ; fin de quita_los_sprites
pinta_un_ciclista:		; 24 por 24 puntos, con su mascara, en la copia
	ld a,b			;14b4
	ld h,a			;14b5
	ld l,000h		;14b6
	srl h		;14b8   ; H: entre 2
	rr l		;14ba   ; L: a la derecha, con el acarreo
	push hl			;14bc   ; guarda HL, que saldra en BC
	ld l,a			;14bd
	ld h,000h		;14be   ; H a cero, para multiplicar solo L
	add hl,hl			;14c0   ; HL x 2, y quedan 3
	add hl,hl			;14c1   ; HL x 2, y quedan 2
	add hl,hl			;14c2   ; HL x 2, y quedan 1
	add hl,hl			;14c3   ; HL x 2, y ya esta
	pop bc			;14c4   ; BC, con lo que habia en HL
	add hl,bc			;14c5   ; HL + BC
	ld bc,0323bh		;14c6
	add hl,bc			;14c9   ; HL + nueve rumbos por cuatro medios pasos
	ld b,d			;14ca
	ld c,e			;14cb
	ex de,hl			;14cc   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;14cd   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;14d0   ; HL pasa a DE: de la linea B y la columna C a su byte
	di			;14d1   ; sin interrupciones mientras: la pila, mientras se copia con ella
	ld (0157bh),sp		;14d2   ; guarda la pila, mientras se copia con ella
	ld sp,hl			;14d6
	ex de,hl			;14d7   ; HL pasa a DE: la pila, mientras se copia con ella
	ld b,018h		;14d8   ; 24 vueltas
pinta_un_ciclista_1:
	pop de			;14da   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;14db   ; lee el byte que toca
	and e			;14dc
	or d			;14dd
	ld (hl),a			;14de   ; lo guarda donde apunta HL
	inc hl			;14df   ; HL al byte siguiente, que es el que toca
	pop de			;14e0   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;14e1   ; lee el byte que toca
	and e			;14e2
	or d			;14e3
	ld (hl),a			;14e4   ; lo guarda donde apunta HL
	inc hl			;14e5   ; HL al byte siguiente, que es el que toca
	pop de			;14e6   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;14e7   ; lee el byte que toca
	and e			;14e8
	or d			;14e9
	ld (hl),a			;14ea   ; lo guarda donde apunta HL
	inc hl			;14eb   ; HL al byte siguiente, para la proxima
	ld a,019h		;14ec   ; 0x19 menos L
	add a,l			;14ee   ; HL + A, sin tocar otros registros
	ld l,a			;14ef   ; L, ya sumado
	adc a,h			;14f0   ; el acarreo pasa a H
	sub l			;14f1   ; sin contar L dos veces
	ld h,a			;14f2   ; H, ya sumado: HL listo
	djnz pinta_un_ciclista_1		;14f3   ; repite desde 0x14DA, 24 vueltas
	ld sp,(0157bh)		;14f5   ; la pila, mientras se copia con ella
	ret			;14f9   ; fin de pinta_un_ciclista
pinta_un_ciclista_del_reves:		; El mismo dibujo, de abajo arriba
	res 7,b		;14fa   ; quita el bit 7 de B
	ld a,b			;14fc
	ld h,a			;14fd
	ld l,000h		;14fe
	srl h		;1500   ; H: entre 2
	rr l		;1502   ; L: a la derecha, con el acarreo
	push hl			;1504   ; guarda HL, que saldra en BC
	ld l,a			;1505
	ld h,000h		;1506   ; H a cero, para multiplicar solo L
	add hl,hl			;1508   ; HL x 2, y quedan 3
	add hl,hl			;1509   ; HL x 2, y quedan 2
	add hl,hl			;150a   ; HL x 2, y quedan 1
	add hl,hl			;150b   ; HL x 2, y ya esta
	pop bc			;150c   ; BC, con lo que habia en HL
	add hl,bc			;150d   ; HL + BC
	ld bc,0323bh		;150e
	add hl,bc			;1511   ; HL + nueve rumbos por cuatro medios pasos
	ld a,d			;1512
	add a,018h		;1513   ; A + 0x18
	ld b,a			;1515
	ld c,e			;1516
	ex de,hl			;1517   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;1518   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;151b   ; HL pasa a DE: de la linea B y la columna C a su byte
	di			;151c   ; sin interrupciones mientras: la pila, mientras se copia con ella
	ld (0157bh),sp		;151d   ; guarda la pila, mientras se copia con ella
	ld sp,hl			;1521
	ex de,hl			;1522   ; HL pasa a DE: la pila, mientras se copia con ella
	ld b,018h		;1523   ; 24 vueltas
pinta_un_ciclista_del_reves_1:
	pop de			;1525   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;1526   ; lee el byte que toca
	and e			;1527
	or d			;1528
	ld (hl),a			;1529   ; lo guarda donde apunta HL
	inc hl			;152a   ; HL al byte siguiente, que es el que toca
	pop de			;152b   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;152c   ; lee el byte que toca
	and e			;152d
	or d			;152e
	ld (hl),a			;152f   ; lo guarda donde apunta HL
	inc hl			;1530   ; HL al byte siguiente, que es el que toca
	pop de			;1531   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;1532   ; lee el byte que toca
	and e			;1533
	or d			;1534
	ld (hl),a			;1535   ; lo guarda donde apunta HL
	inc hl			;1536   ; HL al byte siguiente, para la proxima
	ld a,l			;1537
	sub 01fh		;1538   ; A - 0x1F
	ld l,a			;153a
	ld a,h			;153b
	sbc a,000h		;153c   ; A - 0, con el acarreo
	ld h,a			;153e
	djnz pinta_un_ciclista_del_reves_1		;153f   ; repite desde 0x1525, 24 vueltas
	ld sp,(0157bh)		;1541   ; la pila, mientras se copia con ella
	ret			;1545   ; fin de pinta_un_ciclista_del_reves
pinta_una_figura:		; De C bytes por B lineas, con su mascara
	push bc			;1546   ; guarda BC mientras llama a sitio_en_la_vista
	ld b,d			;1547
	ld c,e			;1548
	ex de,hl			;1549   ; HL pasa a DE, y al reves
	call sitio_en_la_vista		;154a   ; de la linea B y la columna C a su byte en la copia de la memoria, de 28 bytes por linea
	ex de,hl			;154d   ; HL pasa a DE: de la linea B y la columna C a su byte
	pop bc			;154e   ; BC otra vez, como en 0x1546
	ld a,c			;154f
	ex af,af'			;1550   ; guarda A en el otro juego
	ld a,01ch		;1551   ; 0x1C menos C
	sub c			;1553   ; 0x1C menos C - C
	exx			;1554   ; cambia al otro juego de registros: la pila, mientras se copia con ella
	ld c,a			;1555
	exx			;1556   ; vuelve a los de antes: la pila, mientras se copia con ella
	di			;1557   ; sin interrupciones mientras: la pila, mientras se copia con ella
	ld (0157bh),sp		;1558   ; guarda la pila, mientras se copia con ella
	ld sp,hl			;155c
	ex de,hl			;155d   ; HL pasa a DE: la pila, mientras se copia con ella
pinta_una_figura_1:
	ex af,af'			;155e   ; recupera el A guardado
	ld c,a			;155f
	ex af,af'			;1560   ; guarda A en el otro juego
pinta_una_figura_2:
	pop de			;1561   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;1562   ; lee el byte que toca
	and e			;1563
	or d			;1564
	ld (hl),a			;1565   ; lo guarda donde apunta HL
	inc hl			;1566   ; HL al byte siguiente, para la proxima
	dec c			;1567
	jp nz,pinta_una_figura_2		;1568   ; no: atras, a 0x1561
	exx			;156b   ; cambia al otro juego de registros
	ld a,c			;156c
	exx			;156d   ; vuelve a los de antes
	add a,l			;156e
	ld l,a			;156f
	ld a,h			;1570
	adc a,000h		;1571   ; A + 0, con el acarreo
	ld h,a			;1573
	djnz pinta_una_figura_1		;1574   ; repite desde 0x155E, B vueltas
	ld sp,(0157bh)		;1576   ; la pila, mientras se copia con ella
	ret			;157a   ; fin de pinta_una_figura

; ----------------------------------------------------------------------
; DATOS var_157B: La pila, mientras se copia con ella
;   0x157b..0x157d  (2 bytes)
DATA_var_157B:
	defb 000h,000h	; 157b

; ======================================================================
; CODIGO 0x157d..0x161e  (161 bytes)
; ======================================================================


mueve_los_relojes:		; El parcial y el total, si la carrera esta en marcha
	ld a,(01621h)		;157d   ; si los relojes estan en marcha
	and a			;1580   ; es cero? (si los relojes estan en marcha)
	ret z			;1581   ; sale de mueve_los_relojes si es cero: si los relojes estan en marcha
	ld ix,01622h		;1582   ; el reloj parcial
	ld b,090h		;1586
	ld c,0b0h		;1588
	call un_reloj		;158a   ; cincuenta cuadros, un segundo
	ld ix,0162ch		;158d   ; el reloj total
	ld b,0b0h		;1591
	ld c,000h		;1593
	call un_reloj		;1595   ; cincuenta cuadros, un segundo
	ret			;1598   ; fin de mueve_los_relojes
un_reloj:		; Cincuenta cuadros, un segundo; las cifras son letras
	push bc			;1599   ; cuadros, no centesimas: cincuenta por segundo
	ld a,(ix+000h)		;159a   ; los cuadros del segundo
	inc a			;159d   ; los cuadros del segundo + 1
	ld (ix+000h),a		;159e   ; guarda los cuadros del segundo
	cp 032h		;15a1   ; cincuenta: ha pasado un segundo
	jr nz,un_reloj_3		;15a3   ; no: adelante, a 0x15F5
	ld (ix+000h),000h		;15a5   ; los cuadros del segundo, a cero
	inc (ix+007h)		;15a9   ; los segundos en total, que nadie llega a comparar
	jr nz,un_reloj_1		;15ac   ; no: adelante, a 0x15B1: los segundos
	inc (ix+008h)		;15ae   ; los segundos en total, byte alto, uno mas
un_reloj_1:
	ld a,(ix+005h)		;15b1   ; los segundos
	inc a			;15b4   ; los segundos + 1
	ld (ix+005h),a		;15b5   ; guarda los segundos
	cp 03ah		;15b8   ; los segundos: 0x3A?
	jr c,un_reloj_2		;15ba   ; si: adelante, a 0x15ED: cifras de 8 por 16, hasta
	ld (ix+005h),030h		;15bc   ; los segundos: 0x30
	ld a,(ix+004h)		;15c0   ; las decenas de segundo
	inc a			;15c3   ; las decenas de segundo + 1
	ld (ix+004h),a		;15c4   ; guarda las decenas de segundo
	cp 036h		;15c7   ; las decenas de segundo: 0x36?
	jr c,un_reloj_2		;15c9   ; si: adelante, a 0x15ED: cifras de 8 por 16, hasta
	ld (ix+004h),030h		;15cb   ; las decenas de segundo: 0x30
	ld a,(ix+002h)		;15cf   ; los minutos
	inc a			;15d2   ; los minutos + 1
	ld (ix+002h),a		;15d3   ; guarda los minutos
	cp 03ah		;15d6   ; los minutos: 0x3A?
	jr c,un_reloj_2		;15d8   ; si: adelante, a 0x15ED: cifras de 8 por 16, hasta
	ld (ix+002h),030h		;15da   ; los minutos: 0x30
	ld a,(ix+001h)		;15de   ; las decenas de minuto
	inc a			;15e1   ; las decenas de minuto + 1
	ld (ix+001h),a		;15e2   ; guarda las decenas de minuto
	cp 036h		;15e5   ; las decenas de minuto: 0x36?
	jr c,un_reloj_2		;15e7   ; si: adelante, a 0x15ED: cifras de 8 por 16, hasta
	ld (ix+001h),030h		;15e9   ; las decenas de minuto: 0x30
un_reloj_2:
	inc ix		;15ed   ; IX al byte siguiente
	ld a,c			;15ef
	and a			;15f0   ; mira si A es cero
	call nz,escribe_en_grande		;15f1   ; cifras de 8 por 16, hasta un 0xFF
	xor a			;15f4   ; A a cero, y sin acarreo
un_reloj_3:
	pop bc			;15f5   ; BC otra vez, como en 0x1599
	bit 1,a		;15f6   ; bit 1 de A?
	ret nz			;15f8   ; sale de un_reloj si no es cero
	add a,a			;15f9   ; de doble en doble, hasta por 2
	ld e,0ffh		;15fa
un_reloj_4:
	inc e			;15fc
	sub 00ah		;15fd   ; A - 0x0A
	jr nc,un_reloj_4		;15ff   ; no: atras, a 0x15FC
	add a,00ah		;1601   ; A + 0x0A
	ld hl,01620h		;1603
	add a,0b0h		;1606   ; A + 0xB0
	ld (hl),a			;1608   ; lo guarda donde apunta HL
	dec hl			;1609   ; HL, al byte de antes
	ld a,e			;160a
	add a,030h		;160b   ; A + 0x30
	ld (hl),a			;160d   ; lo guarda donde apunta HL
	dec hl			;160e   ; HL, al byte de antes
	ex de,hl			;160f   ; HL pasa a DE, y al reves
	ld a,b			;1610
	add a,008h		;1611   ; A + 8
	ld b,a			;1613
	ld a,c			;1614
	add a,028h		;1615   ; A + 0x28
	ld c,a			;1617
	cp 028h		;1618   ; 0x28?
	call nz,escribe_un_texto		;161a   ; el color, y letras hasta la que lleva el bit 7
	ret			;161d   ; fin de un_reloj

; ----------------------------------------------------------------------
; DATOS decimas_del_reloj: Color y dos cifras; y si los relojes estan en
;   marcha
;   0x161e..0x1622  (4 bytes)
DATA_decimas_del_reloj:
	defb 004h,041h,0c2h,000h	; 161e

; ----------------------------------------------------------------------
; DATOS reloj_parcial: Cuadros, las cinco letras, un 0xFF y los segundos en
;   total
;   0x1622..0x162b  (9 bytes)
DATA_reloj_parcial:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 1622  .00:00...

; ----------------------------------------------------------------------
; DATOS suelto_162B: Un byte que nadie usa
;   0x162b..0x162c  (1 bytes)
DATA_suelto_162B:
	defb 001h	; 162b

; ----------------------------------------------------------------------
; DATOS reloj_total: Lo mismo; aqui se cargan los tiempos de las etapas de
;   antes
;   0x162c..0x1635  (9 bytes)
DATA_reloj_total:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 162c  .00:00...

; ----------------------------------------------------------------------
; DATOS hueco_1635: A cero
;   0x1635..0x1636  (1 bytes)
DATA_hueco_1635:
	defb 000h	; 1635

; ======================================================================
; CODIGO 0x1636..0x169b  (101 bytes)
; ======================================================================


deshace_la_pantalla:		; Apaga casillas al azar y luego las que queden
	exx			;1636   ; cambia al otro juego de registros
	ld d,0ffh		;1637
	exx			;1639   ; vuelve a los de antes
	ld bc,001e0h		;163a
deshace_la_pantalla_1:
	push bc			;163d   ; guarda BC, que saldra en A y banderas
deshace_la_pantalla_2:
	exx			;163e   ; cambia al otro juego de registros
	dec d			;163f
	exx			;1640   ; vuelve a los de antes
	jr nz,deshace_la_pantalla_3		;1641   ; no: adelante, a 0x1646: con el registro R
	pop af			;1643   ; A y banderas, con lo que habia en BC
	jr deshace_la_pantalla_6		;1644   ; adelante, a 0x1687: negro sobre negro
deshace_la_pantalla_3:
	ex af,af'			;1646   ; guarda A en el otro juego: con el registro R
	call al_azar		;1647   ; con el registro R
	and 01fh		;164a   ; A: solo los bits de 0x1F
	cp 017h		;164c   ; 0x17?
	jr c,deshace_la_pantalla_4		;164e   ; si: adelante, a 0x1652
	sub 008h		;1650   ; A - 8
deshace_la_pantalla_4:
	ld b,a			;1652
	add a,a			;1653   ; de doble en doble, hasta por 16
	add a,a			;1654   ; de doble en doble, hasta por 16
	add a,a			;1655   ; de doble en doble, hasta por 16
	add a,a			;1656   ; de doble en doble, hasta por 16
	ld l,a			;1657
	ld h,000h		;1658   ; H a cero, para multiplicar solo L
	add hl,hl			;165a   ; HL x 2, y ya esta
	ex de,hl			;165b   ; HL pasa a DE, y al reves
	call al_azar		;165c   ; con el registro R
	and 01fh		;165f   ; A: solo los bits de 0x1F
	cp 013h		;1661   ; 0x13?
	jr c,deshace_la_pantalla_5		;1663   ; si: adelante, a 0x1667: el que tiene ahora en la VRAM
	sub 00ch		;1665   ; A - 0x0C
deshace_la_pantalla_5:
	add a,000h		;1667   ; A + 0
	ld c,a			;1669
	call color_de_una_casilla		;166a   ; el que tiene ahora en la VRAM
	cp 011h		;166d   ; 0x11?
	jr z,deshace_la_pantalla_2		;166f   ; si: atras, a 0x163E
	ld ix,0169bh		;1671   ; 5 bytes que nadie usa
	ld (ix+000h),c		;1675   ; guarda la columna de la casilla al azar
	ld (ix+001h),b		;1678   ; guarda su linea
	call apaga_una_casilla		;167b   ; negro sobre negro
	exx			;167e   ; cambia al otro juego de registros
	inc d			;167f
	exx			;1680   ; vuelve a los de antes
	pop bc			;1681   ; saca BC, que se guardo antes de llegar aqui
	dec bc			;1682   ; BC, una vuelta menos
	ld a,b			;1683   ; queda algo en BC?
	or c			;1684   ; cero si los dos bytes de BC lo son
	jr nz,deshace_la_pantalla_1		;1685   ; no: atras, a 0x163D
deshace_la_pantalla_6:
	ld b,017h		;1687
deshace_la_pantalla_7:
	push bc			;1689   ; guarda BC mientras llama a apaga_una_casilla
	ld c,013h		;168a
deshace_la_pantalla_8:
	call apaga_una_casilla		;168c   ; negro sobre negro
	dec c			;168f
	bit 7,c		;1690   ; bit 7 de C?
	jr z,deshace_la_pantalla_8		;1692   ; no: atras, a 0x168C: negro sobre negro
	pop bc			;1694   ; BC otra vez, como en 0x1689
	dec b			;1695
	bit 7,b		;1696   ; bit 7 de B?
	jr z,deshace_la_pantalla_7		;1698   ; no: atras, a 0x1689: negro sobre negro
	ret			;169a   ; fin de deshace_la_pantalla

; ----------------------------------------------------------------------
; DATOS suelto_169B: 5 bytes que nadie usa
;   0x169b..0x16a0  (5 bytes)
DATA_suelto_169B:
	defb 008h,006h,011h,0a0h,0ffh	; 169b

; ======================================================================
; CODIGO 0x16a0..0x16e6  (70 bytes)
; ======================================================================


apaga_una_casilla:		; Negro sobre negro
	push bc			;16a0   ; guarda BC mientras llama a casilla_a_vram y llena_la_vram
	sla b		;16a1   ; B: x 2
	sla b		;16a3   ; B: x 2
	sla b		;16a5   ; B: x 2
	sla c		;16a7   ; C: x 2
	sla c		;16a9   ; C: x 2
	sla c		;16ab   ; C: x 2
	call casilla_a_vram		;16ad   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;16b0
	add a,020h		;16b1   ; A + 0x20
	ld h,a			;16b3
	ld a,011h		;16b4
	ld bc,00008h		;16b6
	call llena_la_vram		;16b9   ; BC bytes con el valor de A
	pop bc			;16bc   ; BC otra vez, como en 0x16A0
	ret			;16bd   ; fin de apaga_una_casilla
color_de_una_casilla:		; El que tiene ahora en la VRAM
	push bc			;16be   ; guarda BC mientras llama a casilla_a_vram y un_byte_de_la_vram
	sla b		;16bf   ; B: x 2
	sla b		;16c1   ; B: x 2
	sla b		;16c3   ; B: x 2
	sla c		;16c5   ; C: x 2
	sla c		;16c7   ; C: x 2
	sla c		;16c9   ; C: x 2
	call casilla_a_vram		;16cb   ; de la linea B y la columna C, en puntos, a HL
	ld a,h			;16ce
	add a,020h		;16cf   ; A + 0x20
	ld h,a			;16d1
	call un_byte_de_la_vram		;16d2   ; el de HL
	pop bc			;16d5   ; BC otra vez, como en 0x16BE
	ret			;16d6   ; fin de color_de_una_casilla
al_azar:		; Con el registro R
	push hl			;16d7   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	ld hl,(016e6h)		;16d8   ; la semilla del azar
	ld a,r		;16db   ; un numero al azar: el registro R
	rrca			;16dd   ; un numero al azar: gira a la derecha
	adc a,l			;16de   ; un numero al azar + la semilla del azar, byte bajo
	xor (hl)			;16df   ; un numero al azar + la semilla del, comparado, bit a bit, con la semilla del azar
	ld l,a			;16e0   ; un numero al azar + la semilla del azar, byte bajo, a L
	ld (016e6h),hl		;16e1   ; guarda la semilla del azar
	pop hl			;16e4   ; HL otra vez, como en 0x16D7
	ret			;16e5   ; fin de al_azar

; ----------------------------------------------------------------------
; DATOS var_16E6: La semilla del azar
;   0x16e6..0x16e8  (2 bytes)
DATA_var_16E6:
	defb 000h,098h	; 16e6

; ======================================================================
; CODIGO 0x16e8..0x17b4  (204 bytes)
; ======================================================================


una_letra:		; Sus ocho puntos y su color
	push hl			;16e8   ; guarda HL, que saldra en DE
	ld de,010f1h		;16e9
	cp 041h		;16ec   ; 0x41?
	jr nc,una_letra_1		;16ee   ; no: adelante, a 0x16FA
	ld de,01381h		;16f0
	cp 020h		;16f3   ; 0x20?
	jr z,una_letra_1		;16f5   ; si: adelante, a 0x16FA
	ld de,01121h		;16f7   ; 4385: para sumarlo
una_letra_1:
	ld l,a			;16fa
	ld h,000h		;16fb   ; H a cero, para multiplicar solo L
	add hl,hl			;16fd   ; HL x 2, y quedan 2
	add hl,hl			;16fe   ; HL x 2, y quedan 1
	add hl,hl			;16ff   ; HL x 2, y ya esta
	add hl,de			;1700   ; HL + 4385
	pop de			;1701   ; DE, con lo que habia en HL
	push de			;1702   ; guarda DE, que saldra en HL
	ld bc,00008h		;1703
	call copia_a_vram		;1706   ; BC bytes de HL a DE
	exx			;1709   ; cambia al otro juego de registros
	push bc			;170a   ; guarda BC: hace falta para otra cosa
	exx			;170b   ; vuelve a los de antes
	pop bc			;170c   ; BC otra vez, como en 0x170A
	pop hl			;170d   ; HL, con lo que habia en DE
	ld a,h			;170e
	add a,020h		;170f   ; A + 0x20
	ld h,a			;1711
	ld a,c			;1712
	call color_del_msx		;1713   ; el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1716
	call llena_la_vram		;1719   ; BC bytes con el valor de A
	ret			;171c   ; fin de una_letra
escribe_un_texto:		; El color, y letras hasta la que lleva el bit 7
	call casilla_a_vram		;171d   ; de la linea B y la columna C, en puntos, a HL
	ld a,(de)			;1720   ; lee el byte que toca
	exx			;1721   ; cambia al otro juego de registros
	ld c,a			;1722
	exx			;1723   ; vuelve a los de antes
	inc de			;1724   ; DE al byte siguiente, que es el que toca
escribe_un_texto_1:
	ld a,(de)			;1725   ; lee el byte que toca
	res 7,a		;1726   ; quita el bit 7 de A
	push hl			;1728   ; guarda HL mientras llama a una_letra
	push de			;1729   ; guarda DE mientras llama a una_letra
	call una_letra		;172a   ; sus ocho puntos y su color
	pop de			;172d   ; DE otra vez, como en 0x1729
	pop hl			;172e   ; HL otra vez, como en 0x1728
	ld bc,00040h		;172f   ; 64: para sumarlo
	ld a,h			;1732
	or 007h		;1733   ; A, con los bits de 7 puestos
	add hl,bc			;1735   ; HL + 64
	cp h			;1736   ; A, contra 64, byte alto
	jr nc,escribe_un_texto_2		;1737   ; no: adelante, a 0x1744
	res 6,l		;1739   ; quita el bit 6 de 64, byte bajo
	res 7,l		;173b   ; quita el bit 7 de 64, byte bajo
	and 018h		;173d   ; A: solo los bits de 0x18
	ld h,a			;173f
	ld a,008h		;1740
	add a,l			;1742
	ld l,a			;1743
escribe_un_texto_2:
	ld a,(de)			;1744   ; lee el byte que toca
	inc de			;1745   ; DE al byte siguiente, para la proxima
	bit 7,a		;1746   ; bit 7 de A?
	jr z,escribe_un_texto_1		;1748   ; no: atras, a 0x1725: sus ocho puntos y su color
	ret			;174a   ; fin de escribe_un_texto
escribe_los_textos:		; Columna, linea y texto, hasta un 0xFF
	ld a,(ix+000h)		;174b   ; la columna del texto, o el final
	cp 0ffh		;174e   ; es 0xFF? (la columna del texto, o el final)
	ret z			;1750   ; sale de escribe_los_textos si es igual (la columna del texto, o el final)
	add a,a			;1751   ; x 8: la columna del texto, o el final
	add a,a			;1752   ; x 8: la columna del texto, o el final
	add a,a			;1753   ; x 8: la columna del texto, o el final
	ld c,a			;1754   ; sigue la cuenta del sitio en la tabla
	ld a,(ix+001h)		;1755   ; la linea del texto
	add a,a			;1758   ; x 8: la linea del texto
	add a,a			;1759   ; x 8: la linea del texto
	add a,a			;175a   ; x 8: la linea del texto
	ld b,a			;175b   ; sigue la cuenta del sitio en la tabla
	push ix		;175c   ; IX pasa a DE
	pop de			;175e   ; y ya esta en DE
	inc de			;175f   ; DE al byte siguiente, para la proxima
	inc de			;1760   ; DE al byte siguiente, para la proxima
	call escribe_un_texto		;1761   ; el color, y letras hasta la que lleva el bit 7
	push de			;1764   ; DE pasa a IX
	pop ix		;1765   ; y ya esta en IX
	jr escribe_los_textos		;1767   ; columna, linea y texto, hasta un 0xFF
colores_de_un_dibujo:		; Los del Spectrum, pasados a los del MSX
	push bc			;1769   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	push de			;176a   ; guarda DE mientras llama a color_del_msx y llena_la_vram
colores_de_un_dibujo_1:
	push bc			;176b   ; guarda BC mientras llama a color_del_msx y llena_la_vram
	ld a,(hl)			;176c   ; lee el byte que toca: el color del Spectrum que hay en A
	call color_del_msx		;176d   ; el color del Spectrum que hay en A, traducido
	ex de,hl			;1770   ; HL pasa a DE: el color del Spectrum que hay en A, traducido
	ld bc,00008h		;1771
	call llena_la_vram		;1774   ; BC bytes con el valor de A
	ld bc,00040h		;1777   ; 64: para sumarlo
	add hl,bc			;177a   ; HL + 64
	ex de,hl			;177b   ; HL pasa a DE, y al reves
	inc hl			;177c   ; HL al byte siguiente, para la proxima
	pop bc			;177d   ; BC otra vez, como en 0x176B
	dec c			;177e
	jp nz,colores_de_un_dibujo_1		;177f   ; no: atras, a 0x176B: el color del Spectrum que hay en A
	pop de			;1782   ; DE otra vez, como en 0x176A
	ld bc,00007h		;1783   ; 7: para sumarlo
	ex de,hl			;1786   ; HL pasa a DE, y al reves
	add hl,bc			;1787   ; HL + 7
	call ensenia_si_toca_2		;1788   ; atras, a 0x115F
	ex de,hl			;178b   ; HL pasa a DE, y al reves
	pop bc			;178c   ; BC otra vez, como en 0x1769
	djnz colores_de_un_dibujo		;178d   ; repite desde 0x1769, B vueltas: el color del Spectrum que hay en A
	ret			;178f   ; fin de colores_de_un_dibujo
prepara_la_pantalla:		; SCREEN 2, con la VRAM limpia
	call manda_los_registros		;1790   ; los ocho del VDP
	call borra_los_puntos		;1793   ; los 16 KB
	call llena_los_nombres		;1796   ; por columnas de ocho casillas
	ld b,0f1h		;1799
	call llena_los_colores		;179b   ; todos con el valor de B
	jp enciende_la_pantalla		;179e   ; el registro 1
manda_los_registros:		; Los ocho del VDP
	ld c,099h		;17a1
	ld hl,017b4h		;17a3   ; los ocho registros
	ld b,008h		;17a6
manda_los_registros_1:
	outi		;17a8
	ld a,b			;17aa
	or 080h		;17ab   ; A, con los bits de 0x80 puestos
	out (c),a		;17ad
	and 07fh		;17af   ; A: solo los bits de 0x7F
	jr nz,manda_los_registros_1		;17b1   ; no: atras, a 0x17A8
	ret			;17b3   ; fin de manda_los_registros

; ----------------------------------------------------------------------
; DATOS valores_del_vdp: Los ocho registros
;   0x17b4..0x17bc  (8 bytes)
DATA_valores_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 17b4  ..6.....

; ======================================================================
; CODIGO 0x17bc..0x1833  (119 bytes)
; ======================================================================


borra_los_puntos:		; Los 16 KB
	ld hl,00000h		;17bc
	ld de,04000h		;17bf
	ld b,000h		;17c2   ; 0 vueltas
	jr llena_los_colores_1		;17c4   ; adelante, a 0x17CC: HL, la direccion de la VRAM
llena_los_colores:		; Todos con el valor de B
	ld hl,02000h		;17c6
	ld de,01800h		;17c9
llena_los_colores_1:
	call apunta_para_escribir		;17cc   ; HL, la direccion de la VRAM
	ld c,098h		;17cf
llena_los_colores_2:
	out (c),b		;17d1
	dec de			;17d3   ; DE, una vuelta menos
	ld a,d			;17d4   ; queda algo en DE?
	or e			;17d5   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;17d6   ; no: atras, a 0x17D1
	ret			;17d8   ; fin de llena_los_colores
llena_los_nombres:		; Por columnas de ocho casillas: asi un dibujo se manda seguido de arriba abajo
	ld hl,01800h		;17d9
	call apunta_para_escribir		;17dc   ; HL, la direccion de la VRAM
	ld a,098h		;17df
	ld b,003h		;17e1   ; 3 vueltas
llena_los_nombres_1:
	xor a			;17e3   ; A a cero, y sin acarreo
llena_los_nombres_2:
	out (c),a		;17e4
	add a,008h		;17e6   ; A + 8
	jr nc,llena_los_nombres_2		;17e8   ; no: atras, a 0x17E4
	inc a			;17ea
	cp 008h		;17eb   ; 8?
	jr nz,llena_los_nombres_2		;17ed   ; no: atras, a 0x17E4
	djnz llena_los_nombres_1		;17ef   ; repite desde 0x17E3, 3 vueltas
	ret			;17f1   ; fin de llena_los_nombres
enciende_la_pantalla:		; El registro 1
	ld c,099h		;17f2
	ld b,0e2h		;17f4
	out (c),b		;17f6
	ld b,081h		;17f8
	out (c),b		;17fa
	ret			;17fc   ; fin de enciende_la_pantalla
llena_la_vram:		; BC bytes con el valor de A
	di			;17fd   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;17fe   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;17ff   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;1802   ; recupera el A guardado: a la VRAM
	out (098h),a		;1803   ; a la VRAM
	ex af,af'			;1805   ; guarda A en el otro juego
	dec bc			;1806   ; BC, una vuelta menos
	ld a,b			;1807   ; queda algo en BC?
	or c			;1808   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;1809   ; no: atras, a 0x1802: a la VRAM
	ei			;180b   ; vuelven las interrupciones, y con ellas los relojes
	ret			;180c   ; fin de llena_la_vram
un_byte_a_vram:		; A, en HL
	di			;180d   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;180e   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;180f   ; HL, la direccion de la VRAM
	ex af,af'			;1812   ; recupera el A guardado: a la VRAM
	out (098h),a		;1813   ; a la VRAM
	ei			;1815   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1816   ; fin de un_byte_a_vram
un_byte_de_la_vram:		; El de HL
	di			;1817   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex af,af'			;1818   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_leer		;1819   ; HL, la direccion de la VRAM
	ex af,af'			;181c   ; recupera el A guardado: a la VRAM
	in a,(098h)		;181d   ; a la VRAM
	ei			;181f   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1820   ; fin de un_byte_de_la_vram
copia_a_vram:		; BC bytes de HL a DE
	di			;1821   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ex de,hl			;1822   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;1823   ; HL, la direccion de la VRAM
	ex de,hl			;1826   ; HL pasa a DE: HL, la direccion de la VRAM
copia_a_vram_1:
	ld a,(hl)			;1827   ; lee el byte que toca: a la VRAM
	out (098h),a		;1828   ; a la VRAM
	inc hl			;182a   ; HL al byte siguiente, para la proxima
	dec bc			;182b   ; BC, una vuelta menos
	ld a,b			;182c   ; queda algo en BC?
	or c			;182d   ; cero si los dos bytes de BC lo son
	jp nz,copia_a_vram_1		;182e   ; no: atras, a 0x1827: a la VRAM
	ei			;1831   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1832   ; fin de copia_a_vram

; ----------------------------------------------------------------------
; DATOS resto_1833: Trozo sin uso: copiar a la VRAM
;   0x1833..0x1844  (17 bytes)
DATA_resto_1833:
	defb 0f3h,0ebh,0cdh,044h,018h,0ebh,07eh,0d3h,098h,023h,00bh,078h,0b1h,0c2h,039h,018h	; 1833  ...D..~..#.x..9.
	defb 0c9h	; 1843

; ======================================================================
; CODIGO 0x1844..0x185c  (24 bytes)
; ======================================================================


apunta_para_escribir:		; HL, la direccion de la VRAM
	ld a,l			;1844
	out (099h),a		;1845   ; al VDP
	ld a,h			;1847
	and 03fh		;1848   ; solo 14 bits de direccion
	or 040h		;184a   ; bit 6: es para escribir
	out (099h),a		;184c   ; al VDP
	ex (sp),hl			;184e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;184f   ; tiempo muerto: el VDP no va mas deprisa
	ret			;1850   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	ld a,l			;1851
	out (099h),a		;1852   ; al VDP
	ld a,h			;1854
	and 03fh		;1855   ; solo 14 bits de direccion
	out (099h),a		;1857   ; al VDP
	ex (sp),hl			;1859   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;185a   ; tiempo muerto: el VDP no va mas deprisa
	ret			;185b   ; fin de apunta_para_leer

; ----------------------------------------------------------------------
; DATOS resto_185C: Trozo sin uso: apuntar a la VRAM
;   0x185c..0x1869  (13 bytes)
DATA_resto_185C:
	defb 07bh,0d3h,099h,07ah,0e6h,03fh,0f6h,040h,0d3h,099h,0e3h,0e3h,0c9h	; 185c  {..z.?.@.....

; ======================================================================
; CODIGO 0x1869..0x1872  (9 bytes)
; ======================================================================


color_del_msx:		; El color del Spectrum que hay en A, traducido
	push hl			;1869   ; guarda HL: hace falta para otra cosa (el byte de color del MSX para cada uno)
	ld hl,01900h		;186a   ; el byte de color del MSX para cada uno de los 128 del Spectrum
	add a,l			;186d   ; A + el byte de color del MSX para cada uno
	ld l,a			;186e
	ld a,(hl)			;186f   ; lee el byte que toca
	pop hl			;1870   ; HL otra vez, como en 0x1869
	ret			;1871   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS resto_1872: Trozo sin uso: es del menu, que se cargaba en este mismo
;   sitio
;   0x1872..0x1900  (142 bytes)
DATA_resto_1872:
	defb 010h,021h,0f7h,019h,087h,087h,087h,087h,085h,06fh,08ch,095h,067h,011h,065h,019h	; 1872  .!.......o..g.e.
	defb 001h,010h,000h,0edh,0b0h,03ah,00eh,010h,021h,017h,01ah,087h,087h,087h,087h,085h	; 1882  .....:..!.......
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
	defb 0cdh,06dh,011h,0ebh,079h,0e6h,007h,021h,093h,019h,085h,06fh,07ch,0ceh,000h,067h	; 1980  .m..y..!...o|..g
	defb 07eh,0ebh,0c9h,080h,040h,020h,010h,008h,004h,002h,001h	; 1990  ~...@ .....

; ======================================================================
; CODIGO 0x199b..0x1a26  (139 bytes)
; ======================================================================


gasta_energia:		; Segun la velocidad y si va por fuera; a cero, frena
	ld a,(01d55h)		;199b   ; la velocidad del corredor
	and 030h		;199e   ; la velocidad va de 0 a 0x3C: cuatro franjas
	rrca			;19a0   ; los bits bajos, arriba: la velocidad va de 0 a 0x3C: cuatro franjas
	rrca			;19a1   ; los bits bajos, arriba: la velocidad va de 0 a 0x3C: cuatro franjas
	ld b,a			;19a2   ; la velocidad del corredor, a B
	ld a,(02010h)		;19a3   ; si va por fuera de la carretera
	and 001h		;19a6   ; por fuera, la segunda columna de la tabla
	add a,a			;19a8   ; x 2: por fuera, la segunda columna de la tabla
	or b			;19a9   ; si va por fuera de la + si va por, junto con la velocidad del corredor
	ld hl,01a2ch		;19aa   ; cuatro velocidades por dentro y por fuera
	add a,l			;19ad   ; HL + A, sin tocar otros registros: cuatro velocidades por dentro y por fuera
	ld l,a			;19ae   ; L, ya sumado
	adc a,h			;19af   ; el acarreo pasa a H
	sub l			;19b0   ; sin contar L dos veces
	ld h,a			;19b1   ; H, ya sumado: HL listo
	ld c,(hl)			;19b2   ; C, byte bajo: la energia
	inc hl			;19b3   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;19b4   ; B, byte alto: la energia
	ld (01a3ch),bc		;19b5
	ld hl,(01a26h)		;19b9   ; la energia
	add hl,bc			;19bc   ; la energia + BC
	bit 7,h		;19bd   ; bit 7 de la energia, byte alto?
	jr z,gasta_energia_1		;19bf   ; no: adelante, a 0x19C7: como mucho, llena
	call frena_mucho		;19c1   ; dieciseis menos, sin bajar de dieciseis
	ld hl,00000h		;19c4
gasta_energia_1:
	ld a,h			;19c7
	cp 03ch		;19c8   ; como mucho, llena
	jr c,gasta_energia_2		;19ca   ; si: adelante, a 0x19CF: la energia
	ld hl,03bffh		;19cc   ; llena del todo
gasta_energia_2:
	ld (01a26h),hl		;19cf   ; guarda la energia
	push hl			;19d2   ; guarda HL, que saldra en A y banderas
	ld hl,01a27h		;19d3   ; la energia, byte alto
	ld (01a61h),hl		;19d6   ; guarda que valor ensenia la barra
	ld b,007h		;19d9
	ld c,034h		;19db
	ld (01a65h),bc		;19dd   ; guarda sus casillas y lo que vale la ultima
	ld b,070h		;19e1
	ld c,0e0h		;19e3
	ld (01a63h),bc		;19e5   ; guarda el sitio de la barra
	call pinta_una_barra		;19e9   ; siete casillas
	ld hl,01a2bh		;19ec   ; la cuenta del parpadeo
	inc (hl)			;19ef   ; la cuenta del parpadeo + 1
	ld c,(hl)			;19f0   ; C, de la cuenta del parpadeo
	pop af			;19f1   ; A y banderas, con lo que habia en HL
	cp 00ah		;19f2   ; 0x0A?
	jr c,letrero_apagado		;19f4   ; si: parpadea si quedan menos de diez
	ld hl,01a2ah		;19f6   ; si el letrero de la energia se ve
	ld a,(hl)			;19f9   ; lee si el letrero de la energia se ve
	and a			;19fa   ; mira si A es cero
	ret z			;19fb   ; sale de gasta_energia si es cero
	ld (hl),000h		;19fc   ; 0, en si el letrero de la energia se ve
gasta_energia_3:
	ld hl,0226fh		;19fe   ; 6 casillas
	ld b,068h		;1a01
	ld c,0b0h		;1a03
	ld d,001h		;1a05
	ld e,006h		;1a07
	call ensenia_un_dibujo		;1a09   ; D filas de E casillas, de la memoria a la VRAM
	ret			;1a0c   ; fin de gasta_energia
letrero_apagado:		; Parpadea si quedan menos de diez
	xor a			;1a0d   ; A a cero, y sin acarreo
	bit 2,c		;1a0e   ; bit 2 de la cuenta del parpadeo?
	jr z,gasta_energia_3		;1a10   ; no: atras, a 0x19FE: 6 casillas
	ld hl,02217h		;1a12   ; para que parpadeen los demas
	ld b,068h		;1a15
	ld c,0b0h		;1a17
	ld d,001h		;1a19
	ld e,006h		;1a1b
	call ensenia_un_dibujo		;1a1d   ; D filas de E casillas, de la memoria a la VRAM
	ld a,001h		;1a20   ; 1, para si el letrero de la energia se ve
	ld (01a2ah),a		;1a22   ; guarda si el letrero de la energia se ve
	ret			;1a25   ; fin de letrero_apagado

; ----------------------------------------------------------------------
; DATOS variables_de_la_energia: La energia, si el letrero se ve y la cuenta
;   del parpadeo
;   0x1a26..0x1a2c  (6 bytes)
DATA_variables_de_la_energia:
	defb 000h,010h,000h,000h,000h,000h	; 1a26

; ----------------------------------------------------------------------
; DATOS gasto_por_velocidad: Cuatro velocidades por dentro y por fuera; y el
;   que toca ahora
;   0x1a2c..0x1a3e  (18 bytes)
DATA_gasto_por_velocidad:
	defb 018h,000h,00ch,000h,00ch,000h,000h,000h,0f1h,0ffh,0e2h,0ffh,0ech,0ffh,0ceh,0ffh	; 1a2c  ................
	defb 000h,000h	; 1a3c

; ======================================================================
; CODIGO 0x1a3e..0x1a61  (35 bytes)
; ======================================================================


barra_de_la_velocidad:		; Siete casillas
	xor a			;1a3e   ; A a cero, y sin acarreo
	ld hl,01d55h		;1a3f   ; la velocidad del corredor
	ld (01a61h),hl		;1a42   ; guarda que valor ensenia la barra
	ld b,007h		;1a45
	ld c,034h		;1a47
	ld (01a65h),bc		;1a49   ; guarda sus casillas y lo que vale la ultima
	ld b,060h		;1a4d
	ld c,0e0h		;1a4f
	ld (01a63h),bc		;1a51   ; guarda el sitio de la barra
	call pinta_una_barra		;1a55   ; siete casillas
	ret			;1a58   ; fin de barra_de_la_velocidad
pinta_una_barra:		; Siete casillas
	push hl			;1a59   ; guarda HL mientras llama a una_barra
	push bc			;1a5a   ; guarda BC mientras llama a una_barra
	call una_barra		;1a5b   ; de la ultima casilla a la primera
	pop bc			;1a5e   ; BC otra vez, como en 0x1A5A
	pop hl			;1a5f   ; HL otra vez, como en 0x1A59
	ret			;1a60   ; fin de pinta_una_barra

; ----------------------------------------------------------------------
; DATOS variables_de_la_barra: Que valor ensenia, donde y cuantas casillas
;   0x1a61..0x1a67  (6 bytes)
DATA_variables_de_la_barra:
	defb 000h,000h,000h,000h,000h,000h	; 1a61

; ======================================================================
; CODIGO 0x1a67..0x1ab6  (79 bytes)
; ======================================================================


una_barra:		; De la ultima casilla a la primera
	ld bc,(01a63h)		;1a67   ; el sitio de la barra
	call casilla_a_vram		;1a6b   ; de la linea B y la columna C, en puntos, a HL
	ld ix,(01a61h)		;1a6e   ; que valor ensenia la barra
	ld d,(ix+000h)		;1a72   ; el valor que ensenia
	res 0,d		;1a75   ; quita el bit 0 del valor que ensenia
	ld bc,(01a65h)		;1a77   ; sus casillas y lo que vale la ultima
una_barra_1:
	ld a,d			;1a7b   ; el valor que ensenia, a A
	sub c			;1a7c   ; el valor que ensenia - sus casillas y lo que vale la ultima
	ld e,a			;1a7d   ; el valor que ensenia - sus casillas y lo que vale, a E
	ld a,000h		;1a7e
	jr c,una_barra_2		;1a80   ; si: adelante, a 0x1A8A: una casilla, de vacia a llena en cinco pasos
	ld d,c			;1a82   ; sus casillas y lo que vale la ultima, byte bajo, a D
	ld a,e			;1a83   ; el valor que ensenia - sus casillas y lo que vale, a A
	cp 008h		;1a84   ; el valor que ensenia - sus casillas y lo que vale: 8?
	jr c,una_barra_2		;1a86   ; si: adelante, a 0x1A8A: una casilla, de vacia a llena en cinco pasos
	ld a,008h		;1a88
una_barra_2:
	srl a		;1a8a   ; A: entre 2
	call trozo_de_la_barra		;1a8c   ; una casilla, de vacia a llena en cinco pasos
	ld a,c			;1a8f
	sub 008h		;1a90   ; A - 8
	ld c,a			;1a92
	djnz una_barra_1		;1a93   ; repite desde 0x1A7B, B vueltas
	ret			;1a95   ; fin de una_barra
trozo_de_la_barra:		; Una casilla, de vacia a llena en cinco pasos
	push de			;1a96   ; guarda DE mientras llama a copia_a_vram
	push hl			;1a97   ; guarda HL mientras llama a copia_a_vram
	push bc			;1a98   ; guarda BC mientras llama a copia_a_vram
	add a,a			;1a99   ; de doble en doble, hasta por 8
	add a,a			;1a9a   ; de doble en doble, hasta por 8
	add a,a			;1a9b   ; de doble en doble, hasta por 8
	ld de,01ab6h		;1a9c   ; cinco, de vacio a lleno
	add a,e			;1a9f   ; A + cinco, de vacio a lleno, byte bajo
	ld e,a			;1aa0
	ld a,d			;1aa1
	adc a,000h		;1aa2   ; A + 0, con el acarreo
	ld d,a			;1aa4
	ld bc,00006h		;1aa5
	ex de,hl			;1aa8   ; HL pasa a DE, y al reves
	call copia_a_vram		;1aa9   ; BC bytes de HL a DE
	pop bc			;1aac   ; BC otra vez, como en 0x1A98
	pop hl			;1aad   ; HL otra vez, como en 0x1A97
	ld de,00040h		;1aae   ; 64: para restarlo
	and a			;1ab1   ; quita el acarreo antes de restar
	sbc hl,de		;1ab2   ; HL - 64: para restarlo
	pop de			;1ab4   ; DE otra vez, como en 0x1A96
	ret			;1ab5   ; fin de trozo_de_la_barra

; ----------------------------------------------------------------------
; DATOS trozos_de_las_barras: Cinco, de vacio a lleno
;   0x1ab6..0x1ade  (40 bytes)
DATA_trozos_de_las_barras:
	defb 088h,088h,088h,088h,088h,088h,088h,088h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h,0c8h	; 1ab6  ................
	defb 0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0e8h,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech	; 1ac6  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; 1ad6  ........

; ======================================================================
; CODIGO 0x1ade..0x1b06  (40 bytes)
; ======================================================================


la_pausa:		; ESPACIO empieza la etapa otra vez; las demas teclas siguen
	xor a			;1ade   ; A a cero, para si los relojes estan en marcha
	ld (01621h),a		;1adf   ; guarda si los relojes estan en marcha
	call deshace_la_pantalla		;1ae2   ; apaga casillas al azar y luego las que queden
	ld ix,01b06h		;1ae5   ; textos
	call escribe_los_textos		;1ae9   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;1aec   ; todas
	call espera_una_tecla		;1aef   ; cualquiera
	ei			;1af2   ; vuelven las interrupciones, y con ellas los relojes
	ld a,008h		;1af3
	call una_fila_del_teclado		;1af5   ; la fila A, entera
	and 001h		;1af8   ; A: solo los bits de 1
	jp z,le_toca_a_uno		;1afa   ; si: su nombre, el marcador y la carretera
	ld a,001h		;1afd   ; 1, para si los relojes estan en marcha
	ld (01621h),a		;1aff   ; guarda si los relojes estan en marcha
	xor a			;1b02   ; A a cero, para lo que se hace en cada vuelta
	jp mueve_y_pinta		;1b03   ; lo que se hace en cada vuelta

; ----------------------------------------------------------------------
; DATOS textos_de_la_pausa: Textos
;   0x1b06..0x1b50  (74 bytes)
DATA_textos_de_la_pausa:
	defb 002h,008h,004h,050h,055h,04ch,053h,041h,03ah,020h,0a0h,002h,00ah,042h,045h,053h	; 1b06  ...PULSA: ...BES
	defb 050h,041h,043h,049h,04fh,0a0h,002h,00bh,002h,050h,041h,052h,041h,020h,052h,045h	; 1b16  PACIO....PARA RE
	defb 049h,04eh,049h,043h,049h,041h,04ch,049h,05ah,041h,0d2h,002h,00dh,044h,04fh,054h	; 1b26  INICIALIZA...DOT
	defb 052h,041h,020h,054h,045h,043h,04ch,0c1h,002h,00eh,004h,050h,041h,052h,041h,020h	; 1b36  RA TECL....PARA 
	defb 043h,04fh,04eh,054h,049h,04eh,055h,041h,0d2h,0ffh	; 1b46  CONTINUA..

; ======================================================================
; CODIGO 0x1b50..0x1bbc  (108 bytes)
; ======================================================================


la_posicion:		; Cuantos rivales van por delante, mas uno
	ld ix,02f68h		;1b50   ; diecinueve, de diez bytes
	ld l,(ix+002h)		;1b54   ; la linea del rival
	ld h,(ix+003h)		;1b57   ; la linea, byte alto
	ld bc,00010h		;1b5a   ; la linea 16 del mapa es la meta
	and a			;1b5d   ; quita el acarreo antes de restar
	sbc hl,bc		;1b5e   ; HL - la linea 16 del mapa es la meta
	jr nz,la_posicion_1		;1b60   ; no: adelante, a 0x1B6D: desde aqui
	ld hl,01622h		;1b62   ; cuando el primero de los rivales pisa la meta, el reloj de ese momento
	ld de,024d5h		;1b65   ; pasa a ser el tiempo de COMPUTER: hasta entonces hay escrito 02:30
	ld bc,00009h		;1b68   ; 9 bytes
	ldir		;1b6b   ; copia el reloj parcial en: ocho
la_posicion_1:
	ld hl,(071e9h)		;1b6d   ; desde aqui, la posicion; antes, el reloj del primero
	ld bc,0000ch		;1b70   ; 12: para sumarlo
	add hl,bc			;1b73   ; la linea del corredor en el mapa + 12
	push hl			;1b74   ; guarda HL: hace falta para otra cosa (antes de esa linea la carretera)
	ld bc,0035dh		;1b75   ; antes de esa linea la carretera se dobla y no se puede saber quien va delante
	sbc hl,bc		;1b78   ; la linea del corredor en el mapa - antes de esa linea la carretera se
	pop hl			;1b7a   ; HL otra vez: la otra curva cerrada: tampoco
	ret nc			;1b7b   ; sale de la_posicion si no hay acarreo
	push hl			;1b7c   ; guarda HL: hace falta para otra cosa (la otra curva cerrada: tampoco)
	ld bc,00119h		;1b7d   ; la otra curva cerrada: tampoco
	sbc hl,bc		;1b80   ; HL - la otra curva cerrada: tampoco
	pop hl			;1b82   ; HL otra vez, como en 0x1B7C
	jr nc,la_posicion_2		;1b83   ; no: adelante, a 0x1B8D: la linea del rival
	push hl			;1b85   ; guarda HL: hace falta para otra cosa
	ld bc,000e0h		;1b86   ; 224: para restarlo
	sbc hl,bc		;1b89   ; HL - 224: para restarlo
	pop hl			;1b8b   ; HL otra vez, como en 0x1B85
	ret nc			;1b8c   ; sale de la_posicion si no hay acarreo
la_posicion_2:
	ld a,001h		;1b8d
la_posicion_3:
	ex af,af'			;1b8f   ; guarda A en el otro juego: la linea del rival
	push hl			;1b90   ; guarda HL: hace falta para otra cosa (la linea del rival)
	ld c,(ix+002h)		;1b91   ; la linea del rival
	ld b,(ix+003h)		;1b94   ; la linea, byte alto
	and a			;1b97   ; quita el acarreo antes de restar
	sbc hl,bc		;1b98   ; HL - BC
	pop hl			;1b9a   ; HL otra vez, como en 0x1B90
	jr c,la_posicion_4		;1b9b   ; si: adelante, a 0x1BAA: la cifra de la posicion
	ld bc,0000ah		;1b9d   ; 10: para sumarlo
	add ix,bc		;1ba0   ; IX, 10 mas: a lo que sigue
	ex af,af'			;1ba2   ; recupera el A guardado
	inc a			;1ba3
	cp 00ah		;1ba4   ; 0x0A?
	jr nz,la_posicion_3		;1ba6   ; no: atras, a 0x1B8F: la linea del rival
	inc a			;1ba8
	ex af,af'			;1ba9   ; guarda A en el otro juego: la cifra de la posicion
la_posicion_4:
	ex af,af'			;1baa   ; recupera el A guardado: la cifra de la posicion
	add a,030h		;1bab   ; A + 0x30
	ld ix,01bbch		;1bad   ; la cifra de la posicion
	ld (ix+000h),a		;1bb1   ; guarda la columna del rival
	ld b,0b0h		;1bb4
	ld c,0c0h		;1bb6
	call escribe_en_grande		;1bb8   ; cifras de 8 por 16, hasta un 0xFF
	ret			;1bbb   ; fin de la_posicion

; ----------------------------------------------------------------------
; DATOS var_1BBC: La cifra de la posicion
;   0x1bbc..0x1bbe  (2 bytes)
DATA_var_1BBC:
	defb 030h,0ffh	; 1bbc

; ======================================================================
; CODIGO 0x1bbe..0x1c26  (104 bytes)
; ======================================================================


prepara_la_etapa:		; La pantalla y la interrupcion
	call prepara_la_pantalla		;1bbe   ; SCREEN 2, con la VRAM limpia
	call pon_la_interrupcion		;1bc1   ; en 0x0038
	ld a,011h		;1bc4
	call valor_al_registro_7		;1bc6   ; el color del borde
desde_el_primer_jugador:		; Con los tiempos que traian
	ld a,001h		;1bc9   ; 1, para el jugador al que le toca
	ld (0100fh),a		;1bcb   ; guarda el jugador al que le toca
	ld hl,01010h		;1bce   ; los tiempos que pasan de una etapa a otra
	ld de,02750h		;1bd1   ; los tiempos de los cinco
	ld bc,0002dh		;1bd4   ; 45 bytes
	ldir		;1bd7   ; copia los tiempos que pasan de una etapa en: los tiempos de los cinco
le_toca_a_uno:		; Su nombre, el marcador y la carretera
	call dice_quien_corre		;1bd9   ; PRIMER, SEGUNDO
	ld de,01622h		;1bdc   ; el reloj parcial
	ld hl,02747h		;1bdf   ; nueve bytes
	ld bc,00009h		;1be2   ; 9 bytes
	ldir		;1be5   ; copia nueve bytes en: el reloj parcial
	call pinta_el_marcador		;1be7   ; letreros, relojes y el mapa pequenio
	call principio_de_la_carrera		;1bea   ; los rivales, las bolsas y el corredor, a su sitio
	ld a,001h		;1bed   ; 1, para si los relojes estan en marcha
	ld (01621h),a		;1bef   ; guarda si los relojes estan en marcha
vuelta_de_la_carrera:		; Los mandos; con la sexta tecla, la pausa
	ei			;1bf2   ; vuelven las interrupciones, y con ellas los relojes
	call mira_el_mando		;1bf3   ; un bit por direccion
	bit 5,a		;1bf6   ; bit 5 de A?
	jp nz,la_pausa		;1bf8   ; si: ESPACIO empieza la etapa otra vez
mueve_y_pinta:		; Lo que se hace en cada vuelta
	push af			;1bfb   ; guarda A y banderas mientras llama a pinta_la_carretera y los_de_la_salida
	call pinta_la_carretera		;1bfc   ; las casillas que se ven, en la copia de la memoria
	call los_de_la_salida		;1bff   ; los que se quedan atras al salir
	call las_bolsas_de_comida		;1c02   ; cinco por la carretera
	call mira_la_cuneta		;1c05   ; las cuatro casillas de alrededor del corredor
	call mueve_a_los_rivales		;1c08   ; cada uno sigue una lista escrita
	pop af			;1c0b   ; A y banderas otra vez: el rumbo, la velocidad y lo que avanza
	call mueve_al_corredor		;1c0c   ; el rumbo, la velocidad y lo que avanza
	call no_hace_nada		;1c0f   ; un ret
	call ensenia_la_vista		;1c12   ; las figuras, y todo a la VRAM
	call gasta_energia		;1c15   ; segun la velocidad y si va por fuera
	call barra_de_la_velocidad		;1c18   ; siete casillas
	call mapa_pequenio		;1c1b   ; los puntos del primero de los rivales y del corredor
	call la_posicion		;1c1e   ; cuantos rivales van por delante, mas uno
	call mira_la_meta		;1c21   ; al llegar arriba para los relojes y espera diez vueltas
	jr vuelta_de_la_carrera		;1c24   ; los mandos

; ----------------------------------------------------------------------
; DATOS suelto_1C26: Un byte que nadie usa
;   0x1c26..0x1c27  (1 bytes)
DATA_suelto_1C26:
	defb 0c9h	; 1c26

; ======================================================================
; CODIGO 0x1c27..0x1d54  (301 bytes)
; ======================================================================


principio_de_la_carrera:		; Los rivales, las bolsas y el corredor, a su sitio
	ld hl,03bffh		;1c27
	ld (01a26h),hl		;1c2a   ; guarda la energia
	xor a			;1c2d   ; A a cero, para la velocidad del corredor
	ld (01d55h),a		;1c2e   ; guarda la velocidad del corredor
	ld (01d54h),a		;1c31   ; guarda el rumbo del corredor
	ld (03211h),a		;1c34   ; guarda si esta vuelta va mas despacio
	ld (01a2ah),a		;1c37   ; guarda si el letrero de la energia se ve
	ld hl,00450h		;1c3a
	ld (071e6h),hl		;1c3d   ; guarda la columna del corredor en el mapa
	ld hl,00498h		;1c40
	ld (071e9h),hl		;1c43   ; guarda la linea del corredor en el mapa
	ld hl,02eaah		;1c46   ; diecinueve, de diez bytes
	ld de,02f68h		;1c49   ; diecinueve, de diez bytes
	ld bc,000beh		;1c4c   ; 190 bytes
	ldir		;1c4f   ; copia diecinueve, de diez bytes en: diecinueve, de diez bytes
	ld iy,031d3h		;1c51   ; cinco
	ld de,00005h		;1c55   ; 5: para sumarlo
	ld b,005h		;1c58   ; 5 vueltas
principio_de_la_carrera_1:
	ld (iy+004h),000h		;1c5a   ; por donde va su recorrido, a cero
	add iy,de		;1c5e   ; IY, 5 mas: a lo que sigue
	djnz principio_de_la_carrera_1		;1c60   ; repite desde 0x1C5A, 5 vueltas: por donde va su recorrido, a cero
	ld hl,020cch		;1c62   ; lo que baja cada uno en cada vuelta
	ld (0209ah),hl		;1c65   ; guarda por donde va la lista de la salida
	ld hl,020b4h		;1c68   ; doce
	ld de,0209ch		;1c6b   ; doce
	ld bc,00018h		;1c6e   ; 24 bytes
	ldir		;1c71   ; copia doce en: doce
	ret			;1c73   ; fin de principio_de_la_carrera
mueve_al_corredor:		; El rumbo, la velocidad y lo que avanza
	ld e,a			;1c74
	ld a,(02099h)		;1c75   ; si aun esta saliendo
	and a			;1c78   ; es cero? (si aun esta saliendo)
	jr nz,mueve_al_corredor_1		;1c79   ; no: adelante, a 0x1C81: los mandos de la vuelta anterior
	ld a,(01d55h)		;1c7b   ; la velocidad del corredor
	and a			;1c7e   ; es cero? (la velocidad del corredor)
	jr nz,mueve_al_corredor_2		;1c7f   ; no: adelante, a 0x1C85: los mandos de la vuelta anterior
mueve_al_corredor_1:
	res 0,e		;1c81   ; quita el bit 0 de E
	res 1,e		;1c83   ; quita el bit 1 de E
mueve_al_corredor_2:
	ld a,(01d58h)		;1c85   ; los mandos de la vuelta anterior
	and 003h		;1c88   ; los mandos de la vuelta anterior: solo los bits de 3
	jr z,mueve_al_corredor_3		;1c8a   ; si: adelante, a 0x1C99: los mandos de la vuelta anterior
	ld hl,01d57h		;1c8c   ; la cuenta del giro
	ld a,(hl)			;1c8f   ; lee la cuenta del giro
	inc (hl)			;1c90   ; la cuenta del giro + 1
	and 001h		;1c91   ; la cuenta del giro: solo los bits de 1
	jr z,mueve_al_corredor_3		;1c93   ; si: adelante, a 0x1C99: los mandos de la vuelta anterior
	res 0,e		;1c95   ; quita el bit 0 de E
	res 1,e		;1c97   ; quita el bit 1 de E
mueve_al_corredor_3:
	ld a,e			;1c99
	ld (01d58h),a		;1c9a   ; guarda los mandos de la vuelta anterior
	ld hl,01d54h		;1c9d   ; el rumbo del corredor
	ld a,(0200fh)		;1ca0   ; el rumbo al que rebota
	bit 7,a		;1ca3   ; bit 7 del rumbo al que rebota?
	call z,rumbo_del_choque		;1ca5   ; el que dice la tabla
	ld a,(hl)			;1ca8   ; lee el byte que toca
	bit 0,e		;1ca9   ; bit 0 de E?
	jr z,mueve_al_corredor_4		;1cab   ; no: adelante, a 0x1CAE: dieciseis rumbos
	inc a			;1cad
mueve_al_corredor_4:
	bit 1,e		;1cae   ; bit 1 de E?
	jr z,mueve_al_corredor_5		;1cb0   ; no: adelante, a 0x1CB3: dieciseis rumbos
	dec a			;1cb2
mueve_al_corredor_5:
	and 00fh		;1cb3   ; dieciseis rumbos
	ld (hl),a			;1cb5   ; lo guarda donde apunta HL: dieciseis rumbos
	ld d,a			;1cb6
	ld hl,01d55h		;1cb7   ; la velocidad del corredor
	ld a,(hl)			;1cba   ; lee la velocidad del corredor
	and 0fch		;1cbb   ; la velocidad va de cuatro en cuatro
	bit 2,e		;1cbd   ; bit 2 de E?
	jr z,mueve_al_corredor_6		;1cbf   ; no: adelante, a 0x1CC8: ya va a tope
	and a			;1cc1   ; es cero? (la velocidad va de cuatro en cuatro)
	jr z,mueve_al_corredor_6		;1cc2   ; si: adelante, a 0x1CC8: ya va a tope
	dec a			;1cc4
	dec a			;1cc5
	dec a			;1cc6
	dec a			;1cc7
mueve_al_corredor_6:
	bit 3,e		;1cc8   ; bit 3 de E?
	jr z,mueve_al_corredor_7		;1cca   ; no: adelante, a 0x1CD4: el rumbo del corredor
	cp 03ch		;1ccc   ; ya va a tope
	jr z,mueve_al_corredor_7		;1cce   ; si: adelante, a 0x1CD4: el rumbo del corredor
	inc a			;1cd0
	inc a			;1cd1
	inc a			;1cd2
	inc a			;1cd3
mueve_al_corredor_7:
	ld (hl),a			;1cd4   ; lo guarda en la velocidad del corredor
	ld b,a			;1cd5
	ld c,000h		;1cd6
	ld a,(01d54h)		;1cd8   ; el rumbo del corredor
	and 001h		;1cdb   ; con un rumbo impar solo se avanza una vuelta de cada dos, pero el paso es el doble
	ld hl,03210h		;1cdd   ; la cuenta para ir a medio paso
	jr z,mueve_al_corredor_8		;1ce0   ; si: adelante, a 0x1CEC: si esta vuelta va mas despacio
	ld a,(hl)			;1ce2   ; lee la cuenta para ir a medio paso
	inc a			;1ce3   ; la cuenta para ir a medio paso + 1
	bit 0,a		;1ce4   ; bit 0 de la cuenta para ir a medio paso?
	jr nz,mueve_al_corredor_8		;1ce6   ; si: adelante, a 0x1CEC: si esta vuelta va mas despacio
	ld b,000h		;1ce8
	ld c,001h		;1cea
mueve_al_corredor_8:
	ld (hl),a			;1cec   ; lo guarda en la cuenta para ir a medio paso
	ld a,c			;1ced
	ld (03211h),a		;1cee   ; guarda si esta vuelta va mas despacio
	ld a,b			;1cf1
	and 030h		;1cf2   ; la franja de velocidad
	or d			;1cf4
	add a,a			;1cf5   ; dos bytes por etapa
	ld hl,01d59h		;1cf6   ; lo que avanza por rumbo, a cuatro velocidades
	add a,l			;1cf9   ; HL + A, sin tocar otros registros: lo que avanza por rumbo, a cuatro velocidades
	ld l,a			;1cfa   ; L, ya sumado
	adc a,h			;1cfb   ; el acarreo pasa a H
	sub l			;1cfc   ; sin contar L dos veces
	ld h,a			;1cfd   ; H, ya sumado: HL listo
	push hl			;1cfe   ; HL pasa a IX
	pop ix		;1cff   ; y ya esta en IX
	ld l,(ix+000h)		;1d01   ; lo que avanza de lado
	ld h,000h		;1d04   ; H a cero, para multiplicar solo L
	ld b,h			;1d06   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1d07   ; bit 7 de lo que avanza de lado?
	jr z,mueve_al_corredor_9		;1d09   ; no: adelante, a 0x1D0E: la columna del corredor en el mapa
	ld h,0ffh		;1d0b
	ld b,h			;1d0d
mueve_al_corredor_9:
	add hl,hl			;1d0e   ; HL x 2, y quedan 2
	add hl,hl			;1d0f   ; HL x 2, y quedan 1
	add hl,hl			;1d10   ; HL x 2, y ya esta
	ex de,hl			;1d11   ; HL pasa a DE, y al reves
	ld hl,(071e5h)		;1d12   ; la columna del corredor en el mapa, con decimales
	ld a,(071e7h)		;1d15   ; la columna, byte alto
	add hl,de			;1d18   ; la columna del corredor en el mapa + DE
	adc a,b			;1d19   ; la columna, byte alto + B
	ld (071e5h),hl		;1d1a   ; guarda la columna del corredor en el mapa, con decimales
	ld (071e7h),a		;1d1d   ; guarda la columna, byte alto
	ld l,(ix+001h)		;1d20   ; lo que avanza de arriba abajo
	ld h,000h		;1d23   ; H a cero, para multiplicar solo L
	ld b,h			;1d25   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;1d26   ; bit 7 de lo que avanza de arriba abajo?
	jr z,mueve_al_corredor_10		;1d28   ; no: adelante, a 0x1D2D: la linea del corredor en el mapa
	ld h,0ffh		;1d2a
	ld b,h			;1d2c
mueve_al_corredor_10:
	add hl,hl			;1d2d   ; HL x 2, y quedan 2
	add hl,hl			;1d2e   ; HL x 2, y quedan 1
	add hl,hl			;1d2f   ; HL x 2, y ya esta
	ex de,hl			;1d30   ; HL pasa a DE, y al reves
	ld hl,(071e8h)		;1d31   ; la linea del corredor en el mapa, con decimales
	ld a,(071eah)		;1d34   ; la linea, byte alto
	add hl,de			;1d37   ; la linea del corredor en el mapa + DE
	adc a,b			;1d38   ; la linea, byte alto + B
	ld (071e8h),hl		;1d39   ; guarda la linea del corredor en el mapa, con decimales
	ld (071eah),a		;1d3c   ; guarda la linea, byte alto
	ld a,(01d54h)		;1d3f   ; el rumbo del corredor
	ld hl,01e39h		;1d42   ; con el bit 7, del reves
	add a,l			;1d45   ; HL + A, sin tocar otros registros: con el bit 7, del reves
	ld l,a			;1d46   ; L, ya sumado
	adc a,h			;1d47   ; el acarreo pasa a H
	sub l			;1d48   ; sin contar L dos veces
	ld h,a			;1d49   ; H, ya sumado: HL listo
	ld b,(hl)			;1d4a
	ld d,060h		;1d4b
	ld e,048h		;1d4d
	call apunta_una_figura		;1d4f   ; B, que figura
	ei			;1d52   ; vuelven las interrupciones, y con ellas los relojes
	ret			;1d53   ; fin de mueve_al_corredor

; ----------------------------------------------------------------------
; DATOS variables_del_corredor: El rumbo, la velocidad, y las cuentas y los
;   mandos del giro
;   0x1d54..0x1d59  (5 bytes)
DATA_variables_del_corredor:
	defb 000h,000h,000h,000h,000h	; 1d54

; ----------------------------------------------------------------------
; DATOS pasos_del_corredor: Lo que avanza por rumbo, a cuatro velocidades
;   0x1d59..0x1dd9  (128 bytes)
DATA_pasos_del_corredor:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d59  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1d69  ................
	defb 000h,0f8h,008h,0f0h,008h,0f8h,010h,0f8h,008h,000h,010h,008h,008h,008h,008h,010h	; 1d79  ................
	defb 000h,008h,0f8h,010h,0f8h,008h,0f0h,008h,0f8h,000h,0f0h,0f0h,0f8h,0f8h,0f8h,0f0h	; 1d89  ................
	defb 000h,0f0h,010h,0e0h,010h,0f0h,020h,0f0h,010h,000h,020h,010h,010h,010h,010h,020h	; 1d99  ...... ... .... 
	defb 000h,010h,0f0h,020h,0f0h,010h,0e0h,010h,0f0h,000h,0e0h,0e0h,0f0h,0f0h,0f0h,0e0h	; 1da9  ... ............
	defb 000h,0e0h,020h,0c0h,020h,0e0h,040h,0e0h,020h,000h,040h,020h,020h,020h,020h,040h	; 1db9  .. . .@. .@    @
	defb 000h,020h,0e0h,040h,0e0h,020h,0c0h,020h,0e0h,000h,0c0h,0c0h,0e0h,0e0h,0e0h,0c0h	; 1dc9  . .@. . ........

; ----------------------------------------------------------------------
; DATOS pasos_de_los_rivales: Lo que avanzan por rumbo, a tres velocidades
;   0x1dd9..0x1e39  (96 bytes)
DATA_pasos_de_los_rivales:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1dd9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1de9  ................
	defb 000h,0e8h,00ch,0e8h,018h,0e8h,018h,0f4h,018h,000h,018h,00ch,018h,018h,00ch,018h	; 1df9  ................
	defb 000h,018h,0f4h,018h,0e8h,018h,0e8h,00ch,0e8h,000h,0e8h,0f4h,0e8h,0e8h,0f4h,0e8h	; 1e09  ................
	defb 000h,0e0h,010h,0e0h,020h,0e0h,020h,0f0h,020h,000h,020h,010h,020h,020h,010h,020h	; 1e19  .... . . . .  . 
	defb 000h,020h,0f0h,020h,0e0h,020h,0e0h,010h,0e0h,000h,0e0h,0f0h,0e0h,0e0h,0f0h,0e0h	; 1e29  . . . ..........

; ----------------------------------------------------------------------
; DATOS figura_de_cada_rumbo: Con el bit 7, del reves
;   0x1e39..0x1e49  (16 bytes)
DATA_figura_de_cada_rumbo:
	defb 000h,001h,002h,003h,004h,083h,082h,081h,080h,085h,086h,087h,008h,007h,006h,005h	; 1e39  ................

; ======================================================================
; CODIGO 0x1e49..0x1ead  (100 bytes)
; ======================================================================


apunta_una_figura:		; B, que figura; E y D, donde
	ld hl,01eaeh		;1e49   ; cuantas figuras hay apuntadas
	ld a,(hl)			;1e4c   ; lee cuantas figuras hay apuntadas
	inc (hl)			;1e4d   ; cuantas figuras hay apuntadas + 1
	add a,a			;1e4e   ; x 4: cuantas figuras hay apuntadas
	add a,a			;1e4f   ; dos bytes por etapa
	ld hl,01eafh		;1e50   ; figura, columna, linea y un byte sin usar
	add a,l			;1e53   ; HL + A, sin tocar otros registros: figura, columna, linea y un byte sin usar
	ld l,a			;1e54   ; L, ya sumado
	adc a,h			;1e55   ; el acarreo pasa a H
	sub l			;1e56   ; sin contar L dos veces
	ld h,a			;1e57   ; H, ya sumado: HL listo
	ld (hl),b			;1e58
	inc hl			;1e59   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;1e5a
	inc hl			;1e5b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;1e5c
	ret			;1e5d   ; fin de apunta_una_figura
pinta_las_figuras:		; Las apuntadas en esta vuelta
	ld hl,01eaeh		;1e5e   ; cuantas figuras hay apuntadas
	ld a,(hl)			;1e61   ; lee cuantas figuras hay apuntadas
	and a			;1e62   ; mira si A es cero
	ret z			;1e63   ; sale de pinta_las_figuras si es cero
	ld (hl),000h		;1e64   ; 0, en cuantas figuras hay apuntadas
	di			;1e66   ; sin interrupciones mientras: figura, columna, linea y un byte sin usar
	ld hl,01eafh		;1e67   ; figura, columna, linea y un byte sin usar
pinta_las_figuras_1:
	push af			;1e6a   ; guarda A y banderas mientras llama a pinta_un_ciclista_del_reves y pinta_un_ciclista
	ld b,(hl)			;1e6b   ; B, de figura, columna, linea y un byte sin usar
	inc hl			;1e6c   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	ld e,(hl)			;1e6d   ; E, de figura, columna, linea y un byte sin usar
	inc hl			;1e6e   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	ld a,(hl)			;1e6f   ; lee figura, columna, linea y un byte sin usar
	inc hl			;1e70   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	inc hl			;1e71   ; HL al byte siguiente de figura, columna, linea y un byte sin usar
	cp 0a8h		;1e72   ; figura, columna, linea y un byte sin usar: 0xA8?
	jr nc,pinta_las_figuras_4		;1e74   ; no: adelante, a 0x1E95: cuantas vueltas se pinta ese ciclista
	ld d,a			;1e76   ; figura, columna, linea y un byte sin usar, a D
	ld a,e			;1e77   ; figura, columna, linea y un byte sin usar, a A
	cp 0b8h		;1e78   ; figura, columna, linea y un byte sin usar: 0xB8?
	jr nc,pinta_las_figuras_4		;1e7a   ; no: adelante, a 0x1E95: cuantas vueltas se pinta ese ciclista
	ld c,b			;1e7c   ; figura, columna, linea y un byte sin usar, a C
	sla b		;1e7d   ; figura, columna, linea y un byte sin usar: x 2
	sla b		;1e7f   ; figura, columna, linea y un byte sin usar: x 2
	ld a,e			;1e81   ; figura, columna, linea y un byte sin usar, a A
	and 006h		;1e82   ; figura, columna, linea y un byte sin usar: solo los bits de 6
	rrca			;1e84   ; figura, columna, linea y un byte sin usar: gira a la derecha
	or b			;1e85   ; figura, junto con figura
	ld b,a			;1e86   ; figura, columna, linea y un byte sin usar, a B
	push hl			;1e87   ; guarda HL mientras llama a pinta_un_ciclista_del_reves y pinta_un_ciclista
	bit 7,c		;1e88   ; bit 7 de figura, columna, linea y un byte sin usar?
	jr z,pinta_las_figuras_2		;1e8a   ; no: adelante, a 0x1E91: 24 por 24 puntos
	call pinta_un_ciclista_del_reves		;1e8c   ; el mismo dibujo, de abajo arriba
	jr pinta_las_figuras_3		;1e8f   ; adelante, a 0x1E94: cuantas vueltas se pinta ese ciclista
pinta_las_figuras_2:
	call pinta_un_ciclista		;1e91   ; 24 por 24 puntos, con su mascara, en la copia
pinta_las_figuras_3:
	pop hl			;1e94   ; HL otra vez: cuantas vueltas se pinta ese ciclista
pinta_las_figuras_4:
	pop af			;1e95   ; A y banderas otra vez: cuantas vueltas se pinta ese ciclista
	dec a			;1e96
	jr nz,pinta_las_figuras_1		;1e97   ; no: atras, a 0x1E6A
	ld hl,0320fh		;1e99   ; cuantas vueltas se pinta ese ciclista
	ld a,(hl)			;1e9c   ; lee cuantas vueltas se pinta ese ciclista
	and a			;1e9d   ; mira si A es cero
	jr z,pinta_las_figuras_5		;1e9e   ; si: adelante, a 0x1EAC: la esquina de la vista
	dec (hl)			;1ea0   ; cuantas vueltas se pinta ese ciclista - 1
	ld hl,(0320dh)		;1ea1   ; donde va un ciclista de mas
	ld d,0a8h		;1ea4
	ld e,010h		;1ea6
	ld c,00eh		;1ea8
	ld b,020h		;1eaa
pinta_las_figuras_5:
	ret			;1eac   ; fin de pinta_las_figuras

; ----------------------------------------------------------------------
; DATOS var_1EAD: Cuantas figuras hay apuntadas
;   0x1ead..0x1eaf  (2 bytes)
DATA_var_1EAD:
	defb 0c9h,000h	; 1ead

; ----------------------------------------------------------------------
; DATOS figuras_apuntadas: Figura, columna, linea y un byte sin usar
;   0x1eaf..0x1eff  (80 bytes)
DATA_figuras_apuntadas:
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1eaf  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1ebf  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 1ecf  ................
	defb 004h,004h,004h,004h,004h,004h,044h,044h,044h,046h,046h,047h,047h,045h,005h,046h	; 1edf  ......DDDFFGGE.F
	defb 047h,047h,047h,047h,046h,006h,044h,004h,043h,042h,002h,047h,047h,047h,047h,047h	; 1eef  GGGGF.D.CB.GGGGG

; ======================================================================
; CODIGO 0x1eff..0x200e  (271 bytes)
; ======================================================================


pinta_debajo_de_la_rueda:		; Nueve casillas de amarillo; nadie la llama
	ld hl,(071ebh)		;1eff   ; la esquina de la vista
	ld a,l			;1f02   ; la esquina de la vista, byte bajo, a A
	and 003h		;1f03   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;1f05   ; la esquina de la vista, byte bajo, a B
	ld a,h			;1f06   ; la esquina de la vista, byte alto, a A
	and 003h		;1f07   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;1f09   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;1f0a   ; y otra vez por dos
	ld c,a			;1f0b   ; sigue la cuenta del sitio en la tabla
	add a,a			;1f0c   ; por dos: es el calculo de un sitio en una tabla
	ld e,a			;1f0d   ; sigue la cuenta del sitio en la tabla
	add a,a			;1f0e   ; por dos: es el calculo de un sitio en una tabla
	add a,c			;1f0f   ; y se le suma C, para llegar al sitio
	add a,e			;1f10   ; y se le suma E, para llegar al sitio
	add a,b			;1f11   ; y se le suma B, para llegar al sitio
	ld hl,09436h		;1f12
	add a,l			;1f15   ; HL + A, sin tocar otros registros
	ld l,a			;1f16   ; L, ya sumado
	adc a,h			;1f17   ; el acarreo pasa a H
	sub l			;1f18   ; sin contar L dos veces
	ld h,a			;1f19   ; H, ya sumado: HL listo
	ex de,hl			;1f1a   ; HL pasa a DE, y al reves
	ld hl,00159h		;1f1b   ; 0x0159: a lo que se suma
	add hl,de			;1f1e   ; 0x0159: a lo que se suma + DE
	ld a,070h		;1f1f   ; tinta negra y papel amarillo
	ld bc,0001ah		;1f21   ; 26: para sumarlo
	ld (hl),a			;1f24   ; lo guarda donde apunta HL: tinta negra y papel amarillo
	inc hl			;1f25   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;1f26   ; lo guarda donde apunta HL
	inc hl			;1f27   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;1f28   ; lo guarda donde apunta HL
	add hl,bc			;1f29   ; 0x0159: a lo que se suma + 26
	ld (hl),a			;1f2a   ; lo guarda donde apunta HL
	inc hl			;1f2b   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;1f2c   ; lo guarda donde apunta HL
	inc hl			;1f2d   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;1f2e   ; lo guarda donde apunta HL
	add hl,bc			;1f2f   ; 0x0159: a lo que se suma + 26
	ld (hl),a			;1f30   ; lo guarda donde apunta HL
	inc hl			;1f31   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;1f32   ; lo guarda donde apunta HL
	inc hl			;1f33   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;1f34   ; lo guarda donde apunta HL
	add hl,bc			;1f35   ; 0x0159: a lo que se suma + 26
	ret			;1f36   ; fin de pinta_debajo_de_la_rueda
mira_la_cuneta:		; Las cuatro casillas de alrededor del corredor
	ld hl,(071ebh)		;1f37   ; la esquina de la vista
	ld a,l			;1f3a   ; la esquina de la vista, byte bajo, a A
	and 003h		;1f3b   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;1f3d   ; la esquina de la vista, byte bajo, a B
	ld a,h			;1f3e   ; la esquina de la vista, byte alto, a A
	and 003h		;1f3f   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;1f41   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;1f42   ; y otra vez por dos
	ld c,a			;1f43   ; sigue la cuenta del sitio en la tabla
	add a,a			;1f44   ; por dos: es el calculo de un sitio en una tabla
	ld e,a			;1f45   ; sigue la cuenta del sitio en la tabla
	add a,a			;1f46   ; por dos: es el calculo de un sitio en una tabla
	add a,c			;1f47   ; y se le suma C, para llegar al sitio
	add a,e			;1f48   ; y se le suma E, para llegar al sitio
	add a,b			;1f49   ; y se le suma B, para llegar al sitio
	ld hl,09436h		;1f4a
	add a,l			;1f4d   ; HL + A, sin tocar otros registros
	ld l,a			;1f4e   ; L, ya sumado
	adc a,h			;1f4f   ; el acarreo pasa a H
	sub l			;1f50   ; sin contar L dos veces
	ld h,a			;1f51   ; H, ya sumado: HL listo
	ex de,hl			;1f52   ; HL pasa a DE, y al reves
	ld hl,0015ah		;1f53   ; 0x015A: a lo que se suma
	add hl,de			;1f56   ; 0x015A: a lo que se suma + DE
	ld (031ech),hl		;1f57   ; guarda el sitio del corredor en los colores
	xor a			;1f5a   ; A a cero, para si va por fuera de la carretera
	ld d,a			;1f5b
	ld (02010h),a		;1f5c   ; guarda si va por fuera de la carretera
	ld a,008h		;1f5f
	push hl			;1f61   ; guarda HL mientras llama a mira_una_casilla
	call mira_una_casilla		;1f62   ; si no es carretera, frena y la pinta
	ld bc,0001bh		;1f65   ; 27: para sumarlo
	add hl,bc			;1f68   ; HL + 27
	ld a,002h		;1f69
	call mira_una_casilla		;1f6b   ; si no es carretera, frena y la pinta
	inc hl			;1f6e   ; HL al byte siguiente, para la proxima
	ld a,(01d54h)		;1f6f   ; el rumbo del corredor
	and 007h		;1f72   ; el rumbo del corredor: solo los bits de 7
	jr z,mira_la_cuneta_1		;1f74   ; si: adelante, a 0x1F77: si no es carretera, frena y la pinta
	inc hl			;1f76   ; HL al byte siguiente, para la proxima
mira_la_cuneta_1:
	ld a,001h		;1f77
	call mira_una_casilla		;1f79   ; si no es carretera, frena y la pinta
	pop hl			;1f7c   ; HL otra vez: si no es carretera, frena y la pinta
	ld bc,00038h		;1f7d   ; 56: para sumarlo
	add hl,bc			;1f80   ; HL + 56
	ld a,004h		;1f81
	call mira_una_casilla		;1f83   ; si no es carretera, frena y la pinta
	ld a,d			;1f86
	ld (0200eh),a		;1f87   ; guarda lo que ha tocado en la cuneta
	and a			;1f8a   ; mira si A es cero
	call nz,frena_mucho		;1f8b   ; dieciseis menos, sin bajar de dieciseis
	cp 002h		;1f8e   ; solo ha tocado por un lado
	jr nz,mira_la_cuneta_2		;1f90   ; no: adelante, a 0x1FA0: el rumbo del corredor
	ld a,(01d54h)		;1f92   ; el rumbo del corredor
	cp 008h		;1f95   ; el rumbo del corredor: 8?
	ret c			;1f97   ; sale de mira_la_cuneta si es menor (el rumbo del corredor)
	neg		;1f98   ; el rumbo, en el espejo
	and 00fh		;1f9a   ; el rumbo del corredor: solo los bits de 0x0F
	ld (0200fh),a		;1f9c   ; guarda el rumbo al que rebota
	ret			;1f9f   ; fin de mira_la_cuneta
mira_la_cuneta_2:
	cp 001h		;1fa0   ; 1?
	jr nz,mira_la_cuneta_3		;1fa2   ; no: adelante, a 0x1FB2: el rumbo del corredor
	ld a,(01d54h)		;1fa4   ; el rumbo del corredor
	cp 008h		;1fa7   ; el rumbo del corredor: 8?
	ret nc			;1fa9   ; sale de mira_la_cuneta si es mayor o igual (el rumbo del corredor)
	neg		;1faa   ; el rumbo del corredor, con el signo cambiado
	and 00fh		;1fac   ; el rumbo del corredor: solo los bits de 0x0F
	ld (0200fh),a		;1fae   ; guarda el rumbo al que rebota
	ret			;1fb1   ; fin de mira_la_cuneta
mira_la_cuneta_3:
	add a,a			;1fb2   ; de doble en doble, hasta por 4
	add a,a			;1fb3   ; de doble en doble, hasta por 4
	ld d,a			;1fb4
	ld a,(01d54h)		;1fb5   ; el rumbo del corredor
	and 00ch		;1fb8   ; el rumbo del corredor: solo los bits de 0x0C
	rrca			;1fba   ; el rumbo del corredor: gira a la derecha
	rrca			;1fbb   ; el rumbo del corredor: gira a la derecha
	or d			;1fbc   ; el rumbo del corredor, junto con D
	ld hl,02011h		;1fbd   ; por las casillas tocadas y el cuadrante
	add a,l			;1fc0   ; HL + A, sin tocar otros registros: por las casillas tocadas y el cuadrante
	ld l,a			;1fc1   ; L, ya sumado
	adc a,h			;1fc2   ; el acarreo pasa a H
	sub l			;1fc3   ; sin contar L dos veces
	ld h,a			;1fc4   ; H, ya sumado: HL listo
	ld a,(hl)			;1fc5   ; lee el byte que toca: el rumbo al que rebota
	ld (0200fh),a		;1fc6   ; guarda el rumbo al que rebota
	ret			;1fc9   ; fin de mira_la_cuneta
rumbo_del_choque:		; El que dice la tabla
	ld (hl),a			;1fca   ; lo guarda donde apunta HL
	ld e,000h		;1fcb
	ld a,000h		;1fcd   ; 0, para un sonido que nadie toca
	ld (0114bh),a		;1fcf   ; guarda un sonido que nadie toca
	ret			;1fd2   ; fin de rumbo_del_choque
mira_una_casilla:		; Si no es carretera, frena y la pinta
	ld b,a			;1fd3
	ld a,(hl)			;1fd4   ; lee el byte que toca: tinta negra y papel blanco con brillo
	cp 078h		;1fd5   ; tinta negra y papel blanco con brillo: carretera
	ret z			;1fd7   ; sale de mira_una_casilla si es igual (tinta negra y papel blanco con brillo)
	ld a,b			;1fd8
	or d			;1fd9
	ld d,a			;1fda
	call frena_un_poco		;1fdb   ; dos menos, sin bajar de dieciseis
	ld a,001h		;1fde   ; 1, para si va por fuera de la carretera
	ld (02010h),a		;1fe0   ; guarda si va por fuera de la carretera
	ld a,003h		;1fe3   ; 3, para un sonido que nadie toca
	ld (0114bh),a		;1fe5   ; guarda un sonido que nadie toca
	ld a,038h		;1fe8   ; lo mismo sin brillo
	cp (hl)			;1fea   ; lo mismo sin brillo, contra .
	ld (hl),0c2h		;1feb
	ld a,b			;1fed
	ret nz			;1fee   ; sale de mira_una_casilla si no es cero
	ld (hl),003h		;1fef
	xor d			;1ff1
	ld d,a			;1ff2
	ret			;1ff3   ; fin de mira_una_casilla
frena_mucho:		; Dieciseis menos, sin bajar de dieciseis
	push bc			;1ff4   ; guarda BC: hace falta para otra cosa (la velocidad del corredor)
	push af			;1ff5   ; guarda A y banderas: hace falta para otra cosa (la velocidad del corredor)
	ld c,010h		;1ff6
frena_mucho_1:
	ld a,(01d55h)		;1ff8   ; la velocidad del corredor
	sub c			;1ffb   ; la velocidad del corredor - C
	cp 010h		;1ffc   ; 0x10?
	jr nc,frena_mucho_2		;1ffe   ; no: adelante, a 0x2002: la velocidad del corredor
	ld a,010h		;2000   ; 0x10, para la velocidad del corredor
frena_mucho_2:
	ld (01d55h),a		;2002   ; guarda la velocidad del corredor
	pop af			;2005   ; A y banderas otra vez, como en 0x1FF5
	pop bc			;2006   ; BC otra vez, como en 0x1FF4
	ret			;2007   ; fin de frena_mucho
frena_un_poco:		; Dos menos, sin bajar de dieciseis
	push bc			;2008   ; guarda BC: se saca mas adelante, en otra parte
	push af			;2009   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld c,002h		;200a
	jr frena_mucho_1		;200c   ; atras, a 0x1FF8: la velocidad del corredor

; ----------------------------------------------------------------------
; DATOS variables_200E: lo que ha tocado en la cuneta; el rumbo al que rebota;
;   si va por fuera de la carretera
;   0x200e..0x2011  (3 bytes)
DATA_variables_200E:
	defb 000h,000h,000h	; 200e

; ----------------------------------------------------------------------
; DATOS rumbo_tras_el_choque: Por las casillas tocadas y el cuadrante; 0xFF,
;   ninguno
;   0x2011..0x2051  (64 bytes)
DATA_rumbo_tras_el_choque:
	defb 0ffh,0ffh,0ffh,0ffh,00eh,00eh,00ah,0ffh,002h,0ffh,006h,004h,0ffh,0ffh,0ffh,0ffh	; 2011  ................
	defb 0ffh,002h,00ah,00ah,0ffh,000h,00ch,0ffh,0ffh,0ffh,004h,000h,000h,0ffh,000h,0ffh	; 2021  ................
	defb 008h,0ffh,0ffh,0ffh,00ch,008h,0ffh,0ffh,004h,0ffh,008h,008h,008h,0ffh,008h,00ah	; 2031  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,00ch,0ffh,00ch,0ffh,004h,0ffh,004h,0ffh,0ffh,0ffh,0ffh	; 2041  ................

; ======================================================================
; CODIGO 0x2051..0x2099  (72 bytes)
; ======================================================================


los_de_la_salida:		; Los que se quedan atras al salir
	xor a			;2051   ; A a cero, para si aun esta saliendo
	ld (02099h),a		;2052   ; guarda si aun esta saliendo
	ld hl,(0209ah)		;2055   ; por donde va la lista de la salida
	ld a,(hl)			;2058   ; lee por donde va la lista de la salida
	cp 0ffh		;2059   ; es 0xFF?
	ret z			;205b   ; sale de los_de_la_salida si es igual
	ld c,a			;205c   ; por donde va la lista de la salida, a C
	ld a,001h		;205d   ; 1, para si aun esta saliendo
	ld (02099h),a		;205f   ; guarda si aun esta saliendo
	inc hl			;2062   ; HL al byte siguiente de por donde va la lista de la salida
	ld (0209ah),hl		;2063   ; guarda por donde va la lista de la salida
	ld ix,0209ch		;2066   ; doce
	ld b,00ch		;206a   ; 12 vueltas
los_de_la_salida_1:
	push bc			;206c   ; guarda BC mientras llama a apunta_una_figura
	ld a,(ix+000h)		;206d   ; la linea del que se queda
	and a			;2070   ; es cero? (la linea del que se queda)
	jr z,los_de_la_salida_3		;2071   ; si: adelante, a 0x2090
	ld e,a			;2073
	ld a,r		;2074   ; un numero al azar: el registro R
	and 001h		;2076   ; un numero al azar: solo los bits de 1
	add a,c			;2078   ; un numero al azar + por donde va la lista de la salida
	ld c,a			;2079   ; un numero al azar + por donde va la lista de la, a C
	ld a,(ix+001h)		;207a   ; su columna
	sub c			;207d   ; su columna - un numero al azar + por donde va la
	ld (ix+001h),a		;207e   ; guarda su columna
	ld d,a			;2081   ; su columna - un numero al azar + por donde, a D
	cp 0c0h		;2082   ; su columna - un numero al azar + por donde: 0xC0?
	jp c,los_de_la_salida_2		;2084   ; si: adelante, a 0x208B: B, que figura
	ld (ix+000h),000h		;2087   ; la linea del que se queda, a cero
los_de_la_salida_2:
	ld b,000h		;208b
	call apunta_una_figura		;208d   ; B, que figura
los_de_la_salida_3:
	ld bc,00002h		;2090   ; 2: para sumarlo
	add ix,bc		;2093   ; IX, 2 mas: a lo que sigue
	pop bc			;2095   ; BC otra vez, como en 0x206C
	djnz los_de_la_salida_1		;2096   ; repite desde 0x206C, 12 vueltas: la linea del que se queda
	ret			;2098   ; fin de los_de_la_salida

; ----------------------------------------------------------------------
; DATOS variables_2099: si aun esta saliendo; por donde va la lista de la
;   salida
;   0x2099..0x209c  (3 bytes)
DATA_variables_2099:
	defb 000h,000h,000h	; 2099

; ----------------------------------------------------------------------
; DATOS los_que_se_quedan: Doce: linea y columna
;   0x209c..0x20b4  (24 bytes)
DATA_los_que_se_quedan:
	defb 001h,000h,040h,004h,000h,0e2h,040h,006h,007h,000h,0c0h,004h,080h,081h,040h,004h	; 209c  ..@...@.......@.
	defb 001h,000h,0c0h,006h,001h,080h,0c0h,004h	; 20ac  ........

; ----------------------------------------------------------------------
; DATOS los_que_se_quedan_al_principio: Doce
;   0x20b4..0x20cc  (24 bytes)
DATA_los_que_se_quedan_al_principio:
	defb 038h,020h,060h,080h,068h,078h,030h,0a0h,048h,038h,050h,088h,028h,018h,058h,0a8h	; 20b4  8 `.hx0.H8P.(.X.
	defb 028h,060h,030h,070h,040h,0a8h,058h,090h	; 20c4  (`0p@.X.

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_salida: Lo que baja cada uno en cada vuelta; 0xFF, se
;   acabo
;   0x20cc..0x20f7  (43 bytes)
DATA_vueltas_de_la_salida:
	defb 001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,002h,002h,004h,004h	; 20cc  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,008h,008h,008h,008h,008h,008h,008h,008h	; 20dc  ................
	defb 008h,008h,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,0ffh	; 20ec  ...........

; ======================================================================
; CODIGO 0x20f7..0x2167  (112 bytes)
; ======================================================================


pinta_el_marcador:		; Letreros, relojes y el mapa pequenio
	ld a,000h		;20f7
	call pantalla_de_un_color		;20f9   ; borra los puntos y pone el color A
	ld hl,0229fh		;20fc   ; 7 por 24, del Spectrum
	ld de,02580h		;20ff
	ld b,018h		;2102
	ld c,007h		;2104
	call colores_de_un_dibujo		;2106   ; los del Spectrum, pasados a los del MSX
	ld hl,02167h		;2109   ; 5 por 2 casillas
	ld b,080h		;210c
	ld c,0b0h		;210e
	ld d,002h		;2110
	ld e,005h		;2112
	call ensenia_un_dibujo		;2114   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,021b7h		;2117   ; 6 por 2 casillas
	ld b,0a0h		;211a
	ld c,0b0h		;211c
	ld d,002h		;211e
	ld e,006h		;2120
	call ensenia_un_dibujo		;2122   ; D filas de E casillas, de la memoria a la VRAM
	ld ix,02748h		;2125
	ld b,090h		;2129
	ld c,0b0h		;212b
	call escribe_en_grande		;212d   ; cifras de 8 por 16, hasta un 0xFF
	ld hl,0223fh		;2130   ; 6 casillas
	ld b,058h		;2133
	ld c,0b0h		;2135
	ld d,001h		;2137
	ld e,006h		;2139
	call ensenia_un_dibujo		;213b   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,0226fh		;213e   ; 6 casillas
	ld b,068h		;2141
	ld c,0b0h		;2143
	ld d,001h		;2145
	ld e,006h		;2147
	call ensenia_un_dibujo		;2149   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,02347h		;214c   ; 4 por 10 casillas
	ld b,000h		;214f
	ld c,0b8h		;2151
	ld d,00ah		;2153
	ld e,004h		;2155
	call ensenia_un_dibujo		;2157   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,03114h		;215a   ; tres, de 16 por 16
	ld de,03800h		;215d
	ld bc,00060h		;2160
	call copia_a_vram		;2163   ; BC bytes de HL a DE
	ret			;2166   ; fin de pinta_el_marcador

; ----------------------------------------------------------------------
; DATOS letrero_tiempo_parcial: 5 por 2 casillas
;   0x2167..0x21b7  (80 bytes)
DATA_letrero_tiempo_parcial:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 2167  ................
	defb 0ebh,0d1h,071h,0c0h,000h,08ah,01bh,04ah,020h,000h,08bh,015h,07ah,020h,000h,000h	; 2177  ..q....J ...z ..
	defb 000h,000h,000h,000h,08bh,0d1h,041h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 2187  ......A.........
	defb 000h,000h,003h,08ch,0e3h,04ch,080h,000h,000h,000h,000h,000h,003h,09eh,0e4h,05eh	; 2197  .....L.........^
	defb 080h,002h,012h,094h,052h,080h,002h,012h,093h,052h,0e0h,000h,000h,000h,000h,000h	; 21a7  ....R....R......

; ----------------------------------------------------------------------
; DATOS letrero_posicion: 6 por 2 casillas
;   0x21b7..0x2217  (96 bytes)
DATA_letrero_posicion:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21b7  ................
	defb 000h,000h,003h,08eh,034h,0e9h,0c9h,000h,002h,051h,045h,00ah,02dh,000h,003h,091h	; 21c7  ....4....QE.-...
	defb 075h,00ah,02bh,000h,000h,000h,000h,000h,000h,000h,002h,00eh,064h,0e9h,0c9h,000h	; 21d7  u.+.........d...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ah,043h,099h,0ceh	; 21e7  ............:C..
	defb 077h,018h,000h,000h,000h,000h,000h,000h,032h,0c4h,03dh,0ceh,067h,03ch,022h,044h	; 21f7  w.......2.=.g<"D
	defb 025h,029h,044h,0a4h,03ah,043h,0a5h,029h,074h,0a4h,000h,000h,000h,000h,000h,000h	; 2207  %)D.:C.)t.......

; ----------------------------------------------------------------------
; DATOS letrero_en_blanco: Para que parpadeen los demas
;   0x2217..0x223f  (40 bytes)
DATA_letrero_en_blanco:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2217  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2227  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 2237  ........

; ----------------------------------------------------------------------
; DATOS letrero_velocidad: 6 casillas
;   0x223f..0x226f  (48 bytes)
DATA_letrero_velocidad:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,08bh,0d0h,0e3h,02eh	; 223f  ................
	defb 033h,080h,08ah,011h,014h,029h,04ah,040h,08bh,011h,014h,029h,07ah,040h,000h,000h	; 224f  3....)J@...)z@..
	defb 000h,000h,000h,000h,073h,0dch,0e3h,02eh,04bh,080h,000h,000h,000h,000h,000h,000h	; 225f  ....s...K.......

; ----------------------------------------------------------------------
; DATOS letrero_energia: 6 casillas
;   0x226f..0x229f  (48 bytes)
DATA_letrero_energia:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f4h,05eh,0e3h,0a6h	; 226f  .............^..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c5h,058h,095h,0afh,000h,000h,084h,0d0h	; 227f  .........X......
	defb 0e4h,0a9h,000h,000h,0f4h,05eh,093h,0a9h,000h,000h,000h,000h,000h,000h,000h,000h	; 228f  .....^..........

; ----------------------------------------------------------------------
; DATOS colores_del_marcador: 7 por 24, del Spectrum
;   0x229f..0x2347  (168 bytes)
DATA_colores_del_marcador:
	defb 044h,047h,047h,044h,007h,044h,044h,044h,047h,044h,044h,007h,044h,044h,044h,047h	; 229f  DGGD.DDDGDD.DDDG
	defb 044h,044h,007h,044h,044h,044h,047h,044h,044h,007h,044h,044h,044h,047h,044h,044h	; 22af  DD.DDDGDD.DDDGDD
	defb 007h,044h,044h,044h,047h,044h,044h,007h,044h,044h,044h,047h,044h,044h,007h,044h	; 22bf  .DDDGDD.DDDGDD.D
	defb 044h,044h,047h,044h,044h,007h,044h,044h,044h,047h,044h,044h,007h,044h,044h,044h	; 22cf  DDGDD.DDDGDD.DDD
	defb 047h,047h,044h,007h,044h,044h,047h,047h,047h,047h,047h,047h,047h,043h,043h,043h	; 22df  GGD.DDGGGGGGGCCC
	defb 003h,003h,042h,047h,044h,044h,044h,046h,046h,047h,047h,045h,005h,046h,047h,047h	; 22ef  ..BGDDDFFGGE.FGG
	defb 047h,047h,046h,006h,044h,004h,043h,042h,002h,047h,047h,047h,047h,047h,047h,047h	; 22ff  GGF.D.CB.GGGGGGG
	defb 005h,045h,045h,045h,005h,047h,047h,006h,046h,046h,046h,006h,047h,047h,044h,044h	; 230f  .EEE.GG.FFF.GGDD
	defb 044h,044h,044h,047h,047h,044h,044h,044h,044h,044h,044h,044h,005h,005h,045h,045h	; 231f  DDDGGDDDDDDD..EE
	defb 005h,047h,047h,047h,006h,046h,046h,006h,047h,047h,044h,044h,044h,044h,044h,047h	; 232f  .GGG.FF.GGDDDDDG
	defb 047h,044h,044h,044h,044h,044h,044h,044h	; 233f  GDDDDDDD

; ----------------------------------------------------------------------
; DATOS mapa_pequenio_dibujo: 4 por 10 casillas
;   0x2347..0x2487  (320 bytes)
DATA_mapa_pequenio_dibujo:
	defb 000h,000h,000h,000h,01bh,050h,03ch,05bh,010h,000h,01eh,001h,010h,000h,006h,001h	; 2347  .....P<[........
	defb 010h,000h,03eh,001h,000h,000h,07ch,000h,01ch,000h,0c0h,007h,000h,000h,060h,000h	; 2357  ..>...|.......`.
	defb 010h,000h,030h,001h,000h,000h,070h,000h,010h,003h,0e0h,001h,010h,00fh,080h,001h	; 2367  ..0...p.........
	defb 010h,03ch,000h,001h,010h,071h,0f0h,001h,010h,063h,0f8h,001h,000h,0c3h,018h,000h	; 2377  .<...q...c......
	defb 010h,0e6h,018h,001h,000h,07eh,030h,000h,01ch,01ch,060h,007h,000h,000h,060h,000h	; 2387  .....~0...`...`.
	defb 010h,000h,060h,001h,000h,000h,060h,000h,010h,000h,060h,001h,010h,000h,060h,001h	; 2397  ..`...`...`...`.
	defb 010h,000h,0e0h,001h,010h,001h,0c0h,001h,010h,003h,080h,001h,000h,007h,000h,000h	; 23a7  ................
	defb 010h,006h,000h,001h,000h,003h,000h,000h,01ch,007h,000h,007h,000h,00eh,000h,000h	; 23b7  ................
	defb 010h,01ch,000h,001h,000h,018h,000h,000h,010h,018h,000h,001h,010h,00ch,000h,001h	; 23c7  ................
	defb 010h,00ch,000h,001h,000h,00ch,000h,000h,010h,00ch,000h,001h,000h,006h,000h,000h	; 23d7  ................
	defb 01ch,006h,000h,007h,000h,006h,000h,000h,010h,00ch,000h,001h,000h,00ch,000h,000h	; 23e7  ................
	defb 010h,018h,000h,001h,010h,018h,000h,001h,010h,018h,000h,001h,000h,00ch,000h,000h	; 23f7  ................
	defb 010h,00ch,000h,001h,000h,006h,000h,000h,01ch,003h,080h,007h,000h,001h,0c0h,000h	; 2407  ................
	defb 010h,000h,060h,001h,000h,000h,031h,080h,010h,000h,033h,0c1h,010h,000h,036h,061h	; 2417  ..`...1...3...6a
	defb 010h,000h,036h,061h,000h,000h,036h,060h,010h,000h,03ch,041h,000h,000h,018h,0c0h	; 2427  ..6a..6`..<A....
	defb 01ch,000h,007h,087h,000h,000h,00fh,000h,010h,000h,00ch,001h,000h,000h,006h,000h	; 2437  ................
	defb 010h,000h,003h,001h,010h,000h,006h,001h,010h,000h,00ch,001h,000h,000h,018h,000h	; 2447  ................
	defb 010h,000h,018h,001h,000h,000h,030h,000h,01ch,000h,030h,007h,000h,000h,030h,000h	; 2457  ......0...0...0.
	defb 010h,000h,030h,001h,010h,000h,030h,001h,01bh,052h,032h,05bh,000h,000h,000h,000h	; 2467  ..0...0..R2[....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2477  ................

; ======================================================================
; CODIGO 0x2487..0x24d5  (78 bytes)
; ======================================================================


acaba_la_etapa:		; Guarda el tiempo y pasa al jugador siguiente
	call deshace_la_pantalla		;2487   ; apaga casillas al azar y luego las que queden
	call parpadea_hasta_una_tecla		;248a   ; el tiempo y los letreros
	ld a,(0100eh)		;248d   ; cuantos juegan de verdad
	ld hl,0100fh		;2490   ; el jugador al que le toca
	cp (hl)			;2493   ; cuantos jugadores hay, contra el jugador al que le toca
	push af			;2494   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	ld a,(hl)			;2495   ; lee el jugador al que le toca
	inc (hl)			;2496   ; el jugador al que le toca + 1
	call tiempo_de_un_jugador		;2497   ; DE, donde esta el del jugador A
	ld hl,0162ch		;249a   ; el reloj total
	ld bc,00009h		;249d   ; 9 bytes
	ldir		;24a0   ; copia el reloj total
	pop af			;24a2   ; A y banderas otra vez: cuantos jugadores hay
	jp nz,le_toca_a_uno		;24a3   ; no: su nombre, el marcador y la carretera
	ld a,(0100eh)		;24a6   ; cuantos jugadores hay
acaba_la_etapa_1:
	cp 005h		;24a9   ; cinco renglones: cuatro jugadores y COMPUTER
	jp z,tabla_de_tiempos		;24ab   ; si: los cinco
	inc a			;24ae   ; cuantos jugadores hay + 1
	push af			;24af   ; guarda A y banderas mientras llama a tiempo_de_un_jugador
	call tiempo_de_un_jugador		;24b0   ; DE, donde esta el del jugador A
	pop af			;24b3   ; A y banderas otra vez: el quinto es COMPUTER
	push af			;24b4   ; guarda A y banderas: el bucle lo gasta
	cp 005h		;24b5   ; el quinto es COMPUTER
	ld a,000h		;24b7   ; y se lleva siempre el primer tiempo de la tabla, que es el del primer rival
	jr z,acaba_la_etapa_2		;24b9   ; si: adelante, a 0x24BF: por nueve bytes
	ld a,r		;24bb   ; a los que no juegan les toca uno cualquiera
	and 007h		;24bd   ; uno de ocho
acaba_la_etapa_2:
	ld h,a			;24bf   ; un numero al azar, a H
	add a,a			;24c0   ; un numero al azar + un numero al azar
	add a,a			;24c1   ; y otra vez por dos
	add a,a			;24c2   ; y otra vez por dos
	add a,h			;24c3   ; por nueve bytes
	ld hl,024d5h		;24c4   ; ocho
	add a,l			;24c7   ; y se le suma L, para llegar al sitio
	ld l,a			;24c8   ; sigue la cuenta del sitio en la tabla
	ld a,h			;24c9
	adc a,000h		;24ca   ; A + 0, con el acarreo
	ld h,a			;24cc
	ld bc,00009h		;24cd   ; 9 bytes
	ldir		;24d0   ; copia BC bytes de HL a DE
	pop af			;24d2   ; A y banderas otra vez, como en 0x24B4
	jr acaba_la_etapa_1		;24d3   ; atras, a 0x24A9: cinco renglones: cuatro jugadores y COMPUTER

; ----------------------------------------------------------------------
; DATOS tiempos_inventados: Ocho: el primero es el de COMPUTER, que se cambia
;   por el del primer rival si llega; los demas, al azar para los jugadores
;   que faltan
;   0x24d5..0x251d  (72 bytes)
DATA_tiempos_inventados:
	defb 000h,030h,032h,03ah,033h,030h,0ffh,096h,000h,000h,030h,032h,03ah,033h,035h,0ffh	; 24d5  .02:30....02:35.
	defb 09bh,000h,000h,030h,032h,03ah,033h,033h,0ffh,099h,000h,000h,030h,032h,03ah,033h	; 24e5  ...02:33....02:3
	defb 039h,0ffh,09fh,000h,000h,030h,032h,03ah,034h,030h,0ffh,0a0h,000h,000h,030h,032h	; 24f5  9....02:40....02
	defb 03ah,034h,032h,0ffh,0a2h,000h,000h,030h,032h,03ah,033h,037h,0ffh,09dh,000h,000h	; 2505  :42....02:37....
	defb 030h,032h,03ah,034h,034h,0ffh,0a4h,000h	; 2515  02:44...

; ----------------------------------------------------------------------
; DATOS textos_de_la_tabla: Textos
;   0x251d..0x258d  (112 bytes)
DATA_textos_de_la_tabla:
	defb 000h,006h,044h,054h,049h,045h,04dh,050h,04fh,053h,0a0h,000h,009h,007h,050h,052h	; 251d  ..DTIEMPOS....PR
	defb 049h,04dh,045h,052h,020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,0a0h,000h	; 252d  IMER  JUGADOR ..
	defb 00ch,006h,053h,045h,047h,055h,04eh,044h,04fh,020h,04ah,055h,047h,041h,044h,04fh	; 253d  ..SEGUNDO JUGADO
	defb 052h,020h,0a0h,000h,00fh,005h,054h,045h,052h,043h,045h,052h,020h,020h,04ah,055h	; 254d  R ....TERCER  JU
	defb 047h,041h,044h,04fh,052h,020h,0a0h,000h,012h,004h,043h,055h,041h,052h,054h,04fh	; 255d  GADOR ....CUARTO
	defb 020h,020h,04ah,055h,047h,041h,044h,04fh,052h,020h,0a0h,000h,015h,003h,043h,04fh	; 256d    JUGADOR ....CO
	defb 04dh,050h,055h,054h,045h,052h,020h,020h,020h,020h,020h,020h,020h,020h,0a0h,0ffh	; 257d  MPUTER        ..

; ======================================================================
; CODIGO 0x258d..0x260e  (129 bytes)
; ======================================================================


tabla_de_tiempos:		; Los cinco: cuatro jugadores y COMPUTER
	ld a,(01001h)		;258d   ; la prueba elegida, 0 la etapa completa
	and a			;2590   ; es cero? (la prueba elegida, 0 la etapa completa)
	jp nz,repite_o_sigue		;2591   ; no: la S o la N
	ld a,004h		;2594
	call pantalla_de_un_color		;2596   ; borra los puntos y pone el color A
	ld ix,0251dh		;2599   ; textos
	call escribe_los_textos		;259d   ; columna, linea y texto, hasta un 0xFF
	ld ix,02751h		;25a0
	ld b,040h		;25a4
	ld c,0d0h		;25a6
	call escribe_en_grande		;25a8   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,0275ah		;25ab
	ld b,058h		;25af
	ld c,0d0h		;25b1
	call escribe_en_grande		;25b3   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,02763h		;25b6
	ld b,070h		;25ba
	ld c,0d0h		;25bc
	call escribe_en_grande		;25be   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,0276ch		;25c1
	ld b,088h		;25c5
	ld c,0d0h		;25c7
	call escribe_en_grande		;25c9   ; cifras de 8 por 16, hasta un 0xFF
	ld ix,02775h		;25cc
	ld b,0a0h		;25d0
	ld c,0d0h		;25d2
	call escribe_en_grande		;25d4   ; cifras de 8 por 16, hasta un 0xFF
	call espera_que_suelten		;25d7   ; todas
	call espera_una_tecla		;25da   ; cualquiera
repite_o_sigue:		; La S o la N
	xor a			;25dd   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;25de   ; borra los puntos y pone el color A
	ld ix,02610h		;25e1   ; textos
	call escribe_los_textos		;25e5   ; columna, linea y texto, hasta un 0xFF
repite_o_sigue_1:
	ld a,005h		;25e8
	call una_fila_del_teclado		;25ea   ; la fila A, entera
	and 001h		;25ed   ; A: solo los bits de 1
	jp z,desde_el_primer_jugador		;25ef   ; si: con los tiempos que traian
	ld a,004h		;25f2
	call una_fila_del_teclado		;25f4   ; la fila A, entera
	and 008h		;25f7   ; A: solo los bits de 8
	jp z,a_la_etapa_siguiente		;25f9   ; si: guarda los tiempos donde la cinta no los pisa
	jr repite_o_sigue_1		;25fc   ; atras, a 0x25E8: la fila A, entera
tiempo_de_un_jugador:		; DE, donde esta el del jugador A
	dec a			;25fe
	ld d,a			;25ff
	add a,a			;2600   ; de doble en doble, hasta por 8
	add a,a			;2601   ; de doble en doble, hasta por 8
	add a,a			;2602   ; de doble en doble, hasta por 8
	add a,d			;2603
	ld de,02750h		;2604   ; los tiempos de los cinco
	add a,e			;2607   ; A + los tiempos de los cinco, byte bajo
	ld e,a			;2608
	ld a,d			;2609
	adc a,000h		;260a   ; A + 0, con el acarreo
	ld d,a			;260c
	ret			;260d   ; fin de tiempo_de_un_jugador

; ----------------------------------------------------------------------
; DATOS hueco_260E: A cero
;   0x260e..0x2610  (2 bytes)
DATA_hueco_260E:
	defb 000h,000h	; 260e

; ----------------------------------------------------------------------
; DATOS textos_para_seguir: Textos
;   0x2610..0x264f  (63 bytes)
DATA_textos_para_seguir:
	defb 000h,002h,005h,050h,055h,04ch,053h,041h,03ah,0a0h,001h,005h,044h,020h,053h,020h	; 2610  ...PULSA:...D S 
	defb 052h,045h,050h,049h,054h,045h,020h,04ch,041h,020h,046h,041h,053h,0c5h,001h,007h	; 2620  REPITE LA FAS...
	defb 042h,020h,04eh,020h,050h,041h,053h,041h,020h,041h,020h,04ch,041h,020h,053h,049h	; 2630  B N PASA A LA SI
	defb 047h,055h,049h,045h,04eh,054h,045h,020h,050h,052h,055h,045h,042h,0c1h,0ffh	; 2640  GUIENTE PRUEB..

; ======================================================================
; CODIGO 0x264f..0x26ab  (92 bytes)
; ======================================================================


parpadea_hasta_una_tecla:		; El tiempo y los letreros
	ld hl,02167h		;264f   ; 5 por 2 casillas
	ld b,080h		;2652
	ld c,0b0h		;2654
	ld d,002h		;2656
	ld e,005h		;2658
	call ensenia_un_dibujo		;265a   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,021b7h		;265d   ; 6 por 2 casillas
	ld b,0a0h		;2660
	ld c,0b0h		;2662
	ld d,002h		;2664
	ld e,006h		;2666
	call ensenia_un_dibujo		;2668   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;266b   ; medio segundo
	ld hl,02217h		;266e   ; para que parpadeen los demas
	ld b,080h		;2671
	ld c,0b0h		;2673
	ld d,001h		;2675
	ld e,005h		;2677
	call ensenia_un_dibujo		;2679   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,02217h		;267c   ; para que parpadeen los demas
	ld b,088h		;267f
	ld c,0b0h		;2681
	ld d,001h		;2683
	ld e,005h		;2685
	call ensenia_un_dibujo		;2687   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,02217h		;268a   ; para que parpadeen los demas
	ld b,0a0h		;268d
	ld c,0b0h		;268f
	ld d,001h		;2691
	ld e,006h		;2693
	call ensenia_un_dibujo		;2695   ; D filas de E casillas, de la memoria a la VRAM
	ld hl,02217h		;2698   ; para que parpadeen los demas
	ld b,0a8h		;269b
	ld c,0b0h		;269d
	ld d,001h		;269f
	ld e,006h		;26a1
	call ensenia_un_dibujo		;26a3   ; D filas de E casillas, de la memoria a la VRAM
	call espera_o_tecla		;26a6   ; medio segundo
	jr parpadea_hasta_una_tecla		;26a9   ; el tiempo y los letreros

; ----------------------------------------------------------------------
; DATOS suelto_26AB: Un byte que nadie usa
;   0x26ab..0x26ac  (1 bytes)
DATA_suelto_26AB:
	defb 0c9h	; 26ab

; ======================================================================
; CODIGO 0x26ac..0x270f  (99 bytes)
; ======================================================================


espera_o_tecla:		; Medio segundo; con una tecla, sale tambien de la que llama
	ld b,019h		;26ac   ; 25 vueltas
espera_o_tecla_1:
	halt			;26ae
	push bc			;26af   ; guarda BC mientras llama a hay_alguna_tecla
	call hay_alguna_tecla		;26b0   ; mira las nueve filas
	pop bc			;26b3   ; BC otra vez, como en 0x26AF
	jr nz,espera_o_tecla_2		;26b4   ; no: adelante, a 0x26B9
	djnz espera_o_tecla_1		;26b6   ; repite desde 0x26AE, 25 vueltas: mira las nueve filas
	ret			;26b8   ; fin de espera_o_tecla
espera_o_tecla_2:
	pop hl			;26b9   ; saca HL, que se guardo antes de llegar aqui
	ret			;26ba   ; fin de espera_o_tecla
a_la_etapa_siguiente:		; Guarda los tiempos donde la cinta no los pisa
	ld hl,02750h		;26bb   ; los tiempos de los cinco
	ld de,01010h		;26be   ; los tiempos que pasan de una etapa a otra
	ld bc,0002dh		;26c1   ; 45 bytes
	ldir		;26c4   ; copia los tiempos de los cinco en: los tiempos que pasan de una etapa
	jp pide_la_cinta		;26c6   ; pide que pongas la cinta en marcha y se muda a 0xFF00 para leer encima de si mismo
dice_quien_corre:		; PRIMER, SEGUNDO... y carga su tiempo total
	ld a,(0100fh)		;26c9   ; el jugador al que le toca
	push af			;26cc   ; guarda A y banderas mientras llama a pantalla_de_un_color
	dec a			;26cd   ; el jugador al que le toca - 1
	ld d,a			;26ce   ; el jugador al que le toca, a D
	add a,a			;26cf   ; el jugador al que le toca + el jugador al que le toca
	add a,a			;26d0   ; y otra vez por dos
	add a,a			;26d1   ; y otra vez por dos
	add a,d			;26d2   ; y se le suma D, para llegar al sitio
	ld hl,01010h		;26d3   ; los tiempos que pasan de una etapa a otra
	add a,l			;26d6   ; y se le suma L, para llegar al sitio
	ld l,a			;26d7   ; sigue la cuenta del sitio en la tabla
	ld a,h			;26d8
	adc a,000h		;26d9   ; A + 0, con el acarreo
	ld h,a			;26db
	ld de,0162ch		;26dc   ; el reloj total
	ld bc,00009h		;26df   ; 9 bytes
	ldir		;26e2   ; copia BC bytes de HL a DE en: el reloj total
	xor a			;26e4   ; A a cero, para borra los puntos y pone el color A
	call pantalla_de_un_color		;26e5   ; borra los puntos y pone el color A
	pop af			;26e8   ; A y banderas otra vez, como en 0x26CC
	dec a			;26e9
	add a,a			;26ea   ; de doble en doble, hasta por 8
	add a,a			;26eb   ; de doble en doble, hasta por 8
	add a,a			;26ec   ; de doble en doble, hasta por 8
	ld hl,02727h		;26ed
	add a,l			;26f0
	ld l,a			;26f1
	ld a,h			;26f2
	adc a,000h		;26f3   ; A + 0, con el acarreo
	ld h,a			;26f5
	ld de,02712h		;26f6   ; el nombre del que corre
	ld bc,00008h		;26f9   ; 8 bytes
	ldir		;26fc   ; copia BC bytes de HL a DE en: el nombre del que corre
	ld a,(0100eh)		;26fe   ; cuantos jugadores hay
	ld ix,0270fh		;2701   ; PRIMER, SEGUNDO, TERCER y CUARTO
	call escribe_los_textos		;2705   ; columna, linea y texto, hasta un 0xFF
	call espera_que_suelten		;2708   ; todas
	call espera_una_tecla		;270b   ; cualquiera
	ret			;270e   ; fin de dice_quien_corre

; ----------------------------------------------------------------------
; DATOS textos_de_quien_corre: PRIMER, SEGUNDO, TERCER y CUARTO
;   0x270f..0x2747  (56 bytes)
DATA_textos_de_quien_corre:
	defb 006h,006h,045h,020h,020h,050h,052h,049h,04dh,045h,052h,020h,04ah,055h,047h,041h	; 270f  ..E  PRIMER JUGA
	defb 044h,04fh,052h,020h,020h,020h,0a0h,0ffh,020h,020h,050h,052h,049h,04dh,045h,052h	; 271f  DOR   ..  PRIMER
	defb 020h,053h,045h,047h,055h,04eh,044h,04fh,020h,020h,054h,045h,052h,043h,045h,052h	; 272f   SEGUNDO  TERCER
	defb 020h,020h,043h,055h,041h,052h,054h,04fh	; 273f    CUARTO

; ----------------------------------------------------------------------
; DATOS reloj_a_cero: Nueve bytes
;   0x2747..0x2750  (9 bytes)
DATA_reloj_a_cero:
	defb 000h,030h,030h,03ah,030h,030h,0ffh,000h,000h	; 2747  .00:00...

; ----------------------------------------------------------------------
; DATOS tiempos_de_la_tabla: Los cinco, de nueve bytes
;   0x2750..0x277d  (45 bytes)
DATA_tiempos_de_la_tabla:
	defb 000h,003h,004h,00ch,000h,002h,001h,001h,009h,007h,001h,00eh,000h,001h,002h,002h	; 2750  ................
	defb 006h,00bh,002h,001h,00ah,017h,002h,002h,000h,001h,001h,003h,000h,006h,001h,00dh	; 2760  ................
	defb 000h,00ah,001h,007h,000h,003h,001h,004h,005h,006h,004h,02fh,000h	; 2770  .........../.

; ======================================================================
; CODIGO 0x277d..0x28a2  (293 bytes)
; ======================================================================


mueve_a_los_rivales:		; Cada uno sigue una lista escrita: cuantas vueltas y que mandos
	ld iy,02f68h		;277d   ; diecinueve, de diez bytes
	ld a,013h		;2781
mueve_a_los_rivales_1:
	push af			;2783   ; guarda A y banderas mientras llama a pinta_un_rival
	bit 7,(iy+007h)		;2784   ; ha llegado al final de su recorrido?
	jp nz,siguiente_rival		;2788   ; si: diez bytes mas alla
	ld l,(iy+004h)		;278b   ; por donde va su recorrido
	ld h,(iy+005h)		;278e   ; su recorrido, byte alto
	push hl			;2791   ; HL pasa a IX
	pop ix		;2792   ; y ya esta en IX
	ld a,(03211h)		;2794   ; si esta vuelta va mas despacio
	and a			;2797   ; es cero? (si esta vuelta va mas despacio)
	call nz,pinta_un_rival		;2798   ; si se ve
	inc (iy+006h)		;279b   ; las vueltas que lleva con ese mando, uno mas
	ld a,(iy+006h)		;279e   ; las vueltas que lleva con ese mando
	cp (ix+000h)		;27a1   ; las vueltas de este tramo de su recorrido
	ld a,(ix+001h)		;27a4   ; los mandos de este tramo
	jr c,mueve_a_los_rivales_2		;27a7   ; si: adelante, a 0x27BD: pone la marca
	inc ix		;27a9   ; IX al byte siguiente: las vueltas que lleva con ese mando, a cero
	inc ix		;27ab   ; IX al byte siguiente: las vueltas que lleva con ese mando, a cero
	ld (iy+006h),000h		;27ad   ; las vueltas que lleva con ese mando, a cero
	ld a,(ix+001h)		;27b1   ; los mandos de este tramo
	push ix		;27b4   ; IX pasa a HL
	pop hl			;27b6   ; y ya esta en HL
	ld (iy+004h),l		;27b7   ; guarda por donde va su recorrido
	ld (iy+005h),h		;27ba   ; guarda su recorrido, byte alto
mueve_a_los_rivales_2:
	cp 0ffh		;27bd   ; es 0xFF?
	jr nz,mueve_a_los_rivales_3		;27bf   ; no: adelante, a 0x27C8: su rumbo y su velocidad
	set 7,(iy+007h)		;27c1   ; pone la marca: ha llegado al final de su recorrido
	jp siguiente_rival		;27c5   ; diez bytes mas alla
mueve_a_los_rivales_3:
	ld e,a			;27c8   ; los mandos de este tramo, a E
	ld a,(iy+007h)		;27c9   ; su rumbo y su velocidad
	and 00fh		;27cc   ; su rumbo y su velocidad: solo los bits de 0x0F
	ld d,a			;27ce   ; su rumbo y su velocidad, a D
	bit 0,e		;27cf   ; bit 0 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_4		;27d1   ; no: adelante, a 0x27D4
	inc a			;27d3   ; su rumbo y su velocidad + 1
mueve_a_los_rivales_4:
	bit 1,e		;27d4   ; bit 1 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_5		;27d6   ; no: adelante, a 0x27D9: su rumbo y su velocidad
	dec a			;27d8   ; su rumbo y su velocidad - 1
mueve_a_los_rivales_5:
	and 00fh		;27d9   ; su rumbo y su velocidad: solo los bits de 0x0F
	ld d,a			;27db   ; su rumbo y su velocidad, a D
	ld a,(iy+007h)		;27dc   ; su rumbo y su velocidad
	and 0f0h		;27df   ; su rumbo y su velocidad: solo los bits de 0xF0
	or d			;27e1   ; su rumbo y su velocidad, junto con su rumbo y su velocidad
	ld d,a			;27e2   ; su rumbo y su velocidad, a D
	and 030h		;27e3   ; su rumbo y su velocidad: solo los bits de 0x30
	bit 2,e		;27e5   ; bit 2 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_6		;27e7   ; no: adelante, a 0x27EB
	ld a,010h		;27e9
mueve_a_los_rivales_6:
	bit 3,e		;27eb   ; bit 3 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_7		;27ed   ; no: adelante, a 0x27F1: su rumbo y su velocidad
	ld a,020h		;27ef   ; 0x20, para su rumbo y su velocidad
mueve_a_los_rivales_7:
	ld b,a			;27f1   ; 0x20, para su rumbo y su velocidad, a B
	ld a,d			;27f2   ; su rumbo y su velocidad, a A
	and 0cfh		;27f3   ; su rumbo y su velocidad: solo los bits de 0xCF
	or b			;27f5   ; su rumbo y su velocidad, junto con 0x20, para su rumbo y su velocidad
	ld (iy+007h),a		;27f6   ; guarda su rumbo y su velocidad
	and 03fh		;27f9   ; su rumbo y su velocidad: solo los bits de 0x3F
	add a,a			;27fb   ; dos bytes por etapa
	ld hl,01dd9h		;27fc   ; lo que avanzan por rumbo, a tres velocidades
	add a,l			;27ff   ; HL + A, sin tocar otros registros: lo que avanzan por rumbo, a tres velocidades
	ld l,a			;2800   ; L, ya sumado
	adc a,h			;2801   ; el acarreo pasa a H
	sub l			;2802   ; sin contar L dos veces
	ld h,a			;2803   ; H, ya sumado: HL listo
	push hl			;2804   ; HL pasa a IX
	pop ix		;2805   ; y ya esta en IX
	ld l,(ix+000h)		;2807   ; las vueltas de este tramo de su recorrido
	ld h,000h		;280a   ; H a cero, para multiplicar solo L
	ld b,h			;280c   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;280d   ; bit 7 de las vueltas de este tramo de su recorrido?
	jr z,mueve_a_los_rivales_8		;280f   ; no: adelante, a 0x2814: la columna, decimales
	ld h,0ffh		;2811
	ld b,h			;2813
mueve_a_los_rivales_8:
	add hl,hl			;2814   ; HL x 2, y quedan 2
	add hl,hl			;2815   ; HL x 2, y quedan 1
	add hl,hl			;2816   ; HL x 2, y ya esta
	ex de,hl			;2817   ; HL pasa a DE, y al reves
	ld l,(iy+008h)		;2818   ; la columna, decimales
	ld h,(iy+000h)		;281b   ; la columna del rival
	ld a,(iy+001h)		;281e   ; la columna, byte alto
	add hl,de			;2821   ; HL + DE
	adc a,b			;2822   ; la columna, byte alto + B
	ld (iy+008h),l		;2823   ; guarda la columna, decimales
	ld (iy+000h),h		;2826   ; guarda la columna del rival
	ld (iy+001h),a		;2829   ; guarda la columna, byte alto
	ld l,(ix+001h)		;282c   ; los mandos de este tramo
	ld h,000h		;282f   ; H a cero, para multiplicar solo L
	ld b,h			;2831   ; H a cero, para multiplicar solo L, a B
	bit 7,l		;2832   ; bit 7 de los mandos de este tramo?
	jr z,mueve_a_los_rivales_9		;2834   ; no: adelante, a 0x2839: la linea, decimales
	ld h,0ffh		;2836
	ld b,h			;2838
mueve_a_los_rivales_9:
	add hl,hl			;2839   ; HL x 2, y quedan 2
	add hl,hl			;283a   ; HL x 2, y quedan 1
	add hl,hl			;283b   ; HL x 2, y ya esta
	ex de,hl			;283c   ; HL pasa a DE, y al reves
	ld l,(iy+009h)		;283d   ; la linea, decimales
	ld h,(iy+002h)		;2840   ; la linea del rival
	ld a,(iy+003h)		;2843   ; la linea, byte alto
	add hl,de			;2846   ; HL + DE
	adc a,b			;2847   ; la linea, byte alto + B
	jp m,mueve_a_los_rivales_10		;2848   ; segun el signo, adelante
	ld (iy+009h),l		;284b   ; guarda la linea, decimales
	ld (iy+002h),h		;284e   ; guarda la linea del rival
	ld (iy+003h),a		;2851   ; guarda la linea, byte alto
mueve_a_los_rivales_10:
	ld a,(03211h)		;2854   ; si esta vuelta va mas despacio
	and a			;2857   ; es cero? (si esta vuelta va mas despacio)
	call z,pinta_un_rival		;2858   ; si se ve
siguiente_rival:		; Diez bytes mas alla
	ld bc,0000ah		;285b   ; 10: para sumarlo
	add iy,bc		;285e   ; IY, 10 mas: a lo que sigue
	pop af			;2860   ; A y banderas otra vez, como en 0x2783
	dec a			;2861
	jp nz,mueve_a_los_rivales_1		;2862   ; no: atras, a 0x2783: ha llegado al final de su recorrido
	ret			;2865   ; fin de siguiente_rival
pinta_un_rival:		; Si se ve
	call esta_a_la_vista		;2866   ; con acarreo si no se ve
	ret c			;2869   ; sale de pinta_un_rival si esta_a_la_vista vuelve con C
	ld d,(iy+009h)		;286a   ; la linea, decimales
	rl d		;286d   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;286f   ; A: a la izquierda, con el acarreo
	rl d		;2871   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;2873   ; A: a la izquierda, con el acarreo
	rl d		;2875   ; la linea, decimales: a la izquierda, con el acarreo
	rl a		;2877   ; A: a la izquierda, con el acarreo
	ld d,a			;2879
	ex af,af'			;287a   ; guarda A en el otro juego: la columna, decimales
	ld e,(iy+008h)		;287b   ; la columna, decimales
	rl e		;287e   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2880   ; A: a la izquierda, con el acarreo
	rl e		;2882   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2884   ; A: a la izquierda, con el acarreo
	rl e		;2886   ; la columna, decimales: a la izquierda, con el acarreo
	rl a		;2888   ; A: a la izquierda, con el acarreo
	ld e,a			;288a
	ld a,(iy+007h)		;288b   ; su rumbo y su velocidad
	and 00fh		;288e   ; su rumbo y su velocidad: solo los bits de 0x0F
	ld hl,01e39h		;2890   ; con el bit 7, del reves
	add a,l			;2893   ; HL + A, sin tocar otros registros: con el bit 7, del reves
	ld l,a			;2894   ; L, ya sumado
	adc a,h			;2895   ; el acarreo pasa a H
	sub l			;2896   ; sin contar L dos veces
	ld h,a			;2897   ; H, ya sumado: HL listo
	ld b,(hl)			;2898
	push de			;2899   ; guarda DE mientras llama a apunta_una_figura
	call apunta_una_figura		;289a   ; B, que figura
	pop de			;289d   ; DE otra vez: quita energia y frena
	call choca_con_el_corredor		;289e   ; quita energia y frena
	ret			;28a1   ; fin de pinta_un_rival

; ----------------------------------------------------------------------
; DATOS recorridos_de_los_rivales: Parejas: cuantas vueltas y que mandos;
;   0xFF, se para
;   0x28a2..0x2eaa  (1544 bytes)
DATA_recorridos_de_los_rivales:
	defb 020h,000h,00dh,008h,016h,000h,001h,004h,004h,000h,002h,001h,010h,000h,001h,002h	; 28a2   ...............
	defb 00eh,000h,001h,002h,011h,000h,001h,001h,005h,000h,001h,001h,014h,000h,004h,002h	; 28b2  ................
	defb 005h,000h,002h,001h,001h,000h,002h,001h,008h,000h,002h,002h,002h,000h,002h,002h	; 28c2  ................
	defb 012h,000h,001h,001h,001h,000h,001h,001h,010h,000h,001h,001h,00dh,000h,001h,001h	; 28d2  ................
	defb 002h,000h,001h,001h,01ah,000h,001h,002h,002h,000h,001h,002h,005h,000h,001h,002h	; 28e2  ................
	defb 007h,000h,001h,001h,00ch,000h,001h,002h,011h,000h,00ch,008h,001h,00ah,006h,008h	; 28f2  ................
	defb 001h,009h,00ch,008h,012h,000h,001h,004h,001h,000h,001h,002h,011h,000h,001h,002h	; 2902  ................
	defb 001h,000h,002h,002h,001h,000h,002h,002h,001h,000h,001h,001h,006h,000h,002h,002h	; 2912  ................
	defb 00ah,000h,001h,002h,003h,000h,009h,008h,014h,000h,001h,001h,00ah,000h,001h,001h	; 2922  ................
	defb 002h,000h,002h,001h,005h,000h,001h,001h,003h,000h,001h,001h,002h,000h,001h,001h	; 2932  ................
	defb 003h,000h,001h,001h,009h,000h,002h,004h,015h,000h,004h,008h,001h,009h,008h,008h	; 2942  ................
	defb 001h,00ah,005h,008h,001h,00ah,006h,008h,001h,009h,00fh,008h,001h,00ah,00ah,008h	; 2952  ................
	defb 001h,00ah,008h,008h,012h,000h,001h,004h,002h,000h,001h,001h,003h,000h,001h,001h	; 2962  ................
	defb 013h,000h,001h,002h,00ch,000h,001h,002h,00dh,000h,001h,002h,005h,000h,001h,001h	; 2972  ................
	defb 003h,000h,001h,001h,004h,000h,001h,001h,006h,000h,001h,001h,012h,000h,001h,002h	; 2982  ................
	defb 008h,000h,001h,002h,00eh,000h,001h,001h,00eh,000h,001h,001h,021h,000h,001h,002h	; 2992  ............!...
	defb 01fh,000h,001h,001h,00ch,000h,002h,002h,008h,000h,001h,001h,005h,000h,001h,001h	; 29a2  ................
	defb 008h,000h,001h,002h,00fh,000h,001h,002h,00ch,000h,001h,002h,00ch,000h,001h,001h	; 29b2  ................
	defb 004h,000h,001h,001h,007h,000h,001h,001h,003h,000h,001h,002h,015h,000h,001h,001h	; 29c2  ................
	defb 016h,000h,001h,002h,00ah,000h,001h,002h,019h,000h,003h,002h,002h,000h,003h,001h	; 29d2  ................
	defb 004h,000h,001h,001h,001h,000h,001h,001h,00ah,000h,001h,001h,004h,000h,002h,001h	; 29e2  ................
	defb 00bh,000h,001h,002h,004h,000h,001h,001h,006h,000h,002h,002h,009h,000h,001h,002h	; 29f2  ................
	defb 002h,000h,001h,002h,018h,000h,001h,002h,02fh,000h,001h,001h,00ah,000h,001h,001h	; 2a02  ......../.......
	defb 00ah,000h,001h,001h,003h,000h,002h,001h,002h,000h,001h,002h,010h,000h,001h,002h	; 2a12  ................
	defb 003h,000h,001h,002h,014h,000h,001h,002h,01ah,000h,001h,001h,00ah,000h,001h,002h	; 2a22  ................
	defb 007h,000h,001h,002h,005h,000h,001h,001h,054h,000h,001h,001h,032h,000h,001h,002h	; 2a32  ........T...2...
	defb 008h,000h,001h,002h,00fh,000h,001h,002h,004h,000h,001h,002h,004h,000h,001h,002h	; 2a42  ................
	defb 011h,000h,001h,002h,00ah,000h,001h,002h,00ch,000h,001h,002h,00ah,000h,001h,002h	; 2a52  ................
	defb 005h,000h,001h,001h,00ah,000h,001h,001h,005h,000h,001h,001h,004h,000h,001h,001h	; 2a62  ................
	defb 008h,000h,001h,001h,00eh,000h,001h,001h,003h,000h,001h,001h,002h,000h,002h,001h	; 2a72  ................
	defb 002h,000h,001h,002h,02ch,000h,001h,001h,00ch,000h,001h,001h,024h,000h,001h,001h	; 2a82  ....,.......$...
	defb 023h,000h,001h,002h,002h,000h,001h,002h,01bh,000h,001h,002h,013h,000h,001h,002h	; 2a92  #...............
	defb 01bh,000h,001h,001h,012h,000h,001h,001h,00dh,000h,001h,001h,005h,000h,001h,001h	; 2aa2  ................
	defb 002h,000h,001h,001h,00ah,000h,002h,002h,00eh,000h,001h,002h,004h,000h,001h,002h	; 2ab2  ................
	defb 00dh,000h,001h,002h,009h,000h,001h,002h,012h,000h,001h,001h,006h,000h,001h,001h	; 2ac2  ................
	defb 009h,000h,001h,002h,00ch,000h,001h,001h,026h,000h,0ffh,0ffh,020h,000h,008h,008h	; 2ad2  ........&... ...
	defb 001h,00ah,005h,008h,001h,009h,008h,008h,001h,000h,00dh,004h,01bh,000h,001h,001h	; 2ae2  ................
	defb 050h,000h,00ah,008h,001h,00ah,006h,008h,001h,00ah,00bh,008h,001h,00ah,005h,008h	; 2af2  P...............
	defb 001h,009h,008h,008h,001h,009h,002h,008h,003h,000h,002h,004h,002h,001h,012h,000h	; 2b02  ................
	defb 001h,001h,014h,000h,001h,002h,005h,000h,001h,002h,003h,000h,001h,002h,026h,000h	; 2b12  ..............&.
	defb 001h,001h,007h,000h,001h,002h,00dh,000h,00eh,008h,001h,000h,017h,004h,001h,006h	; 2b22  ................
	defb 00dh,004h,001h,006h,006h,004h,002h,006h,004h,004h,001h,006h,00ah,004h,001h,006h	; 2b32  ................
	defb 003h,004h,001h,006h,00bh,004h,001h,006h,017h,004h,002h,000h,019h,008h,001h,004h	; 2b42  ................
	defb 003h,005h,006h,004h,002h,005h,006h,004h,001h,005h,002h,004h,001h,005h,002h,004h	; 2b52  ................
	defb 001h,005h,015h,004h,001h,006h,005h,004h,001h,005h,005h,004h,001h,005h,003h,004h	; 2b62  ................
	defb 001h,006h,002h,004h,00eh,008h,001h,000h,005h,004h,001h,006h,005h,004h,001h,005h	; 2b72  ................
	defb 015h,004h,001h,006h,01ah,004h,001h,006h,007h,004h,014h,000h,001h,001h,00ah,000h	; 2b82  ................
	defb 001h,001h,008h,000h,001h,002h,014h,000h,001h,002h,013h,000h,001h,001h,005h,000h	; 2b92  ................
	defb 001h,001h,004h,000h,001h,001h,00bh,000h,001h,002h,011h,000h,001h,002h,00bh,000h	; 2ba2  ................
	defb 001h,001h,00bh,000h,001h,001h,01ah,000h,001h,002h,006h,000h,001h,001h,017h,000h	; 2bb2  ................
	defb 001h,002h,03ch,000h,001h,002h,01dh,000h,001h,001h,034h,000h,001h,001h,00ah,000h	; 2bc2  ..<.......4.....
	defb 001h,002h,008h,000h,001h,002h,01ah,000h,001h,002h,005h,000h,005h,001h,004h,000h	; 2bd2  ................
	defb 001h,002h,00eh,000h,001h,001h,002h,000h,001h,001h,00ch,000h,003h,002h,00bh,000h	; 2be2  ................
	defb 001h,002h,01eh,000h,001h,002h,027h,000h,001h,001h,011h,000h,001h,001h,005h,000h	; 2bf2  ......'.........
	defb 001h,001h,004h,000h,001h,001h,013h,000h,001h,002h,007h,000h,001h,002h,008h,000h	; 2c02  ................
	defb 001h,002h,016h,000h,001h,001h,003h,000h,001h,002h,022h,000h,001h,001h,00ah,000h	; 2c12  ..........".....
	defb 001h,002h,004h,000h,001h,002h,00ch,000h,001h,001h,013h,000h,001h,001h,00ch,000h	; 2c22  ................
	defb 002h,002h,00bh,000h,002h,001h,034h,000h,001h,002h,00dh,000h,001h,002h,008h,000h	; 2c32  ......4.........
	defb 001h,002h,00ah,000h,002h,002h,012h,000h,001h,002h,00dh,000h,001h,002h,003h,000h	; 2c42  ................
	defb 001h,002h,008h,000h,001h,002h,00ah,000h,002h,001h,00fh,000h,002h,001h,00fh,000h	; 2c52  ................
	defb 001h,001h,00bh,000h,001h,001h,006h,000h,001h,001h,005h,000h,001h,001h,020h,000h	; 2c62  .............. .
	defb 001h,001h,01fh,000h,001h,001h,01fh,000h,001h,001h,029h,000h,001h,002h,006h,000h	; 2c72  ..........).....
	defb 001h,002h,002h,000h,001h,002h,00dh,000h,001h,001h,009h,000h,001h,002h,006h,000h	; 2c82  ................
	defb 001h,002h,006h,000h,001h,002h,00ah,000h,001h,001h,001h,000h,001h,001h,01ch,000h	; 2c92  ................
	defb 001h,001h,014h,000h,002h,001h,009h,000h,001h,001h,00ah,000h,002h,002h,009h,000h	; 2ca2  ................
	defb 001h,002h,003h,000h,001h,002h,009h,000h,001h,002h,00bh,000h,001h,002h,016h,000h	; 2cb2  ................
	defb 001h,001h,004h,000h,001h,001h,04fh,000h,0ffh,0ffh,020h,000h,051h,008h,001h,009h	; 2cc2  ......O... .Q...
	defb 046h,008h,001h,00ah,00bh,008h,001h,00ah,01ah,008h,002h,009h,00bh,008h,001h,009h	; 2cd2  F...............
	defb 002h,008h,001h,009h,00dh,008h,001h,00ah,004h,008h,001h,00ah,00ch,008h,001h,00ah	; 2ce2  ................
	defb 020h,008h,001h,00ah,006h,008h,001h,009h,020h,008h,001h,00ah,00ah,008h,001h,00ah	; 2cf2   ....... .......
	defb 001h,008h,001h,00ah,002h,008h,001h,00ah,002h,008h,002h,00ah,00ch,008h,002h,00ah	; 2d02  ................
	defb 020h,008h,001h,009h,009h,008h,001h,009h,002h,008h,003h,009h,003h,008h,003h,009h	; 2d12   ...............
	defb 011h,008h,001h,00ah,004h,008h,001h,009h,032h,008h,001h,00ah,011h,008h,001h,00ah	; 2d22  ........2.......
	defb 017h,008h,001h,009h,00bh,008h,001h,009h,007h,008h,001h,00ah,009h,008h,001h,00ah	; 2d32  ................
	defb 010h,008h,001h,009h,001h,008h,001h,009h,002h,008h,001h,009h,00ch,008h,001h,00ah	; 2d42  ................
	defb 001h,008h,001h,000h,001h,004h,002h,000h,001h,002h,00ah,000h,001h,001h,011h,000h	; 2d52  ................
	defb 001h,001h,019h,000h,001h,002h,00bh,000h,019h,008h,001h,009h,00ah,008h,001h,00ah	; 2d62  ................
	defb 018h,008h,001h,00ah,007h,008h,001h,000h,00fh,004h,001h,005h,02ah,004h,001h,005h	; 2d72  ............*...
	defb 013h,004h,002h,006h,01bh,004h,00dh,008h,002h,009h,002h,008h,001h,009h,00bh,008h	; 2d82  ................
	defb 001h,009h,002h,008h,001h,009h,007h,008h,002h,00ah,006h,008h,001h,00ah,002h,008h	; 2d92  ................
	defb 001h,00ah,006h,008h,001h,000h,001h,008h,008h,000h,001h,002h,01fh,000h,001h,001h	; 2da2  ................
	defb 00dh,000h,001h,001h,005h,000h,003h,004h,001h,005h,007h,004h,001h,005h,011h,004h	; 2db2  ................
	defb 001h,006h,00ah,004h,001h,006h,007h,004h,001h,006h,032h,004h,001h,006h,004h,004h	; 2dc2  ..........2.....
	defb 001h,005h,00bh,004h,001h,005h,008h,004h,003h,006h,005h,004h,003h,005h,00bh,004h	; 2dd2  ................
	defb 001h,006h,003h,004h,002h,006h,003h,004h,002h,005h,009h,004h,008h,008h,001h,009h	; 2de2  ................
	defb 029h,008h,001h,00ah,007h,008h,001h,00ah,00ah,008h,001h,00ah,003h,008h,001h,00ah	; 2df2  )...............
	defb 00ah,008h,001h,00ah,004h,008h,001h,00ah,008h,008h,002h,00ah,006h,008h,001h,009h	; 2e02  ................
	defb 003h,008h,002h,00ah,004h,008h,001h,009h,007h,008h,001h,009h,005h,008h,001h,009h	; 2e12  ................
	defb 009h,008h,001h,009h,002h,008h,001h,004h,001h,005h,00ah,004h,001h,005h,001h,004h	; 2e22  ................
	defb 001h,005h,00bh,004h,001h,005h,00bh,004h,001h,00ch,016h,008h,001h,009h,00ah,008h	; 2e32  ................
	defb 001h,009h,00dh,008h,001h,00ah,009h,008h,002h,009h,00fh,008h,00eh,004h,001h,005h	; 2e42  ................
	defb 004h,004h,002h,006h,009h,004h,001h,006h,006h,004h,001h,006h,002h,004h,001h,005h	; 2e52  ................
	defb 016h,004h,002h,006h,014h,004h,001h,006h,004h,004h,004h,008h,001h,009h,002h,008h	; 2e62  ................
	defb 001h,009h,00ah,008h,001h,009h,00fh,008h,002h,009h,00ah,008h,001h,009h,002h,008h	; 2e72  ................
	defb 001h,00ah,008h,008h,002h,00ah,009h,008h,001h,00ah,007h,008h,001h,00ah,003h,008h	; 2e82  ................
	defb 001h,00ah,010h,008h,001h,009h,002h,008h,001h,009h,008h,008h,001h,00ah,00ah,008h	; 2e92  ................
	defb 001h,009h,011h,008h,001h,010h,0ffh,0ffh	; 2ea2  ........

; ----------------------------------------------------------------------
; DATOS rivales_al_principio: Diecinueve, de diez bytes: columna, linea,
;   recorrido, cuenta, rumbo y velocidad
;   0x2eaa..0x2f68  (190 bytes)
DATA_rivales_al_principio:
	defb 05ch,004h,0b0h,004h,0cch,02ch,01fh,000h,000h,000h,05ch,004h,0b0h,004h,0cch,02ch	; 2eaa  \....,....\....,
	defb 019h,000h,000h,000h,05ch,004h,0aeh,004h,0cch,02ch,00ah,000h,000h,000h,05ch,004h	; 2eba  ....\....,....\.
	defb 0aeh,004h,0cch,02ch,008h,000h,000h,000h,05ch,004h,0b0h,004h,0cch,02ch,006h,000h	; 2eca  ...,....\....,..
	defb 000h,000h,05dh,004h,0b1h,004h,0cch,02ch,001h,000h,000h,000h,057h,004h,080h,004h	; 2eda  ..]....,....W...
	defb 0a2h,028h,01fh,000h,000h,000h,057h,004h,080h,004h,0a2h,028h,015h,000h,000h,000h	; 2eea  .(....W....(....
	defb 058h,004h,081h,004h,0a2h,028h,013h,000h,000h,000h,057h,004h,080h,004h,0a2h,028h	; 2efa  X....(....W....(
	defb 011h,000h,000h,000h,057h,004h,080h,004h,0a2h,028h,006h,000h,000h,000h,057h,004h	; 2f0a  ....W....(....W.
	defb 080h,004h,0a2h,028h,004h,000h,000h,000h,058h,004h,081h,004h,0a2h,028h,004h,000h	; 2f1a  ...(....X....(..
	defb 000h,000h,05ch,004h,090h,004h,0deh,02ah,01fh,000h,000h,000h,05ch,004h,090h,004h	; 2f2a  ..\....*....\...
	defb 0deh,02ah,017h,000h,000h,000h,05ch,004h,090h,004h,0deh,02ah,012h,000h,000h,000h	; 2f3a  .*....\....*....
	defb 05ch,004h,090h,004h,0deh,02ah,00ch,000h,000h,000h,05ch,004h,090h,004h,0deh,02ah	; 2f4a  \....*....\....*
	defb 008h,000h,000h,000h,05dh,004h,091h,004h,0deh,02ah,007h,000h,000h,000h	; 2f5a  ....]....*....

; ----------------------------------------------------------------------
; DATOS rivales: Diecinueve, de diez bytes
;   0x2f68..0x3026  (190 bytes)
DATA_rivales:
	defb 000h,014h,000h,060h,00bh,05fh,02eh,030h,000h,000h,000h,014h,000h,060h,00bh,05fh	; 2f68  ...`._.0.....`._
	defb 02eh,025h,000h,000h,000h,014h,000h,060h,00bh,05fh,02eh,020h,000h,000h,000h,014h	; 2f78  .%.....`._. ....
	defb 000h,060h,00bh,05fh,02eh,01ah,000h,000h,000h,010h,000h,050h,00bh,0c5h,02ch,03fh	; 2f88  .`._.......P..,?
	defb 000h,000h,000h,010h,000h,050h,00bh,0c5h,02ch,03ah,000h,000h,000h,010h,000h,050h	; 2f98  .....P..,:.....P
	defb 00bh,0c5h,02ch,035h,000h,000h,000h,010h,000h,050h,00bh,0c5h,02ch,02fh,000h,000h	; 2fa8  ..,5.....P..,/..
	defb 000h,010h,000h,050h,00bh,0c5h,02ch,010h,000h,000h,000h,010h,000h,050h,00bh,0c5h	; 2fb8  ...P..,......P..
	defb 02ch,01ah,000h,000h,000h,010h,001h,0a0h,00bh,03fh,025h,03fh,000h,000h,000h,014h	; 2fc8  ,........?%?....
	defb 001h,0a0h,00bh,0a1h,026h,03fh,000h,000h,000h,016h,002h,040h,00bh,06bh,028h,03fh	; 2fd8  ....&?.....@.k(?
	defb 000h,000h,000h,016h,002h,0b0h,00bh,017h,02ah,03fh,000h,000h,000h,010h,003h,0c0h	; 2fe8  ........*?......
	defb 00bh,0e7h,02bh,020h,000h,000h,000h,0cbh,03ch,01fh,0cbh,03ch,01fh,0cbh,03ch,01fh	; 2ff8  ..+ ....<..<..<.
	defb 0d6h,008h,047h,016h,002h,0cdh,045h,030h,02ah,08bh,06bh,07dh,0cbh,03ch,01fh,0cbh	; 3008  ..G...E0*.k}.<..
	defb 03ch,01fh,0cbh,03ch,01fh,0c6h,0d4h,04fh,02ah,08eh,06bh,07dh,0cbh,03ch	; 3018  <..<...O*.k}.<

; ======================================================================
; CODIGO 0x3026..0x3114  (238 bytes)
; ======================================================================


esta_a_la_vista:		; Con acarreo si no se ve
	ld e,(iy+000h)		;3026   ; la columna del rival
	ld d,(iy+001h)		;3029   ; la columna, byte alto
	ld hl,(071e6h)		;302c   ; la columna del corredor en el mapa
	push hl			;302f   ; guarda HL: hace falta para otra cosa
	push de			;3030   ; guarda DE: hace falta para otra cosa
	ex de,hl			;3031   ; HL pasa a DE: la columna del corredor en el mapa
	and a			;3032   ; quita el acarreo antes de restar
	sbc hl,de		;3033   ; HL - la columna del corredor en el mapa
	ld a,l			;3035
	pop de			;3036   ; DE otra vez, como en 0x3030
	pop hl			;3037   ; HL otra vez, como en 0x302F
	ret c			;3038   ; sale de esta_a_la_vista si hay acarreo
	ld bc,00018h		;3039   ; 24: para sumarlo
	add hl,bc			;303c   ; HL + 24
	and a			;303d   ; quita el acarreo antes de restar
	sbc hl,de		;303e   ; 24 - DE
	ret c			;3040   ; sale de esta_a_la_vista si hay acarreo
	ex af,af'			;3041   ; guarda A en el otro juego: la linea del corredor en el mapa
	ld hl,(071e9h)		;3042   ; la linea del corredor en el mapa
	ld e,(iy+002h)		;3045   ; la linea del rival
	ld d,(iy+003h)		;3048   ; la linea, byte alto
	push hl			;304b   ; guarda HL: hace falta para otra cosa
	push de			;304c   ; guarda DE: hace falta para otra cosa
	ex de,hl			;304d   ; HL pasa a DE: la linea del corredor en el mapa
	and a			;304e   ; quita el acarreo antes de restar
	sbc hl,de		;304f   ; HL - la linea del corredor en el mapa
	ld a,l			;3051
	pop de			;3052   ; DE otra vez, como en 0x304C
	pop hl			;3053   ; HL otra vez, como en 0x304B
	ret c			;3054   ; sale de esta_a_la_vista si hay acarreo
	ld bc,00014h		;3055   ; 20: para sumarlo
	add hl,bc			;3058   ; HL + 20
	and a			;3059   ; quita el acarreo antes de restar
	sbc hl,de		;305a   ; 20 - DE
	ret c			;305c   ; sale de esta_a_la_vista si hay acarreo
	and a			;305d   ; sale sin acarreo, y con Z si A es cero
	ret			;305e   ; sale con Z si A es cero, y sin acarreo de esta_a_la_vista
choca_con_el_corredor:		; Quita energia y frena
	ld a,d			;305f
	add a,00ah		;3060   ; A + 0x0A
	cp 060h		;3062   ; 0x60?
	ret c			;3064   ; sale de choca_con_el_corredor si es menor
	ld a,d			;3065
	cp 06ah		;3066   ; 0x6A?
	ret nc			;3068   ; sale de choca_con_el_corredor si es mayor o igual
	ld a,e			;3069
	add a,006h		;306a   ; A + 6
	cp 048h		;306c   ; 0x48?
	ret c			;306e   ; sale de choca_con_el_corredor si es menor
	ld a,e			;306f
	cp 04eh		;3070   ; 0x4E?
	ret nc			;3072   ; sale de choca_con_el_corredor si es mayor o igual
	ld a,001h		;3073   ; un golpe, si hubiera sonido
	ld (0114bh),a		;3075   ; guarda un sonido que nadie toca
	ld bc,00050h		;3078   ; lo que cuesta un choque
	ld hl,(01a26h)		;307b   ; la energia
	sbc hl,bc		;307e   ; la energia - lo que cuesta un choque
	jr nc,choca_con_el_corredor_1		;3080   ; no: adelante, a 0x3085: la energia
	ld hl,00001h		;3082   ; que no llegue a cero
choca_con_el_corredor_1:
	ld (01a26h),hl		;3085   ; guarda la energia
	jp frena_mucho		;3088   ; dieciseis menos, sin bajar de dieciseis
mapa_pequenio:		; Los puntos del primero de los rivales y del corredor
	ld hl,(02f68h)		;308b   ; diecinueve, de diez bytes
	ld a,l			;308e   ; diecinueve, de diez bytes, byte bajo, a A
	srl h		;308f   ; entre 2: diecinueve, de diez bytes
	rra			;3091   ; diecinueve, de diez bytes, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;3092   ; entre 2: diecinueve, de diez bytes
	rra			;3094   ; diecinueve, de diez bytes, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;3095   ; entre 2: diecinueve, de diez bytes
	rra			;3097   ; diecinueve, de diez bytes, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,03fh		;3098   ; diecinueve, de diez bytes, byte bajo + 0x3F
	ld c,a			;309a   ; diecinueve, de diez bytes, byte bajo, a C
	ld hl,(02f6ah)		;309b
	ld a,l			;309e
	srl h		;309f   ; H: entre 2
	rra			;30a1   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;30a2   ; H: entre 2
	rra			;30a4   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;30a5   ; H: entre 2
	rra			;30a7   ; A: a la derecha: el bit 0 sale al acarreo
	srl h		;30a8   ; H: entre 2
	rra			;30aa   ; A: a la derecha: el bit 0 sale al acarreo
	sub 008h		;30ab   ; A - 8
	ld b,a			;30ad
	ld hl,03174h		;30ae   ; la cuenta del parpadeo del mapa
	inc (hl)			;30b1   ; la cuenta del parpadeo del mapa + 1
	ld a,(hl)			;30b2   ; lee la cuenta del parpadeo del mapa
	and 004h		;30b3   ; la cuenta del parpadeo del mapa: solo los bits de 4
	ld e,00fh		;30b5
	jr z,mapa_pequenio_1		;30b7   ; si: adelante, a 0x30BB: uno solo, y corta la lista detras
	ld e,004h		;30b9
mapa_pequenio_1:
	ld d,002h		;30bb
	call pon_un_sprite		;30bd   ; uno solo, y corta la lista detras
	ld hl,(071e6h)		;30c0   ; la columna del corredor en el mapa
	ld a,l			;30c3   ; la columna del corredor en el mapa, byte bajo, a A
	srl h		;30c4   ; entre 2: la columna del corredor en el mapa
	rra			;30c6   ; la columna del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;30c7   ; entre 2: la columna del corredor en el mapa
	rra			;30c9   ; la columna del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;30ca   ; entre 2: la columna del corredor en el mapa
	rra			;30cc   ; la columna del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	add a,042h		;30cd   ; la columna del corredor en el mapa, byte bajo + 0x42
	ld c,a			;30cf   ; la columna del corredor en el mapa, byte bajo, a C
	ld hl,(071e9h)		;30d0   ; la linea del corredor en el mapa
	ld a,l			;30d3   ; la linea del corredor en el mapa, byte bajo, a A
	srl h		;30d4   ; entre 2: la linea del corredor en el mapa
	rra			;30d6   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;30d7   ; entre 2: la linea del corredor en el mapa
	rra			;30d9   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;30da   ; entre 2: la linea del corredor en el mapa
	rra			;30dc   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	srl h		;30dd   ; la linea del corredor en el mapa, byte alto: entre 2
	rra			;30df   ; la linea del corredor en el mapa, byte bajo: a la derecha: el bit 0 sale al acarreo
	sub 006h		;30e0   ; la linea del corredor en el mapa, byte bajo - 6
	ld b,a			;30e2   ; la linea del corredor en el mapa, byte bajo, a B
	ld d,000h		;30e3
	ld e,00ah		;30e5
	call pon_un_sprite		;30e7   ; uno solo, y corta la lista detras
	ld d,001h		;30ea
	ld e,004h		;30ec
	call pon_un_sprite		;30ee   ; uno solo, y corta la lista detras
	ret			;30f1   ; fin de mapa_pequenio
pon_un_sprite:		; Uno solo, y corta la lista detras
	ld hl,01b00h		;30f2
	ld a,d			;30f5
	add a,a			;30f6   ; de doble en doble, hasta por 4
	add a,a			;30f7   ; de doble en doble, hasta por 4
	ld l,a			;30f8
	ld a,b			;30f9
	call un_byte_a_vram		;30fa   ; A, en HL
	inc hl			;30fd   ; HL al byte siguiente, para la proxima
	ld a,c			;30fe
	call un_byte_a_vram		;30ff   ; A, en HL
	inc hl			;3102   ; HL al byte siguiente, para la proxima
	ld a,d			;3103
	add a,a			;3104   ; de doble en doble, hasta por 4
	add a,a			;3105   ; de doble en doble, hasta por 4
	call un_byte_a_vram		;3106   ; A, en HL
	inc hl			;3109   ; HL al byte siguiente, para la proxima
	ld a,e			;310a
	call un_byte_a_vram		;310b   ; A, en HL
	ld hl,01b0ch		;310e
	jp quita_los_sprites		;3111   ; para el VDP en el primero que toque

; ----------------------------------------------------------------------
; DATOS sprites_del_mapa: Tres, de 16 por 16
;   0x3114..0x3174  (96 bytes)
DATA_sprites_del_mapa:
	defb 000h,000h,000h,004h,00ch,013h,020h,040h,020h,013h,00ch,004h,000h,000h,000h,000h	; 3114  ...... @ .......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 3124  ................
	defb 000h,000h,000h,004h,00ch,01fh,03fh,07fh,03fh,01fh,00ch,004h,000h,000h,000h,000h	; 3134  ......?.?.......
	defb 000h,000h,000h,000h,000h,080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h	; 3144  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,000h,000h,000h	; 3154  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3164  ................

; ----------------------------------------------------------------------
; DATOS var_3174: La cuenta del parpadeo del mapa
;   0x3174..0x3183  (15 bytes)
DATA_var_3174:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3174  ...............

; ======================================================================
; CODIGO 0x3183..0x31d2  (79 bytes)
; ======================================================================


las_bolsas_de_comida:		; Cinco por la carretera
	ld iy,031d3h		;3183   ; cinco
	ld b,005h		;3187   ; 5 vueltas
las_bolsas_de_comida_1:
	push bc			;3189   ; guarda BC mientras llama a esta_a_la_vista y pinta_una_figura
	bit 0,(iy+004h)		;318a   ; bit 0 de si ya se ha cogido?
	jr nz,las_bolsas_de_comida_3		;318e   ; si: adelante, a 0x31C9
	call esta_a_la_vista		;3190   ; con acarreo si no se ve
	jr c,las_bolsas_de_comida_3		;3193   ; si: adelante, a 0x31C9
	add a,a			;3195   ; x 8: con acarreo si no se ve
	add a,a			;3196   ; x 8: con acarreo si no se ve
	add a,a			;3197   ; x 8: con acarreo si no se ve
	ld d,a			;3198
	ex af,af'			;3199   ; guarda A en el otro juego
	add a,a			;319a   ; x 8: con acarreo si no se ve
	add a,a			;319b   ; x 8: con acarreo si no se ve
	add a,a			;319c   ; x 8: con acarreo si no se ve
	ld e,a			;319d
	ld b,018h		;319e
	ld c,003h		;31a0
	ld hl,031d2h		;31a2   ; la cuenta de la bolsa que brilla
	ld a,(hl)			;31a5   ; lee la cuenta de la bolsa que brilla
	inc (hl)			;31a6   ; la cuenta de la bolsa que brilla + 1
	and 004h		;31a7   ; cambia de dibujo cada cuatro vueltas
	ld hl,0467bh		;31a9   ; dos dibujos, de 24 por 24
	jr z,las_bolsas_de_comida_2		;31ac   ; si: adelante, a 0x31B1: de C bytes por B lineas, con su mascara
	ld hl,0470bh		;31ae
las_bolsas_de_comida_2:
	push de			;31b1   ; guarda DE mientras llama a pinta_una_figura
	call pinta_una_figura		;31b2   ; de C bytes por B lineas, con su mascara
	pop de			;31b5   ; DE otra vez: con acarreo si no
	call la_coge_el_corredor		;31b6   ; con acarreo si no
	jr c,las_bolsas_de_comida_3		;31b9   ; si: adelante, a 0x31C9
	ld (iy+004h),001h		;31bb   ; ya no vuelve a salir
	ld a,002h		;31bf   ; 2, para un sonido que nadie toca
	ld (0114bh),a		;31c1   ; guarda un sonido que nadie toca
	ld a,03ch		;31c4   ; la energia, al maximo
	ld (01a27h),a		;31c6   ; guarda la energia, byte alto
las_bolsas_de_comida_3:
	ld bc,00005h		;31c9   ; 5: para sumarlo
	add iy,bc		;31cc   ; IY, 5 mas: a lo que sigue
	pop bc			;31ce   ; BC otra vez, como en 0x3189
	djnz las_bolsas_de_comida_1		;31cf   ; repite desde 0x3189, 5 vueltas: bit 0 de si ya se ha cogido
	ret			;31d1   ; fin de las_bolsas_de_comida

; ----------------------------------------------------------------------
; DATOS var_31D2: La cuenta de la bolsa que brilla
;   0x31d2..0x31d3  (1 bytes)
DATA_var_31D2:
	defb 000h	; 31d2

; ----------------------------------------------------------------------
; DATOS bolsas: Cinco: columna, linea y si ya se ha cogido
;   0x31d3..0x31ec  (25 bytes)
DATA_bolsas:
	defb 08fh,004h,07fh,003h,000h,036h,004h,01dh,003h,000h,03fh,004h,005h,002h,000h,054h	; 31d3  .....6....?....T
	defb 004h,093h,001h,000h,03fh,004h,0c6h,000h,000h	; 31e3  ....?....

; ----------------------------------------------------------------------
; DATOS var_31EC: El sitio del corredor en los colores
;   0x31ec..0x31ee  (2 bytes)
DATA_var_31EC:
	defb 000h,000h	; 31ec

; ======================================================================
; CODIGO 0x31ee..0x3209  (27 bytes)
; ======================================================================


la_coge_el_corredor:		; Con acarreo si no
	ld a,d			;31ee
	add a,010h		;31ef   ; A + 0x10
	cp 060h		;31f1   ; 0x60?
	ret c			;31f3   ; sale de la_coge_el_corredor si es menor
	ld a,d			;31f4
	cp 070h		;31f5   ; 0x70?
	jr nc,la_coge_el_corredor_1		;31f7   ; no: adelante, a 0x3206
	ld a,e			;31f9
	add a,00ch		;31fa   ; A + 0x0C
	cp 048h		;31fc   ; 0x48?
	ret c			;31fe   ; sale de la_coge_el_corredor si es menor
	ld a,e			;31ff
	cp 054h		;3200   ; 0x54?
	jr nc,la_coge_el_corredor_1		;3202   ; no: adelante, a 0x3206
	and a			;3204   ; sale sin acarreo, y con Z si A es cero
	ret			;3205   ; sale con Z si A es cero, y sin acarreo de la_coge_el_corredor
la_coge_el_corredor_1:
	scf			;3206   ; acarreo: la_coge_el_corredor dice que no
	ret			;3207   ; sale con acarreo de la_coge_el_corredor
no_hace_nada:		; Un ret
	ret			;3208   ; una rutina vacia: se la llama en cada vuelta y no hace nada

; ----------------------------------------------------------------------
; DATOS variables_del_paso: Un ciclista que no se usa, y la cuenta para ir a
;   medio paso
;   0x3209..0x3212  (9 bytes)
DATA_variables_del_paso:
	defb 000h,000h,000h,000h,07bh,046h,000h,000h,000h	; 3209  ....{F...

; ======================================================================
; CODIGO 0x3212..0x323a  (40 bytes)
; ======================================================================


mira_la_meta:		; Al llegar arriba para los relojes y espera diez vueltas
	ld a,(0323ah)		;3212   ; la cuenta de la meta
	and a			;3215   ; es cero? (la cuenta de la meta)
	jr nz,mira_la_meta_1		;3216   ; no: adelante, a 0x322D: la cuenta de la meta
	ld hl,(071e9h)		;3218   ; la linea del corredor en el mapa
	ld bc,00010h		;321b   ; la meta esta en la linea 16
	and a			;321e   ; quita el acarreo antes de restar
	sbc hl,bc		;321f   ; la linea del corredor en el mapa - la meta esta en la linea 16
	ret nc			;3221   ; sale de mira_la_meta si no hay acarreo
	xor a			;3222   ; A a cero, para los relojes se paran
	ld (01621h),a		;3223   ; los relojes se paran
	ld a,004h		;3226   ; 4, para un sonido que nadie toca
	ld (0114ah),a		;3228   ; guarda un sonido que nadie toca
	ld a,00ah		;322b   ; diez vueltas mas antes de cerrar
mira_la_meta_1:
	dec a			;322d   ; diez vueltas mas antes de cerrar - 1
	ld (0323ah),a		;322e   ; guarda la cuenta de la meta
	ret nz			;3231   ; sale de mira_la_meta si no es cero: la cuenta de la meta
	ld a,005h		;3232   ; 5, para un sonido que nadie toca
	ld (0114ah),a		;3234   ; guarda un sonido que nadie toca
	jp acaba_la_etapa		;3237   ; guarda el tiempo y pasa al jugador siguiente

; ----------------------------------------------------------------------
; DATOS var_323A: La cuenta de la meta
;   0x323a..0x323b  (1 bytes)
DATA_var_323A:
	defb 000h	; 323a

; ----------------------------------------------------------------------
; DATOS ciclistas: Nueve rumbos por cuatro medios pasos, de 24 por 24 puntos:
;   mascara y dibujo
;   0x323b..0x467b  (5184 bytes)
DATA_ciclistas:
	defb 0ffh,002h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h	; 323b  ................
	defb 0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,080h,0ffh,000h,0f5h,015h	; 324b  ................
	defb 07fh,040h,0ffh,000h,0e8h,028h,0bfh,0a0h,0ffh,000h,0edh,02dh,0bfh,0a0h,0ffh,000h	; 325b  .@...(.....-....
	defb 0f2h,012h,07fh,040h,0ffh,000h,0f0h,010h,07fh,040h,0ffh,000h,0f8h,008h,0ffh,080h	; 326b  ...@.....@......
	defb 0ffh,000h,0f8h,008h,0ffh,080h,0ffh,000h,0f7h,017h,07fh,040h,0ffh,000h,0f4h,014h	; 327b  ...........@....
	defb 0ffh,080h,0ffh,000h,0fch,00ch,0ffh,080h,0ffh,000h,0ffh,007h,0ffh,000h,0ffh,000h	; 328b  ................
	defb 0fdh,005h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h	; 329b  ................
	defb 0ffh,000h,0ffh,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 32ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 32bb  ................
	defb 0ffh,000h,0ffh,080h,0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h,0ffh,001h,07fh,040h	; 32cb  .........@.....@
	defb 0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h,0ffh,003h,0ffh,0e0h,0ffh,000h,0fdh,005h	; 32db  .....@..........
	defb 05fh,050h,0ffh,000h,0fah,00ah,02fh,028h,0ffh,000h,0fbh,00bh,06fh,068h,0ffh,000h	; 32eb  _P..../(....oh..
	defb 0fch,004h,09fh,090h,0ffh,000h,0fch,004h,01fh,010h,0ffh,000h,0feh,002h,03fh,020h	; 32fb  ..............? 
	defb 0ffh,000h,0feh,002h,03fh,020h,0ffh,000h,0fdh,005h,0dfh,0d0h,0ffh,000h,0fdh,005h	; 330b  ....? ..........
	defb 03fh,020h,0ffh,000h,0ffh,003h,03fh,020h,0ffh,000h,0ffh,001h,0ffh,0c0h,0ffh,000h	; 331b  ? ....? ........
	defb 0ffh,001h,07fh,040h,0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h,0ffh,001h,07fh,040h	; 332b  ...@.....@.....@
	defb 0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 333b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 334b  ................
	defb 0ffh,000h,0ffh,020h,0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0dfh,050h	; 335b  ... .....P.....P
	defb 0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0ffh,0f8h,0ffh,000h,0ffh,001h	; 336b  .....P..........
	defb 057h,054h,0ffh,000h,0feh,002h,08bh,08ah,0ffh,000h,0feh,002h,0dbh,0dah,0ffh,000h	; 337b  WT..............
	defb 0ffh,001h,027h,024h,0ffh,000h,0ffh,001h,007h,004h,0ffh,000h,0ffh,000h,08fh,088h	; 338b  ..'$............
	defb 0ffh,000h,0ffh,000h,08fh,088h,0ffh,000h,0ffh,001h,077h,074h,0ffh,000h,0ffh,001h	; 339b  ..........wt....
	defb 04fh,048h,0ffh,000h,0ffh,000h,0cfh,0c8h,0ffh,000h,0ffh,000h,0ffh,070h,0ffh,000h	; 33ab  OH...........p..
	defb 0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0dfh,050h	; 33bb  ...P.....P.....P
	defb 0ffh,000h,0ffh,000h,0ffh,020h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 33cb  ..... ..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 33db  ................
	defb 0ffh,000h,0ffh,008h,0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0f7h,014h	; 33eb  ................
	defb 0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0ffh,03eh,0ffh,000h,0ffh,000h	; 33fb  ...........>....
	defb 0d5h,055h,0ffh,000h,0ffh,000h,0a2h,0a2h,0ffh,080h,0ffh,000h,0b6h,0b6h,0ffh,080h	; 340b  .U..............
	defb 0ffh,000h,0c9h,049h,0ffh,000h,0ffh,000h,0c1h,041h,0ffh,000h,0ffh,000h,0e3h,022h	; 341b  ...I.....A....."
	defb 0ffh,000h,0ffh,000h,0e3h,022h,0ffh,000h,0ffh,000h,0ddh,05dh,0ffh,000h,0ffh,000h	; 342b  .....".....]....
	defb 0d3h,052h,0ffh,000h,0ffh,000h,0f3h,032h,0ffh,000h,0ffh,000h,0ffh,01ch,0ffh,000h	; 343b  .R.....2........
	defb 0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0f7h,014h	; 344b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 345b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 346b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h,0ffh,000h,0efh,028h	; 347b  ...............(
	defb 0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,002h,0ffh,0f0h,0ffh,000h,0fdh,005h	; 348b  .....P..........
	defb 05fh,050h,0ffh,000h,0fah,00ah,03fh,020h,0ffh,000h,0fdh,005h,05fh,050h,0ffh,000h	; 349b  _P....? ...._P..
	defb 0fch,004h,09fh,090h,0ffh,000h,0f8h,008h,03fh,020h,0ffh,000h,0f8h,008h,07fh,040h	; 34ab  ........? .....@
	defb 0ffh,000h,0f6h,016h,0ffh,080h,0ffh,000h,0f5h,015h,07fh,040h,0ffh,000h,0fch,00ch	; 34bb  ...........@....
	defb 0ffh,080h,0ffh,000h,0fbh,00bh,0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h	; 34cb  ................
	defb 0f7h,014h,0ffh,000h,0ffh,000h,0efh,028h,0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h	; 34db  .......(........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 34eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 34fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0fbh,00ah	; 350b  ................
	defb 0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h,0ffh,0bch,0ffh,000h,0ffh,001h	; 351b  ................
	defb 057h,054h,0ffh,000h,0feh,002h,08fh,088h,0ffh,000h,0ffh,001h,057h,054h,0ffh,000h	; 352b  WT..........WT..
	defb 0ffh,001h,027h,024h,0ffh,000h,0feh,002h,00fh,008h,0ffh,000h,0feh,002h,01fh,010h	; 353b  ..'$............
	defb 0ffh,000h,0fdh,005h,0bfh,0a0h,0ffh,000h,0fdh,005h,05fh,050h,0ffh,000h,0ffh,003h	; 354b  .........._P....
	defb 03fh,020h,0ffh,000h,0feh,002h,0ffh,0c0h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h	; 355b  ? ..............
	defb 0fdh,005h,0ffh,000h,0ffh,000h,0fbh,00ah,0ffh,000h,0ffh,000h,0ffh,004h,0ffh,000h	; 356b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 357b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 358b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0feh,002h	; 359b  ................
	defb 0ffh,080h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0ffh,02fh,0ffh,000h,0ffh,000h	; 35ab  .........../....
	defb 0d5h,055h,0ffh,000h,0ffh,000h,0a3h,0a2h,0ffh,000h,0ffh,000h,0d5h,055h,0ffh,000h	; 35bb  .U...........U..
	defb 0ffh,000h,0c9h,049h,0ffh,000h,0ffh,000h,083h,082h,0ffh,000h,0ffh,000h,087h,084h	; 35cb  ...I............
	defb 0ffh,000h,0ffh,001h,06fh,068h,0ffh,000h,0ffh,001h,057h,054h,0ffh,000h,0ffh,000h	; 35db  ....oh....WT....
	defb 0cfh,0c8h,0ffh,000h,0ffh,000h,0bfh,0b0h,0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h	; 35eb  .............@..
	defb 0ffh,001h,07fh,040h,0ffh,000h,0feh,002h,0ffh,080h,0ffh,000h,0ffh,001h,0ffh,000h	; 35fb  ...@............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 360b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 361b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h	; 362b  ...........`....
	defb 0bfh,0a0h,0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h,0ffh,00bh,0ffh,0c0h,0ffh,000h	; 363b  .......@........
	defb 0f5h,015h,07fh,040h,0ffh,000h,0e8h,028h,0ffh,080h,0ffh,000h,0f5h,015h,07fh,040h	; 364b  ...@...(.......@
	defb 0ffh,000h,0f2h,012h,07fh,040h,0ffh,000h,0e0h,020h,0ffh,080h,0ffh,000h,0e1h,021h	; 365b  .....@... .....!
	defb 0ffh,000h,0ffh,000h,0dbh,05ah,0ffh,000h,0ffh,000h,0d5h,055h,0ffh,000h,0ffh,000h	; 366b  .....Z.....U....
	defb 0f3h,032h,0ffh,000h,0ffh,000h,0efh,02ch,0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h	; 367b  .2.....,.....P..
	defb 0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h,0bfh,0a0h,0ffh,000h,0ffh,000h,0ffh,040h	; 368b  ...P...........@
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 369b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 36ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 36bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 36cb  ................
	defb 0fbh,00ah,0ffh,000h,0ffh,000h,0f7h,0b4h,0ffh,000h,0ffh,001h,05fh,058h,0ffh,000h	; 36db  ............_X..
	defb 0feh,002h,08fh,088h,0ffh,000h,0feh,002h,05fh,050h,0ffh,000h,0fch,004h,02fh,028h	; 36eb  ........_P..../(
	defb 0ffh,000h,0f8h,008h,01fh,010h,0ffh,000h,0f6h,016h,07fh,060h,0ffh,000h,0f5h,015h	; 36fb  ...........`....
	defb 0ffh,080h,0ffh,000h,0f8h,018h,0ffh,080h,0ffh,000h,0efh,02fh,0ffh,000h,0ffh,000h	; 370b  .........../....
	defb 0dfh,050h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 371b  .P.....`........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 372b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 373b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 374b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h	; 375b  ................
	defb 0feh,002h,0ffh,080h,0ffh,000h,0fdh,02dh,0ffh,000h,0ffh,000h,0d7h,056h,0ffh,000h	; 376b  .......-.....V..
	defb 0ffh,000h,0a3h,0a2h,0ffh,000h,0ffh,000h,097h,094h,0ffh,000h,0ffh,001h,00bh,00ah	; 377b  ................
	defb 0ffh,000h,0feh,002h,007h,004h,0ffh,000h,0fdh,005h,09fh,098h,0ffh,000h,0fdh,005h	; 378b  ................
	defb 07fh,060h,0ffh,000h,0feh,006h,03fh,020h,0ffh,000h,0fbh,00bh,0ffh,0c0h,0ffh,000h	; 379b  .`....? ........
	defb 0f7h,014h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 37eb  .............`..
	defb 0ffh,000h,0bfh,0a0h,0ffh,000h,0ffh,00bh,07fh,040h,0ffh,000h,0f5h,015h,0ffh,080h	; 37fb  .........@......
	defb 0ffh,000h,0e8h,028h,0ffh,080h,0ffh,000h,0e5h,025h,0ffh,000h,0ffh,000h,0c2h,042h	; 380b  ...(.....%.....B
	defb 0ffh,080h,0ffh,000h,081h,081h,0ffh,000h,0ffh,001h,067h,066h,0ffh,000h,0ffh,001h	; 381b  ..........gf....
	defb 05fh,058h,0ffh,000h,0ffh,001h,08fh,088h,0ffh,000h,0feh,002h,0ffh,0f0h,0ffh,000h	; 382b  _X..............
	defb 0fdh,005h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 383b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 384b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 385b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 386b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h	; 387b  ................
	defb 0ffh,000h,0efh,028h,0ffh,000h,0ffh,002h,0dfh,0d0h,0ffh,000h,0fdh,005h,07fh,060h	; 388b  ...(...........`
	defb 0ffh,000h,0fah,00ah,03fh,020h,0ffh,000h,0f9h,009h,07fh,040h,0ffh,000h,0f0h,010h	; 389b  ....? .....@....
	defb 0bfh,0a0h,0ffh,000h,0e0h,020h,07fh,040h,0ffh,000h,0d9h,059h,0ffh,080h,0ffh,000h	; 38ab  ..... .@...Y....
	defb 0d7h,056h,0ffh,000h,0ffh,000h,0e3h,062h,0ffh,000h,0ffh,000h,0bfh,0bch,0ffh,000h	; 38bb  .V.....b........
	defb 0ffh,001h,07fh,040h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h,0ffh,000h,0ffh,000h	; 38cb  ...@............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 38db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 38eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 38fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 390b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,03fh,07fh,040h	; 391b  .............?.@
	defb 0ffh,000h,0cah,04ah,0ffh,080h,0ffh,002h,097h,097h,0ffh,000h,0fdh,005h,023h,022h	; 392b  ...J..........#"
	defb 0ffh,000h,0fah,00ah,017h,014h,0ffh,000h,0f9h,009h,00bh,00ah,0ffh,000h,0f7h,037h	; 393b  ...............7
	defb 037h,034h,0ffh,000h,0cch,04ch,0ffh,0c8h,0ffh,000h,0bfh,0b3h,0ffh,000h,0ffh,000h	; 394b  74...L..........
	defb 0ffh,040h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 395b  .@..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 396b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 397b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 398b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 399b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,030h,0ffh,000h,0ffh,00fh,0dfh,0d0h	; 39ab  .........0......
	defb 0ffh,000h,0f2h,012h,0bfh,0a0h,0ffh,000h,0e5h,0a5h,0ffh,0c0h,0ffh,001h,048h,048h	; 39bb  ..............HH
	defb 0ffh,080h,0feh,002h,085h,085h,0ffh,000h,0feh,002h,042h,042h,0ffh,080h,0fdh,00dh	; 39cb  ..........BB....
	defb 0cdh,0cdh,0ffh,000h,0f3h,013h,03fh,032h,0ffh,000h,0efh,02ch,0ffh,0c0h,0ffh,000h	; 39db  ......?2...,....
	defb 0ffh,010h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 39fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a0b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a2b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,003h,0f7h,0f4h	; 3a3b  ................
	defb 0ffh,000h,0fch,004h,0afh,0a8h,0ffh,000h,0f9h,029h,07fh,070h,0ffh,000h,0d2h,052h	; 3a4b  .........).p...R
	defb 03fh,020h,0ffh,000h,0a1h,0a1h,07fh,040h,0ffh,000h,090h,090h,0bfh,0a0h,0ffh,003h	; 3a5b  ? .....@........
	defb 073h,073h,07fh,040h,0fch,004h,0cfh,0cch,0ffh,080h,0fbh,00bh,0ffh,030h,0ffh,000h	; 3a6b  ss.@.........0..
	defb 0ffh,004h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a8b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3a9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3aab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3abb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,000h,0fdh,0fdh	; 3acb  ................
	defb 0ffh,000h,0ffh,001h,02bh,02ah,0ffh,000h,0feh,00ah,05fh,05ch,0ffh,000h,0f4h,014h	; 3adb  ....+*...._\....
	defb 08fh,088h,0ffh,000h,0e8h,028h,05fh,050h,0ffh,000h,0e4h,024h,02fh,028h,0ffh,000h	; 3aeb  .....(_P...$/(..
	defb 0dch,0dch,0dfh,0d0h,0ffh,001h,033h,033h,0ffh,020h,0feh,002h,0ffh,0cch,0ffh,000h	; 3afb  ......33. ......
	defb 0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b0b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b2b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b4b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h	; 3b5b  ................
	defb 0ffh,006h,0e7h,064h,0ffh,000h,0f9h,009h,09bh,09ah,0ffh,000h,0feh,0feh,017h,017h	; 3b6b  ...d............
	defb 0ffh,0c0h,012h,012h,022h,022h,03fh,020h,0f2h,0f2h,017h,017h,0ffh,0c0h,0fdh,00dh	; 3b7b  ....""? ........
	defb 09bh,09ah,0ffh,000h,0ffh,002h,0e7h,064h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h	; 3b8b  .......d........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3b9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3bab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3bbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3bcb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3bdb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 3beb  ................
	defb 0ffh,001h,0f9h,099h,0ffh,000h,0feh,002h,066h,066h,0ffh,080h,0ffh,03fh,085h,085h	; 3bfb  ........ff...?..
	defb 0ffh,0f0h,0c4h,004h,088h,088h,08fh,088h,0fch,03ch,085h,085h,0ffh,0f0h,0ffh,003h	; 3c0b  .........<......
	defb 066h,066h,0ffh,080h,0ffh,000h,0f9h,099h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h	; 3c1b  ff..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c2b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c4b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3c6b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,080h	; 3c7b  ................
	defb 0ffh,000h,0feh,066h,07fh,040h,0ffh,000h,099h,099h,0bfh,0a0h,0ffh,00fh,0e1h,0e1h	; 3c8b  ...f.@..........
	defb 07fh,07ch,0f1h,001h,022h,022h,023h,022h,0ffh,00fh,021h,021h,07fh,07ch,0ffh,000h	; 3c9b  .|..""#"..!!.|..
	defb 0d9h,0d9h,0bfh,0a0h,0ffh,000h,0feh,026h,07fh,040h,0ffh,000h,0ffh,001h,0ffh,080h	; 3cab  .......&.@......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3cbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ccb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3cdb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ceb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3cfb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h	; 3d0b  ...............`
	defb 0ffh,000h,0ffh,019h,09fh,090h,0ffh,000h,0e6h,026h,06fh,068h,0ffh,003h,0f8h,0f8h	; 3d1b  .........&oh....
	defb 05fh,05fh,0fch,000h,048h,048h,088h,088h,0ffh,003h,0c8h,0c8h,05fh,05fh,0ffh,000h	; 3d2b  __..HH......__..
	defb 0f6h,036h,06fh,068h,0ffh,000h,0ffh,009h,09fh,090h,0ffh,000h,0ffh,000h,0ffh,060h	; 3d3b  .6oh...........`
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3d4b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3d5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3d6b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h	; 3d7b  ................
	defb 0ffh,000h,0feh,002h,0ffh,080h,0ffh,000h,0ffh,003h,0ffh,0d0h,0ffh,000h,0feh,002h	; 3d8b  ................
	defb 0afh,0a8h,0ffh,000h,0ffh,003h,017h,014h,0ffh,000h,0feh,002h,0afh,0a8h,0ffh,000h	; 3d9b  ................
	defb 0feh,002h,04fh,048h,0ffh,000h,0ffh,001h,007h,004h,0ffh,000h,0ffh,000h,087h,084h	; 3dab  ..OH............
	defb 0ffh,000h,0ffh,000h,0dbh,0dah,0ffh,000h,0ffh,000h,0abh,0aah,0ffh,000h,0ffh,000h	; 3dbb  ................
	defb 0cfh,04ch,0ffh,000h,0ffh,000h,0f7h,034h,0ffh,000h,0ffh,000h,0fbh,00ah,0ffh,000h	; 3dcb  .L.....4........
	defb 0ffh,000h,0fbh,00ah,0ffh,000h,0ffh,000h,0fdh,005h,0ffh,000h,0ffh,000h,0ffh,003h	; 3ddb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3deb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3dfb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,001h,07fh,040h	; 3e0b  ...............@
	defb 0ffh,000h,0ffh,000h,0bfh,0a0h,0ffh,000h,0ffh,000h,0ffh,0f4h,0ffh,000h,0ffh,000h	; 3e1b  ................
	defb 0abh,0aah,0ffh,000h,0ffh,000h,0c5h,0c5h,0ffh,000h,0ffh,000h,0abh,0aah,0ffh,000h	; 3e2b  ................
	defb 0ffh,000h,093h,092h,0ffh,000h,0ffh,000h,0c1h,041h,0ffh,000h,0ffh,000h,0e1h,021h	; 3e3b  .........A.....!
	defb 0ffh,000h,0ffh,000h,0f6h,036h,0ffh,080h,0ffh,000h,0eah,02ah,0ffh,080h,0ffh,000h	; 3e4b  .....6.....*....
	defb 0f3h,013h,0ffh,000h,0ffh,000h,0fdh,00dh,0ffh,000h,0ffh,000h,0feh,002h,0ffh,080h	; 3e5b  ................
	defb 0ffh,000h,0feh,002h,0ffh,080h,0ffh,000h,0ffh,001h,07fh,040h,0ffh,000h,0ffh,000h	; 3e6b  ...........@....
	defb 0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e8b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh,000h,0ffh,000h,0dfh,050h	; 3e9b  ......... .....P
	defb 0ffh,000h,0ffh,000h,0efh,028h,0ffh,000h,0ffh,000h,0ffh,03dh,0ffh,000h,0ffh,000h	; 3eab  .....(.....=....
	defb 0eah,02ah,0ffh,080h,0ffh,000h,0f1h,031h,07fh,040h,0ffh,000h,0eah,02ah,0ffh,080h	; 3ebb  .*.....1.@...*..
	defb 0ffh,000h,0e4h,024h,0ffh,080h,0ffh,000h,0f0h,010h,07fh,040h,0ffh,000h,0f8h,008h	; 3ecb  ...$.......@....
	defb 07fh,040h,0ffh,000h,0fdh,00dh,0bfh,0a0h,0ffh,000h,0fah,00ah,0bfh,0a0h,0ffh,000h	; 3edb  .@..............
	defb 0fch,004h,0ffh,0c0h,0ffh,000h,0ffh,003h,07fh,040h,0ffh,000h,0ffh,000h,0bfh,0a0h	; 3eeb  .........@......
	defb 0ffh,000h,0ffh,000h,0bfh,0a0h,0ffh,000h,0ffh,000h,0dfh,050h,0ffh,000h,0ffh,000h	; 3efb  ...........P....
	defb 0ffh,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f0b  .0..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,008h,0ffh,000h,0ffh,000h,0f7h,014h	; 3f2b  ................
	defb 0ffh,000h,0ffh,000h,0fbh,00ah,0ffh,000h,0ffh,000h,0ffh,00fh,0ffh,040h,0ffh,000h	; 3f3b  .............@..
	defb 0fah,00ah,0bfh,0a0h,0ffh,000h,0fch,00ch,05fh,050h,0ffh,000h,0fah,00ah,0bfh,0a0h	; 3f4b  ........_P......
	defb 0ffh,000h,0f9h,009h,03fh,020h,0ffh,000h,0fch,004h,01fh,010h,0ffh,000h,0feh,002h	; 3f5b  ....? ..........
	defb 01fh,010h,0ffh,000h,0ffh,003h,06fh,068h,0ffh,000h,0feh,002h,0afh,0a8h,0ffh,000h	; 3f6b  ......oh........
	defb 0ffh,001h,03fh,030h,0ffh,000h,0ffh,000h,0dfh,0d0h,0ffh,000h,0ffh,000h,0efh,028h	; 3f7b  ..?0...........(
	defb 0ffh,000h,0ffh,000h,0efh,028h,0ffh,000h,0ffh,000h,0f7h,014h,0ffh,000h,0ffh,000h	; 3f8b  .....(..........
	defb 0ffh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3f9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3fab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3fbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,008h,0ffh,000h,0ffh,000h,0f7h,014h	; 3fcb  ................
	defb 0ffh,000h,0ffh,000h,0fbh,00bh,0ffh,040h,0ffh,000h,0feh,006h,0bfh,0a0h,0ffh,000h	; 3fdb  .......@........
	defb 0fch,004h,05fh,050h,0ffh,000h,0feh,002h,09fh,090h,0ffh,000h,0fdh,005h,00fh,008h	; 3feb  .._P............
	defb 0ffh,000h,0feh,002h,007h,004h,0ffh,000h,0ffh,001h,09bh,09ah,0ffh,000h,0ffh,000h	; 3ffb  ................
	defb 0ebh,06ah,0ffh,000h,0ffh,000h,0c7h,046h,0ffh,000h,0ffh,000h,0fdh,03dh,0ffh,000h	; 400b  .j.....F.....=..
	defb 0ffh,000h,0feh,002h,0ffh,080h,0ffh,000h,0ffh,001h,0ffh,000h,0ffh,000h,0ffh,000h	; 401b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 402b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 403b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 404b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,002h,0ffh,000h,0ffh,000h,0fdh,005h	; 405b  ................
	defb 0ffh,000h,0ffh,000h,0feh,002h,0ffh,0d0h,0ffh,000h,0ffh,001h,0afh,0a8h,0ffh,000h	; 406b  ................
	defb 0ffh,001h,017h,014h,0ffh,000h,0ffh,000h,0a7h,0a4h,0ffh,000h,0ffh,001h,043h,042h	; 407b  ..............CB
	defb 0ffh,000h,0ffh,000h,081h,081h,0ffh,000h,0ffh,000h,0e6h,066h,0ffh,080h,0ffh,000h	; 408b  ...........f....
	defb 0fah,01ah,0ffh,080h,0ffh,000h,0f1h,011h,0ffh,080h,0ffh,000h,0ffh,00fh,07fh,040h	; 409b  ...............@
	defb 0ffh,000h,0ffh,000h,0bfh,0a0h,0ffh,000h,0ffh,000h,0ffh,040h,0ffh,000h,0ffh,000h	; 40ab  ...........@....
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 40db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h,0ffh,000h,0ffh,001h	; 40eb  ................
	defb 07fh,040h,0ffh,000h,0ffh,000h,0bfh,0b4h,0ffh,000h,0ffh,000h,0ebh,06ah,0ffh,000h	; 40fb  .@...........j..
	defb 0ffh,000h,0c5h,045h,0ffh,000h,0ffh,000h,0e9h,029h,0ffh,000h,0ffh,000h,0d0h,050h	; 410b  ...E.....).....P
	defb 0ffh,080h,0ffh,000h,0e0h,020h,07fh,040h,0ffh,000h,0f9h,019h,0bfh,0a0h,0ffh,000h	; 411b  ..... .@........
	defb 0feh,006h,0bfh,0a0h,0ffh,000h,0fch,004h,07fh,060h,0ffh,000h,0ffh,003h,0dfh,0d0h	; 412b  .........`......
	defb 0ffh,000h,0ffh,000h,0efh,028h,0ffh,000h,0ffh,000h,0ffh,010h,0ffh,000h,0ffh,000h	; 413b  .....(..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 414b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 415b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 416b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,020h,0ffh,000h,0ffh,000h	; 417b  ........... ....
	defb 0dfh,050h,0ffh,000h,0ffh,000h,0efh,02dh,0ffh,000h,0ffh,000h,0fah,01ah,0ffh,080h	; 418b  .P.....-........
	defb 0ffh,000h,0f1h,011h,07fh,040h,0ffh,000h,0fah,00ah,07fh,040h,0ffh,000h,0f4h,014h	; 419b  .....@.....@....
	defb 03fh,020h,0ffh,000h,0f8h,008h,01fh,010h,0ffh,000h,0feh,006h,06fh,068h,0ffh,000h	; 41ab  ? ..........oh..
	defb 0ffh,001h,0afh,0a8h,0ffh,000h,0ffh,001h,01fh,018h,0ffh,000h,0ffh,000h,0f7h,0f4h	; 41bb  ................
	defb 0ffh,000h,0ffh,000h,0fbh,00ah,0ffh,000h,0ffh,000h,0ffh,004h,0ffh,000h,0ffh,000h	; 41cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 41db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 41eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 41fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 420b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0bfh,0bbh,0ffh,000h,0ffh,000h	; 421b  ................
	defb 0d4h,054h,0ffh,080h,0ffh,000h,0fah,03ah,07fh,050h,0ffh,000h,0f1h,011h,02fh,028h	; 422b  .T.....:.P..../(
	defb 0ffh,000h,0fah,00ah,017h,014h,0ffh,000h,0f4h,014h,027h,024h,0ffh,000h,0fbh,00bh	; 423b  ..........'$....
	defb 03bh,03bh,0ffh,000h,0ffh,004h,0cch,0cch,0ffh,080h,0ffh,000h,0ffh,033h,07fh,040h	; 424b  ;;...........3.@
	defb 0ffh,000h,0ffh,000h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 425b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 426b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 427b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 428b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 429b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,030h,0ffh,000h,0ffh,000h,0efh,02eh,0ffh,0c0h,0ffh,000h	; 42ab  .....0..........
	defb 0f5h,015h,03fh,020h,0ffh,000h,0feh,00eh,09fh,094h,0ffh,000h,0fch,004h,04bh,04ah	; 42bb  ..? ..........KJ
	defb 0ffh,000h,0feh,002h,085h,085h,0ffh,000h,0fdh,005h,009h,009h,0ffh,000h,0feh,002h	; 42cb  ................
	defb 0ceh,0ceh,0ffh,0c0h,0ffh,001h,0f3h,033h,03fh,020h,0ffh,000h,0ffh,00ch,0dfh,0d0h	; 42db  .......3? ......
	defb 0ffh,000h,0ffh,000h,0ffh,030h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 42eb  .....0..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 42fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 430b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 431b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 432b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,000h,0fbh,00bh,0ffh,0b0h,0ffh,000h	; 433b  ................
	defb 0fdh,005h,04fh,048h,0ffh,000h,0ffh,003h,0a7h,0a5h,0ffh,000h,0ffh,001h,012h,012h	; 434b  ..OH............
	defb 0ffh,080h,0ffh,000h,0a1h,0a1h,07fh,040h,0ffh,001h,042h,042h,07fh,040h,0ffh,000h	; 435b  .......@..BB.@..
	defb 0b3h,0b3h,0bfh,0b0h,0ffh,000h,0fch,04ch,0cfh,0c8h,0ffh,000h,0ffh,003h,0f7h,034h	; 436b  .......L.......4
	defb 0ffh,000h,0ffh,000h,0ffh,00ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 437b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 438b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 439b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 43ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 43bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,000h,0feh,002h,0ffh,0ech,0ffh,000h	; 43cb  ................
	defb 0ffh,001h,053h,052h,0ffh,000h,0ffh,000h,0e9h,0e9h,0ffh,040h,0ffh,000h,0c4h,044h	; 43db  ..SR.......@...D
	defb 0bfh,0a0h,0ffh,000h,0e8h,028h,05fh,050h,0ffh,000h,0d0h,050h,09fh,090h,0ffh,000h	; 43eb  .....(_P...P....
	defb 0ech,02ch,0efh,0ech,0ffh,000h,0ffh,013h,033h,032h,0ffh,000h,0ffh,000h,0fdh,0cdh	; 43fb  .,......32......
	defb 0ffh,000h,0ffh,000h,0ffh,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 440b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 441b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 442b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 443b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 444b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 445b  ................
	defb 0f9h,009h,0ffh,098h,0ffh,000h,0f6h,016h,067h,064h,0ffh,000h,0fah,0fah,01fh,01fh	; 446b  ........gd......
	defb 0ffh,0c0h,011h,011h,012h,012h,03fh,020h,0fah,0fah,013h,013h,0ffh,0c0h,0f6h,016h	; 447b  ......? ........
	defb 06fh,06ch,0ffh,000h,0f9h,009h,0ffh,090h,0ffh,000h,0ffh,006h,0ffh,000h,0ffh,000h	; 448b  ol..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 449b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44ab  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 44db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h	; 44eb  ................
	defb 0feh,002h,07fh,066h,0ffh,000h,0fdh,005h,099h,099h,0ffh,000h,0feh,03eh,087h,087h	; 44fb  ...f.........>..
	defb 0ffh,0f0h,0c4h,004h,044h,044h,08fh,088h,0feh,03eh,084h,084h,0ffh,0f0h,0fdh,005h	; 450b  ....DD...>......
	defb 09bh,09bh,0ffh,000h,0feh,002h,07fh,064h,0ffh,000h,0ffh,001h,0ffh,080h,0ffh,000h	; 451b  .......d........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 452b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 453b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 454b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 455b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 456b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 457b  .............`..
	defb 0ffh,000h,09fh,099h,0ffh,080h,0ffh,001h,066h,066h,07fh,040h,0ffh,00fh,0a1h,0a1h	; 458b  ........ff.@....
	defb 0ffh,0fch,0f1h,001h,011h,011h,023h,022h,0ffh,00fh,0a1h,0a1h,03fh,03ch,0ffh,001h	; 459b  ......#"....?<..
	defb 066h,066h,0ffh,0c0h,0ffh,000h,09fh,099h,0ffh,000h,0ffh,000h,0ffh,060h,0ffh,000h	; 45ab  ff...........`..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 45bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 45cb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 45db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 45eb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 45fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,018h,0ffh,000h	; 460b  ................
	defb 0ffh,000h,0e7h,026h,0ffh,060h,0ffh,000h,0d9h,059h,09fh,090h,0ffh,003h,0e8h,0e8h	; 461b  ...&.`...Y......
	defb 07fh,07fh,0fch,000h,044h,044h,048h,048h,0ffh,003h,0e8h,0e8h,04fh,04fh,0ffh,000h	; 462b  ....DDHH....OO..
	defb 0d9h,059h,0bfh,0b0h,0ffh,000h,0e7h,026h,0ffh,040h,0ffh,000h,0ffh,018h,0ffh,000h	; 463b  .Y.....&.@......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 464b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 465b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 466b  ................

; ----------------------------------------------------------------------
; DATOS bolsa_de_comida: Dos dibujos, de 24 por 24
;   0x467b..0x479b  (288 bytes)
DATA_bolsa_de_comida:
	defb 0efh,000h,0cfh,000h,0f7h,000h,0d7h,010h,033h,030h,0ebh,008h,0aah,028h,0ddh,0dch	; 467b  ........30...(..
	defb 0d5h,014h,04ah,048h,0a6h,086h,0d2h,012h,0b9h,039h,0bbh,083h,05dh,01ch,0c1h,001h	; 468b  ..JH.....9..]...
	defb 07bh,003h,043h,000h,0fdh,001h,07dh,001h,0bfh,080h,0fdh,001h,07dh,001h,0bfh,080h	; 469b  {.C...}.....}...
	defb 0fdh,001h,07eh,000h,0bfh,080h,0fdh,001h,07eh,000h,0dfh,0c0h,0feh,000h,0beh,080h	; 46ab  ..~.....~.......
	defb 0dfh,0c0h,0feh,000h,0beh,080h,0dfh,0c0h,0feh,000h,0b1h,081h,0dfh,0c0h,0feh,000h	; 46bb  ................
	defb 08eh,08eh,02fh,020h,0fdh,001h,0f0h,0f0h,017h,010h,0fdh,001h,081h,081h,017h,010h	; 46cb  ../ ............
	defb 0fdh,001h,0c8h,0c8h,0fbh,0f8h,0fdh,001h,044h,044h,08bh,088h,0c5h,001h,07ch,07ch	; 46db  ........DD....||
	defb 00bh,008h,0b9h,039h,0a3h,0a3h,00bh,008h,049h,049h,020h,020h,077h,070h,0a9h,029h	; 46eb  ...9....II  wp.)
	defb 0b3h,0b3h,08fh,080h,0d6h,010h,0fch,0fch,07fh,000h,0efh,000h,003h,000h,0ffh,000h	; 46fb  ................
	defb 0ffh,000h,0cfh,000h,0ffh,000h,0ffh,000h,033h,030h,0ffh,000h,0feh,000h,0ddh,0dch	; 470b  ........30......
	defb 0ffh,000h,0feh,000h,0a6h,086h,0ffh,000h,0fdh,001h,0bbh,083h,07fh,000h,0fdh,001h	; 471b  ................
	defb 07bh,003h,07fh,000h,0fdh,001h,07dh,001h,0bfh,080h,0fdh,001h,07dh,001h,0bfh,080h	; 472b  {.....}.....}...
	defb 0fdh,001h,07eh,000h,0bfh,080h,0fdh,001h,07eh,000h,0dfh,0c0h,0feh,000h,0beh,080h	; 473b  ..~.....~.......
	defb 0dfh,0c0h,0feh,000h,0beh,080h,0dfh,0c0h,0feh,000h,0b1h,081h,0dfh,0c0h,0feh,000h	; 474b  ................
	defb 08eh,08eh,02fh,020h,0fdh,001h,0f0h,0f0h,017h,010h,0fdh,001h,081h,081h,017h,010h	; 475b  ../ ............
	defb 0fdh,001h,0c8h,0c8h,0fbh,0f8h,0fdh,001h,044h,044h,08bh,088h,0fdh,001h,07ch,07ch	; 476b  ........DD....||
	defb 00bh,008h,0fdh,001h,0a3h,0a3h,00bh,008h,0fdh,001h,020h,020h,077h,070h,0fdh,001h	; 477b  ..........  wp..
	defb 0b3h,0b3h,08fh,080h,0feh,000h,0fch,0fch,07fh,000h,0ffh,000h,003h,000h,0ffh,000h	; 478b  ................

; ----------------------------------------------------------------------
; DATOS casillas: Setenta, de 32 por 32 puntos y 4 por 4 colores
;   0x479b..0x6efb  (10080 bytes)
DATA_casillas:
	defb 000h,000h,004h,000h,000h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 479b  ................
	defb 000h,000h,000h,000h,010h,010h,000h,002h,000h,028h,000h,000h,000h,000h,002h,000h	; 47ab  .........(......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,003h,000h,000h	; 47bb  ................
	defb 000h,001h,000h,000h,010h,000h,002h,000h,000h,000h,004h,000h,000h,000h,002h,000h	; 47cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,020h,000h,000h	; 47db  ............. ..
	defb 000h,040h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 47eb  .@.@............
	defb 000h,000h,040h,000h,000h,000h,000h,000h,040h,000h,000h,010h,000h,000h,000h,020h	; 47fb  ..@.....@...... 
	defb 008h,000h,000h,000h,008h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 480b  ................
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 481b                  
	defb 028h,006h,020h,061h,000h,00bh,000h,020h,002h,015h,000h,000h,015h,06ah,002h,000h	; 482b  (. a... .....j..
	defb 0afh,0feh,000h,004h,055h,0ffh,000h,001h,020h,0bdh,080h,000h,001h,057h,080h,005h	; 483b  ....U... ....W..
	defb 054h,0aah,000h,024h,02ah,056h,068h,021h,084h,02fh,0c0h,000h,0c1h,053h,080h,069h	; 484b  T..$*Vh!./...S.i
	defb 002h,0adh,0c0h,050h,003h,0fbh,020h,001h,02fh,0eeh,000h,002h,05dh,0feh,000h,001h	; 485b  ...P.. ./...]...
	defb 0afh,057h,002h,012h,014h,0afh,001h,005h,000h,055h,082h,002h,004h,02ah,080h,001h	; 486b  .W.......U...*..
	defb 00ah,0b6h,040h,012h,021h,05ch,020h,021h,004h,0b5h,001h,004h,020h,00bh,000h,002h	; 487b  ..@.!\ !.... ...
	defb 034h,0efh,080h,005h,07bh,0fch,000h,062h,057h,0deh,010h,011h,00ah,0aah,020h,000h	; 488b  4...{..bW..... .
	defb 021h,056h,011h,002h,004h,02dh,000h,005h,000h,082h,000h,002h,000h,00bh,008h,025h	; 489b  !V...-.........%
	defb 020h,030h,038h,038h,020h,030h,038h,038h,020h,030h,038h,038h,020h,030h,038h,038h	; 48ab   088 088 088 088
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 48bb  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48cb  ................
	defb 0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 48db  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 48eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 48fb  ................
	defb 0bfh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 490b  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 491b  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 492b  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 493b  xxxxxxxxxxxxxxxx
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh	; 494b  ................
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah	; 495b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 496b  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 497b  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 498b  ................
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; 499b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh	; 49ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 49bb  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 49cb  xxxxxxxxxxxxxxxx
	defb 086h,007h,02bh,0ddh,044h,000h,0d4h,0a8h,080h,000h,0a9h,042h,000h,040h,056h,0a8h	; 49db  ..+.D......B.@V.
	defb 020h,000h,07fh,0f5h,080h,000h,0ffh,0aah,000h,001h,0bdh,004h,0a0h,001h,09ah,000h	; 49eb   ...............
	defb 024h,000h,067h,06ah,084h,016h,07bh,09ch,000h,003h,07dh,029h,096h,000h,02ah,083h	; 49fb  $.gj..{...})..*.
	defb 00ah,002h,015h,060h,080h,004h,01fh,0e8h,040h,000h,017h,0f2h,080h,000h,03fh,0b8h	; 4a0b  ...`....@.....?.
	defb 048h,040h,02ah,0f4h,0a0h,080h,0f5h,028h,040h,041h,0a8h,000h,080h,001h,040h,020h	; 4a1b  H@*....(@A....@ 
	defb 048h,002h,061h,050h,084h,004h,02ah,084h,020h,080h,005h,020h,040h,000h,040h,004h	; 4a2b  H.aP..*. .. @.@.
	defb 0a0h,000h,037h,02eh,046h,000h,03fh,0ddh,088h,008h,07bh,0eah,000h,004h,055h,050h	; 4a3b  ..7.F.?...{...UP
	defb 040h,088h,06ah,084h,0a0h,000h,0b4h,020h,040h,000h,041h,000h,0a4h,010h,0d0h,000h	; 4a4b  @.j.... @.A.....
	defb 038h,038h,030h,020h,038h,038h,030h,020h,038h,038h,030h,020h,038h,038h,030h,020h	; 4a5b  880 880 880 880 
	defb 002h,017h,0e2h,0bdh,000h,00ah,0f9h,072h,024h,001h,057h,0a0h,000h,000h,0afh,0e0h	; 4a6b  .......r$.W.....
	defb 001h,050h,007h,0f0h,080h,0bah,08ah,0d0h,010h,04dh,075h,070h,000h,000h,0beh,0e0h	; 4a7b  .P.......Mup....
	defb 000h,005h,06fh,0a0h,024h,022h,0beh,0e0h,000h,011h,05fh,0f8h,002h,002h,0b5h,07ch	; 4a8b  ..o.$"...._....|
	defb 011h,08dh,06ah,08bh,00ah,0ffh,0b7h,080h,000h,057h,0ffh,080h,040h,00dh,07fh,000h	; 4a9b  ..j......W..@...
	defb 005h,040h,0a8h,010h,053h,0b7h,0d8h,018h,001h,06bh,0f8h,000h,000h,011h,060h,000h	; 4aab  .@..S....k....`.
	defb 020h,007h,0e0h,080h,002h,0bfh,0d1h,008h,049h,045h,0e0h,000h,000h,006h,0cch,000h	; 4abb   .......IE......
	defb 00ch,0a9h,088h,000h,086h,017h,040h,020h,050h,0cbh,000h,001h,0a4h,056h,080h,000h	; 4acb  ......@ P....V..
	defb 000h,03dh,082h,000h,001h,0feh,000h,000h,002h,0abh,000h,001h,051h,055h,040h,010h	; 4adb  .=..........QU@.
	defb 020h,020h,030h,038h,020h,020h,030h,038h,020h,030h,038h,038h,020h,030h,038h,038h	; 4aeb    08  08 088 088
	defb 000h,065h,0ffh,0ffh,000h,04ah,0ffh,0ffh,000h,017h,0ffh,0ffh,084h,00bh,0ffh,0ffh	; 4afb  .e...J..........
	defb 000h,017h,0ffh,0ffh,000h,02fh,0ffh,0ffh,000h,097h,0ffh,0ffh,011h,02fh,0ffh,0ffh	; 4b0b  ...../......./..
	defb 000h,05fh,0ffh,0ffh,000h,02fh,0ffh,0ffh,046h,05fh,0ffh,0ffh,004h,0bfh,0ffh,0ffh	; 4b1b  ._.../..F_......
	defb 001h,05fh,0ffh,0ffh,010h,0bfh,0ffh,0ffh,081h,07fh,0ffh,0ffh,002h,0ffh,0ffh,0ffh	; 4b2b  ._..............
	defb 005h,07fh,0ffh,0ffh,012h,0ffh,0ffh,0ffh,041h,07fh,0ffh,0ffh,0c2h,0ffh,0ffh,0ffh	; 4b3b  ........A.......
	defb 015h,0ffh,0ffh,0ffh,012h,0ffh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,08bh,0ffh,0ffh,0ffh	; 4b4b  ................
	defb 015h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0ffh	; 4b5b  ............o...
	defb 01fh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4b6b  ........_.......
	defb 038h,038h,078h,078h,038h,078h,078h,078h,038h,078h,078h,078h,038h,078h,078h,078h	; 4b7b  88xx8xxx8xxx8xxx
	defb 0ffh,0fdh,080h,0cah,0ffh,0fah,003h,0f5h,0ffh,0f4h,007h,0f8h,0ffh,0f8h,006h,0bdh	; 4b8b  ................
	defb 0ffh,0f4h,045h,05ah,0ffh,0e8h,08eh,0bdh,0ffh,0d0h,00bh,054h,0ffh,0e0h,01dh,08ah	; 4b9b  ..EZ.......T....
	defb 0ffh,0d4h,01fh,044h,0ffh,0a0h,01fh,0a0h,0ffh,0c8h,01dh,04ah,0ffh,0a0h,04ah,085h	; 4bab  ...D.......J..J.
	defb 0ffh,040h,00dh,040h,0ffh,080h,01fh,0b2h,0ffh,042h,01fh,0ech,0feh,080h,01fh,0fah	; 4bbb  .@.@.....B......
	defb 0ffh,008h,015h,0d1h,0feh,098h,01ah,0a2h,0fdh,000h,039h,018h,0fah,040h,064h,080h	; 4bcb  ..........9..@d.
	defb 0fch,000h,051h,050h,0fah,002h,068h,002h,0f4h,040h,071h,040h,0f8h,000h,0feh,0a8h	; 4bdb  ..QP..h..@q@....
	defb 0f2h,008h,0ffh,0e4h,0e8h,008h,07dh,0d2h,0f4h,084h,06ah,024h,0e0h,000h,065h,00ah	; 4beb  ......}...j$..e.
	defb 0d0h,000h,0d0h,040h,0e6h,001h,0e8h,000h,0c0h,003h,0f5h,080h,0a0h,002h,0bfh,0a8h	; 4bfb  ...@............
	defb 078h,038h,038h,020h,078h,038h,038h,020h,038h,038h,030h,020h,038h,038h,030h,020h	; 4c0b  x88 x88 880 880 
	defb 000h,000h,002h,000h,000h,040h,000h,004h,084h,026h,010h,012h,0e1h,002h,000h,0a7h	; 4c1b  .....@...&......
	defb 040h,001h,000h,011h,000h,000h,004h,004h,004h,040h,028h,000h,000h,024h,003h,001h	; 4c2b  @........@(..$..
	defb 000h,041h,000h,0a0h,060h,002h,081h,05ch,020h,021h,040h,0bfh,002h,008h,020h,057h	; 4c3b  .A..`..\ !@... W
	defb 000h,080h,006h,00ah,000h,004h,000h,021h,000h,011h,020h,018h,008h,000h,054h,01dh	; 4c4b  .......!.. ...T.
	defb 040h,020h,03ah,0b6h,000h,001h,05dh,043h,000h,084h,087h,0e8h,000h,000h,042h,0d5h	; 4c5b  @ :...]C......B.
	defb 004h,021h,001h,03ah,000h,082h,020h,097h,000h,00fh,051h,00fh,028h,007h,0a9h,097h	; 4c6b  .!.:.. ...Q.(...
	defb 002h,033h,0f4h,02fh,023h,002h,0fah,095h,020h,085h,07fh,04bh,000h,026h,05eh,0b6h	; 4c7b  .3./#... ..K.&^.
	defb 000h,010h,02fh,058h,015h,000h,00ah,0a8h,020h,064h,000h,03ch,000h,02ah,080h,05ah	; 4c8b  ../X.... d.<.*.Z
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,030h,020h,020h,020h,030h	; 4c9b             0   0
	defb 057h,07ah,008h,00bh,06ah,074h,000h,015h,0bdh,0f0h,000h,04bh,02fh,0b8h,002h,017h	; 4cab  Wz..jt.....K/...
	defb 007h,022h,000h,02fh,08bh,080h,000h,0d7h,0e6h,080h,000h,06fh,05dh,000h,020h,01fh	; 4cbb  ."./.......o]. .
	defb 02eh,000h,002h,0bfh,094h,000h,008h,05fh,0b9h,010h,000h,0bfh,0f4h,000h,001h,07fh	; 4ccb  ......._........
	defb 0e4h,000h,034h,0bfh,0f2h,001h,012h,0ffh,0b0h,040h,005h,0ffh,060h,000h,02bh,0ffh	; 4cdb  ..4......@..`.+.
	defb 0a0h,004h,017h,0ffh,060h,010h,02ah,0ffh,050h,000h,017h,0ffh,0d8h,000h,0afh,0ffh	; 4ceb  ....`.*.P.......
	defb 080h,004h,05fh,0ffh,080h,00dh,02fh,0ffh,080h,080h,05fh,0ffh,000h,080h,0bfh,0ffh	; 4cfb  .._.../..._.....
	defb 000h,011h,07fh,0ffh,020h,002h,0bfh,0ffh,000h,001h,07fh,0ffh,000h,004h,0ffh,0ffh	; 4d0b  .... ...........
	defb 000h,041h,07fh,0ffh,000h,00ah,0ffh,0ffh,004h,015h,0ffh,0ffh,000h,00bh,0ffh,0ffh	; 4d1b  .A..............
	defb 030h,038h,038h,038h,038h,038h,038h,078h,038h,038h,038h,078h,038h,038h,078h,078h	; 4d2b  0888888x888x88xx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d3b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d4b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d5b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d6b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d7b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d8b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d9b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dab  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 4dbb  xxxxxxxxxxxxxxxx
	defb 0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0f4h	; 4dcb  ................
	defb 0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh,0e8h,0ffh,0ffh,0ffh,0d0h	; 4ddb  ................
	defb 0ffh,0ffh,0ffh,0a4h,0ffh,0ffh,0ffh,040h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0ffh,040h	; 4deb  .......@.......@
	defb 0ffh,0ffh,0feh,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0feh,080h,0ffh,0ffh,0fdh,000h	; 4dfb  ................
	defb 0ffh,0ffh,0fah,020h,0ffh,0ffh,0fch,000h,0ffh,0ffh,0fbh,002h,0ffh,0ffh,0f0h,02bh	; 4e0b  ... ...........+
	defb 0ffh,0ffh,0e8h,016h,0ffh,0ffh,0f0h,00fh,0ffh,0ffh,0e0h,01bh,0ffh,0ffh,0d4h,01fh	; 4e1b  ................
	defb 0ffh,0ffh,0a4h,01bh,0ffh,0ffh,0c0h,026h,0ffh,0ffh,0a0h,075h,0ffh,0ffh,040h,078h	; 4e2b  .......&...u..@x
	defb 0ffh,0feh,080h,0feh,0ffh,0ffh,008h,0ffh,0ffh,0feh,080h,06eh,0ffh,0fdh,000h,055h	; 4e3b  ...........n...U
	defb 078h,078h,078h,038h,078h,078h,078h,038h,078h,078h,038h,038h,078h,038h,038h,030h	; 4e4b  xxx8xxx8xx88x880
	defb 0c8h,00eh,03fh,008h,018h,00dh,01eh,0d4h,000h,02ah,08fh,088h,000h,03dh,095h,0e0h	; 4e5b  ..?......*...=..
	defb 000h,01fh,04ah,0d0h,000h,01fh,0e1h,062h,000h,03bh,0f4h,0a2h,000h,075h,078h,058h	; 4e6b  ..J....b.;...uxX
	defb 018h,0fah,02eh,080h,000h,0fdh,015h,04ah,000h,0dah,043h,085h,001h,0ech,000h,0c2h	; 4e7b  .......J..C.....
	defb 003h,05eh,008h,040h,00fh,0a7h,014h,000h,017h,049h,00ah,000h,07eh,025h,095h,014h	; 4e8b  .^.@.....I..~%..
	defb 0ffh,012h,0c1h,000h,0efh,0b8h,020h,000h,0b7h,0a8h,088h,000h,0f1h,0d3h,045h,000h	; 4e9b  ...... .......E.
	defb 0e2h,0a1h,082h,000h,0f0h,050h,0c4h,044h,0fdh,001h,060h,080h,05eh,084h,000h,020h	; 4eab  .....P.D..`.^.. 
	defb 0afh,040h,001h,000h,056h,010h,000h,000h,021h,061h,004h,000h,002h,08ah,082h,040h	; 4ebb  .@..V...!a.....@
	defb 050h,020h,000h,002h,038h,006h,020h,082h,014h,000h,000h,040h,000h,000h,000h,000h	; 4ecb  P ..8. ....@....
	defb 038h,038h,030h,020h,038h,030h,020h,020h,030h,020h,020h,020h,020h,020h,020h,020h	; 4edb  880 80  0       
	defb 010h,000h,010h,008h,000h,008h,0c1h,024h,020h,084h,082h,040h,004h,000h,020h,02eh	; 4eeb  .......$ ..@.. .
	defb 040h,010h,046h,01fh,000h,000h,020h,03ah,002h,088h,088h,015h,000h,000h,045h,00bh	; 4efb  @.F... :......E.
	defb 044h,000h,009h,042h,002h,058h,002h,0cbh,010h,00ah,011h,065h,088h,044h,004h,0b3h	; 4f0b  D..B.X.....e.D..
	defb 011h,020h,0c2h,07dh,000h,060h,0f7h,09ah,009h,005h,03ah,0bfh,002h,042h,09dh,0f6h	; 4f1b  . .}.`....:..B..
	defb 001h,020h,0afh,068h,053h,0d0h,017h,0c0h,008h,0e2h,04eh,0a2h,081h,07ch,03ah,000h	; 4f2b  . .hS.....N..|:.
	defb 040h,00fh,076h,000h,088h,037h,0a0h,000h,035h,02bh,0f0h,000h,00eh,0a7h,0c9h,008h	; 4f3b  @.v..7..5+......
	defb 047h,0e1h,080h,004h,025h,0fah,090h,086h,052h,0bfh,0c8h,000h,0a8h,05fh,080h,008h	; 4f4b  G...%...R...._..
	defb 040h,08ah,001h,008h,018h,044h,000h,000h,026h,0bah,000h,011h,083h,0f4h,014h,000h	; 4f5b  @....D..&.......
	defb 020h,020h,020h,020h,020h,020h,020h,030h,020h,020h,038h,038h,020h,030h,038h,038h	; 4f6b         0  88 088
	defb 030h,0dfh,006h,02bh,02ah,036h,010h,015h,00ch,05eh,000h,06fh,00fh,06ch,000h,0bfh	; 4f7b  0..+*6...^.o.l..
	defb 017h,000h,005h,05fh,04eh,060h,042h,0ffh,087h,000h,015h,0ffh,0cah,003h,00bh,0ffh	; 4f8b  ..._N`B.........
	defb 0e7h,022h,055h,0ffh,07fh,008h,0afh,0ffh,0f1h,080h,05fh,0ffh,070h,002h,0ffh,0ffh	; 4f9b  ."U......._.p...
	defb 0e0h,011h,07fh,0ffh,0c0h,00ah,0ffh,0ffh,004h,055h,0ffh,0ffh,022h,02fh,0ffh,0ffh	; 4fab  .........U.."/..
	defb 000h,055h,0ffh,0ffh,002h,0afh,0ffh,0ffh,021h,05fh,0ffh,0ffh,062h,0bfh,0ffh,0ffh	; 4fbb  .U......!_..b...
	defb 005h,07fh,0ffh,0ffh,012h,0dfh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,04bh,0ffh,0ffh,0ffh	; 4fcb  ............K...
	defb 015h,0ffh,0ffh,0ffh,08bh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh	; 4fdb  ........W.../...
	defb 057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 4feb  W......._.......
	defb 030h,038h,038h,078h,038h,038h,078h,078h,038h,078h,078h,078h,038h,078h,078h,078h	; 4ffb  088x88xx8xxx8xxx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0ddh,0ffh,0ffh,0ffh,0eah	; 500b  ................
	defb 0ffh,0ffh,0ffh,0d4h,0ffh,0ffh,0ffh,060h,0ffh,0ffh,0ffh,0d0h,0ffh,0ffh,0feh,0a1h	; 501b  .......`........
	defb 0ffh,0ffh,0fdh,000h,0ffh,0ffh,0feh,000h,0ffh,0ffh,0d5h,000h,0ffh,0ffh,0fah,000h	; 502b  ................
	defb 0ffh,0ffh,051h,000h,0ffh,0ffh,0a8h,001h,0ffh,0fdh,050h,006h,0ffh,0feh,0a0h,00fh	; 503b  ..Q.......P.....
	defb 0ffh,0fdh,000h,01ah,0ffh,0eah,000h,075h,0ffh,0d5h,040h,0f2h,0ffh,0ach,000h,0a8h	; 504b  .......u..@.....
	defb 0ffh,0d6h,000h,0d0h,0ffh,0a8h,001h,0e2h,0ffh,050h,003h,0d5h,0feh,080h,02fh,0e2h	; 505b  .........P..../.
	defb 0f5h,040h,03dh,0d1h,0fah,088h,07ah,0b8h,0f4h,000h,075h,05ch,0e8h,000h,03bh,028h	; 506b  .@=...z...u\..;(
	defb 0d1h,000h,02dh,01ch,0a2h,082h,0fah,040h,050h,001h,075h,022h,080h,007h,0fah,090h	; 507b  ..-....@P.u"....
	defb 078h,078h,078h,038h,078h,078h,038h,038h,078h,038h,038h,030h,038h,038h,030h,020h	; 508b  xxx8xx88x880880 
	defb 024h,002h,010h,03bh,050h,000h,019h,0ddh,000h,000h,0ffh,04fh,000h,003h,07fh,0adh	; 509b  $..;P......O....
	defb 000h,006h,07dh,056h,003h,00eh,0b8h,0e5h,083h,0ddh,05dh,052h,002h,0fah,0bch,0a2h	; 50ab  ..}V......]R....
	defb 082h,0d5h,014h,070h,00dh,06ah,086h,0a8h,03ah,0f5h,04eh,034h,07dh,06bh,092h,058h	; 50bb  ...p.j..:.N4}k.X
	defb 0bch,0b5h,0a0h,008h,07eh,05ah,0c4h,004h,0bdh,031h,042h,008h,05ah,050h,025h,000h	; 50cb  ....~Z...1B.ZP%.
	defb 02fh,028h,002h,000h,006h,010h,0c5h,000h,005h,008h,010h,040h,042h,0d0h,028h,000h	; 50db  /(.........@B.(.
	defb 055h,048h,050h,000h,021h,062h,008h,004h,010h,070h,010h,000h,020h,020h,011h,010h	; 50eb  UHP.!b...p..  ..
	defb 008h,018h,080h,008h,005h,001h,040h,010h,000h,000h,000h,000h,042h,008h,000h,000h	; 50fb  ......@.....B...
	defb 052h,048h,000h,000h,020h,020h,020h,000h,0b0h,040h,000h,010h,000h,000h,000h,000h	; 510b  RH..   ..@......
	defb 038h,038h,030h,030h,038h,030h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 511b  880080          
	defb 000h,000h,000h,009h,000h,008h,045h,043h,008h,002h,00ch,020h,000h,080h,000h,09ah	; 512b  ......EC... ....
	defb 080h,048h,000h,039h,010h,060h,04ah,09ah,022h,000h,0c1h,02dh,000h,000h,002h,05fh	; 513b  .H.9.`J."..-..._
	defb 009h,088h,001h,02fh,092h,0c6h,010h,0d5h,009h,0cah,045h,06eh,025h,0c6h,040h,0afh	; 514b  .../......En%.@.
	defb 003h,0edh,020h,0d6h,008h,073h,019h,07ch,004h,0b1h,0d2h,0aeh,04ah,07ch,0a5h,03ch	; 515b  .. ..s.|....J|.<
	defb 006h,014h,052h,0f8h,013h,04ah,018h,090h,0a1h,097h,03dh,050h,000h,003h,057h,0b0h	; 516b  ..R..J....=P..W.
	defb 028h,011h,02fh,0e2h,015h,00ah,015h,000h,03ah,055h,00eh,080h,010h,0a8h,077h,092h	; 517b  (./.....:U....w.
	defb 040h,056h,03bh,010h,00ah,0e3h,050h,026h,025h,0e7h,02ch,000h,057h,041h,088h,001h	; 518b  @V;...P&%.,.WA..
	defb 02ah,0aah,0e8h,044h,001h,057h,078h,001h,022h,0cah,0d0h,08ah,0c9h,06dh,042h,005h	; 519b  *..D.Wx."....mB.
	defb 020h,020h,020h,020h,020h,020h,020h,030h,020h,020h,030h,038h,020h,030h,038h,038h	; 51ab         0  08 088
	defb 010h,004h,040h,053h,081h,0a4h,0e0h,02fh,00ah,0d2h,072h,05ch,0beh,0edh,0a9h,032h	; 51bb  ..@S.../..r\...2
	defb 08fh,076h,0f2h,0e0h,056h,0abh,0b9h,040h,00dh,077h,076h,020h,016h,0efh,0fch,040h	; 51cb  .v..V..@.wv ...@
	defb 0afh,077h,06ah,020h,057h,0f7h,086h,000h,0aeh,0aeh,000h,000h,07fh,0b8h,000h,080h	; 51db  .wj W...........
	defb 0ebh,000h,000h,008h,0deh,000h,008h,000h,0f8h,000h,000h,000h,0c0h,010h,081h,00ah	; 51eb  ................
	defb 008h,000h,000h,055h,004h,000h,014h,02ah,008h,000h,081h,057h,000h,021h,084h,0bfh	; 51fb  ...U...*...W.!..
	defb 000h,000h,00ah,07fh,021h,008h,0adh,0ffh,000h,002h,057h,0ffh,000h,045h,06fh,0ffh	; 520b  ....!.....W..Eo.
	defb 002h,02ah,0ffh,0ffh,000h,057h,0ffh,0ffh,082h,0afh,0ffh,0ffh,015h,07fh,0ffh,0ffh	; 521b  .*...W..........
	defb 0aah,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 522b  ....W...........
	defb 020h,030h,030h,038h,030h,038h,038h,038h,038h,038h,038h,078h,038h,078h,078h,078h	; 523b   0080888888x8xxx
	defb 0d0h,000h,001h,055h,0a2h,010h,00ah,0afh,000h,000h,025h,07fh,004h,000h,00bh,0ffh	; 524b  ...U......%.....
	defb 000h,003h,056h,0ffh,040h,040h,0afh,0ffh,000h,015h,05fh,0ffh,0c6h,0aah,0ffh,0ffh	; 525b  ..V.@@...._.....
	defb 082h,057h,0ffh,0ffh,000h,0afh,0ffh,0ffh,021h,05fh,0ffh,0ffh,00ah,0ffh,0ffh,0ffh	; 526b  .W......!_......
	defb 055h,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 527b  U.......W.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 528b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 529b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52ab  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52bb  ................
	defb 038h,038h,038h,078h,038h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 52cb  888x8xxxxxxxxxxx
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52eb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 52fb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 530b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0b5h,0ffh,0ffh,0ffh,0e8h	; 531b  ................
	defb 0ffh,0ffh,0feh,0a0h,0ffh,0ffh,0b5h,000h,0ffh,0ffh,0eah,041h,0ffh,0ffh,050h,000h	; 532b  ...........A..P.
	defb 0ffh,0fah,0a8h,000h,0ffh,0f5h,000h,008h,0ffh,0aah,000h,001h,0ffh,050h,004h,003h	; 533b  .............P..
	defb 0fah,024h,00ah,022h,0edh,000h,000h,057h,0b2h,000h,000h,02eh,0d0h,010h,000h,01fh	; 534b  .$."...W........
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,038h,078h,038h,038h,038h	; 535b  xxxxxxxxxxx8x888
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,054h	; 536b  ...............T
	defb 0ffh,0ffh,0ffh,080h,0ffh,0ffh,0fdh,040h,0ffh,0ffh,0eah,003h,0ffh,0ffh,054h,000h	; 537b  .......@......T.
	defb 0ffh,0ffh,0a0h,040h,0ffh,0fdh,040h,0a0h,0ffh,0eah,080h,0c0h,0ffh,054h,012h,060h	; 538b  ...@..@......T.`
	defb 0fah,0a0h,008h,007h,0fdh,006h,010h,00eh,0d2h,004h,000h,03dh,0a8h,002h,000h,05eh	; 539b  ...........=...^
	defb 040h,000h,087h,0ach,080h,0c0h,04eh,0d6h,000h,000h,0bdh,046h,004h,010h,06eh,0abh	; 53ab  @.....N....F..n.
	defb 002h,003h,0d6h,044h,084h,026h,0abh,002h,000h,017h,05fh,0a0h,000h,02fh,01bh,054h	; 53bb  ...D.&...._../.T
	defb 030h,01dh,0adh,0a2h,078h,07fh,095h,094h,0eeh,0eeh,0c8h,002h,075h,0d5h,044h,000h	; 53cb  0...x.......u.D.
	defb 0a3h,0e8h,08ah,008h,048h,0d1h,040h,094h,085h,068h,081h,000h,04ah,098h,040h,040h	; 53db  ....H.@..h..J.@@
	defb 078h,078h,078h,038h,078h,038h,038h,038h,038h,038h,038h,030h,030h,030h,020h,020h	; 53eb  xxx8x888888000  
	defb 000h,000h,000h,00ch,000h,000h,004h,000h,008h,021h,080h,000h,000h,042h,080h,001h	; 53fb  .........!...B..
	defb 000h,000h,000h,002h,000h,000h,000h,041h,002h,000h,002h,001h,040h,040h,010h,011h	; 540b  .......A....@@..
	defb 000h,001h,000h,008h,010h,000h,081h,014h,008h,000h,041h,049h,010h,004h,080h,0c4h	; 541b  ..........AI....
	defb 000h,082h,049h,069h,000h,000h,000h,0e0h,000h,008h,04ch,0b5h,000h,044h,024h,05bh	; 542b  ..Ii......L..D$[
	defb 000h,088h,0f6h,0bdh,008h,094h,067h,07bh,000h,04ah,0b2h,0bdh,008h,09dh,035h,0d7h	; 543b  ......g{.J....5.
	defb 004h,05eh,0bah,0e5h,00eh,01dh,077h,0c0h,044h,08eh,0e5h,040h,02ah,0afh,0c0h,001h	; 544b  .^....w.D..@*...
	defb 045h,0cfh,0a0h,010h,06ah,0d7h,041h,008h,03dh,0ebh,020h,010h,09dh,036h,000h,004h	; 545b  E...j.A.=. ..6..
	defb 046h,01ch,002h,000h,084h,000h,00ch,000h,018h,000h,040h,004h,070h,000h,000h,020h	; 546b  F.........@.p.. 
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,030h,030h,038h,030h,038h,038h,038h	; 547b           0080888
	defb 000h,000h,000h,080h,000h,084h,004h,090h,020h,002h,042h,028h,002h,004h,085h,012h	; 548b  ........ .B(....
	defb 010h,040h,042h,009h,0a9h,030h,091h,020h,010h,0b0h,012h,0b4h,0c9h,01ah,031h,060h	; 549b  .@B..0. ......1`
	defb 09dh,093h,03ah,094h,0c9h,022h,095h,092h,04ch,091h,02eh,0d5h,0bdh,02ah,08dh,0c6h	; 54ab  ..:.."..L....*..
	defb 05ah,085h,006h,0edh,0adh,093h,09dh,0deh,0feh,087h,02ah,0efh,0bdh,0abh,05dh,07fh	; 54bb  Z.........*...].
	defb 05fh,057h,0aeh,0fah,0b9h,08fh,0dfh,0efh,0f0h,031h,0f7h,0ffh,001h,000h,009h,0f8h	; 54cb  _W.......1......
	defb 000h,002h,014h,070h,000h,001h,000h,000h,018h,002h,000h,001h,010h,040h,000h,020h	; 54db  ...p.........@. 
	defb 008h,004h,000h,002h,000h,001h,010h,011h,000h,008h,000h,000h,004h,000h,000h,082h	; 54eb  ................
	defb 040h,044h,000h,000h,00ah,0aah,002h,048h,055h,055h,055h,0a5h,0abh,0feh,0bbh,0fah	; 54fb  @D.....HUUU.....
	defb 020h,020h,020h,020h,030h,030h,030h,030h,038h,038h,038h,038h,038h,038h,038h,038h	; 550b      000088888888
	defb 05fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh	; 551b  _......._.../...
	defb 01fh,0ffh,0ffh,0ffh,02bh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh,00bh,0ffh,0ffh,0ffh	; 552b  ....+...........
	defb 025h,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,005h,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh	; 553b  %...............
	defb 000h,07fh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,001h,07fh,0ffh,0ffh,000h,0bfh,0ffh,0ffh	; 554b  ................
	defb 004h,05fh,0ffh,0ffh,000h,03fh,0ffh,0ffh,040h,0dfh,0ffh,0ffh,0d4h,00fh,0ffh,0ffh	; 555b  ._...?..@.......
	defb 068h,017h,0ffh,0ffh,0f0h,00fh,0ffh,0ffh,0d8h,007h,0ffh,0ffh,0f8h,02bh,0ffh,0ffh	; 556b  h............+..
	defb 0d8h,025h,0ffh,0ffh,064h,003h,0ffh,0ffh,0aeh,005h,0ffh,0ffh,01eh,002h,0ffh,0ffh	; 557b  .%..d...........
	defb 07fh,001h,07fh,0ffh,0ffh,010h,0ffh,0ffh,076h,001h,07fh,0ffh,0aah,000h,0bfh,0ffh	; 558b  ........v.......
	defb 038h,078h,078h,078h,038h,078h,078h,078h,038h,038h,078h,078h,030h,038h,038h,078h	; 559b  8xxx8xxx88xx088x
	defb 0d0h,010h,05eh,0eah,0a8h,000h,02eh,056h,0d2h,000h,00fh,0bdh,0e8h,040h,01dh,0f4h	; 55ab  ..^....V.....@..
	defb 0f4h,000h,044h,0e0h,0ebh,000h,001h,0d1h,0f6h,000h,001h,067h,0f8h,004h,000h,0bah	; 55bb  ..D........g....
	defb 0fdh,040h,000h,074h,0fah,010h,000h,029h,0fdh,000h,008h,09dh,0feh,080h,000h,02fh	; 55cb  .@.t...)......./
	defb 0fdh,02ch,000h,027h,0ffh,048h,080h,04fh,0ffh,0a0h,002h,00dh,0ffh,0d4h,000h,006h	; 55db  .,.'.H.O........
	defb 0ffh,0e8h,020h,005h,0ffh,054h,008h,006h,0ffh,0e8h,000h,00ah,0ffh,0f5h,000h,01bh	; 55eb  .. ..T..........
	defb 0ffh,0fah,020h,001h,0ffh,0f4h,0b0h,001h,0ffh,0fah,001h,001h,0ffh,0fdh,001h,000h	; 55fb  .. .............
	defb 0ffh,0feh,088h,000h,0ffh,0fdh,040h,004h,0ffh,0feh,080h,000h,0ffh,0ffh,020h,000h	; 560b  ......@....... .
	defb 0ffh,0feh,082h,000h,0ffh,0ffh,050h,000h,0ffh,0ffh,0a8h,020h,0ffh,0ffh,0d0h,000h	; 561b  ......P.... ....
	defb 038h,038h,038h,030h,078h,038h,038h,038h,078h,038h,038h,038h,078h,078h,038h,038h	; 562b  8880x888x888xx88
	defb 000h,040h,000h,000h,020h,000h,002h,000h,048h,008h,064h,021h,0e5h,000h,040h,087h	; 563b  .@.. ...H.d!..@.
	defb 088h,000h,080h,002h,020h,020h,000h,000h,000h,014h,002h,020h,080h,0c0h,024h,000h	; 564b  ....  ..... ..$.
	defb 005h,000h,082h,000h,03ah,081h,040h,006h,0fdh,002h,084h,004h,0eah,004h,010h,040h	; 565b  ....:.@........@
	defb 050h,060h,001h,000h,084h,000h,020h,000h,018h,004h,088h,000h,0b8h,02ah,000h,010h	; 566b  P`.... ......*..
	defb 06dh,05ch,004h,002h,0c2h,0bah,080h,000h,017h,0e1h,021h,000h,0abh,042h,000h,000h	; 567b  m\........!..B..
	defb 05ch,080h,084h,020h,0e9h,004h,041h,000h,0f0h,08ah,0f0h,000h,0e9h,095h,0e0h,014h	; 568b  \.. ..A.........
	defb 0f4h,02fh,0cch,040h,0a9h,05fh,040h,0c4h,0d2h,0feh,0a1h,004h,06dh,07ah,064h,000h	; 569b  ./.@._@.....mzd.
	defb 01ah,0f4h,008h,000h,015h,050h,000h,0a8h,03ch,000h,026h,004h,05ah,001h,054h,000h	; 56ab  .....P..<.&.Z.T.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,030h,020h,020h,020h,030h,020h,020h,020h	; 56bb          0   0   
	defb 053h,001h,0bfh,0ffh,0afh,0c0h,05fh,0ffh,01fh,0e0h,02fh,0ffh,0bdh,060h,01fh,0ffh	; 56cb  S....._.../..`..
	defb 05ah,0a2h,02fh,0ffh,0bdh,071h,017h,0ffh,02ah,0d0h,00bh,0ffh,051h,0b8h,007h,0ffh	; 56db  Z./..q..*...Q...
	defb 022h,0f8h,02bh,0ffh,005h,0f8h,005h,0ffh,052h,0b8h,013h,0ffh,0a1h,052h,005h,0ffh	; 56eb  ".+.....R....R..
	defb 002h,0b0h,002h,0ffh,04dh,0f8h,001h,0ffh,037h,0f8h,042h,0ffh,05fh,0f8h,001h,07fh	; 56fb  ....M...7.B._...
	defb 08bh,0a8h,010h,0ffh,045h,058h,019h,07fh,018h,09ch,000h,0bfh,001h,026h,002h,05fh	; 570b  ....EX.......&._
	defb 00ah,08ah,000h,03fh,040h,016h,040h,05fh,002h,08eh,002h,02fh,015h,07fh,000h,01fh	; 571b  ...?@.@_.../....
	defb 027h,0ffh,010h,04fh,04bh,0beh,010h,017h,024h,056h,021h,02fh,050h,0a6h,000h,007h	; 572b  '..OK...$V!/P...
	defb 002h,00bh,000h,00bh,000h,017h,080h,067h,001h,0afh,0c0h,003h,015h,0fdh,040h,005h	; 573b  .......g......@.
	defb 020h,038h,038h,078h,020h,038h,038h,078h,020h,030h,038h,038h,020h,030h,038h,038h	; 574b   88x 88x 088 088
	defb 0ffh,0ffh,0a6h,000h,0ffh,0ffh,052h,000h,0ffh,0ffh,0e8h,000h,0ffh,0ffh,0d0h,021h	; 575b  ......R........!
	defb 0ffh,0ffh,0e8h,000h,0ffh,0ffh,0f4h,000h,0ffh,0ffh,0e9h,000h,0ffh,0ffh,0f4h,088h	; 576b  ................
	defb 0ffh,0ffh,0fah,000h,0ffh,0ffh,0f4h,000h,0ffh,0ffh,0fah,062h,0ffh,0ffh,0fdh,020h	; 577b  ...........b... 
	defb 0ffh,0ffh,0fah,080h,0ffh,0ffh,0fdh,008h,0ffh,0ffh,0feh,081h,0ffh,0ffh,0ffh,040h	; 578b  ...............@
	defb 0ffh,0ffh,0feh,0a0h,0ffh,0ffh,0ffh,048h,0ffh,0ffh,0feh,082h,0ffh,0ffh,0ffh,043h	; 579b  .......H.......C
	defb 0ffh,0ffh,0ffh,0a8h,0ffh,0ffh,0ffh,048h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0ffh,0d1h	; 57ab  .......H........
	defb 0ffh,0ffh,0ffh,0a8h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0e8h,0ffh,0ffh,0ffh,0f6h	; 57bb  ................
	defb 0ffh,0ffh,0ffh,0f8h,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh	; 57cb  ................
	defb 078h,078h,038h,038h,078h,078h,078h,038h,078h,078h,078h,038h,078h,078h,078h,038h	; 57db  xx88xxx8xxx8xxx8
	defb 0bdh,047h,0e8h,040h,04eh,09fh,050h,000h,005h,0eah,080h,024h,007h,0f5h,000h,000h	; 57eb  .G.@N.P....$....
	defb 00fh,0e0h,00ah,080h,00bh,051h,05dh,001h,00eh,0aeh,0b2h,008h,007h,07dh,000h,000h	; 57fb  .....Q]......}..
	defb 005h,0f6h,0a0h,000h,007h,07dh,044h,024h,01fh,0fah,088h,000h,03eh,0adh,040h,040h	; 580b  .....}D$....>.@@
	defb 0d1h,056h,0b1h,088h,001h,0edh,0ffh,050h,001h,0ffh,0eah,000h,000h,0feh,0b0h,002h	; 581b  .V.....P........
	defb 008h,015h,002h,0a0h,018h,01bh,0edh,0cah,000h,01fh,0d6h,080h,000h,006h,088h,000h	; 582b  ................
	defb 001h,007h,0e0h,004h,010h,08bh,0fdh,040h,000h,007h,0a2h,092h,000h,033h,060h,000h	; 583b  .......@.....3`.
	defb 000h,011h,095h,030h,004h,002h,0e8h,061h,080h,000h,0d3h,00ah,000h,001h,06ah,025h	; 584b  ...0...a......j%
	defb 000h,041h,0bch,000h,000h,000h,07fh,080h,080h,000h,0d5h,040h,008h,002h,0aah,08ah	; 585b  .A.........@....
	defb 038h,030h,020h,020h,038h,030h,020h,020h,038h,038h,030h,020h,038h,038h,030h,020h	; 586b  80  80  880 880 
	defb 090h,000h,000h,000h,0c2h,0a2h,010h,000h,004h,030h,040h,010h,059h,000h,001h,000h	; 587b  .........0@.Y...
	defb 09ch,000h,012h,001h,059h,052h,006h,008h,0b4h,083h,000h,044h,0fah,040h,000h,000h	; 588b  ....YR.....D.@..
	defb 0f4h,080h,011h,090h,0abh,008h,063h,049h,076h,0a2h,053h,090h,0f5h,002h,063h,0a4h	; 589b  ......cIv.S...c.
	defb 06bh,004h,0b7h,0c0h,03eh,098h,0ceh,010h,075h,04bh,08dh,020h,03ch,0a5h,03eh,052h	; 58ab  k...>...uK. <.>R
	defb 01fh,04ah,028h,060h,009h,018h,052h,0c8h,00ah,0bch,0e9h,085h,00dh,0eah,0c0h,000h	; 58bb  .J(`..R.........
	defb 047h,0f4h,088h,014h,000h,0a8h,050h,0a8h,001h,070h,0aah,05ch,049h,0eeh,015h,008h	; 58cb  G.....P..p.\I...
	defb 008h,0dch,06ah,002h,064h,00ah,0c7h,050h,000h,034h,0e7h,0a4h,080h,011h,082h,0eah	; 58db  ..j.d..P.4......
	defb 022h,017h,055h,054h,080h,01eh,0eah,080h,051h,00bh,053h,044h,0a0h,042h,0b6h,093h	; 58eb  ".UT....Q.SD.B..
	defb 020h,020h,020h,020h,030h,020h,020h,020h,038h,030h,020h,020h,038h,038h,030h,020h	; 58fb      0   80  880 
	defb 0dch,008h,040h,024h,0bbh,098h,000h,00ah,0f2h,0ffh,000h,000h,0b5h,0feh,0c0h,000h	; 590b  ..@$............
	defb 06ah,0beh,060h,000h,0a7h,01dh,070h,0c0h,04ah,0bah,0bbh,0c1h,045h,03dh,05fh,040h	; 591b  j.`...p.J...E=_@
	defb 00eh,028h,0abh,041h,015h,061h,056h,0b0h,02ch,072h,0afh,05ch,01ah,049h,0d6h,0beh	; 592b  .(.A.aV.,r.\.I..
	defb 010h,005h,0adh,03dh,020h,023h,05ah,07eh,010h,042h,08ch,0bdh,000h,0a4h,00ah,05ah	; 593b  ...= #Z~.B.....Z
	defb 000h,040h,014h,0f4h,000h,0a3h,008h,060h,002h,008h,010h,0a0h,000h,014h,00bh,042h	; 594b  .@.....`.......B
	defb 000h,00ah,012h,0aah,020h,010h,046h,084h,000h,008h,00eh,008h,008h,088h,004h,004h	; 595b  .... .F.........
	defb 010h,001h,018h,010h,008h,002h,080h,0a0h,000h,000h,000h,000h,000h,000h,010h,042h	; 596b  ...............B
	defb 000h,000h,012h,04ah,000h,004h,004h,004h,008h,000h,002h,00dh,000h,000h,000h,000h	; 597b  ...J............
	defb 030h,030h,038h,038h,020h,020h,030h,038h,020h,020h,020h,020h,020h,020h,020h,020h	; 598b  0088  08        
	defb 0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0bbh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh	; 599b  ...._.......W...
	defb 02bh,0ffh,0ffh,0ffh,006h,0ffh,0ffh,0ffh,00bh,0ffh,0ffh,0ffh,085h,07fh,0ffh,0ffh	; 59ab  +...............
	defb 000h,0bfh,0ffh,0ffh,000h,07fh,0ffh,0ffh,000h,0abh,0ffh,0ffh,000h,05fh,0ffh,0ffh	; 59bb  ............._..
	defb 000h,08ah,0ffh,0ffh,080h,015h,0ffh,0ffh,060h,00ah,0bfh,0ffh,0f0h,005h,07fh,0ffh	; 59cb  ........`.......
	defb 058h,000h,0bfh,0ffh,0aeh,000h,057h,0ffh,04fh,002h,0abh,0ffh,015h,000h,035h,0ffh	; 59db  X.....W.O.....5.
	defb 00bh,000h,06bh,0ffh,047h,080h,015h,0ffh,0abh,0c0h,00ah,0ffh,047h,0f4h,001h,07fh	; 59eb  ..k.G.......G...
	defb 08bh,0bch,002h,0afh,01dh,05eh,011h,05fh,03ah,0aeh,000h,02fh,014h,0dch,000h,017h	; 59fb  .....^._:../....
	defb 038h,0b4h,000h,08bh,002h,05fh,041h,045h,044h,0aeh,080h,00ah,009h,05fh,0e0h,001h	; 5a0b  8...._AED...._..
	defb 038h,078h,078h,078h,038h,038h,078h,078h,030h,038h,038h,078h,020h,030h,038h,038h	; 5a1b  8xxx88xx088x 088
	defb 0d4h,060h,0fbh,00ch,0a8h,008h,06ch,054h,0f6h,000h,07ah,030h,0fdh,000h,036h,0f0h	; 5a2b  .`....lT..z0..6.
	defb 0fah,0a0h,000h,0e8h,0ffh,042h,006h,072h,0ffh,0a8h,000h,0e1h,0ffh,0d0h,0c0h,053h	; 5a3b  .....B.r.......S
	defb 0ffh,0aah,044h,0e7h,0ffh,0f5h,010h,0feh,0ffh,0fah,001h,08fh,0ffh,0ffh,040h,00eh	; 5a4b  ..D...........@.
	defb 0ffh,0feh,088h,007h,0ffh,0ffh,050h,003h,0ffh,0ffh,0aah,020h,0ffh,0ffh,0f4h,044h	; 5a5b  ......P.... ...D
	defb 0ffh,0ffh,0aah,000h,0ffh,0ffh,0f5h,040h,0ffh,0ffh,0fah,084h,0ffh,0ffh,0fdh,046h	; 5a6b  .......@.......F
	defb 0ffh,0ffh,0feh,0a0h,0ffh,0ffh,0fbh,048h,0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0ffh,0d2h	; 5a7b  .......H........
	defb 0ffh,0ffh,0ffh,0a8h,0ffh,0ffh,0ffh,0d1h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0f4h	; 5a8b  ................
	defb 0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fah,0ffh,0ffh,0ffh,0fdh	; 5a9b  ................
	defb 078h,038h,038h,030h,078h,078h,038h,038h,078h,078h,078h,038h,078h,078h,078h,038h	; 5aab  x880xx88xxx8xxx8
	defb 010h,008h,000h,008h,024h,083h,010h,000h,002h,041h,021h,004h,074h,004h,000h,020h	; 5abb  ....$....A!.t.. 
	defb 0f8h,062h,008h,002h,05ch,004h,000h,000h,0a8h,011h,011h,040h,0d0h,0a2h,000h,000h	; 5acb  .b..\......@....
	defb 042h,090h,000h,022h,0d3h,040h,01ah,040h,0a6h,088h,050h,008h,0cdh,020h,022h,011h	; 5adb  B..".@.@..P.. ".
	defb 0beh,043h,004h,088h,059h,0efh,006h,000h,0fdh,05ch,0a0h,090h,06fh,0b9h,042h,040h	; 5aeb  .C..Y....\..o.B@
	defb 016h,0f5h,004h,080h,003h,0e8h,00bh,0cah,045h,072h,047h,010h,000h,05ch,03eh,081h	; 5afb  ........ErG..\>.
	defb 000h,06eh,0f0h,002h,000h,005h,0ech,011h,000h,00fh,0d4h,0ach,010h,093h,0e5h,070h	; 5b0b  .n.............p
	defb 020h,001h,087h,0e2h,061h,009h,05fh,0a4h,000h,013h,0fdh,04ah,010h,001h,0fah,015h	; 5b1b   ...a._....J....
	defb 010h,080h,051h,002h,000h,000h,022h,018h,088h,000h,05dh,064h,000h,028h,02fh,0c1h	; 5b2b  ..Q..."...]d.(/.
	defb 020h,020h,020h,020h,030h,020h,020h,020h,038h,038h,020h,020h,038h,038h,030h,020h	; 5b3b      0   88  880 
	defb 010h,0fch,070h,013h,02bh,078h,0b0h,018h,011h,0f1h,054h,000h,007h,0a9h,0bch,000h	; 5b4b  ..p.+x....T.....
	defb 00bh,052h,0f8h,000h,046h,087h,0f8h,000h,045h,02fh,0dch,000h,01ah,01eh,0aeh,000h	; 5b5b  .R..F...E/......
	defb 001h,074h,05fh,018h,052h,0a8h,0bfh,000h,0a1h,0c2h,05bh,000h,043h,000h,037h,080h	; 5b6b  .t_.R.....[.C.7.
	defb 002h,010h,07ah,0c0h,000h,028h,0e5h,0f0h,000h,050h,092h,0e8h,028h,0a9h,0a4h,07eh	; 5b7b  ..z..(...P..(..~
	defb 000h,083h,048h,0ffh,000h,004h,01dh,0f7h,000h,011h,015h,0edh,000h,0a2h,0cbh,08fh	; 5b8b  ..H.............
	defb 000h,041h,085h,047h,022h,023h,00ah,00fh,001h,006h,080h,0bfh,004h,000h,021h,07ah	; 5b9b  .A.G"#........!z
	defb 000h,080h,002h,0f5h,000h,000h,008h,06ah,000h,020h,086h,084h,002h,041h,051h,040h	; 5bab  .......j. ...AQ@
	defb 040h,000h,004h,00ah,041h,004h,060h,01ch,002h,000h,000h,028h,000h,000h,000h,000h	; 5bbb  @...A.`....(....
	defb 020h,030h,038h,038h,020h,020h,030h,038h,020h,020h,020h,030h,020h,020h,020h,020h	; 5bcb   088  08   0    
	defb 030h,000h,000h,000h,000h,020h,000h,000h,000h,001h,084h,010h,080h,001h,042h,000h	; 5bdb  0.... ........B.
	defb 040h,000h,000h,000h,082h,000h,000h,000h,080h,040h,000h,040h,088h,008h,002h,002h	; 5beb  @........@.@....
	defb 010h,000h,080h,000h,028h,081h,000h,008h,092h,082h,000h,010h,023h,001h,020h,008h	; 5bfb  ....(.......#. .
	defb 096h,092h,041h,000h,007h,000h,000h,000h,0adh,032h,010h,000h,0dah,024h,022h,000h	; 5c0b  ..A......2...$".
	defb 0bdh,06fh,011h,000h,0deh,0e6h,029h,010h,0bdh,04dh,052h,000h,0ebh,0ach,0b9h,010h	; 5c1b  .o....)..MR.....
	defb 0a7h,05dh,07ah,020h,003h,0eeh,0b8h,070h,002h,0a7h,071h,022h,080h,003h,0f5h,054h	; 5c2b  .]z ...p..q"...T
	defb 008h,005h,0f3h,0a2h,010h,082h,0ebh,056h,008h,004h,0d7h,0bch,020h,000h,06ch,0b9h	; 5c3b  .......V.... .l.
	defb 000h,040h,038h,062h,000h,030h,000h,021h,020h,002h,000h,018h,004h,000h,000h,00eh	; 5c4b  .@8b.0.! .......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,038h,030h,030h,020h,038h,038h,038h,030h	; 5c5b          800 8880
	defb 07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,057h,0ffh,0ffh,0ffh,02ah,0ffh,0ffh,0ffh	; 5c6b  ........W...*...
	defb 001h,0ffh,0ffh,0ffh,002h,0bfh,0ffh,0ffh,0c0h,057h,0ffh,0ffh,000h,02ah,0ffh,0ffh	; 5c7b  .........W...*..
	defb 002h,005h,0ffh,0ffh,005h,002h,0bfh,0ffh,003h,001h,057h,0ffh,006h,048h,02ah,0ffh	; 5c8b  ..........W..H*.
	defb 0e0h,010h,005h,05fh,070h,008h,060h,0bfh,0bch,000h,020h,04bh,07ah,000h,040h,015h	; 5c9b  ..._p.`... Kz.@.
	defb 035h,0e1h,000h,002h,06bh,072h,003h,001h,062h,0bdh,000h,000h,0d5h,076h,008h,020h	; 5cab  5...kr..b....v. 
	defb 022h,06bh,0c0h,040h,040h,0d5h,064h,021h,005h,0fah,0e8h,000h,02ah,0d8h,0f4h,000h	; 5cbb  "k.@@.d!....*...
	defb 045h,0b5h,0b8h,00ch,029h,0a9h,0feh,01eh,040h,013h,077h,077h,000h,022h,0abh,0aeh	; 5ccb  E...)...@.ww."..
	defb 010h,051h,017h,0c5h,029h,002h,08bh,012h,000h,081h,016h,0a1h,002h,002h,019h,052h	; 5cdb  .Q..)..........R
	defb 038h,078h,078h,078h,038h,038h,038h,078h,030h,038h,038h,038h,020h,020h,030h,030h	; 5ceb  8xxx888x0888  00
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5cfb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d0b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5d1b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 5d2b  ................
	defb 0ffh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,0adh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh	; 5d3b  ...._...........
	defb 005h,07fh,0ffh,0ffh,000h,0adh,0ffh,0ffh,082h,057h,0ffh,0ffh,000h,00ah,0ffh,0ffh	; 5d4b  .........W......
	defb 000h,015h,05fh,0ffh,010h,000h,0afh,0ffh,080h,000h,055h,0ffh,0c0h,020h,00ah,0ffh	; 5d5b  .._.......U.. ..
	defb 044h,050h,024h,05fh,0eah,000h,000h,0b7h,074h,000h,000h,04dh,0f8h,000h,008h,00bh	; 5d6b  DP$_....t..M....
	defb 078h,078h,078h,078h,078h,078h,078h,078h,038h,078h,078h,078h,038h,038h,038h,078h	; 5d7b  xxxxxxxx8xxx888x
	defb 0aah,080h,000h,00bh,0f5h,050h,008h,045h,0feh,0a4h,000h,000h,0ffh,0d0h,000h,020h	; 5d8b  .....P.E....... 
	defb 0ffh,06ah,0c0h,000h,0ffh,0f5h,002h,002h,0ffh,0fah,0a8h,000h,0ffh,0ffh,055h,063h	; 5d9b  .j............Uc
	defb 0ffh,0ffh,0eah,041h,0ffh,0ffh,0f5h,000h,0ffh,0ffh,0fah,084h,0ffh,0ffh,0ffh,050h	; 5dab  ...A...........P
	defb 0ffh,0ffh,0ffh,0aah,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0fdh	; 5dbb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5dcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5ddb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5deb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5dfb  ................
	defb 078h,038h,038h,038h,078h,078h,078h,038h,078h,078h,078h,078h,078h,078h,078h,078h	; 5e0b  x888xxx8xxxxxxxx
	defb 0cah,002h,020h,008h,0f4h,007h,025h,081h,03ah,04eh,04bh,050h,04ch,095h,0b7h,07dh	; 5e1b  .. ...%.:NKPL..}
	defb 007h,04fh,06eh,0f1h,002h,09dh,0d5h,06ah,004h,06eh,0eeh,0b0h,002h,03fh,0f7h,068h	; 5e2b  .On....j.n...?.h
	defb 004h,056h,0eeh,0f5h,000h,061h,0efh,0eah,000h,000h,075h,075h,001h,000h,01dh,0feh	; 5e3b  .V...a....uu....
	defb 010h,000h,000h,0d7h,000h,010h,000h,07bh,000h,000h,000h,01fh,050h,081h,008h,003h	; 5e4b  .......{....P...
	defb 0aah,000h,000h,010h,054h,028h,000h,020h,0eah,081h,000h,010h,0fdh,021h,084h,000h	; 5e5b  ....T(. .....!..
	defb 0feh,050h,000h,000h,0ffh,0b5h,010h,084h,0ffh,0eah,040h,000h,0ffh,0f6h,0a2h,000h	; 5e6b  .P........@.....
	defb 0ffh,0ffh,054h,040h,0ffh,0ffh,0eah,000h,0ffh,0ffh,0f5h,041h,0ffh,0ffh,0feh,0a8h	; 5e7b  ..T@.......A....
	defb 0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh	; 5e8b  ...U............
	defb 038h,030h,030h,020h,038h,038h,038h,030h,078h,038h,038h,038h,078h,078h,078h,038h	; 5e9b  800 8880x888xxx8
	defb 004h,000h,000h,000h,000h,000h,004h,000h,000h,000h,00ch,000h,000h,000h,000h,000h	; 5eab  ................
	defb 001h,000h,000h,000h,002h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,004h	; 5ebb  ................
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,008h,004h,000h,000h,00ch,002h,000h	; 5ecb  @...............
	defb 000h,000h,005h,000h,000h,000h,002h,000h,00ch,000h,000h,000h,020h,010h,000h,000h	; 5edb  ............ ...
	defb 0f7h,07bh,03bh,0f7h,0ddh,0ddh,0cdh,09ch,09ah,088h,088h,0cch,08dh,08dh,08dh,088h	; 5eeb  .{;.............
	defb 0cfh,0ceh,0aeh,0cdh,0eah,0aah,0cch,08eh,0cch,0cch,0ach,0cch,0dah,0cch,0cch,0ceh	; 5efb  ................
	defb 0fch,088h,0eah,08ch,0aeh,0d8h,0dch,0cdh,0cch,0ech,0cch,0abh,0cah,08ch,0aah,0cch	; 5f0b  ................
	defb 0ach,0aah,0cch,0cch,0cch,0cch,0c8h,088h,0cch,0cch,0aah,08ch,0a8h,0a8h,0cch,0c8h	; 5f1b  ................
	defb 020h,020h,020h,020h,020h,020h,020h,020h,010h,010h,010h,010h,010h,010h,010h,010h	; 5f2b          ........
	defb 000h,0c0h,000h,000h,020h,000h,002h,000h,040h,004h,000h,020h,020h,000h,000h,000h	; 5f3b  .... ...@..  ...
	defb 000h,080h,000h,000h,001h,000h,060h,000h,000h,000h,000h,000h,020h,003h,000h,000h	; 5f4b  ......`..... ...
	defb 0ffh,0ffh,0dfh,080h,0dbh,049h,0a4h,080h,092h,06dh,036h,082h,09bh,069h,0a4h,082h	; 5f5b  .....I...m6..i..
	defb 0d3h,069h,0b6h,080h,0d2h,04dh,0a6h,080h,09ah,06dh,034h,088h,0d3h,0efh,03eh,080h	; 5f6b  .i...M...m4...>.
	defb 0d3h,04dh,0b4h,080h,0dah,06dh,065h,004h,0d3h,049h,0a5h,008h,09ah,049h,035h,006h	; 5f7b  .M...me..I...I5.
	defb 0dbh,04dh,035h,060h,09eh,079h,0e5h,054h,0dbh,069h,075h,000h,092h,049h,035h,000h	; 5f8b  .M5`.y.T.iu..I5.
	defb 092h,04dh,0a5h,000h,0dah,049h,027h,000h,09bh,06dh,027h,000h,0d2h,049h,037h,000h	; 5f9b  .M...I'..m'..I7.
	defb 09bh,069h,0b7h,000h,0ffh,0ffh,0feh,010h,008h,004h,001h,0cah,0ffh,0ffh,0ffh,000h	; 5fab  .i..............
	defb 020h,020h,020h,020h,010h,010h,010h,020h,010h,010h,010h,020h,010h,010h,010h,020h	; 5fbb      ... ... ... 
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0b3h,0c0h,071h,0cdh,0b3h,0c0h,071h,0cdh	; 5fcb  ..........q...q.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 5fdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,061h,081h,087h	; 5feb  .............a..
	defb 0ceh,067h,0e7h,0b3h,0c4h,063h,0e7h,033h,0cah,0e3h,0e7h,003h,0ceh,067h,0e7h,003h	; 5ffb  .g...c.3.....g..
	defb 0eeh,061h,0efh,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 600b  .a.3............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 601b  ................
	defb 0b3h,0c0h,071h,0cdh,0b3h,0c0h,071h,0cdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 602b  ..q...q.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 603b  ................
	defb 078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h,078h	; 604b  xxxxxxxxxxxxxxxx
	defb 008h,001h,040h,020h,0ffh,0ffh,0ffh,0ffh,0fdh,0efh,0ddh,0fdh,0bah,0dah,0aah,0aah	; 605b  ..@ ............
	defb 0deh,0adh,0ddh,0ddh,0adh,0ceh,0eah,0ech,0d8h,088h,0ach,0d8h,0cch,0aeh,0c8h,08ch	; 606b  ................
	defb 0e8h,0cch,08ah,0cch,0dch,0eah,0ech,0aah,08ah,0dch,0dch,0ddh,0cch,08ch,0cah,0cch	; 607b  ................
	defb 0aeh,0aeh,0c8h,0ach,0cdh,0cch,0ach,0c8h,0c8h,0a8h,0cch,08ch,0ech,0cah,0ceh,08ch	; 608b  ................
	defb 0dah,0cfh,0adh,0c8h,0cch,08ch,0cch,0cch,0a8h,0a8h,0cch,0c8h,0cch,0cch,0aah,08ch	; 609b  ................
	defb 0cch,0cch,0c8h,088h,0ach,0aah,0cch,0cch,0cah,08ch,0aah,0cch,0cch,0ech,0cch,0abh	; 60ab  ................
	defb 0aeh,0d8h,0fch,0ddh,0fch,088h,0eah,08ch,0d8h,0cch,0cch,0ceh,0cch,0cch,0ach,0cch	; 60bb  ................
	defb 0eah,0aah,0cch,08eh,0cfh,0ceh,0aeh,0cdh,08dh,08dh,08dh,088h,0d8h,0c8h,098h,0cch	; 60cb  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 60db  ................
	defb 008h,001h,040h,020h,0ffh,0ffh,0ffh,0ffh,0fdh,0efh,0ddh,0fdh,0bah,0dah,0aah,0aah	; 60eb  ..@ ............
	defb 0deh,0adh,0ddh,0ddh,0adh,0ceh,0eah,0ech,0d8h,089h,0ffh,0dah,0cch,0adh,000h,08ch	; 60fb  ................
	defb 0e8h,0cbh,07eh,0cch,0dch,0dfh,07eh,0aah,089h,0ffh,06eh,0ddh,0cfh,0ffh,056h,0cch	; 610b  ..~...~...n...V.
	defb 0bbh,0ffh,07eh,0ach,0dfh,0ffh,001h,0cah,0dfh,0ffh,0f6h,08ch,0efh,0ffh,041h,0ach	; 611b  ..~...........A.
	defb 0dfh,0ffh,0a5h,0c8h,0cfh,0fdh,0ffh,0cch,0bbh,0aeh,0cch,0cah,0cch,0cch,0aah,08ch	; 612b  ................
	defb 0cch,0cch,0c8h,08ah,0ach,0aah,0cch,0cch,0cah,08ch,0aah,0cch,0cch,0ech,0cch,0abh	; 613b  ................
	defb 0aeh,0d8h,0fch,0ddh,0fch,088h,0eah,08ch,0dah,0cch,0cch,0ceh,0cch,0cch,0ach,0cch	; 614b  ................
	defb 0eah,0aah,0cch,08eh,0cfh,0ceh,0aeh,0cdh,08dh,08dh,08dh,088h,0d8h,0c8h,098h,0cch	; 615b  ................
	defb 010h,010h,010h,010h,010h,010h,018h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; 616b  ................
	defb 0a8h,0a8h,0cch,0c8h,0cch,0cch,0aah,08ch,0cch,0cch,0c8h,088h,0ach,0aah,0cch,0cch	; 617b  ................
	defb 0cah,08ch,0aah,0cch,0cch,0ech,0cch,0abh,0aeh,0d8h,0fch,0ddh,0fch,088h,0eah,08ch	; 618b  ................
	defb 0dah,0cch,0cch,0ceh,0cch,0cch,0ach,0cch,0eah,0aah,0cch,08eh,0cfh,0ceh,0aeh,0cdh	; 619b  ................
	defb 08dh,08dh,08dh,088h,0dah,0c8h,098h,0cch,0adh,09dh,0cdh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61ab  ................
	defb 0a9h,03ah,050h,069h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61bb  .:Pi............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61cb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 61db  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,0dfh,0ffh,07fh,0dfh,023h,046h,0a2h,078h	; 61eb  ............#F.x
	defb 010h,010h,010h,010h,010h,010h,010h,010h,028h,028h,028h,028h,020h,020h,020h,020h	; 61fb  ........((((    
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 620b  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 621b  ................
	defb 07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 622b  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; 623b  ................
	defb 07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; 624b  ................
	defb 07fh,0ffh,0ffh,0ffh,05fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 625b  ...._...........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh	; 626b  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0afh,07ch,0bbh,0f7h,051h,09fh,077h,04ah	; 627b  .........|..Q.wJ
	defb 020h,038h,038h,038h,020h,038h,038h,038h,020h,038h,038h,038h,020h,020h,020h,020h	; 628b   888 888 888    
	defb 000h,080h,000h,0ffh,000h,040h,000h,0f3h,000h,080h,000h,0fdh,000h,086h,000h,07bh	; 629b  .....@.........{
	defb 018h,040h,000h,0d1h,000h,080h,00ch,0fbh,000h,080h,000h,0d1h,000h,000h,000h,0ffh	; 62ab  .@..............
	defb 000h,000h,000h,0ffh,000h,080h,010h,0f5h,000h,080h,000h,07bh,018h,010h,000h,0d1h	; 62bb  ...........{....
	defb 000h,040h,000h,0f9h,000h,080h,000h,0f5h,000h,040h,080h,0f9h,000h,080h,000h,0dfh	; 62cb  .@.......@......
	defb 006h,000h,000h,07fh,000h,020h,000h,075h,080h,080h,000h,0fbh,000h,080h,000h,0d1h	; 62db  ..... .u........
	defb 000h,000h,060h,0f9h,000h,000h,000h,0d3h,000h,00ch,000h,0d1h,008h,080h,000h,0ffh	; 62eb  ..`.............
	defb 008h,040h,000h,0ffh,000h,080h,004h,0d5h,000h,000h,000h,07bh,000h,000h,000h,071h	; 62fb  .@.........{...q
	defb 004h,086h,000h,0d9h,000h,040h,020h,0f5h,000h,080h,001h,0f9h,000h,040h,001h,0ffh	; 630b  .....@ ......@..
	defb 02fh,00dh,00dh,030h,02fh,00dh,00dh,030h,02fh,00dh,00dh,030h,02fh,00dh,00dh,030h	; 631b  /..0/..0/..0/..0
	defb 0fbh,080h,000h,000h,0dah,080h,000h,000h,0aeh,080h,000h,000h,0dbh,080h,060h,000h	; 632b  ..............`.
	defb 08ah,080h,000h,018h,0cfh,000h,000h,000h,08bh,000h,003h,000h,0ffh,000h,000h,000h	; 633b  ................
	defb 0fbh,000h,000h,000h,0aeh,006h,000h,000h,0dah,000h,000h,000h,0cah,000h,00ch,018h	; 634b  ................
	defb 08eh,000h,000h,000h,0ceh,000h,000h,000h,08ah,008h,000h,000h,0fah,000h,000h,000h	; 635b  ................
	defb 0feh,000h,000h,060h,0bah,000h,000h,000h,0cah,000h,060h,001h,09ah,000h,000h,000h	; 636b  ...`......`.....
	defb 08fh,000h,000h,000h,0cbh,000h,000h,000h,08bh,000h,000h,000h,0ffh,000h,000h,010h	; 637b  ................
	defb 0feh,080h,000h,010h,0bah,080h,000h,000h,0cbh,080h,000h,000h,0aeh,080h,000h,000h	; 638b  ................
	defb 0dah,080h,060h,020h,08bh,080h,000h,000h,08bh,000h,000h,000h,0ffh,000h,000h,000h	; 639b  ..` ............
	defb 030h,028h,02fh,02fh,030h,02fh,02fh,02fh,030h,028h,02fh,02fh,030h,028h,02fh,02fh	; 63ab  0(//0///0(//0(//
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0fch,057h,0f7h,0f8h,0f8h	; 63bb  ............W...
	defb 00bh,0d2h,0b8h,0c0h,006h,0d4h,07ch,000h,000h,080h,038h,009h,0c0h,000h,000h,040h	; 63cb  ......|...8....@
	defb 008h,000h,003h,009h,002h,033h,034h,000h,000h,069h,050h,010h,000h,000h,000h,000h	; 63db  .....34..iP.....
	defb 084h,000h,001h,000h,000h,0c0h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h	; 63eb  ................
	defb 008h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h	; 63fb  ................
	defb 000h,006h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h	; 640b  ................
	defb 000h,000h,080h,000h,000h,000h,001h,000h,000h,000h,000h,000h,040h,0c0h,000h,000h	; 641b  ............@...
	defb 000h,000h,000h,000h,000h,001h,080h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 642b  ................
	defb 02ch,02ch,02ch,02ch,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 643b  ,,,,////////////
	defb 0ffh,0ffh,040h,000h,077h,0dfh,060h,000h,00ah,0bfh,022h,0c0h,001h,05fh,005h,062h	; 644b  ..@.w.`...".._.b
	defb 040h,07fh,00eh,0b0h,018h,03fh,01ah,030h,000h,07eh,01ch,0a0h,004h,07fh,01eh,060h	; 645b  @....?.0.~.....`
	defb 024h,0fdh,00dh,0c2h,000h,0feh,017h,004h,00ch,0f5h,002h,080h,006h,04bh,003h,020h	; 646b  $............K. 
	defb 002h,002h,040h,044h,001h,000h,000h,000h,008h,060h,000h,080h,005h,004h,000h,004h	; 647b  ..@D.....`......
	defb 020h,010h,03fh,008h,000h,000h,01bh,000h,000h,009h,017h,000h,000h,08ch,00bh,010h	; 648b   .?.............
	defb 000h,044h,083h,000h,000h,000h,003h,000h,060h,002h,001h,004h,000h,000h,001h,006h	; 649b  .D......`.......
	defb 000h,020h,048h,0fdh,000h,000h,060h,0ffh,000h,000h,010h,07fh,001h,080h,002h,00fh	; 64ab  . H...`.........
	defb 000h,001h,010h,007h,020h,000h,008h,047h,000h,000h,000h,043h,000h,000h,001h,001h	; 64bb  .... ..G...C....
	defb 02ch,02ch,020h,020h,02fh,02ch,020h,020h,02fh,02fh,02ch,020h,02fh,02fh,02fh,02ch	; 64cb  ,,  /,  //, ///,
	defb 001h,000h,040h,0ffh,002h,020h,061h,0ffh,003h,008h,020h,0feh,000h,004h,000h,0f0h	; 64db  ..@.. a... .....
	defb 000h,000h,000h,0f0h,010h,040h,000h,0f0h,001h,080h,020h,0c0h,000h,000h,010h,0c2h	; 64eb  .....@.... .....
	defb 040h,0fdh,0f7h,080h,000h,0ffh,0fbh,008h,000h,0ffh,0f0h,000h,004h,0ffh,000h,000h	; 64fb  @...............
	defb 008h,0feh,000h,0c0h,004h,0feh,002h,000h,008h,0ffh,000h,018h,040h,0ffh,088h,000h	; 650b  ............@...
	defb 0feh,07fh,080h,000h,0ffh,0bfh,0c4h,000h,0ffh,01fh,0e4h,080h,0ffh,02fh,0c0h,000h	; 651b  ............./..
	defb 0efh,09fh,080h,006h,0ffh,000h,008h,000h,0f4h,000h,000h,000h,0f8h,014h,040h,000h	; 652b  ..............@.
	defb 0f8h,000h,01ah,000h,0fch,020h,030h,020h,0fch,041h,000h,000h,0fch,040h,000h,000h	; 653b  ..... 0 .A...@..
	defb 0f8h,0c8h,018h,000h,0f1h,000h,000h,000h,0e0h,000h,000h,002h,000h,000h,080h,000h	; 654b  ................
	defb 020h,020h,020h,02ch,020h,02ch,02ch,02ch,02ch,02ch,02ch,02fh,02ch,02fh,02fh,02fh	; 655b     , ,,,,,,/,///
	defb 090h,000h,000h,018h,0c2h,080h,000h,000h,0c8h,0c0h,000h,000h,0c8h,043h,000h,000h	; 656b  .............C..
	defb 0c0h,080h,000h,000h,0e2h,040h,000h,000h,0f2h,000h,000h,000h,0f0h,000h,000h,0c0h	; 657b  .....@..........
	defb 0f0h,000h,000h,000h,0f9h,000h,000h,000h,0f8h,020h,000h,000h,0f9h,030h,040h,000h	; 658b  ......... ...0@.
	defb 0f8h,010h,000h,000h,0f0h,010h,000h,000h,0f1h,000h,000h,004h,0f9h,000h,000h,000h	; 659b  ................
	defb 0f0h,002h,000h,000h,0f0h,040h,002h,000h,0e4h,040h,000h,000h,0c0h,020h,000h,000h	; 65ab  .....@...@... ..
	defb 0c8h,040h,000h,000h,0c8h,000h,080h,000h,0e0h,080h,000h,000h,0e2h,000h,000h,000h	; 65bb  .@..............
	defb 0f2h,000h,000h,060h,0f0h,086h,000h,000h,0f0h,000h,000h,000h,0e4h,000h,000h,000h	; 65cb  ...`............
	defb 0c0h,040h,020h,006h,0c8h,048h,000h,000h,081h,020h,000h,000h,090h,000h,001h,080h	; 65db  .@ ..H... ......
	defb 02ch,02fh,02fh,02fh,02ch,02fh,02fh,02fh,02ch,02fh,02fh,02fh,02ch,02fh,02fh,02fh	; 65eb  ,///,///,///,///
	defb 000h,000h,000h,000h,000h,041h,080h,000h,000h,000h,000h,010h,018h,000h,003h,000h	; 65fb  .....A..........
	defb 000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h	; 660b  ................
	defb 020h,000h,040h,060h,001h,080h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,000h	; 661b   .@`............
	defb 000h,000h,000h,000h,000h,006h,000h,000h,000h,000h,000h,000h,001h,000h,000h,010h	; 662b  ................
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,002h,000h,000h,020h,000h,000h,000h	; 663b  ............ ...
	defb 000h,000h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h,020h,000h,000h	; 664b  ............. ..
	defb 000h,000h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,010h	; 665b  ................
	defb 000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 666b  ................
	defb 02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh,02fh	; 667b  ////////////////
	defb 024h,01bh,09eh,082h,003h,02fh,0f5h,0a0h,011h,07fh,0abh,074h,04bh,0ebh,050h,0e8h	; 668b  $..../.....tK.P.
	defb 030h,0d4h,085h,058h,06bh,0a8h,008h,08ch,035h,053h,044h,016h,05fh,085h,0cah,02ah	; 669b  0..Xk...5SD._..*
	defb 0bfh,053h,085h,004h,076h,0a9h,042h,02ah,0bdh,062h,090h,081h,07fh,0d1h,042h,012h	; 66ab  .S..v.B*.b....B.
	defb 0f5h,0f0h,008h,029h,07fh,0edh,015h,012h,0ffh,070h,0bah,025h,0fah,0b5h,05dh,003h	; 66bb  ...).....p.%..].
	defb 0fdh,054h,0b6h,015h,0eeh,0a8h,004h,02bh,0fdh,0d1h,04ah,097h,0bbh,0b8h,01ch,00eh	; 66cb  .T.....+..J.....
	defb 07fh,0ddh,00eh,085h,075h,0bah,014h,04ah,03fh,074h,08ah,016h,0fdh,0aah,024h,0cah	; 66db  ....u..J?t....$.
	defb 0bfh,055h,041h,0b6h,057h,0eah,0a9h,0ech,0cbh,0b7h,055h,074h,057h,0fdh,0eah,0b0h	; 66eb  .UA.W.....UtW...
	defb 00dh,0efh,077h,068h,043h,05fh,0dfh,0d0h,028h,05ah,0dfh,000h,000h,021h,069h,000h	; 66fb  ..whC_..(Z...!i.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 670b                  
	defb 0c8h,000h,008h,0b8h,076h,080h,037h,057h,0ffh,014h,0ffh,0ffh,0ffh,0efh,0bdh,0dfh	; 671b  ....v.7W........
	defb 0afh,0ffh,057h,0fdh,0feh,0ffh,0bbh,0ffh,057h,0ffh,0ffh,057h,0efh,0ffh,07bh,0beh	; 672b  ..W.....W..W..{.
	defb 07fh,0dfh,0ddh,0fdh,096h,0beh,0efh,0ffh,07fh,0f5h,07fh,0eeh,0bah,0efh,07ah,0bfh	; 673b  ..............z.
	defb 075h,0dfh,0dfh,075h,0fah,0feh,0bbh,0feh,0ffh,05fh,0d5h,0d5h,0fah,0fah,0ffh,0aeh	; 674b  u..u....._......
	defb 05fh,0dfh,057h,055h,0beh,0aeh,0bah,0e2h,05fh,0dfh,0d5h,065h,0abh,0fdh,0aah,0aah	; 675b  _.WU...._..e....
	defb 077h,0d7h,075h,0d5h,0abh,0abh,0afh,0aah,055h,057h,0d7h,0d7h,0aah,0beh,04ah,0aeh	; 676b  w.u.....UW....J.
	defb 075h,07fh,01fh,055h,0b3h,0b6h,02ah,082h,055h,0fdh,015h,055h,02ah,0ach,0aeh,088h	; 677b  u..U..*.U..U*...
	defb 0f5h,015h,054h,055h,0e0h,0a2h,082h,002h,072h,051h,015h,095h,0a8h,0aah,08ah,0a8h	; 678b  ..TU....rQ......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 679b                  
	defb 080h,024h,000h,000h,0f8h,070h,008h,082h,0fch,010h,061h,080h,0fch,000h,003h,000h	; 67ab  .$...p....a.....
	defb 07eh,0c0h,000h,000h,0efh,0e4h,040h,000h,0f5h,0feh,0e0h,010h,0beh,0ffh,0fch,000h	; 67bb  ~.....@.........
	defb 077h,0ffh,0fch,082h,0dah,0afh,0f8h,004h,07fh,07dh,078h,00ah,0efh,0bbh,0bch,000h	; 67cb  w........}x.....
	defb 07dh,0feh,0f7h,080h,0ebh,0afh,0efh,0c0h,05fh,0ddh,0fah,0e0h,0eah,0bfh,0bbh,070h	; 67db  }......._......p
	defb 05fh,0d5h,0f7h,0d1h,0abh,0beh,0fdh,0f0h,0fdh,0f7h,057h,0b2h,0efh,0efh,0ffh,068h	; 67eb  _.........W....h
	defb 057h,0fdh,075h,0b8h,0aeh,0aeh,0feh,0f4h,055h,055h,0ddh,0dch,0abh,0a3h,0aah,0f0h	; 67fb  W.u.....UU......
	defb 01dh,05dh,0f7h,0f0h,0aah,0aah,0efh,078h,045h,05fh,0d6h,0d8h,0aah,0aah,0afh,0bch	; 680b  .].....xE_......
	defb 054h,045h,045h,056h,0a2h,02ah,0aah,0aeh,011h,075h,011h,0dfh,0aah,02ah,0aah,0afh	; 681b  TEEV.*...u...*..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 682b                  
	defb 055h,055h,0d5h,07fh,0aah,0afh,0efh,0ffh,051h,0d7h,0dfh,05fh,0aeh,0feh,0ffh,0beh	; 683b  UU......Q.._....
	defb 017h,0d7h,05fh,0feh,0bfh,0afh,0bbh,0b0h,01dh,0ddh,0ffh,0f4h,02eh,0fbh,0aeh,0f0h	; 684b  .._.............
	defb 045h,05dh,077h,0b8h,0aah,0bfh,0ffh,078h,054h,055h,0ddh,0e0h,0aah,02ah,0bfh,0e2h	; 685b  E]w....xTU...*..
	defb 05dh,07fh,07fh,0f0h,08eh,0aeh,0fbh,0f0h,055h,05fh,05eh,0f0h,0abh,0abh,0efh,0fch	; 686b  ].......U_^.....
	defb 055h,075h,0d7h,0bch,00ah,0fbh,0fah,0feh,05dh,07fh,07fh,0feh,0aeh,0aah,0afh,0beh	; 687b  Uu......].......
	defb 05fh,057h,07fh,06eh,02eh,0beh,0ffh,0bfh,055h,07fh,05dh,0feh,08ah,0bah,0eah,0bch	; 688b  _W.n....U.].....
	defb 055h,0d5h,0dfh,0f8h,0a8h,0aah,0beh,0fch,045h,055h,0d5h,0fch,00ah,0beh,0eeh,0fch	; 689b  U.......EU......
	defb 045h,0ddh,0ddh,0feh,02ah,0ffh,0fbh,0beh,055h,075h,0d5h,0dfh,0aah,0eeh,0eah,0afh	; 68ab  E...*...Uu......
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 68bb                  
	defb 055h,015h,017h,078h,08eh,02ah,0beh,0f0h,05dh,057h,0ffh,0f8h,08ah,0ebh,0bbh,0fch	; 68cb  U..x.*..]W......
	defb 055h,05fh,057h,0fch,02bh,0aah,0fdh,0fch,047h,017h,0dfh,07ch,0abh,0aeh,0fbh,0f8h	; 68db  U_W.+...G..|....
	defb 055h,075h,07fh,080h,02ah,0bfh,0beh,040h,057h,077h,0feh,010h,0beh,0afh,0fdh,020h	; 68eb  Uu..*..@Ww..... 
	defb 07fh,0fdh,0dah,080h,0bbh,0afh,0f5h,000h,0d5h,0fdh,078h,004h,0afh,0aeh,0ech,082h	; 68fb  ..........x.....
	defb 055h,077h,0deh,006h,0ffh,0beh,0feh,000h,075h,0f5h,0feh,010h,0aeh,0efh,0fch,000h	; 690b  Uw......u.......
	defb 0fbh,0ffh,0fch,000h,0afh,0ffh,0c8h,000h,057h,07fh,080h,000h,0feh,0f6h,000h,008h	; 691b  ........W.......
	defb 0ffh,0e0h,000h,084h,0efh,0f1h,000h,000h,05dh,0f0h,000h,000h,0ffh,0f0h,020h,000h	; 692b  ........]..... .
	defb 0ffh,0f0h,00ah,006h,0ffh,0e0h,004h,00ah,0feh,000h,000h,000h,0e0h,001h,000h,000h	; 693b  ................
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 694b                  
	defb 045h,014h,041h,011h,0aah,0a2h,08ah,0aah,054h,015h,014h,055h,08ah,06ah,0aah,0a8h	; 695b  E.A.....T..U.j..
	defb 057h,015h,055h,051h,0aah,0abh,0aah,008h,055h,057h,055h,015h,0aeh,08bh,0bah,0aah	; 696b  W.UQ....UWU.....
	defb 057h,075h,075h,055h,08bh,0aah,0beh,022h,057h,05fh,05dh,051h,0bbh,0abh,0bbh,0aah	; 697b  WuuU..."W_]Q....
	defb 075h,05dh,055h,055h,0beh,0ffh,0a3h,0beh,0d5h,0dfh,0d5h,0ddh,0bfh,0bfh,0bbh,0fah	; 698b  u]UU............
	defb 077h,0d7h,0d5h,077h,0eeh,0bah,0feh,0fah,0fdh,0f7h,0d7h,0ffh,0afh,0ffh,0bfh,0beh	; 699b  w..w............
	defb 07fh,057h,07dh,0f5h,0ffh,0beh,0beh,0aeh,0d5h,0fbh,0f7h,05fh,0fbh,0efh,0efh,0eah	; 69ab  .W}........_....
	defb 0ffh,0ffh,0fdh,0fdh,0bfh,0feh,0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0f8h,0ffh	; 69bb  ................
	defb 0ffh,0ffh,0e0h,057h,0edh,0feh,0c1h,02fh,0d2h,0edh,008h,003h,000h,070h,00ch,008h	; 69cb  ...W.../.....p..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,060h	; 69db                 `
	defb 0ffh,0f5h,0d1h,050h,07fh,0fbh,0eah,0aah,07fh,0edh,0ddh,0d4h,03fh,0fbh,0feh,08ah	; 69eb  ...P........?...
	defb 03fh,0bfh,07dh,07dh,01fh,0ffh,0ebh,0eah,00fh,0f7h,075h,0f5h,00fh,0feh,0ffh,0beh	; 69fb  ?.}}......u.....
	defb 0cfh,0ffh,0ddh,0d5h,027h,07fh,0feh,0feh,003h,0ffh,07dh,074h,000h,0bfh,0efh,0eah	; 6a0b  ....'.....}t....
	defb 001h,07fh,0f7h,07dh,020h,09fh,0efh,0aah,010h,03fh,0fdh,0ddh,000h,03dh,0ffh,0beh	; 6a1b  ...} ....?...=..
	defb 000h,07fh,0eeh,0dfh,000h,01fh,07fh,0bah,000h,03bh,0f7h,0d7h,002h,014h,0fdh,07eh	; 6a2b  .........;.....~
	defb 005h,000h,07fh,0f5h,000h,000h,03fh,0fah,080h,000h,03fh,0efh,000h,040h,07dh,0d6h	; 6a3b  ......?...?..@}.
	defb 008h,000h,0ffh,0ffh,000h,000h,0ffh,0dfh,000h,021h,0ffh,0fbh,000h,000h,0fdh,0ffh	; 6a4b  .........!......
	defb 018h,000h,07dh,0ffh,000h,000h,000h,0ffh,000h,020h,000h,07dh,000h,060h,080h,003h	; 6a5b  ..}...... .}.`..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6a6b                  
	defb 0ffh,0f5h,055h,045h,0ffh,0eeh,0fah,0a8h,0ffh,0f7h,0d5h,055h,0ffh,0fah,0f3h,08ah	; 6a7b  ..UE.......U....
	defb 03fh,0ffh,077h,044h,03fh,0feh,0bbh,0aeh,07fh,0edh,0fdh,077h,06fh,0feh,0eah,0aeh	; 6a8b  ?.wD?......wo...
	defb 07fh,0ffh,075h,0d5h,07fh,0f7h,0f2h,08ah,03fh,0ebh,07fh,055h,03fh,0ffh,0abh,0aah	; 6a9b  ..u.....?..U?...
	defb 077h,0ffh,0f5h,044h,07fh,0fbh,0afh,0aah,0ffh,0f5h,07fh,0d7h,0ffh,0f7h,0ffh,0aah	; 6aab  w..D............
	defb 0ffh,0ffh,05fh,0d5h,07fh,0beh,0eeh,08ah,07fh,0fdh,0d5h,0f7h,01fh,0ffh,0eeh,0cfh	; 6abb  .._.............
	defb 03fh,0fdh,07dh,057h,01fh,0eeh,0bfh,02eh,03fh,0dfh,05dh,05dh,03fh,0ffh,0eah,02bh	; 6acb  ?.}W....?.]]?..+
	defb 05fh,0fdh,0d6h,055h,03fh,0bfh,0fbh,0aah,07fh,0ddh,05fh,050h,0bfh,0bfh,0eah,02ah	; 6adb  _..U?....._P...*
	defb 0ffh,0f7h,075h,051h,0ffh,0fbh,0afh,0a8h,0ffh,0ddh,0d7h,0c4h,0ffh,0fbh,0aeh,0a8h	; 6aeb  ..uQ............
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6afb                  
	defb 008h,01dh,07dh,000h,048h,0feh,03ah,020h,001h,0c7h,04fh,000h,001h,0abh,085h,080h	; 6b0b  ..}.H.: ..O.....
	defb 017h,043h,08bh,080h,02fh,0a9h,041h,0c0h,077h,0e4h,082h,0c4h,07fh,0e0h,000h,080h	; 6b1b  .C../.A.w.......
	defb 0ffh,048h,081h,040h,0feh,085h,080h,0b0h,0fbh,041h,034h,0f8h,0f6h,08ah,00ah,064h	; 6b2b  .H.@.....A4....d
	defb 0ffh,014h,0c1h,054h,0feh,088h,082h,0fch,0f5h,000h,020h,0b0h,0fbh,0a0h,0a0h,0c0h	; 6b3b  ...T...... .....
	defb 07fh,055h,011h,040h,01fh,0e8h,03ah,0e0h,00eh,0d0h,065h,0e0h,04fh,0fah,057h,081h	; 6b4b  .U.@..:...e.O.W.
	defb 00fh,0f4h,0f9h,002h,007h,0eah,0f0h,080h,007h,0fdh,0a8h,090h,071h,0bah,0f5h,080h	; 6b5b  ............q...
	defb 0fch,007h,09fh,000h,0dah,000h,000h,000h,0f3h,000h,080h,000h,069h,001h,000h,080h	; 6b6b  ............i...
	defb 0d0h,088h,000h,004h,0ebh,080h,000h,00ch,051h,000h,000h,000h,0a3h,000h,030h,000h	; 6b7b  ........Q.....0.
	defb 020h,030h,070h,020h,030h,030h,038h,020h,020h,030h,038h,020h,030h,020h,020h,020h	; 6b8b   0p 008  08 0   
	defb 000h,001h,000h,020h,080h,000h,031h,000h,000h,084h,020h,020h,000h,000h,010h,000h	; 6b9b  ... ..1...  ....
	defb 000h,020h,000h,008h,000h,040h,000h,010h,000h,020h,000h,000h,000h,050h,082h,000h	; 6bab  . ...@... ...P..
	defb 090h,001h,040h,000h,008h,000h,080h,000h,000h,001h,000h,000h,020h,080h,002h,001h	; 6bbb  ..@......... ...
	defb 001h,050h,041h,080h,000h,000h,080h,088h,000h,000h,060h,000h,030h,000h,008h,021h	; 6bcb  .PA.......`.0..!
	defb 018h,000h,004h,000h,000h,040h,00ah,000h,000h,000h,080h,004h,0a1h,001h,000h,008h	; 6bdb  .....@..........
	defb 000h,009h,080h,000h,000h,010h,004h,000h,010h,010h,00eh,000h,003h,000h,002h,000h	; 6beb  ................
	defb 002h,080h,000h,000h,001h,044h,000h,010h,000h,000h,000h,001h,0a0h,000h,080h,022h	; 6bfb  .....D........."
	defb 0c0h,040h,010h,031h,002h,0a0h,080h,000h,004h,041h,041h,000h,012h,000h,082h,000h	; 6c0b  .@.1.....AA.....
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6c1b                  
	defb 055h,019h,054h,051h,0aah,02ch,0bah,088h,057h,057h,05ch,05dh,03eh,0bah,0f2h,08ah	; 6c2b  U.TQ.,..WW\]>...
	defb 06fh,01bh,0f5h,0d7h,0beh,0b3h,06ah,0bfh,05dh,075h,0fdh,057h,0aah,0a2h,0bah,0aah	; 6c3b  o.....j.]u.W....
	defb 01dh,019h,0f1h,055h,02ah,0ach,0aah,01ah,077h,0dfh,074h,057h,0deh,0aah,0aah,08bh	; 6c4b  ...U*...w.tW....
	defb 05fh,005h,0d5h,057h,0abh,0abh,0beh,0beh,0ddh,055h,0d7h,05dh,0bfh,0aah,0eah,0b3h	; 6c5b  _..W.....U.]....
	defb 057h,075h,0d7h,055h,02bh,0fah,0abh,0e0h,051h,05dh,055h,0d1h,08ah,0abh,0a3h,0fah	; 6c6b  Wu.U+...Q]U.....
	defb 055h,045h,05dh,0e8h,0aah,0a8h,08ah,0b2h,0d5h,05dh,041h,0d5h,0dah,0abh,0a2h,0ach	; 6c7b  UE]......]A.....
	defb 0f5h,0d7h,053h,055h,069h,0bfh,092h,07fh,0c5h,0edh,0c6h,045h,0eah,0beh,0abh,0aeh	; 6c8b  ..SUi......E....
	defb 0c1h,077h,001h,057h,0a2h,0cah,08ah,02bh,055h,055h,054h,045h,0a8h,0aah,08ah,08ah	; 6c9b  .w.W...+UUTE....
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6cab                  
	defb 000h,000h,000h,002h,010h,000h,000h,00eh,020h,004h,008h,015h,010h,001h,000h,01ah	; 6cbb  ........ .......
	defb 001h,000h,008h,044h,000h,000h,00ch,0d8h,000h,000h,040h,028h,000h,000h,041h,050h	; 6ccb  ...D......@(..AP
	defb 000h,010h,002h,080h,002h,008h,002h,020h,040h,010h,024h,080h,000h,000h,00ah,000h	; 6cdb  ....... @.$.....
	defb 010h,000h,095h,020h,010h,001h,060h,000h,021h,004h,0a8h,000h,000h,008h,048h,004h	; 6ceb  ... ..`.!.....H.
	defb 000h,01ah,080h,080h,000h,034h,000h,040h,000h,05ah,008h,000h,001h,020h,030h,000h	; 6cfb  .....4.@.Z... 0.
	defb 062h,048h,000h,000h,008h,060h,000h,000h,001h,080h,000h,080h,003h,021h,001h,020h	; 6d0b  bH...`.......!. 
	defb 064h,000h,000h,000h,00ah,080h,000h,000h,004h,080h,000h,000h,022h,020h,000h,000h	; 6d1b  d..........." ..
	defb 0d0h,040h,040h,008h,0b8h,040h,000h,018h,040h,018h,004h,000h,0a0h,060h,00ah,000h	; 6d2b  .@@..@..@....`..
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6d3b                  
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0f6h,07fh,0ffh,0ffh,0f8h,07fh,0ffh,0ffh,061h,03eh	; 6d4b  ..............a>
	defb 0ffh,0ffh,080h,03fh,0ffh,0feh,040h,0bfh,0ffh,0feh,0c0h,09eh,0ffh,0feh,060h,01dh	; 6d5b  ...?..@.......`.
	defb 0ffh,0ffh,040h,0deh,0ffh,0ffh,063h,0efh,0ffh,0ffh,00fh,08eh,0ffh,0ffh,0beh,00fh	; 6d6b  ..@...c.........
	defb 0ffh,0ffh,0b8h,007h,0ffh,0ffh,0c0h,007h,0ffh,0ffh,0d0h,027h,0ffh,0ffh,0dch,003h	; 6d7b  ...........'....
	defb 0ffh,0ffh,0fah,003h,0ffh,0ffh,0efh,01bh,0ffh,0ffh,0eeh,079h,0ffh,0ffh,0fdh,0fdh	; 6d8b  ...........y....
	defb 0ffh,0ffh,0f7h,0bdh,0ffh,0ffh,0f7h,07fh,0ffh,0ffh,0fbh,0fch,0ffh,0ffh,0fbh,0f0h	; 6d9b  ................
	defb 0ffh,0ffh,0fbh,0c2h,0ffh,0ffh,0fdh,019h,0ffh,0ffh,0fch,030h,0ffh,0ffh,0feh,083h	; 6dab  ...........0....
	defb 0ffh,0ffh,0feh,04dh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0ffh,01dh,0ffh,0ffh,0ffh,0bfh	; 6dbb  ...M............
	defb 078h,078h,028h,030h,078h,078h,028h,028h,078h,078h,078h,028h,078h,078h,078h,028h	; 6dcb  xx(0xx((xxx(xxx(
	defb 028h,006h,020h,061h,000h,00bh,000h,020h,002h,017h,000h,000h,015h,06fh,002h,000h	; 6ddb  (. a... .....o..
	defb 0afh,0ffh,000h,004h,055h,0ffh,082h,001h,020h,0bdh,084h,000h,001h,057h,09ch,085h	; 6deb  ....U... ....W..
	defb 040h,08ah,0f9h,024h,022h,056h,078h,081h,084h,00fh,0fdh,000h,0c0h,053h,0d4h,001h	; 6dfb  @..$"Vx......S..
	defb 010h,025h,06eh,040h,0a0h,010h,0dch,000h,088h,041h,0ach,012h,045h,002h,0fch,021h	; 6e0b  .%n@.....A..E..!
	defb 081h,045h,07eh,010h,010h,0aeh,0efh,000h,000h,045h,0f4h,000h,004h,00ah,0abh,001h	; 6e1b  .E~......E......
	defb 032h,0a1h,057h,010h,059h,00ah,0bfh,021h,028h,035h,0feh,004h,000h,00bh,0abh,080h	; 6e2b  2.W.Y..!(5......
	defb 040h,043h,093h,0c1h,002h,017h,02eh,020h,005h,019h,050h,070h,022h,003h,0f8h,020h	; 6e3b  @C..... ..Pp".. 
	defb 050h,083h,0f9h,008h,000h,008h,0cfh,088h,025h,020h,000h,0f4h,040h,000h,008h,03bh	; 6e4b  P.......% ..@..;
	defb 020h,030h,038h,038h,020h,020h,030h,038h,020h,020h,030h,038h,020h,020h,020h,038h	; 6e5b   088  08  08   8
	defb 086h,007h,02bh,0ddh,044h,000h,0d4h,0a8h,080h,000h,0a9h,042h,000h,040h,056h,0a8h	; 6e6b  ..+.D......B.@V.
	defb 020h,000h,07fh,0f5h,080h,000h,0ffh,0aah,000h,001h,0bdh,004h,0a0h,00bh,09ah,000h	; 6e7b   ...............
	defb 024h,016h,067h,06ah,084h,00eh,0fbh,09ch,000h,057h,07dh,021h,096h,035h,02ah,003h	; 6e8b  $.gj.....W}!.5*.
	defb 00ah,02ah,0d4h,040h,080h,075h,0e0h,0a8h,041h,0ebh,0d2h,002h,080h,0feh,0a8h,0a0h	; 6e9b  .*.@.u..A.......
	defb 049h,07fh,058h,080h,0a0h,0fah,084h,000h,040h,07dh,023h,008h,080h,018h,008h,040h	; 6eab  I.X.....@}#....@
	defb 048h,036h,05ch,000h,087h,0eah,0a0h,004h,023h,0fdh,0c3h,024h,05fh,0c6h,088h,002h	; 6ebb  H6\.....#..$_...
	defb 03eh,0e9h,054h,042h,03dh,0fah,088h,080h,03eh,0bfh,060h,008h,0f7h,057h,08ah,058h	; 6ecb  >.TB=...>.`..W.X
	defb 0eeh,089h,090h,021h,0b7h,05ah,028h,082h,07ah,0edh,001h,00ah,0cfh,080h,0b0h,000h	; 6edb  ...!.Z(.z.......
	defb 038h,038h,030h,020h,038h,038h,030h,020h,038h,030h,020h,020h,030h,020h,020h,020h	; 6eeb  880 880 80  0   

; ======================================================================
; CODIGO 0x6efb..0x71e5  (746 bytes)
; ======================================================================


pinta_la_carretera:		; Las casillas que se ven, en la copia de la memoria
	ld hl,(071e6h)		;6efb   ; la columna del corredor en el mapa
	ld a,(071e9h)		;6efe   ; la linea del corredor en el mapa
	ld h,a			;6f01   ; la linea del corredor en el mapa, a H
	ld (071ebh),hl		;6f02   ; guarda la esquina de la vista
	push hl			;6f05   ; guarda HL, que saldra en DE
	ex de,hl			;6f06   ; HL pasa a DE: la esquina de la vista
	ld hl,(071e9h)		;6f07   ; la linea del corredor en el mapa
	res 0,l		;6f0a   ; quita el bit 0 de la linea del corredor en el mapa, byte bajo
	res 1,l		;6f0c   ; quita el bit 1 de la linea del corredor en el mapa, byte bajo
	ld c,l			;6f0e   ; la linea del corredor en el mapa, byte bajo, a C
	ld b,h			;6f0f   ; la linea del corredor en el mapa, byte alto, a B
	add hl,hl			;6f10   ; x 2: la linea del corredor en el mapa
	push hl			;6f11   ; guarda HL, que saldra en BC
	add hl,hl			;6f12   ; la linea del corredor en el mapa x 2, y ya esta
	add hl,bc			;6f13   ; la linea del corredor en el mapa + BC
	pop bc			;6f14   ; BC, con lo que habia en HL
	add hl,bc			;6f15   ; la linea del corredor en el mapa + BC
	ld bc,0732eh		;6f16
	add hl,bc			;6f19   ; la linea del corredor en el mapa + 303 filas de 28 bytes
	push hl			;6f1a   ; guarda HL: hace falta para otra cosa (la columna del corredor en el mapa)
	ld a,(071e6h)		;6f1b   ; la columna del corredor en el mapa
	srl a		;6f1e   ; entre 4: la columna del corredor en el mapa
	srl a		;6f20   ; entre 4: la columna del corredor en el mapa
	exx			;6f22   ; cambia al otro juego de registros: la columna, byte alto
	ld b,a			;6f23   ; la columna del corredor en el mapa, a B
	ld a,(071e7h)		;6f24   ; la columna, byte alto
	rrca			;6f27   ; los bits bajos, arriba: la columna, byte alto
	rrca			;6f28   ; los bits bajos, arriba: la columna, byte alto
	and 0c0h		;6f29   ; la columna, byte alto: solo los bits de 0xC0
	or b			;6f2b   ; la columna, byte alto, junto con la columna del corredor en el mapa
	ld b,a			;6f2c   ; la columna, byte alto, a B
	ld c,b			;6f2d   ; la columna, byte alto, a C
	pop hl			;6f2e   ; HL otra vez, como en 0x6F1A
	pop de			;6f2f   ; DE, con lo que habia en HL
	push hl			;6f30   ; guarda HL: se saca mas adelante, en otra parte
	exx			;6f31   ; vuelve a los de antes
	ex de,hl			;6f32   ; HL pasa a DE, y al reves
	ld a,h			;6f33
	cpl			;6f34
	and 003h		;6f35   ; A: solo los bits de 3
	inc a			;6f37
	ld c,a			;6f38
	ld a,h			;6f39
	and 003h		;6f3a   ; A: solo los bits de 3
	add a,a			;6f3c   ; de doble en doble, hasta por 32
	add a,a			;6f3d   ; de doble en doble, hasta por 32
	add a,a			;6f3e   ; de doble en doble, hasta por 32
	add a,a			;6f3f   ; de doble en doble, hasta por 32
	add a,a			;6f40   ; de doble en doble, hasta por 32
	ld b,a			;6f41
	ld de,09800h		;6f42
	call nz,fila_cortada_de_arriba		;6f45   ; la que solo se ve a medias
	ld iy,pinta_la_carretera_4		;6f48   ; la rutina: sigue en pinta_la_carretera
	exx			;6f4c   ; cambia al otro juego de registros
	push de			;6f4d   ; guarda DE, que saldra en HL
	exx			;6f4e   ; vuelve a los de antes: 6 vueltas
	pop hl			;6f4f   ; HL, con lo que habia en DE
	ld a,h			;6f50
	and 003h		;6f51   ; A: solo los bits de 3
	ld b,006h		;6f53   ; 6 vueltas
	jr z,pinta_la_carretera_1		;6f55   ; si: adelante, a 0x6F58
	dec b			;6f57   ; 6 vueltas - 1
pinta_la_carretera_1:
	ld a,l			;6f58
	and 003h		;6f59   ; A: solo los bits de 3
	ld c,005h		;6f5b
	jr z,pinta_la_carretera_2		;6f5d   ; si: adelante, a 0x6F60
	inc c			;6f5f
pinta_la_carretera_2:
	push bc			;6f60   ; guarda BC mientras llama a busca_la_casilla
	exx			;6f61   ; cambia al otro juego de registros
	ld c,b			;6f62   ; 6 vueltas, a C
	push hl			;6f63   ; guarda HL mientras llama a busca_la_casilla
	exx			;6f64   ; vuelve a los de antes: HL, sus puntos, y IX, como se copia
	push de			;6f65   ; guarda DE, que saldra en HL
	ld b,c			;6f66   ; 6 vueltas, a B
pinta_la_carretera_3:
	push bc			;6f67   ; guarda BC mientras llama a busca_la_casilla
	call busca_la_casilla		;6f68   ; HL, sus puntos, y IX, como se copia
	ld bc,0001ch		;6f6b
	ld a,004h		;6f6e
	jp (ix)		;6f70
pinta_la_carretera_4:
	exx			;6f72   ; cambia al otro juego de registros
	inc c			;6f73
	exx			;6f74   ; vuelve a los de antes
	pop bc			;6f75   ; BC otra vez, como en 0x6F67
	djnz pinta_la_carretera_3		;6f76   ; repite desde 0x6F67, B vueltas: HL, sus puntos, y IX, como se copia
	pop hl			;6f78   ; HL, con lo que habia en DE
	ld bc,00380h		;6f79   ; 896: para sumarlo
	add hl,bc			;6f7c   ; HL + 896
	ex de,hl			;6f7d   ; HL pasa a DE, y al reves
	exx			;6f7e   ; cambia al otro juego de registros
	pop hl			;6f7f   ; HL otra vez, como en 0x6F63
	push bc			;6f80   ; guarda BC: hace falta para otra cosa
	ld bc,0001ch		;6f81   ; 28: para sumarlo
	add hl,bc			;6f84   ; HL + 28
	pop bc			;6f85   ; BC otra vez, como en 0x6F80
	exx			;6f86   ; vuelve a los de antes
	pop bc			;6f87   ; BC otra vez, como en 0x6F60
	djnz pinta_la_carretera_2		;6f88   ; repite desde 0x6F60, B vueltas
	exx			;6f8a   ; cambia al otro juego de registros
	ld c,000h		;6f8b
	ld a,d			;6f8d   ; 896, byte alto, a A
	exx			;6f8e   ; vuelve a los de antes: la que solo se ve a medias
	and 003h		;6f8f   ; 896, byte alto: solo los bits de 3
	ld c,a			;6f91   ; 896, byte alto, a C
	ld b,000h		;6f92
	call nz,fila_cortada_de_arriba		;6f94   ; la que solo se ve a medias
	jp pon_los_colores		;6f97   ; dieciseis por casilla, en la tabla de colores de la vista
fila_cortada_de_arriba:		; La que solo se ve a medias
	exx			;6f9a   ; cambia al otro juego de registros: la rutina: sigue en fila_cortada_de_arriba
	ld c,b			;6f9b
	exx			;6f9c   ; vuelve a los de antes: la rutina: sigue en fila_cortada_de_arriba
	ld iy,fila_cortada_de_arriba_2		;6f9d   ; la rutina: sigue en fila_cortada_de_arriba
	push de			;6fa1   ; guarda DE mientras llama a busca_la_casilla
	ld a,006h		;6fa2
fila_cortada_de_arriba_1:
	push af			;6fa4   ; guarda A y banderas mientras llama a busca_la_casilla
	push bc			;6fa5   ; guarda BC mientras llama a busca_la_casilla
	call busca_la_casilla		;6fa6   ; HL, sus puntos, y IX, como se copia
	ld a,c			;6fa9
	jp (ix)		;6faa
fila_cortada_de_arriba_2:
	exx			;6fac   ; cambia al otro juego de registros
	inc c			;6fad
	exx			;6fae   ; vuelve a los de antes
	pop bc			;6faf   ; BC otra vez, como en 0x6FA5
	pop af			;6fb0   ; A y banderas otra vez, como en 0x6FA4
	dec a			;6fb1
	jp nz,fila_cortada_de_arriba_1		;6fb2   ; no: atras, a 0x6FA4: HL, sus puntos, y IX, como se copia
	pop de			;6fb5   ; DE otra vez, como en 0x6FA1
	ld a,c			;6fb6
	add a,a			;6fb7   ; de doble en doble, hasta por 4
	add a,a			;6fb8   ; de doble en doble, hasta por 4
	ld c,a			;6fb9
	add a,a			;6fba   ; de doble en doble, hasta por 2
	ld b,a			;6fbb
	add a,a			;6fbc   ; de doble en doble, hasta por 2
	add a,b			;6fbd
	add a,c			;6fbe
	ld l,a			;6fbf
	ld h,000h		;6fc0   ; H a cero, para multiplicar solo L
	add hl,hl			;6fc2   ; HL x 2, y quedan 2
	add hl,hl			;6fc3   ; HL x 2, y quedan 1
	add hl,hl			;6fc4   ; HL x 2, y ya esta
	add hl,de			;6fc5   ; HL + DE
	ex de,hl			;6fc6   ; HL pasa a DE, y al reves
	exx			;6fc7   ; cambia al otro juego de registros
	push bc			;6fc8   ; guarda BC: hace falta para otra cosa
	ld bc,0001ch		;6fc9   ; 28: para sumarlo
	add hl,bc			;6fcc   ; HL + 28
	pop bc			;6fcd   ; BC otra vez, como en 0x6FC8
	exx			;6fce   ; vuelve a los de antes
	ret			;6fcf   ; fin de fila_cortada_de_arriba
copia_una_casilla:		; 32 por 32 puntos
	push de			;6fd0   ; guarda DE: hace falta para otra cosa
	ex af,af'			;6fd1   ; guarda A en el otro juego
	ld a,l			;6fd2
	add a,b			;6fd3
	ld l,a			;6fd4
	ld a,h			;6fd5
	adc a,000h		;6fd6   ; A + 0, con el acarreo
	ld h,a			;6fd8
	ex af,af'			;6fd9   ; recupera el A guardado
	ld bc,00018h		;6fda
copia_una_casilla_1:
	ex af,af'			;6fdd   ; guarda A en el otro juego
	ld a,c			;6fde
	ldi		;6fdf   ; copia un byte
	ldi		;6fe1   ; copia un byte
	ldi		;6fe3   ; copia un byte
	ldi		;6fe5   ; copia un byte
	ld c,a			;6fe7
	ex de,hl			;6fe8   ; HL pasa a DE, y al reves
	add hl,bc			;6fe9   ; HL + BC
	ex de,hl			;6fea   ; HL pasa a DE, y al reves
	ldi		;6feb   ; copia un byte
	ldi		;6fed   ; copia un byte
	ldi		;6fef   ; copia un byte
	ldi		;6ff1   ; copia un byte
	ld c,a			;6ff3
	ex de,hl			;6ff4   ; HL pasa a DE, y al reves
	add hl,bc			;6ff5   ; HL + BC
	ex de,hl			;6ff6   ; HL pasa a DE, y al reves
	ldi		;6ff7   ; copia un byte
	ldi		;6ff9   ; copia un byte
	ldi		;6ffb   ; copia un byte
	ldi		;6ffd   ; copia un byte
	ld c,a			;6fff
	ex de,hl			;7000   ; HL pasa a DE, y al reves
	add hl,bc			;7001   ; HL + BC
	ex de,hl			;7002   ; HL pasa a DE, y al reves
	ldi		;7003   ; copia un byte
	ldi		;7005   ; copia un byte
	ldi		;7007   ; copia un byte
	ldi		;7009   ; copia un byte
	ld c,a			;700b
	ex de,hl			;700c   ; HL pasa a DE, y al reves
	add hl,bc			;700d   ; HL + BC
	ex de,hl			;700e   ; HL pasa a DE, y al reves
	ldi		;700f   ; copia un byte
	ldi		;7011   ; copia un byte
	ldi		;7013   ; copia un byte
	ldi		;7015   ; copia un byte
	ld c,a			;7017
	ex de,hl			;7018   ; HL pasa a DE, y al reves
	add hl,bc			;7019   ; HL + BC
	ex de,hl			;701a   ; HL pasa a DE, y al reves
	ldi		;701b   ; copia un byte
	ldi		;701d   ; copia un byte
	ldi		;701f   ; copia un byte
	ldi		;7021   ; copia un byte
	ld c,a			;7023
	ex de,hl			;7024   ; HL pasa a DE, y al reves
	add hl,bc			;7025   ; HL + BC
	ex de,hl			;7026   ; HL pasa a DE, y al reves
	ldi		;7027   ; copia un byte
	ldi		;7029   ; copia un byte
	ldi		;702b   ; copia un byte
	ldi		;702d   ; copia un byte
	ld c,a			;702f
	ex de,hl			;7030   ; HL pasa a DE, y al reves
	add hl,bc			;7031   ; HL + BC
	ex de,hl			;7032   ; HL pasa a DE, y al reves
	ldi		;7033   ; copia un byte
	ldi		;7035   ; copia un byte
	ldi		;7037   ; copia un byte
	ldi		;7039   ; copia un byte
	ld c,a			;703b
	ex de,hl			;703c   ; HL pasa a DE, y al reves
	add hl,bc			;703d   ; HL + BC
	ex de,hl			;703e   ; HL pasa a DE, y al reves
	ex af,af'			;703f   ; recupera el A guardado
	dec a			;7040
	jr nz,copia_una_casilla_1		;7041   ; no: atras, a 0x6FDD
	pop de			;7043   ; DE otra vez, como en 0x6FD0
	inc de			;7044   ; DE al byte siguiente, para la proxima
	inc de			;7045   ; DE al byte siguiente, para la proxima
	inc de			;7046   ; DE al byte siguiente, para la proxima
	inc de			;7047   ; DE al byte siguiente, para la proxima
	jp (iy)		;7048
copia_una_del_reves:		; De abajo arriba
	push bc			;704a   ; guarda BC: hace falta para otra cosa
	ld bc,0ffefh		;704b   ; 17 menos, al sumarlo
	add hl,bc			;704e   ; HL + 17 menos, al sumarlo
	pop bc			;704f   ; BC otra vez, como en 0x704A
	inc de			;7050   ; DE al byte siguiente, para la proxima
	inc de			;7051   ; DE al byte siguiente, para la proxima
	inc de			;7052   ; DE al byte siguiente, para la proxima
	push de			;7053   ; guarda DE: hace falta para otra cosa
	ex af,af'			;7054   ; guarda A en el otro juego
	ld a,l			;7055   ; 17 menos, al sumarlo, byte bajo, a A
	and a			;7056   ; mira si A es cero
	sbc a,b			;7057
	ld l,a			;7058
	ld a,h			;7059
	sbc a,000h		;705a   ; A - 0, con el acarreo
	ld h,a			;705c
	ex af,af'			;705d   ; recupera el A guardado
	ld bc,00020h		;705e
copia_una_del_reves_1:
	ex af,af'			;7061   ; guarda A en el otro juego
	ld a,c			;7062
	ldd		;7063
	ldd		;7065
	ldd		;7067
	ldd		;7069
	ld c,a			;706b
	ex de,hl			;706c   ; HL pasa a DE, y al reves
	add hl,bc			;706d   ; HL + BC
	ex de,hl			;706e   ; HL pasa a DE, y al reves
	ldd		;706f
	ldd		;7071
	ldd		;7073
	ldd		;7075
	ld c,a			;7077
	ex de,hl			;7078   ; HL pasa a DE, y al reves
	add hl,bc			;7079   ; HL + BC
	ex de,hl			;707a   ; HL pasa a DE, y al reves
	ldd		;707b
	ldd		;707d
	ldd		;707f
	ldd		;7081
	ld c,a			;7083
	ex de,hl			;7084   ; HL pasa a DE, y al reves
	add hl,bc			;7085   ; HL + BC
	ex de,hl			;7086   ; HL pasa a DE, y al reves
	ldd		;7087
	ldd		;7089
	ldd		;708b
	ldd		;708d
	ld c,a			;708f
	ex de,hl			;7090   ; HL pasa a DE, y al reves
	add hl,bc			;7091   ; HL + BC
	ex de,hl			;7092   ; HL pasa a DE, y al reves
	ldd		;7093
	ldd		;7095
	ldd		;7097
	ldd		;7099
	ld c,a			;709b
	ex de,hl			;709c   ; HL pasa a DE, y al reves
	add hl,bc			;709d   ; HL + BC
	ex de,hl			;709e   ; HL pasa a DE, y al reves
	ldd		;709f
	ldd		;70a1
	ldd		;70a3
	ldd		;70a5
	ld c,a			;70a7
	ex de,hl			;70a8   ; HL pasa a DE, y al reves
	add hl,bc			;70a9   ; HL + BC
	ex de,hl			;70aa   ; HL pasa a DE, y al reves
	ldd		;70ab
	ldd		;70ad
	ldd		;70af
	ldd		;70b1
	ld c,a			;70b3
	ex de,hl			;70b4   ; HL pasa a DE, y al reves
	add hl,bc			;70b5   ; HL + BC
	ex de,hl			;70b6   ; HL pasa a DE, y al reves
	ldd		;70b7
	ldd		;70b9
	ldd		;70bb
	ldd		;70bd
	ld c,a			;70bf
	ex de,hl			;70c0   ; HL pasa a DE, y al reves
	add hl,bc			;70c1   ; HL + BC
	ex de,hl			;70c2   ; HL pasa a DE, y al reves
	ex af,af'			;70c3   ; recupera el A guardado
	dec a			;70c4
	jp nz,copia_una_del_reves_1		;70c5   ; no: atras, a 0x7061
	pop de			;70c8   ; DE otra vez, como en 0x7053
	inc de			;70c9   ; DE al byte siguiente, para la proxima
	jp (iy)		;70ca
busca_la_casilla:		; HL, sus puntos, y IX, como se copia
	push bc			;70cc   ; guarda BC: hace falta para otra cosa
	exx			;70cd   ; cambia al otro juego de registros
	push hl			;70ce   ; guarda HL: hace falta para otra cosa
	ld a,c			;70cf
	exx			;70d0   ; vuelve a los de antes
	pop hl			;70d1   ; HL otra vez, como en 0x70CE
	ld b,000h		;70d2
	sub (hl)			;70d4
	jr c,busca_la_casilla_1		;70d5   ; si: adelante, a 0x70E2: la rutina: 32 por 32 puntos
	cp 01bh		;70d7   ; 0x1B?
	jr nc,busca_la_casilla_1		;70d9   ; no: adelante, a 0x70E2: la rutina: 32 por 32 puntos
	inc a			;70db
	add a,l			;70dc   ; HL + A, sin tocar otros registros
	ld l,a			;70dd   ; L, ya sumado
	adc a,h			;70de   ; el acarreo pasa a H
	sub l			;70df   ; sin contar L dos veces
	ld h,a			;70e0   ; H, ya sumado: HL listo
	ld b,(hl)			;70e1
busca_la_casilla_1:
	ld a,b			;70e2
	and 07fh		;70e3   ; A: solo los bits de 0x7F
	bit 7,b		;70e5   ; bit 7 de B?
	ld ix,copia_una_casilla		;70e7   ; la rutina: 32 por 32 puntos
	jr z,busca_la_casilla_2		;70eb   ; si: adelante, a 0x70F2
	inc a			;70ed
	ld ix,copia_una_del_reves		;70ee   ; la rutina: de abajo arriba
busca_la_casilla_2:
	ld c,000h		;70f2
	ld l,a			;70f4
	srl a		;70f5   ; A: entre 2
	rr c		;70f7   ; C: a la derecha, con el acarreo
	ld b,a			;70f9
	ld a,l			;70fa
	add a,a			;70fb   ; de doble en doble, hasta por 2
	ld l,a			;70fc
	ld h,000h		;70fd   ; H a cero, para multiplicar solo L
	add hl,hl			;70ff   ; HL x 2, y quedan 2
	add hl,hl			;7100   ; HL x 2, y quedan 1
	add hl,hl			;7101   ; HL x 2, y ya esta
	add hl,bc			;7102   ; HL + BC
	ld bc,0479bh		;7103
	add hl,bc			;7106   ; HL + setenta
	pop bc			;7107   ; BC otra vez, como en 0x70CC
	ret			;7108   ; fin de busca_la_casilla
pon_los_colores:		; Dieciseis por casilla, en la tabla de colores de la vista
	exx			;7109   ; cambia al otro juego de registros
	pop hl			;710a   ; saca HL, que se guardo antes de llegar aqui
	exx			;710b   ; vuelve a los de antes
	ld de,09436h		;710c
	ld bc,00706h		;710f
pon_los_colores_1:
	push bc			;7112   ; guarda BC: hace falta para otra cosa
	exx			;7113   ; cambia al otro juego de registros
	ld c,b			;7114
	push hl			;7115   ; guarda HL: hace falta para otra cosa
	exx			;7116   ; vuelve a los de antes
	push de			;7117   ; guarda DE, que saldra en HL
	ld b,c			;7118
pon_los_colores_2:
	push bc			;7119   ; guarda BC: hace falta para otra cosa
	exx			;711a   ; cambia al otro juego de registros
	ld a,c			;711b
	sub (hl)			;711c
	push hl			;711d   ; guarda HL: hace falta para otra cosa
	exx			;711e   ; vuelve a los de antes
	pop hl			;711f   ; HL otra vez, como en 0x711D
	ld b,000h		;7120
	jr c,pon_los_colores_3		;7122   ; si: adelante, a 0x712F
	cp 01bh		;7124   ; 0x1B?
	jr nc,pon_los_colores_3		;7126   ; no: adelante, a 0x712F
	inc a			;7128
	add a,l			;7129   ; HL + A, sin tocar otros registros
	ld l,a			;712a   ; L, ya sumado
	adc a,h			;712b   ; el acarreo pasa a H
	sub l			;712c   ; sin contar L dos veces
	ld h,a			;712d   ; H, ya sumado: HL listo
	ld b,(hl)			;712e
pon_los_colores_3:
	ld a,b			;712f
	ex af,af'			;7130   ; guarda A en el otro juego
	ld a,b			;7131
	and 07fh		;7132   ; A: solo los bits de 0x7F
	ld c,000h		;7134
	ld l,a			;7136
	srl a		;7137   ; A: entre 2
	rr c		;7139   ; C: a la derecha, con el acarreo
	ld b,a			;713b
	ld a,l			;713c
	add a,a			;713d   ; de doble en doble, hasta por 2
	ld l,a			;713e
	ld h,000h		;713f   ; H a cero, para multiplicar solo L
	add hl,hl			;7141   ; HL x 2, y quedan 2
	add hl,hl			;7142   ; HL x 2, y quedan 1
	add hl,hl			;7143   ; HL x 2, y ya esta
	add hl,bc			;7144   ; HL + BC
	ex af,af'			;7145   ; recupera el A guardado
	bit 7,a		;7146   ; bit 7 de A?
	jr z,pon_los_colores_4		;7148   ; no: adelante, a 0x718A
	ld bc,0482ah		;714a   ; 18474: para sumarlo
	add hl,bc			;714d   ; HL + 18474
	inc de			;714e   ; DE al byte siguiente, para la proxima
	inc de			;714f   ; DE al byte siguiente, para la proxima
	inc de			;7150   ; DE al byte siguiente, para la proxima
	push de			;7151   ; guarda DE: hace falta para otra cosa
	ld bc,00020h		;7152
	ld a,c			;7155
	ldd		;7156
	ldd		;7158
	ldd		;715a
	ldd		;715c
	ld c,a			;715e
	ex de,hl			;715f   ; HL pasa a DE, y al reves
	add hl,bc			;7160   ; HL + BC
	ex de,hl			;7161   ; HL pasa a DE, y al reves
	ldd		;7162
	ldd		;7164
	ldd		;7166
	ldd		;7168
	ld c,a			;716a
	ex de,hl			;716b   ; HL pasa a DE, y al reves
	add hl,bc			;716c   ; HL + BC
	ex de,hl			;716d   ; HL pasa a DE, y al reves
	ldd		;716e
	ldd		;7170
	ldd		;7172
	ldd		;7174
	ld c,a			;7176
	ex de,hl			;7177   ; HL pasa a DE, y al reves
	add hl,bc			;7178   ; HL + BC
	ex de,hl			;7179   ; HL pasa a DE, y al reves
	ldd		;717a
	ldd		;717c
	ldd		;717e
	ldd		;7180
	ld c,a			;7182
	ex de,hl			;7183   ; HL pasa a DE, y al reves
	add hl,bc			;7184   ; HL + BC
	ex de,hl			;7185   ; HL pasa a DE, y al reves
	pop de			;7186   ; DE otra vez, como en 0x7151
	inc de			;7187   ; DE al byte siguiente, para la proxima
	jr pon_los_colores_5		;7188   ; adelante, a 0x71C8
pon_los_colores_4:
	ld bc,0481bh		;718a   ; 18459: para sumarlo
	add hl,bc			;718d   ; HL + 18459
	push de			;718e   ; guarda DE: hace falta para otra cosa
	ld bc,00018h		;718f
	ld a,c			;7192
	ldi		;7193   ; copia un byte de 18459
	ldi		;7195   ; copia un byte de 18459
	ldi		;7197   ; copia un byte de 18459
	ldi		;7199   ; copia un byte de 18459
	ld c,a			;719b
	ex de,hl			;719c   ; HL pasa a DE, y al reves
	add hl,bc			;719d   ; HL + BC
	ex de,hl			;719e   ; HL pasa a DE, y al reves
	ldi		;719f   ; copia un byte de 18459
	ldi		;71a1   ; copia un byte de 18459
	ldi		;71a3   ; copia un byte de 18459
	ldi		;71a5   ; copia un byte de 18459
	ld c,a			;71a7
	ex de,hl			;71a8   ; HL pasa a DE, y al reves
	add hl,bc			;71a9   ; HL + BC
	ex de,hl			;71aa   ; HL pasa a DE, y al reves
	ldi		;71ab   ; copia un byte de 18459
	ldi		;71ad   ; copia un byte de 18459
	ldi		;71af   ; copia un byte de 18459
	ldi		;71b1   ; copia un byte de 18459
	ld c,a			;71b3
	ex de,hl			;71b4   ; HL pasa a DE, y al reves
	add hl,bc			;71b5   ; HL + BC
	ex de,hl			;71b6   ; HL pasa a DE, y al reves
	ldi		;71b7   ; copia un byte de 18459
	ldi		;71b9   ; copia un byte de 18459
	ldi		;71bb   ; copia un byte de 18459
	ldi		;71bd   ; copia un byte de 18459
	ld c,a			;71bf
	ex de,hl			;71c0   ; HL pasa a DE, y al reves
	add hl,bc			;71c1   ; HL + BC
	ex de,hl			;71c2   ; HL pasa a DE, y al reves
	pop de			;71c3   ; DE otra vez, como en 0x718E
	inc de			;71c4   ; DE al byte siguiente, para la proxima
	inc de			;71c5   ; DE al byte siguiente, para la proxima
	inc de			;71c6   ; DE al byte siguiente, para la proxima
	inc de			;71c7   ; DE al byte siguiente, para la proxima
pon_los_colores_5:
	exx			;71c8   ; cambia al otro juego de registros
	inc c			;71c9
	exx			;71ca   ; vuelve a los de antes
	pop bc			;71cb   ; BC otra vez, como en 0x7119
	dec b			;71cc
	jp nz,pon_los_colores_2		;71cd   ; no: atras, a 0x7119
	pop hl			;71d0   ; HL, con lo que habia en DE
	ld bc,00070h		;71d1   ; 112: para sumarlo
	add hl,bc			;71d4   ; HL + 112
	ex de,hl			;71d5   ; HL pasa a DE, y al reves
	exx			;71d6   ; cambia al otro juego de registros
	pop hl			;71d7   ; HL otra vez, como en 0x7115
	push bc			;71d8   ; guarda BC: hace falta para otra cosa
	ld bc,0001ch		;71d9   ; 28: para sumarlo
	add hl,bc			;71dc   ; HL + 28
	pop bc			;71dd   ; BC otra vez, como en 0x71D8
	exx			;71de   ; vuelve a los de antes
	pop bc			;71df   ; BC otra vez, como en 0x7112
	dec b			;71e0
	jp nz,pon_los_colores_1		;71e1   ; no: atras, a 0x7112
	ret			;71e4   ; fin de pon_los_colores

; ----------------------------------------------------------------------
; DATOS sitio_en_el_mapa: La columna, la linea y la esquina de la vista
;   0x71e5..0x71ed  (8 bytes)
DATA_sitio_en_el_mapa:
	defb 000h,0b8h,004h,000h,000h,001h,000h,000h	; 71e5  ........

; ======================================================================
; CODIGO 0x71ed..0x71f6  (9 bytes)
; ======================================================================


ensenia_la_vista:		; Las figuras, y todo a la VRAM
	di			;71ed   ; sin interrupciones mientras: las apuntadas en esta vuelta
	call pinta_las_figuras		;71ee   ; las apuntadas en esta vuelta
	call vista_a_la_vram		;71f1   ; veinticuatro casillas de arriba abajo, en tres tercios
	ei			;71f4   ; vuelven las interrupciones, y con ellas los relojes
	ret			;71f5   ; fin de ensenia_la_vista

; ----------------------------------------------------------------------
; DATOS resto_71F6: Trozo sin uso: esperar a la pantalla, como en las etapas 3
;   y 4
;   0x71f6..0x7203  (13 bytes)
DATA_resto_71F6:
	defb 03eh,001h,032h,003h,072h,0fbh,03ah,003h,072h,0a7h,020h,0fah,0c9h	; 71f6  >.2.r.:.r. ..

; ----------------------------------------------------------------------
; DATOS var_7203: Si la vista esta hecha
;   0x7203..0x7204  (1 bytes)
DATA_var_7203:
	defb 000h	; 7203

; ======================================================================
; CODIGO 0x7204..0x732e  (298 bytes)
; ======================================================================


vista_a_la_vram:		; Veinticuatro casillas de arriba abajo, en tres tercios
	call pinta_debajo_de_la_rueda		;7204   ; nueve casillas de amarillo
	ld hl,(071ebh)		;7207   ; la esquina de la vista
	ld a,l			;720a   ; la esquina de la vista, byte bajo, a A
	and 003h		;720b   ; la esquina de la vista, byte bajo: solo los bits de 3
	ld b,a			;720d   ; la esquina de la vista, byte bajo, a B
	ld a,h			;720e   ; la esquina de la vista, byte alto, a A
	and 003h		;720f   ; la esquina de la vista, byte alto: solo los bits de 3
	add a,a			;7211   ; la esquina de la vista, byte alto + la esquina de la vista, byte alto
	add a,a			;7212   ; y otra vez por dos
	ld c,a			;7213   ; sigue la cuenta del sitio en la tabla
	add a,a			;7214   ; por dos: es el calculo de un sitio en una tabla
	ld e,a			;7215   ; sigue la cuenta del sitio en la tabla
	add a,a			;7216   ; por dos: es el calculo de un sitio en una tabla
	add a,c			;7217   ; y se le suma C, para llegar al sitio
	add a,e			;7218   ; y se le suma E, para llegar al sitio
	add a,b			;7219   ; y se le suma B, para llegar al sitio
	exx			;721a   ; cambia al otro juego de registros
	ld hl,09436h		;721b
	add a,l			;721e   ; y se le suma L, para llegar al sitio
	ld l,a			;721f
	ld a,h			;7220
	adc a,000h		;7221   ; A + 0, con el acarreo
	ld h,a			;7223
	ld bc,001e0h		;7224
	exx			;7227   ; vuelve a los de antes
	ld a,b			;7228
	ld hl,09800h		;7229
	add a,l			;722c
	ld l,a			;722d
	inc hl			;722e   ; HL al byte siguiente, para la proxima
	inc hl			;722f   ; HL al byte siguiente, para la proxima
	exx			;7230   ; cambia al otro juego de registros
	inc hl			;7231   ; HL al byte siguiente, para la proxima
	inc hl			;7232   ; HL al byte siguiente, para la proxima
	exx			;7233   ; vuelve a los de antes
	push hl			;7234   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;7235   ; cambia al otro juego de registros
	push hl			;7236   ; guarda HL mientras llama a una_columna_de_casillas
	ld de,02080h		;7237
	exx			;723a   ; vuelve a los de antes: ocho lineas de puntos y luego el color
	ld b,012h		;723b
	ld de,00080h		;723d
	call una_columna_de_casillas		;7240   ; ocho lineas de puntos y luego el color
	exx			;7243   ; cambia al otro juego de registros
	pop hl			;7244   ; HL otra vez, como en 0x7236
	ld de,000e0h		;7245   ; 224: para sumarlo
	add hl,de			;7248   ; HL + 224
	ld de,02880h		;7249   ; 10368: para sumarlo
	exx			;724c   ; vuelve a los de antes
	ld b,012h		;724d
	pop hl			;724f   ; HL otra vez, como en 0x7234
	ld de,00700h		;7250   ; 1792: para sumarlo
	add hl,de			;7253   ; HL + 1792
	ld de,00880h		;7254
	push hl			;7257   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;7258   ; cambia al otro juego de registros: ocho lineas de puntos y luego el color
	push hl			;7259   ; guarda HL mientras llama a una_columna_de_casillas
	exx			;725a   ; vuelve a los de antes: ocho lineas de puntos y luego el color
	call una_columna_de_casillas		;725b   ; ocho lineas de puntos y luego el color
	exx			;725e   ; cambia al otro juego de registros
	pop hl			;725f   ; HL otra vez, como en 0x7259
	ld de,000e0h		;7260   ; 224: para sumarlo
	add hl,de			;7263   ; HL + 224
	ld de,03080h		;7264   ; 12416: para sumarlo
	exx			;7267   ; vuelve a los de antes
	ld b,012h		;7268
	pop hl			;726a   ; HL otra vez: ocho lineas de puntos y luego el color
	ld de,00700h		;726b   ; 1792: para sumarlo
	add hl,de			;726e   ; HL + 1792
	ld de,01080h		;726f
	call una_columna_de_casillas		;7272   ; ocho lineas de puntos y luego el color
	ret			;7275   ; fin de vista_a_la_vram
una_columna_de_casillas:		; Ocho lineas de puntos y luego el color
	push bc			;7276   ; guarda BC: se saca mas adelante, en otra parte
	push de			;7277   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;7278   ; guarda HL: se saca mas adelante, en otra parte
	ex de,hl			;7279   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;727a   ; HL, la direccion de la VRAM
	ex de,hl			;727d   ; HL pasa a DE: HL, la direccion de la VRAM
	ld bc,0001ch		;727e   ; 28: para sumarlo
	ld a,008h		;7281
una_columna_de_casillas_1:
	ex af,af'			;7283   ; guarda A en el otro juego: a la VRAM
	ld a,(hl)			;7284   ; lee el byte que toca: a la VRAM
	out (098h),a		;7285   ; a la VRAM
	add hl,bc			;7287   ; HL + 28
	ld a,(hl)			;7288   ; lee el byte que toca: a la VRAM
	out (098h),a		;7289   ; a la VRAM
	add hl,bc			;728b   ; 28 + 28
	ld a,(hl)			;728c   ; lee el byte que toca: a la VRAM
	out (098h),a		;728d   ; a la VRAM
	add hl,bc			;728f   ; 28 + 28
	ld a,(hl)			;7290   ; lee el byte que toca: a la VRAM
	out (098h),a		;7291   ; a la VRAM
	add hl,bc			;7293   ; 28 + 28
	ld a,(hl)			;7294   ; lee el byte que toca: a la VRAM
	out (098h),a		;7295   ; a la VRAM
	add hl,bc			;7297   ; 28 + 28
	ld a,(hl)			;7298   ; lee el byte que toca: a la VRAM
	out (098h),a		;7299   ; a la VRAM
	add hl,bc			;729b   ; 28 + 28
	ld a,(hl)			;729c   ; lee el byte que toca: a la VRAM
	out (098h),a		;729d   ; a la VRAM
	add hl,bc			;729f   ; 28 + 28
	ld a,(hl)			;72a0   ; lee el byte que toca: a la VRAM
	out (098h),a		;72a1   ; a la VRAM
	add hl,bc			;72a3   ; 28 + 28
	ex af,af'			;72a4   ; recupera el A guardado
	dec a			;72a5
	jp nz,una_columna_de_casillas_1		;72a6   ; no: atras, a 0x7283: a la VRAM
	exx			;72a9   ; cambia al otro juego de registros
	push de			;72aa   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;72ab   ; guarda HL: se saca mas adelante, en otra parte
	ld a,008h		;72ac
	jp mira_si_cambia_el_color		;72ae   ; compara con lo que hay en la VRAM
cambia_el_color:		; Ocho lineas iguales
	ex de,hl			;72b1   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;72b2   ; HL, la direccion de la VRAM
	ex de,hl			;72b5   ; HL pasa a DE: HL, la direccion de la VRAM
	ex af,af'			;72b6   ; guarda A en el otro juego
	ld d,019h		;72b7
	ld bc,0001ch		;72b9   ; 28: para sumarlo
cambia_el_color_1:
	ex af,af'			;72bc   ; recupera el A guardado
	ld e,(hl)			;72bd
	add hl,bc			;72be   ; HL + 28
	ld a,(de)			;72bf   ; lee el byte que toca
	ex (sp),hl			;72c0   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;72c1   ; tiempo muerto: el VDP no va mas deprisa
	out (098h),a		;72c2   ; a la VRAM
	nop			;72c4
	nop			;72c5
	nop			;72c6
	out (098h),a		;72c7   ; a la VRAM
	nop			;72c9
	nop			;72ca
	nop			;72cb
	out (098h),a		;72cc   ; a la VRAM
	nop			;72ce
	nop			;72cf
	nop			;72d0
	out (098h),a		;72d1   ; a la VRAM
	nop			;72d3
	nop			;72d4
	nop			;72d5
	out (098h),a		;72d6   ; a la VRAM
	nop			;72d8
	nop			;72d9
	nop			;72da
	out (098h),a		;72db   ; a la VRAM
	nop			;72dd
	nop			;72de
	nop			;72df
	out (098h),a		;72e0   ; a la VRAM
	nop			;72e2
	nop			;72e3
	nop			;72e4
	out (098h),a		;72e5   ; a la VRAM
	nop			;72e7
	nop			;72e8
	nop			;72e9
	ex af,af'			;72ea   ; guarda A en el otro juego
	dec a			;72eb
	jp nz,cambia_el_color_1		;72ec   ; no: atras, a 0x72BC
casilla_de_la_derecha:		; 64 bytes mas alla en la VRAM
	pop de			;72ef   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;72f0   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;72f1   ; 64: para sumarlo
	add hl,bc			;72f4   ; HL + 64
	ex de,hl			;72f5   ; HL pasa a DE, y al reves
	inc hl			;72f6   ; HL al byte siguiente, para la proxima
	exx			;72f7   ; cambia al otro juego de registros
	pop de			;72f8   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;72f9   ; saca HL, que se guardo antes de llegar aqui
	ld bc,00040h		;72fa   ; 64: para sumarlo
	add hl,bc			;72fd   ; HL + 64
	ex de,hl			;72fe   ; HL pasa a DE, y al reves
	inc hl			;72ff   ; HL al byte siguiente, para la proxima
	pop bc			;7300   ; saca BC, que se guardo antes de llegar aqui
	dec b			;7301
	jp nz,una_columna_de_casillas		;7302   ; no: ocho lineas de puntos y luego el color
	ret			;7305   ; fin de casilla_de_la_derecha
mira_si_cambia_el_color:		; Compara con lo que hay en la VRAM; ver la nota
	ld b,000h		;7306
mira_si_cambia_el_color_1:
	ex af,af'			;7308   ; guarda A en el otro juego: al VDP
	push hl			;7309   ; guarda HL: hace falta para otra cosa (al VDP)
	ld a,e			;730a   ; la direccion de la VRAM, byte bajo
	out (099h),a		;730b   ; al VDP
	ld a,d			;730d   ; la direccion de la VRAM, byte alto
	out (099h),a		;730e   ; al VDP
	ld l,(hl)			;7310   ; el color que toca en esta casilla
	ld h,000h		;7311   ; aqui tendria que ir 0x19, la pagina de la tabla de colores: con 0 compara con la memoria vacia del principio
	in a,(098h)		;7313   ; el color que tiene ahora en la VRAM
	cp (hl)			;7315   ; sale distinto casi siempre, y se vuelve a escribir todo
	jp nz,mira_si_cambia_el_color_2		;7316   ; no: adelante, a 0x732A
	ex de,hl			;7319   ; HL pasa a DE, y al reves
	ld c,008h		;731a
	add hl,bc			;731c   ; HL + BC
	ex de,hl			;731d   ; HL pasa a DE, y al reves
	pop hl			;731e   ; HL otra vez, como en 0x7309
	ld c,01ch		;731f
	add hl,bc			;7321   ; HL + BC
	ex af,af'			;7322   ; recupera el A guardado
	dec a			;7323
	jp nz,mira_si_cambia_el_color_1		;7324   ; no: atras, a 0x7308: al VDP
	jp casilla_de_la_derecha		;7327   ; 64 bytes mas alla en la VRAM
mira_si_cambia_el_color_2:
	pop hl			;732a   ; saca HL, que se guardo antes de llegar aqui
	jp cambia_el_color		;732b   ; ocho lineas iguales

; ----------------------------------------------------------------------
; DATOS mapa: 303 filas de 28 bytes: la columna donde empieza y 27 casillas;
;   con el bit 7, del reves
;   0x732e..0x9452  (8484 bytes)
DATA_mapa:
	defb 014h,02ch,02dh,02ch,002h,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 732e  .,-,...@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,02fh,02eh,02eh	; 733e  ............./..
	defb 00ah,003h,045h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 734e  ..E@@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,0ach,02ch,02ch,002h,003h,042h,040h	; 735e  ..........,,..B@
	defb 03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 736e  ?...............
	defb 000h,000h,000h,000h,014h,02ch,02ch,02dh,002h,003h,02ah,040h,000h,000h,000h,000h	; 737e  .....,,-..*@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 738e  ................
	defb 014h,02eh,02eh,02eh,002h,00ah,02ch,02ch,040h,000h,000h,000h,000h,000h,000h,000h	; 739e  ......,,@.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,040h,040h,005h	; 73ae  .............@@.
	defb 002h,00ah,02eh,02eh,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73be  ....*...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,040h,037h,001h,002h,003h,08ch,040h	; 73ce  .........@7....@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73de  ................
	defb 000h,000h,000h,000h,014h,040h,042h,001h,02bh,02bh,004h,02ch,02ch,000h,000h,000h	; 73ee  .....@B.++.,,...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73fe  ................
	defb 014h,042h,040h,001h,002h,003h,004h,02eh,02eh,040h,000h,000h,000h,000h,000h,000h	; 740e  .B@......@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,040h,040h,005h	; 741e  .............@@.
	defb 002h,00ah,087h,040h,040h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 742e  ...@@@@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,041h,039h,08dh,018h,00ah,08bh,08ch	; 743e  .........A9.....
	defb 040h,03fh,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 744e  @?@.............
	defb 000h,000h,000h,000h,014h,041h,041h,039h,01bh,00ah,00ah,08fh,08ch,040h,040h,000h	; 745e  .....AA9.....@@.
	defb 037h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 746e  7@..............
	defb 014h,041h,041h,03ah,08dh,08eh,00ah,00ah,08fh,08ch,040h,040h,040h,000h,037h,000h	; 747e  .AA:......@@@.7.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,014h,03ch,03ch,03bh	; 748e  .............<<;
	defb 040h,08dh,08eh,00ah,00ah,08fh,08ch,040h,000h,040h,000h,000h,000h,000h,000h,000h	; 749e  @......@.@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,019h,08dh,08eh,00ah,00ah,08fh,08ch,03fh	; 74ae  ...............?
	defb 034h,036h,033h,042h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 74be  463B@...........
	defb 000h,000h,000h,000h,01ah,08dh,08eh,00ah,00ah,08fh,08ch,035h,036h,036h,033h,040h	; 74ce  ...........5663@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 74de  ................
	defb 016h,032h,032h,033h,000h,000h,08dh,08eh,00ah,00ah,087h,0b4h,0b2h,0b2h,0b2h,042h	; 74ee  .223...........B
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,036h,036h,0b3h	; 74fe  .............66.
	defb 000h,0bdh,039h,08dh,086h,00ah,08bh,08ch,040h,040h,042h,037h,000h,000h,000h,000h	; 750e  ..9.....@@B7....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,0b2h,0b3h,000h,0bdh,041h,03ah,042h	; 751e  .............A:B
	defb 089h,00ah,003h,004h,040h,037h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 752e  ....@7..........
	defb 000h,000h,000h,000h,018h,0bdh,041h,041h,03bh,040h,001h,002h,003h,004h,040h,000h	; 753e  ......AA;@....@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 754e  ................
	defb 016h,040h,000h,03dh,03ch,03bh,040h,008h,009h,00ah,003h,004h,040h,0bdh,038h,039h	; 755e  .@.=<;@.....@.89
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,040h,000h,040h	; 756e  .............@.@
	defb 040h,040h,040h,040h,005h,006h,00ah,00bh,00ch,0bdh,041h,041h,03ah,000h,000h,000h	; 757e  @@@@......AA:...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,040h,000h,040h,040h,00dh,017h,017h	; 758e  .........@.@@...
	defb 017h,00eh,00ah,00ah,007h,040h,03eh,041h,041h,03ah,000h,000h,000h,000h,000h,000h	; 759e  .....@>AA:......
	defb 000h,000h,000h,000h,015h,040h,00dh,012h,013h,00ah,00ah,00ah,00ah,00ah,00fh,00ch	; 75ae  .....@..........
	defb 040h,03eh,041h,041h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 75be  @>AA:...........
	defb 014h,040h,00dh,00eh,00ah,00ah,00ah,00ah,00ah,014h,015h,00ch,040h,040h,03dh,03ch	; 75ce  .@..........@@=<
	defb 03ch,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,040h,008h	; 75de  <;...........@@.
	defb 009h,00ah,00ah,014h,015h,097h,097h,00ch,040h,040h,040h,000h,040h,000h,000h,000h	; 75ee  ........@@@.@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,040h,037h,040h,011h,006h,00ah,00fh	; 75fe  .........@7@....
	defb 00ch,000h,040h,040h,040h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 760e  ..@@@.@.........
	defb 000h,000h,000h,000h,011h,040h,040h,008h,009h,00ah,00bh,010h,000h,000h,040h,000h	; 761e  .....@@.......@.
	defb 040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 762e  @@..............
	defb 012h,040h,005h,006h,00ah,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 763e  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,040h,040h,001h	; 764e  .............@@.
	defb 002h,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 765e  ...@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,001h,002h,003h,004h,040h,000h	; 766e  .........@....@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 767e  ................
	defb 000h,000h,000h,000h,013h,001h,002h,00ah,087h,040h,000h,000h,000h,000h,000h,000h	; 768e  .........@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 769e  ................
	defb 012h,040h,085h,086h,00ah,08bh,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 76ae  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,088h,089h,00ah	; 76be  ................
	defb 00ah,08fh,08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 76ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,038h,039h,08dh,08eh,00ah,00ah,08fh	; 76de  .........89.....
	defb 08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 76ee  ................
	defb 000h,000h,000h,000h,012h,041h,03ah,040h,08dh,08eh,00ah,00ah,087h,000h,000h,000h	; 76fe  .....A:@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 770e  ................
	defb 012h,041h,041h,039h,040h,08dh,086h,00ah,08bh,08ch,0bdh,038h,039h,000h,000h,000h	; 771e  .AA9@......89...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,041h,041h,041h	; 772e  .............AAA
	defb 039h,040h,089h,00ah,003h,004h,03eh,041h,03ah,000h,000h,000h,000h,000h,000h,000h	; 773e  9@....>A:.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,041h,041h,041h,03ah,040h,001h,002h	; 774e  .........AAA:@..
	defb 003h,004h,03eh,041h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 775e  ..>A:...........
	defb 000h,000h,000h,000h,012h,041h,03ch,03ch,03bh,008h,009h,00ah,003h,004h,03dh,041h	; 776e  .....A<<;.....=A
	defb 03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 777e  :...............
	defb 012h,040h,040h,040h,040h,005h,006h,00ah,00bh,00ch,03fh,03eh,03ah,000h,000h,000h	; 778e  .@@@@.....?>:...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,040h,040h	; 779e  .............@@@
	defb 042h,001h,002h,00ah,007h,037h,0bdh,041h,041h,000h,000h,000h,000h,000h,000h,000h	; 77ae  B....7.AA.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,040h,000h,000h,000h,000h,040h,042h	; 77be  .........@....@B
	defb 001h,002h,043h,004h,0bdh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ce  ..C..AAA........
	defb 000h,000h,000h,000h,00dh,0bdh,038h,038h,039h,040h,040h,040h,042h,037h,009h,00ah	; 77de  ......889@@@B7..
	defb 003h,004h,03eh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 77ee  ..>AAA..........
	defb 00ch,0bdh,041h,041h,041h,03ah,03fh,040h,042h,040h,0c4h,006h,00ah,09ch,004h,03dh	; 77fe  ..AAA:?@B@.....=
	defb 041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,03eh,041h,041h	; 780e  AAA..........>AA
	defb 041h,03bh,040h,042h,016h,012h,013h,00ah,00ah,099h,00ch,042h,03dh,03ch,041h,000h	; 781e  A;@B.......B=<A.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,03dh,03ch,03ch,03bh,008h,016h,012h	; 782e  .........=<<;...
	defb 013h,00ah,00ah,00ah,00fh,00ch,042h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 783e  ......B@........
	defb 000h,000h,000h,000h,00ah,040h,000h,040h,040h,03fh,016h,012h,013h,00ah,00ah,00ah	; 784e  .....@.@@?......
	defb 014h,015h,00ch,042h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 785e  ...B@...........
	defb 009h,0bdh,038h,0bbh,040h,016h,012h,013h,00ah,00ah,00ah,014h,015h,010h,040h,040h	; 786e  ..8.@.........@@
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,0bdh,041h,041h	; 787e  @.............AA
	defb 03bh,011h,00eh,00ah,00ah,00ah,014h,015h,0a4h,040h,040h,000h,040h,000h,000h,000h	; 788e  ;........@@.@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,03dh,03ch,03bh,011h,00eh,00ah,00ah	; 789e  .........=<;....
	defb 014h,015h,00ch,040h,040h,040h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ae  ...@@@?.........
	defb 000h,000h,000h,000h,007h,040h,040h,040h,011h,00eh,00ah,00ah,00fh,00ch,040h,040h	; 78be  .....@@@......@@
	defb 040h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 78ce  @.@.............
	defb 002h,021h,000h,000h,000h,040h,040h,040h,011h,00eh,00ah,00ah,00fh,00ch,040h,040h	; 78de  .!...@@@......@@
	defb 037h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h	; 78ee  7.@.......... ..
	defb 021h,000h,040h,042h,040h,011h,00eh,00ah,00ah,00fh,00ch,040h,02ah,040h,000h,000h	; 78fe  !.@B@......@*@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,040h,042h,040h,011h,00eh,00ah,00ah	; 790e  .........@B@....
	defb 00fh,00ch,029h,02ch,02ch,02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 791e  ..),,,..........
	defb 000h,000h,000h,000h,004h,040h,040h,011h,00eh,00ah,00ah,00fh,00ch,040h,02ch,02dh	; 792e  .....@@......@,-
	defb 02ch,02ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 793e  ,,..............
	defb 003h,040h,037h,011h,00eh,00ah,00ah,00fh,00ch,040h,040h,02fh,02eh,02eh,02eh,02ah	; 794e  .@7......@@/...*
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,042h,008h,009h	; 795e  .............B..
	defb 00ah,00ah,00fh,00ch,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 796e  ....@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,040h,005h,006h,00ah,00bh,00ch,040h	; 797e  .........@.....@
	defb 040h,040h,000h,000h,000h,000h,000h,000h,000h,040h,040h,040h,040h,040h,000h,000h	; 798e  @@.......@@@@@..
	defb 000h,000h,000h,000h,002h,038h,039h,001h,002h,00ah,007h,040h,040h,0bdh,0bch,0bbh	; 799e  .....89....@@...
	defb 000h,000h,040h,040h,037h,00dh,017h,017h,017h,017h,090h,040h,040h,000h,040h,000h	; 79ae  ..@@7......@@.@.
	defb 002h,041h,03bh,005h,002h,043h,004h,0bdh,0bch,041h,041h,03ah,040h,040h,040h,0a3h	; 79be  .A;..C...AA:@@@.
	defb 012h,013h,00ah,00ah,00ah,00ah,094h,095h,08ch,040h,000h,000h,002h,03ah,040h,001h	; 79ce  .........@...:@.
	defb 002h,003h,004h,03eh,041h,041h,041h,041h,0bbh,037h,00dh,00eh,00ah,00ah,00ah,00ah	; 79de  ...>AAAA.7......
	defb 00ah,00ah,00ah,00ah,08fh,08ch,040h,000h,002h,041h,039h,001h,002h,003h,004h,03dh	; 79ee  ......@..A9....=
	defb 03ch,041h,041h,041h,03bh,005h,00eh,00ah,00ah,014h,015h,097h,097h,092h,093h,00ah	; 79fe  <AAA;...........
	defb 00ah,08fh,08ch,000h,002h,03dh,03bh,001h,002h,003h,004h,03fh,042h,03dh,03ch,03bh	; 7a0e  .....=;....?B=<;
	defb 008h,009h,00ah,00ah,00fh,00ch,0bdh,038h,039h,040h,096h,08eh,00ah,00ah,087h,040h	; 7a1e  .......89@.....@
	defb 004h,001h,002h,003h,004h,040h,0bdh,038h,039h,040h,005h,006h,00ah,00bh,00ch,0bdh	; 7a2e  .....@.89@......
	defb 041h,041h,03ah,000h,040h,085h,086h,00ah,08bh,08ch,040h,000h,004h,001h,002h,003h	; 7a3e  AA:.@.....@.....
	defb 004h,0bdh,041h,041h,03ah,040h,001h,002h,00ah,007h,040h,03eh,041h,041h,03bh,040h	; 7a4e  ..AA:@....@>AA;@
	defb 037h,088h,089h,00ah,00ah,004h,040h,000h,004h,001h,002h,0c3h,004h,03eh,041h,041h	; 7a5e  7.....@......>AA
	defb 03ah,040h,001h,002h,003h,004h,040h,03eh,041h,03bh,000h,037h,040h,03fh,001h,00ah	; 7a6e  :@....@>A;.7@?..
	defb 00ah,004h,040h,000h,004h,001h,002h,003h,004h,03eh,041h,041h,03bh,040h,001h,002h	; 7a7e  ..@......>AA;@..
	defb 003h,004h,040h,03eh,041h,038h,039h,040h,040h,037h,009h,00ah,00bh,00ch,040h,000h	; 7a8e  ..@>A89@@7....@.
	defb 004h,001h,002h,00ah,019h,03dh,03ch,03bh,03fh,008h,009h,00ah,003h,004h,040h,03dh	; 7a9e  .....=<;?.....@=
	defb 041h,041h,041h,0bbh,037h,0c4h,006h,00ah,007h,000h,000h,000h,004h,08dh,018h,00ah	; 7aae  AAA.7...........
	defb 01ch,022h,040h,040h,040h,005h,006h,00ah,00bh,03fh,040h,000h,03eh,041h,041h,03ah	; 7abe  ."@@@....?@.>AA:
	defb 008h,009h,00ah,00bh,00ch,000h,000h,000h,004h,040h,01bh,00ah,00ah,094h,095h,017h	; 7ace  .........@......
	defb 012h,013h,00ah,00ah,007h,040h,040h,0bdh,041h,041h,041h,03bh,005h,006h,00ah,007h	; 7ade  .....@@.AAA;....
	defb 040h,000h,000h,000h,005h,08dh,08eh,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00fh,00ch	; 7aee  @...............
	defb 040h,000h,03dh,041h,041h,03ah,008h,009h,00ah,00bh,00ch,000h,000h,000h,000h,000h	; 7afe  @.=AA:..........
	defb 004h,040h,040h,08dh,092h,093h,00ah,00ah,00ah,014h,015h,00ch,040h,000h,000h,000h	; 7b0e  .@@.........@...
	defb 041h,041h,03bh,0c4h,006h,00ah,007h,040h,040h,000h,000h,000h,005h,040h,040h,040h	; 7b1e  AA;....@@....@@@
	defb 08dh,097h,097h,097h,00ch,040h,040h,000h,000h,000h,000h,041h,03ah,008h,009h,00ah	; 7b2e  .....@@....A:...
	defb 00bh,00ch,040h,000h,000h,000h,000h,000h,008h,040h,040h,000h,040h,000h,000h,000h	; 7b3e  ..@......@@.@...
	defb 000h,000h,000h,000h,041h,03bh,005h,006h,00ah,007h,040h,000h,000h,000h,000h,000h	; 7b4e  ....A;....@.....
	defb 000h,000h,000h,000h,011h,0bch,039h,000h,008h,009h,00ah,00bh,010h,000h,040h,000h	; 7b5e  ......9.......@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b6e  ................
	defb 011h,041h,041h,039h,005h,006h,00ah,007h,040h,042h,000h,000h,000h,000h,000h,000h	; 7b7e  .AA9....@B......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,041h,041h,03ah	; 7b8e  .............AA:
	defb 001h,002h,003h,00ch,0bdh,039h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7b9e  .....9@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,041h,041h,03ah,001h,002h,003h,0bdh	; 7bae  .........AA:....
	defb 041h,03bh,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bbe  A;@.............
	defb 000h,000h,000h,000h,011h,041h,041h,03bh,085h,002h,003h,03dh,03bh,0bdh,000h,000h	; 7bce  .....AA;...=;...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bde  ................
	defb 011h,03dh,03bh,029h,029h,002h,003h,03fh,0bdh,041h,000h,000h,000h,000h,000h,000h	; 7bee  .=;))..?.A......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,002h,02ch,02dh	; 7bfe  ..............,-
	defb 00ah,003h,0bdh,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c0e  ...AA...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,02fh,00ah,02eh,00ah,043h,0beh,041h	; 7c1e  ........./...C.A
	defb 041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c2e  A...............
	defb 000h,000h,000h,000h,013h,029h,029h,00ah,00ah,03eh,041h,041h,000h,000h,000h,000h	; 7c3e  .....))..>AA....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c4e  ................
	defb 012h,002h,02ch,02dh,002h,003h,03dh,03ch,03ch,000h,000h,000h,000h,000h,000h,000h	; 7c5e  ..,-..=<<.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,02fh,00ah,02eh	; 7c6e  ............./..
	defb 002h,003h,040h,0bdh,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c7e  ..@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,013h,029h,029h,002h,003h,0bdh,041h,041h	; 7c8e  .........))...AA
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c9e  ................
	defb 000h,000h,000h,000h,012h,002h,02ch,02dh,002h,00ah,03eh,041h,041h,000h,000h,000h	; 7cae  ......,-..>AA...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cbe  ................
	defb 012h,02fh,00ah,02eh,002h,00ah,03eh,041h,041h,041h,000h,000h,000h,000h,000h,000h	; 7cce  ./....>AAA......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,029h,029h,002h	; 7cde  .............)).
	defb 00ah,03dh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cee  .=AAA...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,002h,02ch,02dh,002h,003h,042h,03dh	; 7cfe  ..........,-..B=
	defb 03ch,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d0e  <A..............
	defb 000h,000h,000h,000h,012h,02fh,00ah,02eh,002h,0c3h,042h,000h,000h,000h,000h,000h	; 7d1e  ...../....B.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d2e  ................
	defb 015h,002h,003h,029h,029h,029h,029h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d3e  ...)))).........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,029h,029h,002h	; 7d4e  .............)).
	defb 00ah,02ch,02dh,02ch,02ch,02ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d5e  .,-,,*..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,002h,02ch,02ch,002h,00ah,02eh,02eh	; 7d6e  ..........,,....
	defb 02eh,02eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d7e  ................
	defb 000h,000h,000h,000h,012h,02fh,02eh,02eh,00ah,003h,03fh,042h,000h,000h,040h,000h	; 7d8e  ...../....?B..@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7d9e  ................
	defb 014h,040h,002h,003h,042h,029h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dae  .@..B)@@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,029h,029h,002h	; 7dbe  .............)).
	defb 003h,02ch,02ch,0ach,040h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dce  .,,.@B..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,029h,02ch,02ch,002h,043h,02ch,02ch	; 7dde  .........),,.C,,
	defb 02ch,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7dee  ,B..............
	defb 000h,000h,000h,000h,012h,02ch,02dh,02ch,00ah,043h,02eh,02eh,02eh,02ah,040h,000h	; 7dfe  .....,-,.C...*@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e0e  ................
	defb 012h,02fh,02eh,02eh,002h,003h,037h,040h,040h,0bdh,000h,000h,000h,000h,000h,000h	; 7e1e  ./....7@@.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,042h,040h	; 7e2e  .............@B@
	defb 002h,003h,01ah,0bdh,0bch,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e3e  .....A..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,0bdh,0bch,0bch,0bch,0bbh,042h,040h	; 7e4e  ..............B@
	defb 011h,002h,003h,01dh,03eh,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e5e  ....>AA.........
	defb 000h,000h,000h,000h,00ch,0bdh,041h,041h,041h,041h,041h,0bbh,03fh,009h,00ah,003h	; 7e6e  ......AAAAA.?...
	defb 004h,03dh,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e7e  .=AA............
	defb 00ch,03eh,041h,041h,041h,041h,041h,03bh,00dh,006h,00ah,00bh,00ch,040h,000h,000h	; 7e8e  .>AAAAA;.....@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,041h,039h,000h	; 7e9e  .............A9.
	defb 03dh,041h,041h,041h,03ch,03bh,00dh,00eh,00ah,00ah,007h,040h,040h,000h,000h,000h	; 7eae  =AAA<;.....@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,041h,041h,038h,039h,03dh,03ch,03bh	; 7ebe  .........AA89=<;
	defb 00dh,012h,013h,00ah,00ah,00fh,00ch,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ece  .......@........
	defb 000h,000h,000h,000h,009h,041h,041h,041h,03bh,040h,00dh,012h,013h,00ah,00ah,014h	; 7ede  .....AAA;@......
	defb 015h,00ch,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eee  ..?.............
	defb 009h,041h,041h,03bh,00dh,012h,013h,00ah,00ah,014h,015h,00ch,0bdh,0bch,0bch,039h	; 7efe  .AA;...........9
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,03ch,03bh,00dh	; 7f0e  .............<;.
	defb 00eh,00ah,00ah,014h,015h,00ch,0bdh,0bch,041h,041h,041h,041h,000h,000h,000h,000h	; 7f1e  ........AAAA....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ah,008h,009h,00ah,00ah,00bh,010h,040h	; 7f2e  ...............@
	defb 040h,03dh,041h,041h,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f3e  @=AAAAA.........
	defb 000h,000h,000h,000h,00ah,005h,006h,00ah,00ah,007h,040h,029h,029h,029h,03dh,03ch	; 7f4e  ..........@)))=<
	defb 03ch,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f5e  <AA.............
	defb 00ah,001h,00ah,00ah,00ah,004h,002h,02dh,02ch,02dh,02ah,000h,000h,000h,000h,000h	; 7f6e  .......-,-*.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,08dh,018h,00ah	; 7f7e  ................
	defb 00ah,019h,02fh,02eh,02eh,02eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7f8e  ../.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ah,040h,01bh,00ah,00ah,01ch,01dh,042h	; 7f9e  .........@.....B
	defb 042h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fae  B@..............
	defb 000h,000h,000h,000h,00ah,040h,08dh,020h,00ah,00ah,019h,01ah,040h,000h,000h,000h	; 7fbe  .....@. ....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7fce  ................
	defb 00ah,040h,040h,08dh,020h,00ah,01ch,01dh,040h,040h,000h,000h,000h,000h,000h,000h	; 7fde  .@@. ...@@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,02ch,02ch,02ch	; 7fee  .............,,,
	defb 023h,018h,00ah,019h,01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ffe  #...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ah,02ch,02dh,02ch,02ah,01bh,00ah,01ch	; 800e  .........,-,*...
	defb 01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 801e  ................
	defb 000h,000h,000h,000h,00ah,02eh,02eh,02eh,000h,023h,018h,00ah,019h,01ah,000h,0b4h	; 802e  .........#......
	defb 036h,036h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 803e  66..............
	defb 00fh,01bh,00ah,01ch,01dh,000h,000h,0b4h,036h,000h,000h,000h,000h,000h,000h,000h	; 804e  ........6.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,023h,018h,00ah	; 805e  .............#..
	defb 019h,01ah,037h,000h,035h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 806e  ..7.5...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,037h,01bh,00ah,01ch,01dh,000h,034h	; 807e  .........7.....4
	defb 036h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 808e  6...............
	defb 000h,000h,000h,000h,00fh,040h,001h,002h,003h,004h,034h,036h,000h,000h,000h,000h	; 809e  .....@....46....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 80ae  ................
	defb 00fh,03fh,08dh,002h,003h,004h,035h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h	; 80be  .?....5.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,040h,000h,040h	; 80ce  .............@.@
	defb 008h,002h,003h,004h,035h,032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 80de  ....52..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00dh,040h,040h,040h,005h,002h,003h,004h	; 80ee  .........@@@....
	defb 0b4h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 80fe  ................
	defb 000h,000h,000h,000h,00ch,040h,000h,040h,03fh,001h,002h,003h,004h,040h,000h,000h	; 810e  .....@.@?....@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 811e  ................
	defb 00ah,040h,040h,000h,040h,03fh,09fh,0a0h,00ah,00bh,00ch,040h,000h,000h,000h,000h	; 812e  .@@.@?.....@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,040h,040h,016h	; 813e  .............@@.
	defb 017h,017h,0a5h,0a6h,00ah,00ah,007h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 814e  .......@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,0bdh,038h,039h,040h,040h,040h,00dh	; 815e  ..........89@@@.
	defb 012h,013h,00ah,00ah,00ah,00ah,00ah,00fh,00ch,042h,000h,000h,000h,000h,000h,000h	; 816e  .........B......
	defb 000h,000h,000h,000h,002h,0bdh,041h,041h,041h,039h,040h,00dh,00eh,00ah,00ah,00ah	; 817e  ......AAA9@.....
	defb 0c3h,0c3h,014h,015h,010h,042h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 818e  .....B@.........
	defb 002h,03eh,041h,041h,041h,03ah,008h,009h,00ah,00ah,0a7h,0a8h,02ch,02ch,02ch,02ch	; 819e  .>AAA:......,,,,
	defb 02ah,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,03dh,03ch,041h	; 81ae  *@...........=<A
	defb 041h,03bh,005h,006h,00ah,0a1h,010h,037h,02eh,02eh,02eh,02eh,040h,000h,040h,000h	; 81be  A;.....7....@.@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,03dh,03bh,040h,001h,002h,043h,004h	; 81ce  .........=;@..C.
	defb 040h,042h,040h,000h,040h,040h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 81de  @B@.@@@@........
	defb 000h,000h,000h,000h,002h,040h,032h,033h,040h,040h,085h,018h,00ah,021h,01eh,040h	; 81ee  .....@23@@...!.@
	defb 040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81fe  @@..............
	defb 003h,036h,036h,033h,040h,040h,01bh,00ah,00ah,021h,08ch,040h,000h,000h,000h,000h	; 820e  .663@@...!.@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,036h,036h,036h	; 821e  .............666
	defb 040h,040h,023h,020h,00ah,00ah,019h,01ah,000h,000h,000h,000h,000h,000h,000h,000h	; 822e  @@# ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,036h,036h,033h,040h,040h,023h,020h	; 823e  .........663@@# 
	defb 00ah,01ch,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 824e  ................
	defb 000h,000h,000h,000h,004h,036h,036h,036h,033h,040h,000h,023h,018h,00ah,019h,01ah	; 825e  .....6663@.#....
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 826e  .@..............
	defb 005h,036h,036h,036h,032h,033h,040h,01bh,00ah,01ch,01dh,040h,000h,000h,000h,000h	; 827e  .66623@....@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,036h,036h,036h	; 828e  .............666
	defb 0b6h,0b3h,040h,001h,002h,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 829e  ..@....@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,0b2h,0b3h,000h,008h,009h,00ah,003h	; 82ae  ................
	defb 004h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 82be  ..@.............
	defb 000h,000h,000h,000h,008h,03fh,040h,011h,006h,00ah,00bh,00ch,040h,000h,000h,000h	; 82ce  .....?@.....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 82de  ................
	defb 006h,039h,040h,040h,008h,009h,00ah,00ah,007h,040h,0bdh,041h,000h,000h,000h,000h	; 82ee  .9@@.....@.A....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,041h,039h,042h	; 82fe  .............A9B
	defb 005h,006h,00ah,00bh,00ch,000h,03eh,041h,000h,000h,000h,000h,000h,000h,000h,000h	; 830e  ......>A........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,041h,041h,039h,001h,002h,00ah,007h	; 831e  .........AA9....
	defb 037h,0bdh,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 832e  7.AA............
	defb 000h,000h,000h,000h,006h,041h,041h,03ah,001h,002h,003h,01dh,0bdh,041h,041h,041h	; 833e  .....AA:.....AAA
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 834e  ................
	defb 006h,041h,03ch,03bh,001h,002h,003h,004h,03eh,041h,041h,041h,000h,000h,000h,000h	; 835e  .A<;....>AAA....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,03bh,040h,037h	; 836e  .............;@7
	defb 001h,002h,003h,004h,03dh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h	; 837e  ....=AAA........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,08dh,002h,003h,004h,040h,040h	; 838e  .........@....@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 839e  ................
	defb 000h,000h,000h,000h,008h,042h,03fh,002h,003h,004h,042h,040h,000h,000h,000h,000h	; 83ae  .....B?...B@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 83be  ................
	defb 008h,042h,008h,002h,003h,004h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 83ce  .B....@@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,005h,082h	; 83de  .............@..
	defb 003h,004h,037h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 83ee  ..7@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,001h,002h,00ah,019h,01ah,040h	; 83fe  .........@.....@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 840e  ................
	defb 000h,000h,000h,000h,007h,040h,040h,023h,018h,00ah,01ch,01dh,040h,000h,000h,0bdh	; 841e  .....@@#....@...
	defb 038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 842e  8...............
	defb 008h,040h,040h,01bh,00ah,00ah,021h,090h,040h,038h,041h,041h,000h,000h,000h,000h	; 843e  .@@...!.@8AA....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,040h,023h,020h	; 844e  .............@# 
	defb 00ah,00ah,019h,01ah,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 845e  ....AAA.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,034h,033h,040h,023h,018h,00ah,01ch	; 846e  .........43@#...
	defb 01dh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 847e  .AAA............
	defb 000h,000h,000h,000h,007h,034h,0b2h,0b3h,037h,040h,01bh,00ah,003h,09dh,03dh,041h	; 848e  .....4..7@....=A
	defb 041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 849e  A...............
	defb 006h,034h,0b3h,034h,033h,000h,034h,030h,002h,003h,031h,032h,032h,032h,000h,000h	; 84ae  .4.43.40..1222..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,036h,032h,036h	; 84be  .............626
	defb 036h,032h,036h,030h,002h,003h,031h,036h,036h,036h,000h,000h,000h,000h,000h,000h	; 84ce  6260..1666......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,0b2h,0b2h,0b2h,0b2h,0b2h,0b3h,0c4h	; 84de  ................
	defb 002h,003h,0bdh,039h,0b4h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84ee  ...9............
	defb 000h,000h,000h,000h,00bh,040h,08dh,002h,043h,03eh,041h,038h,038h,000h,000h,000h	; 84fe  .....@..C>A88...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 850e  ................
	defb 00bh,040h,008h,002h,003h,03dh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h	; 851e  .@...=AAA.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,040h,040h,005h	; 852e  .............@@.
	defb 002h,003h,022h,03dh,03ch,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 853e  .."=<;..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ah,037h,008h,009h,00ah,003h,09eh,000h	; 854e  .........7......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 855e  ................
	defb 000h,000h,000h,000h,00ah,040h,005h,006h,00ah,003h,040h,000h,000h,000h,000h,000h	; 856e  .....@....@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 857e  ................
	defb 008h,040h,03fh,040h,085h,002h,00ah,003h,037h,040h,000h,000h,000h,000h,000h,000h	; 858e  .@?@....7@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,029h,029h,088h	; 859e  .............)).
	defb 002h,00ah,003h,040h,040h,000h,0bdh,038h,039h,000h,000h,000h,000h,000h,000h,000h	; 85ae  ...@@..89.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,02ch,02ch,02ch,002h,00ah,003h	; 85be  .........@,,,...
	defb 01dh,000h,0bdh,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85ce  ...AAA..........
	defb 000h,000h,000h,000h,009h,02dh,02dh,02ch,00ah,00ah,003h,004h,000h,03eh,041h,041h	; 85de  .....--,.....>AA
	defb 041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 85ee  A...............
	defb 008h,040h,02eh,02eh,02eh,002h,00ah,003h,004h,0bdh,041h,041h,041h,041h,000h,000h	; 85fe  .@........AAAA..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,040h,040h,040h	; 860e  .............@@@
	defb 042h,002h,00ah,003h,004h,03eh,041h,041h,041h,041h,000h,000h,000h,000h,000h,000h	; 861e  B....>AAAA......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,0bdh,038h,039h,042h,0c4h,002h,00ah	; 862e  ..........89B...
	defb 003h,004h,03dh,041h,041h,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 863e  ..=AAAA.........
	defb 000h,000h,000h,000h,006h,0bdh,041h,041h,03ah,040h,001h,002h,00ah,003h,004h,000h	; 864e  ......AA:@......
	defb 03dh,03ch,041h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 865e  =<AA............
	defb 006h,03eh,041h,041h,03bh,008h,009h,00ah,00ah,00bh,00ch,0bdh,039h,000h,03dh,03ch	; 866e  .>AA;.......9.=<
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,03dh,03ch,03bh	; 867e  .............=<;
	defb 040h,005h,006h,00ah,00ah,007h,0bdh,041h,03ah,000h,000h,000h,000h,000h,000h,000h	; 868e  @......A:.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,040h,03fh,00dh,00eh,00ah,00ah	; 869e  .........@@?....
	defb 00fh,00ch,03eh,041h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ae  ..>A:...........
	defb 000h,000h,000h,000h,006h,040h,040h,00dh,00eh,00ah,00ah,00fh,00ch,042h,03dh,03ch	; 86be  .....@@......B=<
	defb 03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ce  ;...............
	defb 007h,040h,001h,002h,00ah,00bh,00ch,0bdh,038h,039h,000h,000h,000h,000h,000h,000h	; 86de  .@......89......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,00dh,009h	; 86ee  .............@..
	defb 00ah,00ah,007h,0bdh,041h,041h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86fe  ....AA:.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,091h,006h,00ah,00ah,004h,03eh	; 870e  .........@.....>
	defb 041h,041h,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 871e  AA;.............
	defb 000h,000h,000h,000h,006h,040h,005h,002h,00ah,043h,004h,03dh,03ch,03bh,000h,000h	; 872e  .....@...C.=<;..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 873e  ................
	defb 006h,040h,01fh,018h,00ah,00ah,019h,08ch,040h,042h,000h,000h,000h,000h,000h,000h	; 874e  .@......@B......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,040h,01bh	; 875e  .............@@.
	defb 00ah,00ah,01ch,004h,042h,040h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 876e  ....B@?.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,040h,08dh,020h,00ah,00ah,021h,08ch	; 877e  .........@. ..!.
	defb 0bdh,041h,039h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 878e  .A9.............
	defb 000h,000h,000h,000h,006h,040h,040h,040h,08dh,018h,00ah,003h,004h,03eh,041h,03ah	; 879e  .....@@@.....>A:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87ae  ................
	defb 006h,040h,040h,037h,0a3h,098h,00ah,09ch,09dh,03dh,041h,03ah,000h,000h,000h,000h	; 87be  .@@7.....=A:....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,040h,0a3h	; 87ce  .............@@.
	defb 00eh,00ah,00ah,099h,09ah,000h,03dh,03bh,000h,000h,000h,000h,000h,000h,000h,000h	; 87de  ......=;........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,040h,040h,008h,009h,00ah,00ah,00fh	; 87ee  .........@@.....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87fe  ................
	defb 000h,000h,000h,000h,005h,040h,040h,005h,006h,00ah,00bh,00ch,000h,03fh,000h,000h	; 880e  .....@@......?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 881e  ................
	defb 005h,040h,042h,001h,002h,00ah,007h,040h,040h,000h,040h,000h,000h,000h,000h,000h	; 882e  .@B....@@.@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,042h,040h,001h	; 883e  .............B@.
	defb 002h,00ah,019h,01ah,03fh,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 884e  ....?@@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,005h,040h,040h,08dh,018h,00ah,01ch,01dh	; 885e  .........@@.....
	defb 040h,040h,03fh,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 886e  @@?@@...........
	defb 000h,000h,000h,000h,006h,040h,040h,01bh,00ah,00ah,021h,017h,022h,040h,040h,040h	; 887e  .....@@...!."@@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 888e  ................
	defb 006h,037h,040h,023h,020h,00ah,00ah,00ah,021h,022h,040h,000h,040h,000h,000h,000h	; 889e  .7@# ...!"@.@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,006h,040h,040h,040h	; 88ae  .............@@@
	defb 023h,020h,00ah,00ah,00ah,021h,022h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 88be  # ...!"@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,040h,000h,040h,023h,097h,020h,00ah	; 88ce  .........@.@#. .
	defb 00ah,019h,01ah,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88de  ...@............
	defb 000h,000h,000h,000h,008h,029h,000h,040h,040h,08dh,018h,00ah,01ch,01dh,042h,040h	; 88ee  .....).@@.....B@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88fe  ................
	defb 007h,002h,02dh,02ch,02ah,040h,040h,01bh,08ah,003h,09dh,040h,000h,000h,0bdh,038h	; 890e  ..-,*@@....@...8
	defb 038h,039h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,02fh,02eh,02eh	; 891e  89.........../..
	defb 040h,040h,040h,005h,002h,003h,01dh,040h,0bdh,038h,041h,041h,041h,041h,039h,000h	; 892e  @@@....@.8AAAA9.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00bh,037h,040h,001h,002h,003h,004h,040h	; 893e  .........7@....@
	defb 03eh,041h,041h,041h,041h,041h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 894e  >AAAAA:.........
	defb 000h,000h,000h,000h,00ah,040h,040h,040h,085h,086h,00ah,019h,01ah,03dh,041h,041h	; 895e  .....@@@.....=AA
	defb 041h,041h,0b8h,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 896e  AA.;............
	defb 00ah,029h,029h,029h,088h,089h,00ah,01ch,01dh,040h,03dh,0b8h,0b8h,03bh,000h,000h	; 897e  .))).....@=..;..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,002h,02dh,02ch	; 898e  ..............-,
	defb 02ch,02ah,085h,08eh,00ah,021h,022h,040h,040h,040h,000h,000h,000h,000h,000h,000h	; 899e  ,*...!"@@@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,009h,02fh,02eh,02eh,02eh,040h,040h,08dh	; 89ae  ........./...@@.
	defb 08eh,00ah,021h,022h,040h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89be  ..!"@.@.........
	defb 000h,000h,000h,000h,00ch,040h,040h,040h,040h,08dh,08eh,00ah,021h,022h,040h,040h	; 89ce  .....@@@@...!"@@
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89de  @...............
	defb 00ch,040h,000h,040h,000h,040h,08dh,08eh,00ah,021h,022h,040h,040h,000h,000h,000h	; 89ee  .@.@.@...!"@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,040h,042h,040h	; 89fe  .............@B@
	defb 040h,029h,040h,08dh,08eh,00ah,021h,022h,040h,040h,000h,000h,000h,000h,000h,000h	; 8a0e  @)@...!"@@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00ch,040h,040h,040h,0ach,02ch,02ah,040h	; 8a1e  .........@@@.,*@
	defb 023h,08eh,00ah,021h,022h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a2e  #..!"@@.........
	defb 000h,000h,000h,000h,00dh,040h,002h,0ach,02dh,0aah,040h,040h,023h,08eh,00ah,021h	; 8a3e  .....@..-.@@#..!
	defb 022h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a4e  "@@.............
	defb 00dh,040h,02fh,02eh,0ach,0bdh,039h,040h,03fh,081h,086h,00ah,021h,022h,040h,040h	; 8a5e  .@/...9@?...!"@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00dh,040h,040h,040h	; 8a6e  .............@@@
	defb 000h,03eh,041h,039h,040h,08dh,089h,00ah,00ah,019h,01ah,040h,000h,000h,000h,000h	; 8a7e  .>A9@......@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,040h,040h,040h,03dh,041h,041h,039h	; 8a8e  .........@@@=AA9
	defb 042h,091h,018h,00ah,01ch,01dh,040h,040h,040h,040h,000h,000h,000h,000h,000h,000h	; 8a9e  B.....@@@@......
	defb 000h,000h,000h,000h,00fh,040h,000h,040h,03eh,041h,03ah,040h,03fh,01bh,00ah,003h	; 8aae  .....@.@>A:@?...
	defb 004h,040h,040h,042h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8abe  .@@B@@..........
	defb 00eh,040h,040h,040h,040h,03dh,03ch,03bh,000h,040h,001h,002h,003h,045h,03fh,042h	; 8ace  .@@@@=<;.@...E?B
	defb 0bdh,038h,039h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,040h,040h,000h	; 8ade  .89..........@@.
	defb 040h,040h,040h,040h,040h,001h,002h,0c3h,034h,032h,032h,03eh,041h,03ah,000h,000h	; 8aee  @@@@@...422>A:..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,040h,040h,040h,001h,002h,043h,0b4h	; 8afe  .........@@@..C.
	defb 0b2h,0b3h,03dh,03ch,03bh,016h,017h,024h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b0e  ..=<;..$........
	defb 000h,000h,000h,000h,015h,040h,042h,001h,002h,043h,0bdh,039h,042h,042h,00dh,012h	; 8b1e  .....@B..C.9BB..
	defb 013h,00ah,027h,028h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b2e  ..'("...........
	defb 014h,040h,040h,037h,044h,002h,003h,03eh,03ah,042h,00dh,00eh,00ah,00ah,00ah,00ah	; 8b3e  .@@7D..>:B......
	defb 00ah,021h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,040h,040h,042h	; 8b4e  .!"..........@@B
	defb 002h,003h,03eh,03ah,008h,009h,00ah,00ah,00fh,097h,020h,00ah,00ah,019h,01ah,000h	; 8b5e  ..>:...... .....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,014h,040h,040h,042h,040h,002h,003h,03dh	; 8b6e  .........@@B@..=
	defb 03bh,005h,006h,00ah,00bh,00ch,040h,023h,018h,00ah,01ch,01dh,000h,000h,000h,000h	; 8b7e  ;.....@#........
	defb 000h,000h,000h,000h,016h,040h,00dh,002h,003h,040h,03fh,044h,002h,00ah,007h,0bdh	; 8b8e  .....@...@?D....
	defb 038h,039h,01bh,00ah,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b9e  89....@.........
	defb 015h,040h,040h,001h,002h,003h,0c5h,040h,005h,002h,003h,004h,03eh,041h,03bh,044h	; 8bae  .@@....@....>A;D
	defb 002h,003h,004h,042h,040h,000h,000h,000h,000h,000h,000h,000h,016h,040h,044h,002h	; 8bbe  ...B@........@D.
	defb 003h,045h,042h,044h,002h,003h,045h,03dh,03bh,040h,0c4h,002h,003h,004h,040h,040h	; 8bce  .EBD..E=;@....@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,034h,030h,002h,003h,031h,032h,030h	; 8bde  .........40..120
	defb 002h,003h,031h,032h,032h,033h,044h,002h,003h,045h,040h,040h,000h,000h,000h,000h	; 8bee  ..1223D..E@@....
	defb 000h,000h,000h,000h,015h,032h,036h,030h,002h,003h,031h,0b2h,030h,002h,003h,031h	; 8bfe  .....260..1.0..1
	defb 036h,036h,036h,030h,002h,003h,031h,032h,032h,036h,000h,000h,000h,000h,000h,000h	; 8c0e  6660..1226......
	defb 015h,036h,036h,030h,002h,043h,031h,040h,030h,002h,003h,031h,036h,0b2h,036h,030h	; 8c1e  .660.C1@0..16.60
	defb 002h,003h,031h,036h,0b2h,036h,000h,000h,000h,000h,000h,000h,015h,036h,036h,030h	; 8c2e  ..16.6.......660
	defb 002h,003h,031h,032h,030h,002h,003h,031h,0b3h,040h,0b4h,030h,002h,043h,031h,0b3h	; 8c3e  ..120..1.@.0.C1.
	defb 034h,036h,000h,000h,000h,000h,000h,000h,015h,036h,0b2h,030h,002h,003h,031h,0b2h	; 8c4e  46.......6.0..1.
	defb 030h,002h,003h,031h,032h,032h,032h,030h,002h,043h,031h,032h,036h,036h,000h,000h	; 8c5e  0..12220.C1266..
	defb 000h,000h,000h,000h,015h,036h,032h,030h,002h,003h,031h,032h,030h,002h,003h,031h	; 8c6e  .....620..120..1
	defb 0b2h,036h,036h,030h,002h,003h,031h,0b2h,036h,036h,000h,000h,000h,000h,000h,000h	; 8c7e  .660..1.66......
	defb 015h,0b2h,0b2h,030h,002h,003h,031h,0b2h,030h,002h,003h,031h,032h,036h,036h,030h	; 8c8e  ...0..1.0..12660
	defb 002h,043h,031h,032h,036h,036h,000h,000h,000h,000h,000h,000h,017h,0c4h,002h,003h	; 8c9e  .C1266..........
	defb 0c5h,040h,09bh,00ah,003h,0c5h,0b4h,036h,0b2h,030h,002h,003h,031h,0b2h,0b2h,0b3h	; 8cae  .@.....6.0..1...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,040h,001h,002h,00ah,08fh,017h,098h	; 8cbe  .........@......
	defb 00ah,09ch,004h,03fh,000h,040h,0c4h,002h,003h,0c5h,040h,040h,000h,000h,000h,000h	; 8cce  ...?.@....@@....
	defb 000h,000h,000h,000h,016h,040h,091h,08eh,00ah,00ah,00ah,00ah,00ah,099h,010h,000h	; 8cde  .....@..........
	defb 000h,040h,001h,002h,003h,004h,040h,03fh,000h,000h,000h,000h,000h,000h,000h,000h	; 8cee  .@....@?........
	defb 017h,040h,08dh,08eh,00ah,00ah,014h,015h,0a2h,040h,040h,000h,040h,001h,002h,003h	; 8cfe  .@.......@@.@...
	defb 004h,03fh,037h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,040h,03fh,040h	; 8d0e  .?7..........@?@
	defb 08dh,097h,097h,010h,03fh,040h,040h,029h,029h,029h,001h,002h,003h,004h,040h,040h	; 8d1e  ....?@@)))....@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,03fh,040h,040h,040h,037h,040h,000h	; 8d2e  .........?@@@7@.
	defb 040h,040h,02fh,02eh,02eh,0ach,001h,002h,003h,004h,037h,040h,000h,000h,000h,000h	; 8d3e  @@/.......7@....
	defb 000h,000h,000h,000h,018h,03fh,000h,000h,000h,000h,000h,040h,000h,040h,040h,040h	; 8d4e  .....?.....@.@@@
	defb 001h,002h,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8d5e  ....@...........
	defb 01dh,040h,000h,040h,000h,042h,040h,001h,002h,003h,004h,000h,040h,000h,000h,000h	; 8d6e  .@.@.B@.....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01dh,040h,040h,000h	; 8d7e  .............@@.
	defb 042h,040h,042h,001h,002h,003h,004h,040h,040h,000h,000h,000h,000h,000h,000h,000h	; 8d8e  B@B....@@.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,040h,040h,03fh,040h,009h,00ah,003h	; 8d9e  .........@@?@...
	defb 004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8dae  .@..............
	defb 000h,000h,000h,000h,01ch,040h,000h,040h,040h,040h,040h,011h,006h,00ah,00bh,00ch	; 8dbe  .....@.@@@@.....
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8dce  @...............
	defb 01bh,040h,000h,040h,000h,040h,040h,00dh,00eh,00ah,0c3h,007h,037h,040h,000h,000h	; 8dde  .@.@.@@.....7@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h,040h,040h,040h	; 8dee  .............@@@
	defb 037h,040h,040h,016h,0a5h,013h,00ah,00ah,00fh,00ch,040h,000h,000h,000h,000h,000h	; 8dfe  7@@.......@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,040h,000h,040h,040h,040h,016h,012h	; 8e0e  .........@.@@@..
	defb 013h,00ah,00ah,00ah,00fh,010h,040h,040h,040h,000h,000h,000h,000h,000h,000h,000h	; 8e1e  ......@@@.......
	defb 000h,000h,000h,000h,017h,040h,040h,040h,040h,00dh,012h,013h,00ah,00ah,00ah,014h	; 8e2e  .....@@@@.......
	defb 015h,00ch,040h,040h,040h,042h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e3e  ..@@@B@.........
	defb 016h,040h,000h,040h,040h,00dh,00eh,00ah,00ah,00ah,014h,015h,010h,040h,000h,040h	; 8e4e  .@.@@........@.@
	defb 040h,042h,037h,000h,000h,000h,000h,000h,000h,000h,000h,000h,017h,040h,040h,008h	; 8e5e  @B7..........@@.
	defb 009h,00ah,00ah,00ah,00fh,010h,040h,040h,0bdh,038h,038h,039h,040h,040h,040h,000h	; 8e6e  ......@@.889@@@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,040h,040h,040h,005h,006h,00ah,00ah	; 8e7e  .........@@@....
	defb 00bh,00ch,037h,0bdh,0bch,041h,041h,041h,041h,039h,040h,000h,000h,000h,000h,000h	; 8e8e  ..7..AAAA9@.....
	defb 000h,000h,000h,000h,017h,040h,040h,001h,002h,00ah,00ah,007h,040h,040h,03eh,041h	; 8e9e  .....@@.....@@>A
	defb 041h,041h,041h,041h,03ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eae  AAAA:...........
	defb 017h,040h,040h,023h,018h,00ah,00ah,019h,01ah,040h,03dh,03ch,03ch,03ch,041h,041h	; 8ebe  .@@#.....@=<<<AA
	defb 03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,040h,042h,01bh	; 8ece  ;............@B.
	defb 00ah,00ah,01ch,01eh,040h,000h,040h,040h,040h,03dh,03ch,000h,000h,000h,000h,000h	; 8ede  ....@.@@@=<.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,017h,040h,037h,040h,023h,018h,00ah,00ah	; 8eee  .........@7@#...
	defb 019h,01ah,040h,000h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8efe  ..@.@@..........
	defb 000h,000h,000h,000h,017h,040h,040h,040h,040h,01bh,00ah,00ah,01ch,01dh,000h,000h	; 8f0e  .....@@@@.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f1e  ................
	defb 017h,040h,040h,029h,029h,023h,018h,00ah,00ah,019h,01ah,000h,000h,000h,000h,000h	; 8f2e  .@@))#..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,017h,040h,002h,02ch	; 8f3e  .............@.,
	defb 02ch,02ah,01bh,00ah,00ah,01ch,01dh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f4e  ,*..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,017h,040h,02fh,02eh,02eh,0aah,023h,018h	; 8f5e  .........@/...#.
	defb 00ah,00ah,019h,01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f6e  ................
	defb 000h,000h,000h,000h,017h,040h,040h,040h,040h,040h,037h,01bh,00ah,00ah,01ch,01dh	; 8f7e  .....@@@@@7.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f8e  ................
	defb 016h,0bdh,038h,039h,000h,040h,040h,040h,001h,002h,00ah,003h,004h,000h,000h,000h	; 8f9e  ..89.@@@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,0bdh,041h,041h	; 8fae  ..............AA
	defb 041h,039h,037h,040h,008h,009h,00ah,00ah,043h,004h,000h,000h,000h,000h,000h,000h	; 8fbe  A97@....C.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,015h,03eh,041h,041h,041h,041h,039h,042h	; 8fce  .........>AAAA9B
	defb 005h,006h,00ah,00ah,00bh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fde  ................
	defb 000h,000h,000h,000h,015h,03dh,041h,041h,041h,041h,03ah,008h,009h,00ah,00ah,00ah	; 8fee  .....=AAAA:.....
	defb 007h,03fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ffe  .?..............
	defb 016h,03eh,041h,041h,041h,03bh,005h,006h,00ah,00ah,00fh,00ch,000h,000h,000h,000h	; 900e  .>AAA;..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,03dh,03ch,03ch	; 901e  .............=<<
	defb 03bh,008h,009h,00ah,00ah,00bh,010h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 902e  ;......@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,040h,03fh,000h,040h,005h,006h,00ah	; 903e  .........@?.@...
	defb 00ah,007h,037h,029h,029h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 904e  ..7))B..........
	defb 000h,000h,000h,000h,016h,040h,040h,040h,008h,009h,00ah,00ah,00bh,00ch,002h,02ch	; 905e  .....@@@.......,
	defb 02ch,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 906e  ,@..............
	defb 016h,040h,040h,03fh,005h,006h,00ah,00ah,007h,040h,043h,02eh,02eh,02ah,000h,000h	; 907e  .@@?.....@C..*..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,016h,040h,040h,008h	; 908e  .............@@.
	defb 009h,00ah,00ah,00bh,00ch,037h,042h,040h,037h,040h,042h,000h,000h,000h,000h,000h	; 909e  .....7B@7@B.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,016h,037h,040h,005h,006h,00ah,00ah,007h	; 90ae  .........7@.....
	defb 040h,042h,040h,037h,03fh,042h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90be  @B@7?B@.........
	defb 000h,000h,000h,000h,013h,040h,040h,040h,040h,008h,009h,00ah,00ah,00bh,00ch,040h	; 90ce  .....@@@@......@
	defb 034h,032h,033h,040h,040h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90de  423@@B..........
	defb 013h,040h,000h,000h,040h,005h,006h,00ah,00ah,007h,040h,037h,036h,0b2h,0b3h,040h	; 90ee  .@..@.....@76..@
	defb 042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,029h,029h	; 90fe  B............@))
	defb 040h,008h,009h,00ah,00ah,00bh,00ch,03fh,0bdh,038h,038h,039h,040h,000h,000h,040h	; 910e  @......?.889@..@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,040h,002h,02dh,02ch,040h,005h,006h	; 911e  .........@.-,@..
	defb 00ah,00ah,007h,040h,040h,0beh,041h,041h,041h,039h,000h,000h,000h,000h,000h,000h	; 912e  ...@@.AAA9......
	defb 000h,000h,000h,000h,011h,040h,02fh,02eh,02eh,02ah,009h,00ah,00ah,00bh,00ch,040h	; 913e  .....@/..*.....@
	defb 040h,03dh,03ch,041h,041h,03bh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 914e  @=<AA;..........
	defb 012h,03fh,040h,040h,005h,006h,00ah,00ah,007h,040h,03fh,040h,040h,040h,03dh,03ch	; 915e  .?@@.....@?@@@=<
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,040h,040h,040h	; 916e  .............@@@
	defb 008h,009h,00ah,00ah,00bh,00ch,040h,040h,000h,040h,000h,040h,000h,000h,000h,000h	; 917e  ......@@.@.@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,040h,000h,040h,005h,006h,00ah,00ah	; 918e  .........@.@....
	defb 007h,040h,040h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 919e  .@@.@...........
	defb 000h,000h,000h,000h,012h,040h,040h,001h,002h,00ah,003h,004h,000h,03fh,000h,000h	; 91ae  .....@@......?..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91be  ................
	defb 013h,040h,001h,00ah,00ah,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 91ce  .@.....@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,040h,001h	; 91de  .............@@.
	defb 002h,00ah,003h,045h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 91ee  ...E@...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,013h,040h,044h,002h,00ah,003h,03fh,040h	; 91fe  .........@D...?@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 920e  ................
	defb 000h,000h,000h,000h,012h,032h,032h,030h,002h,00ah,003h,031h,033h,000h,000h,000h	; 921e  .....220...13...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 922e  ................
	defb 012h,0b2h,036h,030h,002h,00ah,043h,031h,0b2h,032h,032h,000h,000h,000h,000h,000h	; 923e  ..60..C1.22.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,013h,0b4h,030h,002h	; 924e  ..............0.
	defb 00ah,003h,0c5h,040h,0b4h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 925e  ...@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,012h,040h,040h,0c4h,002h,00ah,003h,004h	; 926e  .........@@.....
	defb 040h,042h,042h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 927e  @BB.............
	defb 000h,000h,000h,000h,012h,040h,040h,044h,002h,00ah,003h,004h,042h,042h,000h,000h	; 928e  .....@@D....BB..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 929e  ................
	defb 012h,0bdh,0bch,039h,002h,00ah,003h,004h,042h,040h,000h,000h,000h,000h,000h,000h	; 92ae  ...9....B@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,011h,0bdh,041h,041h	; 92be  ..............AA
	defb 03ah,002h,00ah,003h,004h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92ce  :....@..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,03eh,041h,041h,03ah,002h,00ah,003h	; 92de  .........>AA:...
	defb 004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 92ee  ................
	defb 000h,000h,000h,000h,003h,040h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 92fe  .....@@@........
	defb 000h,000h,000h,03eh,041h,041h,03ah,002h,00ah,003h,0a2h,040h,000h,000h,000h,000h	; 930e  ...>AA:....@....
	defb 003h,040h,040h,040h,000h,040h,040h,040h,000h,000h,000h,000h,000h,000h,000h,03dh	; 931e  .@@@.@@@.......=
	defb 041h,041h,0c1h,002h,00ah,003h,040h,042h,000h,000h,000h,000h,003h,040h,040h,040h	; 932e  AA....@B.....@@@
	defb 040h,040h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03dh,03ch,03bh,002h	; 933e  @@@.........=<;.
	defb 00ah,003h,042h,040h,000h,000h,000h,000h,003h,040h,040h,040h,040h,040h,040h,040h	; 934e  ..B@.....@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,040h,000h,042h,040h,037h,002h,00ah,003h,0bdh,038h	; 935e  @@@@@@@.B@7....8
	defb 039h,000h,000h,000h,003h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 936e  9....@@@@@@@@@@@
	defb 040h,040h,040h,042h,0bdh,041h,039h,002h,00ah,003h,03eh,041h,041h,039h,000h,000h	; 937e  @@@B.A9...>AA9..
	defb 003h,040h,03fh,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,042h,042h,000h	; 938e  .@?@@@@@@@@@@BB.
	defb 03eh,041h,03ah,002h,00ah,003h,03eh,041h,041h,03bh,000h,000h,003h,040h,040h,040h	; 939e  >A:...>AA;...@@@
	defb 040h,040h,040h,040h,040h,040h,040h,040h,040h,000h,000h,0bdh,041h,041h,03ah,002h	; 93ae  @@@@@@@@@...AA:.
	defb 00ah,003h,03eh,041h,03ah,000h,000h,000h,003h,040h,040h,040h,040h,040h,040h,040h	; 93be  ..>A:....@@@@@@@
	defb 040h,040h,040h,040h,040h,040h,0bdh,041h,041h,041h,03bh,002h,00ah,003h,03eh,041h	; 93ce  @@@@@@.AAA;...>A
	defb 03bh,000h,000h,000h,003h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 93de  ;....@@@@@@@@@@@
	defb 040h,000h,03dh,03ch,03ch,03bh,042h,002h,00ah,003h,03dh,03bh,000h,000h,000h,000h	; 93ee  @.=<<;B...=;....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 940e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 941e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0fbh,0c9h,050h,0e1h,0edh,073h,054h,0e1h	; 942e  ..........P..sT.
	defb 0e1h,022h,052h,0e1h,031h,050h,0e1h,0d5h,0c5h,0d9h,0e5h,0d5h,0c5h,0ddh,0e5h,0fdh	; 943e  ."R.1P..........
	defb 0e5h,0f5h,0edh,057h	; 944e

; ----------------------------------------------------------------------
; DATOS resto_9452: Lo que habia en la memoria al grabar la cinta
;   0x9452..0x9468  (22 bytes)
DATA_resto_9452:
	defb 067h,0edh,05fh,06fh,0e5h,008h,0f5h,016h,040h,0cdh,01bh,0e1h,07bh,0feh,0b4h,028h	; 9452  g._o....@...{..(
	defb 02dh,0feh,0bah,0cah,0e1h,0e0h	; 9462
