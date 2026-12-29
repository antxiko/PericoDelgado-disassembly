; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0e048


; ======================================================================
; CODIGO 0xe048..0xe126  (222 bytes)
; ======================================================================


carga_el_menu:		; Busca la RAM, la pone en las paginas 0, 1 y 2, lee el menu en 0x1000 y salta
	call 0c350h		;e048   ; el que busca la RAM
	call ram_en_la_pagina_0		;e04b   ; la que encontro ranuras
	call ram_en_la_pagina_1		;e04e   ; la que encontro ranuras
	call ram_en_la_pagina_2		;e051   ; la que encontro ranuras
	ld sp,carga_el_menu		;e054   ; la rutina: busca la RAM, la pone en las paginas 0, 1 y 2, lee el menu en 0x1000 y salta
	ld ix,01000h		;e057
	ld de,042cch		;e05b
	ld a,0ffh		;e05e
	scf			;e060   ; acarreo: carga_el_menu dice que no
	call lee_un_bloque		;e061   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld a,0c9h		;e064
	ld (00038h),a		;e066
	jp 01060h		;e069
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX; si falla, se para para siempre
	ld hl,lee_un_bloque_16		;e06c   ; la rutina: sigue en lee_un_bloque
	push hl			;e06f   ; guarda HL: se saca mas adelante, en otra parte
	push af			;e070   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;e071
	out (0abh),a		;e073   ; el motor del casete
	ld a,00eh		;e075
	out (0a0h),a		;e077   ; elige el registro del PSG
	pop af			;e079   ; A y banderas otra vez, como en 0xE070
	inc d			;e07a
	ex af,af'			;e07b   ; guarda A en el otro juego
	dec d			;e07c
	di			;e07d   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;e07e
	ld c,a			;e080
	cp a			;e081
lee_un_bloque_1:
	call lee_un_bloque_13		;e082   ; adelante, a 0xE0F4
	jr nc,lee_un_bloque_1		;e085   ; no: atras, a 0xE082
	ld hl,00415h		;e087
lee_un_bloque_2:
	djnz lee_un_bloque_2		;e08a   ; repite desde 0xE08A, B vueltas
	dec hl			;e08c
	ld a,h			;e08d   ; queda algo en HL?
	or l			;e08e   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;e08f   ; no: atras, a 0xE08A
	call lee_un_bloque_12		;e091   ; adelante, a 0xE0F0
	jr nc,lee_un_bloque_1		;e094   ; no: atras, a 0xE082
lee_un_bloque_3:
	ld b,09ch		;e096
	call lee_un_bloque_12		;e098   ; adelante, a 0xE0F0
	jr nc,lee_un_bloque_1		;e09b   ; no: atras, a 0xE082
	ld a,0c6h		;e09d
	cp b			;e09f
	jr nc,lee_un_bloque_1		;e0a0   ; no: atras, a 0xE082
	inc h			;e0a2
	jr nz,lee_un_bloque_3		;e0a3   ; no: atras, a 0xE096
lee_un_bloque_4:
	ld b,0c9h		;e0a5
	call lee_un_bloque_13		;e0a7   ; adelante, a 0xE0F4
	jr nc,lee_un_bloque_1		;e0aa   ; no: atras, a 0xE082
	ld a,b			;e0ac
	cp 0d4h		;e0ad
	jr nc,lee_un_bloque_4		;e0af   ; no: atras, a 0xE0A5
	call lee_un_bloque_13		;e0b1   ; adelante, a 0xE0F4
	ret nc			;e0b4   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld h,000h		;e0b5
	ld b,0b0h		;e0b7
	jr lee_un_bloque_9		;e0b9   ; adelante, a 0xE0D3
lee_un_bloque_5:
	ex af,af'			;e0bb   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;e0bc   ; no: adelante, a 0xE0C3
	ld (ix+000h),l		;e0be
	jr lee_un_bloque_7		;e0c1   ; adelante, a 0xE0CD
lee_un_bloque_6:
	rr c		;e0c3
	xor l			;e0c5
	ret nz			;e0c6   ; sale de lee_un_bloque si no es cero
	ld a,c			;e0c7
	rla			;e0c8
	ld c,a			;e0c9
	inc de			;e0ca   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;e0cb   ; adelante, a 0xE0CF
lee_un_bloque_7:
	inc ix		;e0cd   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;e0cf
	ex af,af'			;e0d0   ; guarda A en el otro juego
	ld b,0b2h		;e0d1
lee_un_bloque_9:
	ld l,001h		;e0d3
