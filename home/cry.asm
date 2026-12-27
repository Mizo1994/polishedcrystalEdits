PlayStereoCry::
	push af
	ld a, 1
	ld [wStereoPanningMask], a
	pop af
	call _PlayMonCry
	jmp WaitSFX

PlayStereoCry2::
; Don't wait for the cry to end.
; Used during pic animations.
	push af
	ld a, 1
	ld [wStereoPanningMask], a
	pop af
	jr _PlayMonCry

PlayMonCry::
	call PlayMonCry2
	jmp WaitSFX

PlayMonCry2::
; Don't wait for the cry to end.
	push af
	xor a
	ld [wStereoPanningMask], a
	ld [wCryTracks], a
	pop af
	; fallthrough

_PlayMonCry::
	push hl
	push de
	push bc

	call GetCryIndex
	jr c, .done

	ld e, c
	ld d, b
	call PlayCry

.done
	jmp PopBCDEHL

LoadCry::
; Load cry bc.

	call GetCryIndex
	ret c

	anonbankpush PokemonCries

_LoadCry:
	ld hl, PokemonCries
rept MON_CRY_LENGTH
	add hl, bc
endr

	ld a, [hli]
	ld e, a
	ld d, 0
	ld a, [hli]
	ld [wCryPitch], a
	ld a, [hli]
	ld [wCryPitch + 1], a
	ld a, [hli]
	ld [wCryLength], a
	ld a, [hl]
	ld [wCryLength + 1], a

	and a
	ret

GetCryIndex::
; input: c = species, b = form
; output: bc = base species index, or NUM_SPECIES for Hisuian Lilligant
	ld a, c
	and a
	jr z, .no
	inc c ; cp EGG
	jr z, .no

	; Hisuian Lilligant has its own cry, stored after the species cries
	ld a, c
	cp LOW(LILLIGANT) + 1
	jr nz, .species_cry
	ld a, b
	and SPECIESFORM_MASK
	cp HIGH(LILLIGANT) << MON_EXTSPECIES_F | HISUIAN_FORM
	jr nz, .species_cry
	ld bc, NUM_SPECIES
	and a
	ret

.species_cry
	dec c
	dec c ; slightly faster than dec bc, since we know c != 0
	ld a, b
	call ConvertFormToExtendedSpecies
	ld b, a
	and a
	ret

.no
	scf
	ret
