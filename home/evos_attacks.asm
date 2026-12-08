; Evolution/learnset data is split across two ROM banks ("Evolutions and
; Attacks" and "Evolutions and Attacks 2"). GetEvosAttacksPointer returns a
; "tagged" pointer: bit 15 of hl is set when the data lives in the second bank.
; Never read through such a pointer directly; use these helpers instead.
; Tagged pointers can be incremented/decremented normally.

UntagEvosAttacksPointer::
; input: hl = tagged pointer
; output: a = bank, hl = real address
	bit 7, h
	ld a, BANK(EvosAttacks)
	ret z
	res 7, h
	ld a, BANK(EvosAttacks2)
	ret

GetEvosAttacksByte::
; a = byte at tagged pointer hl. Preserves all other registers and flags.
	push hl
	push bc
	push af
	call UntagEvosAttacksPointer
	call GetFarByte
	ld b, a
	pop af
	ld a, b
	pop bc
	pop hl
	ret

GetNextEvosAttacksByte::
; a = byte at tagged pointer hl, then hl++. Preserves flags.
	call GetEvosAttacksByte
	inc hl
	ret

CpEvosAttacksByte::
; Like "cp [hl]" for a tagged pointer hl. Preserves a and all registers.
	push bc
	ld c, a
	call GetEvosAttacksByte
	ld b, a
	ld a, c
	cp b
	pop bc
	ret
