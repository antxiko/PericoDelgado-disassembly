; ==========================================================================
; PERICO DELGADO MAILLOT AMARILLO - MSX (Topo Soft) - el que lee las etapas
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00562


; ======================================================================
; CODIGO 0x0562..0x061a  (184 bytes)
; ======================================================================


lee_un_bloque:		; La LD-BYTES del Spectrum con los puertos del MSX, para las etapas; con acarreo si el bloque esta bien
	ld hl,espera_un_cambio_3		;0562   ; la rutina: sigue en espera_un_cambio
	push hl			;0565   ; guarda HL: se saca mas adelante, en otra parte
	push af			;0566   ; guarda A y banderas: hace falta para otra cosa (el motor del casete)
	ld a,008h		;0567
	out (0abh),a		;0569   ; el motor del casete
	ld a,00eh		;056b
	out (0a0h),a		;056d   ; elige el registro del PSG
	pop af			;056f   ; A y banderas otra vez, como en 0x0566
	inc d			;0570
	ex af,af'			;0571   ; guarda A en el otro juego
	dec d			;0572
	di			;0573   ; sin interrupciones mientras: B cuenta lo que tarda
	ld a,005h		;0574
	ld c,a			;0576
	cp a			;0577
espera_el_tono:		; Hasta encontrar un pitido de cabecera
	call espera_un_cambio		;0578   ; B cuenta lo que tarda
	jr nc,espera_el_tono		;057b   ; no: hasta encontrar un pitido de cabecera
	ld hl,00415h		;057d
espera_el_tono_1:
	djnz espera_el_tono_1		;0580   ; repite desde 0x0580, B vueltas
	dec hl			;0582
	ld a,h			;0583   ; queda algo en HL?
	or l			;0584   ; cero si los dos bytes de HL lo son
	jr nz,espera_el_tono_1		;0585   ; no: atras, a 0x0580
	call mide_una_onda		;0587   ; dos cambios de la senial
	jr nc,espera_el_tono		;058a   ; no: hasta encontrar un pitido de cabecera
espera_el_tono_2:
	ld b,09ch		;058c
	call mide_una_onda		;058e   ; dos cambios de la senial
	jr nc,espera_el_tono		;0591   ; no: hasta encontrar un pitido de cabecera
	ld a,0c6h		;0593
	cp b			;0595
	jr nc,espera_el_tono		;0596   ; no: hasta encontrar un pitido de cabecera
	inc h			;0598
	jr nz,espera_el_tono_2		;0599   ; no: atras, a 0x058C: dos cambios de la senial
espera_el_tono_3:
	ld b,0c9h		;059b
	call espera_un_cambio		;059d   ; B cuenta lo que tarda
	jr nc,espera_el_tono		;05a0   ; no: hasta encontrar un pitido de cabecera
	ld a,b			;05a2
	cp 0d4h		;05a3
	jr nc,espera_el_tono_3		;05a5   ; no: atras, a 0x059B: B cuenta lo que tarda
	call espera_un_cambio		;05a7   ; B cuenta lo que tarda
	ret nc			;05aa   ; sale de espera_el_tono si espera_un_cambio vuelve con NC
	ld h,000h		;05ab
	ld b,0b0h		;05ad
	jr un_byte_leido_4		;05af   ; adelante, a 0x05C9: dos cambios de la senial
un_byte_leido:		; El primero es la marca; los demas van a la memoria
	ex af,af'			;05b1   ; guarda A en el otro juego
	jr nz,un_byte_leido_1		;05b2   ; no: adelante, a 0x05B9
	ld (ix+000h),l		;05b4
	jr un_byte_leido_2		;05b7   ; adelante, a 0x05C3
un_byte_leido_1:
	rr c		;05b9
	xor l			;05bb
	ret nz			;05bc   ; sale de un_byte_leido si no es cero
	ld a,c			;05bd
	rla			;05be
	ld c,a			;05bf
	inc de			;05c0   ; DE al byte siguiente, para la proxima
	jr un_byte_leido_3		;05c1   ; adelante, a 0x05C5: dos cambios de la senial
un_byte_leido_2:
	inc ix		;05c3   ; IX al byte siguiente
un_byte_leido_3:
	dec de			;05c5
	ex af,af'			;05c6   ; recupera el A guardado: dos cambios de la senial
	ld b,0b2h		;05c7
un_byte_leido_4:
	ld l,001h		;05c9
un_byte_leido_5:
	call mide_una_onda		;05cb   ; dos cambios de la senial
	ret nc			;05ce   ; sale de un_byte_leido si mide_una_onda vuelve con NC
	ld a,0cbh		;05cf
	cp b			;05d1
	rl l		;05d2
	ld b,0b0h		;05d4
	jp nc,un_byte_leido_5		;05d6   ; no: atras, a 0x05CB: dos cambios de la senial
	ld a,h			;05d9
	xor l			;05da
	ld h,a			;05db
	ld a,d			;05dc   ; DE es cero?
	or e			;05dd   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_leido		;05de   ; no: el primero es la marca
	ld a,h			;05e0
	cp 001h		;05e1
	ret			;05e3   ; sale con las banderas de esa comparacion de un_byte_leido
mide_una_onda:		; Dos cambios de la senial
	call espera_un_cambio		;05e4   ; B cuenta lo que tarda
	ret nc			;05e7   ; sale de mide_una_onda si espera_un_cambio vuelve con NC
espera_un_cambio:		; B cuenta lo que tarda; sin acarreo si no llega
	ld a,016h		;05e8
espera_un_cambio_1:
	dec a			;05ea
	jr nz,espera_un_cambio_1		;05eb   ; no: atras, a 0x05EA
	and a			;05ed   ; mira si A es cero
espera_un_cambio_2:
	inc b			;05ee
	nop			;05ef
	ret z			;05f0   ; sale de espera_un_cambio si es cero
	ld a,000h		;05f1
	in a,(0a2h)		;05f3   ; lee del PSG
	cpl			;05f5
	xor c			;05f6
	and 080h		;05f7
	jp z,espera_un_cambio_2		;05f9   ; si: atras, a 0x05EE
	ld a,c			;05fc
	cpl			;05fd
	ld c,a			;05fe
	ld a,r		;05ff
	and 00fh		;0601
	out (099h),a		;0603   ; al VDP
	ld a,087h		;0605
	out (099h),a		;0607   ; al VDP
	scf			;0609   ; acarreo: espera_un_cambio dice que no
	ret			;060a   ; sale con acarreo de espera_un_cambio
espera_un_cambio_3:
	ld e,013h		;060b
	ld a,009h		;060d
	out (0abh),a		;060f   ; el motor del casete
	ld a,001h		;0611
	out (099h),a		;0613   ; al VDP
	ld a,087h		;0615
	out (099h),a		;0617   ; al VDP
	ret			;0619   ; fin de espera_un_cambio

; ----------------------------------------------------------------------
; DATOS suelto_061A: Dos bytes que nadie usa
;   0x061a..0x061c  (2 bytes)
DATA_suelto_061A:
	defb 07fh,0ffh	; 061a