lee_un_bloque_10:
	call lee_un_bloque_12		;e0d5   ; adelante, a 0xE0F0
	ret nc			;e0d8   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld a,0cbh		;e0d9
	cp b			;e0db
	rl l		;e0dc
	ld b,0b0h		;e0de
	jp nc,lee_un_bloque_10		;e0e0   ; no: atras, a 0xE0D5
	ld a,h			;e0e3
	xor l			;e0e4
	ld h,a			;e0e5
	ld a,d			;e0e6   ; DE es cero?
	or e			;e0e7   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;e0e8   ; no: atras, a 0xE0BB
	ld a,h			;e0ea
	cp 001h		;e0eb
	ret c			;e0ed   ; sale de lee_un_bloque si es menor
lee_un_bloque_11:
	jr lee_un_bloque_11		;e0ee   ; adelante, a 0xE0EE
lee_un_bloque_12:
	call lee_un_bloque_13		;e0f0   ; adelante, a 0xE0F4
	ret nc			;e0f3   ; sale de lee_un_bloque si la llamada vuelve con NC
lee_un_bloque_13:
	ld a,016h		;e0f4
lee_un_bloque_14:
	dec a			;e0f6
	jr nz,lee_un_bloque_14		;e0f7   ; no: atras, a 0xE0F6
	and a			;e0f9   ; mira si A es cero
lee_un_bloque_15:
	inc b			;e0fa
	nop			;e0fb
	ret z			;e0fc   ; sale de lee_un_bloque si es cero
	ld a,000h		;e0fd
	in a,(0a2h)		;e0ff   ; lee del PSG
	cpl			;e101
	xor c			;e102
	and 080h		;e103
	jp z,lee_un_bloque_15		;e105   ; si: atras, a 0xE0FA
	ld a,c			;e108
	cpl			;e109
	ld c,a			;e10a
	ld a,r		;e10b
	and 00fh		;e10d
	out (099h),a		;e10f   ; al VDP
	ld a,087h		;e111
	out (099h),a		;e113   ; al VDP
	scf			;e115   ; acarreo: lee_un_bloque dice que no
	ret			;e116   ; sale con acarreo de lee_un_bloque
lee_un_bloque_16:
	ld e,013h		;e117
	ld a,009h		;e119
	out (0abh),a		;e11b   ; el motor del casete
	ld a,001h		;e11d
	out (099h),a		;e11f   ; al VDP
	ld a,087h		;e121
	out (099h),a		;e123   ; al VDP
	ret			;e125   ; fin de lee_un_bloque

; ----------------------------------------------------------------------
; DATOS suelto_E126: Las otras tres entradas de lo que sigue, para las ranuras
;   de antes
;   0xe126..0xe135  (15 bytes)
DATA_suelto_E126:
	defb 021h,091h,0e2h,018h,019h,021h,091h,0e2h,018h,01ah,021h,091h,0e2h,018h,01bh	; e126  !....!....!....

; ======================================================================
; CODIGO 0xe135..0xe16c  (55 bytes)
; ======================================================================


ram_en_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;e135
	jr ram_en_la_pagina_2_1		;e138   ; adelante, a 0xE144
ram_en_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;e13a
	jr ram_en_la_pagina_2_2		;e13d   ; adelante, a 0xE14A
ram_en_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;e13f
	jr ram_en_la_pagina_2_3		;e142   ; adelante, a 0xE150
ram_en_la_pagina_2_1:
	ld d,003h		;e144
	ld e,0fch		;e146
	jr cambia_de_ranura		;e148   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_2:
	ld d,00ch		;e14a
	ld e,0f3h		;e14c
	jr cambia_de_ranura		;e14e   ; la secundaria y la primaria, solo los bits de esa pagina
ram_en_la_pagina_2_3:
	ld d,030h		;e150
	ld e,0cfh		;e152
cambia_de_ranura:		; La secundaria y la primaria, solo los bits de esa pagina
	di			;e154   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;e155   ; lee el byte que toca
	and d			;e156
	ld b,a			;e157
	ld a,(0ffffh)		;e158
	cpl			;e15b
	and e			;e15c
	or b			;e15d
	ld (0ffffh),a		;e15e
	dec hl			;e161
	ld a,(hl)			;e162   ; lee el byte que toca
	and d			;e163
	ld b,a			;e164
	in a,(0a8h)		;e165   ; las ranuras de las cuatro paginas
	and e			;e167
	or b			;e168
	out (0a8h),a		;e169   ; las ranuras de las cuatro paginas
	ret			;e16b   ; fin de cambia_de_ranura

; ----------------------------------------------------------------------
; DATOS hueco_E16C: A cero
;   0xe16c..0xe17b  (15 bytes)
DATA_hueco_E16C:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e16c  ...............
