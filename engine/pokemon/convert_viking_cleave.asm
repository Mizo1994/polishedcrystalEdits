; VikingCleave used to share Gigaton Hammer's move slot and now shares Rage's. A
; Pokemon that learned it in an older save keeps it, because these replace the old
; slot with the new one. Its users can't learn Gigaton Hammer itself.

ConvertPartyVikingCleave::
; Convert the Pokemon that are saved outside the PC boxes: the party and the Day-Care.
	ld hl, wPartyMon1
	ld b, PARTY_LENGTH
.loop
	push bc
	push hl
	call ConvertVikingCleave
	pop hl
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	dec b
	jr nz, .loop
	ld hl, wBreedMon1
	call ConvertVikingCleave
	ld hl, wBreedMon2
	jr ConvertVikingCleave

ConvertTempMonVikingCleave::
	ld hl, wTempMon
	; fallthrough
ConvertVikingCleave:
; input: hl = party or box struct
	push hl
	ld c, [hl]
	ld de, MON_FORM
	add hl, de
	ld b, [hl]
	ld hl, VikingCleaveUsers
	farcall CheckSpeciesInList
	pop hl
	ret nc
	ld de, MON_MOVES
	add hl, de
	ld b, NUM_MOVES
.move_loop
	ld a, [hl]
	cp GIGATON_HAMMER_METEOR_ASSAULT_ROCK_WRECKER
	jr nz, .next
	ld [hl], RAGE
.next
	inc hl
	dec b
	jr nz, .move_loop
	ret
