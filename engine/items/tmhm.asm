CanLearnTMHMMove:
	ld a, [wPutativeTMHMMove]
	cp DIG_PHANTOM_FORCE_DIVE
	jr nz, .not_dig
	; Phantom Force and Dive users can't learn Dig
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	push bc
	ld hl, PhantomForceUsers
	farcall CheckSpeciesInList
	pop bc
	jr c, .cant_learn_dig
	ld hl, DiveUsers
	farcall CheckSpeciesInList
	jr nc, .not_dig
.cant_learn_dig
	ld c, 0
	ret

.not_dig
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	call GetBaseData
	ld hl, wBaseTMHM
	push hl

	ld a, [wPutativeTMHMMove]
	ld b, a
	ld c, 0
	ld hl, TMHMMoves
.loop
	ld a, [hli]
	and a
	jr z, .end
	cp b
	jr z, .found
	inc c
	jr .loop

.found
	pop hl
	ld b, CHECK_FLAG
	push de
	ld d, 0
	farcall SmallFlagAction
	pop de
	ld a, c
	and a
	ret z

	; The elemental fang/punch tutor only teaches the version that was picked
	ld a, [wElemTutorFilter]
	and a
	ret z
	push af
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	ld hl, ElemFangUsers
	farcall CheckSpeciesInList
	ld b, ELEM_TUTOR_FANGS
	jr c, .got_version
	ld b, ELEM_TUTOR_PUNCHES
.got_version
	pop af
	ld c, 0
	cp b
	ret nz
	inc c
	ret

.end
	pop hl
	ld c, 0
	ret

GetTMHMMove:
	ld a, [wTempTMHM]
	dec a
	ld hl, TMHMMoves
	ld b, 0
	ld c, a
	add hl, bc
	ld a, [hl]
	ld [wTempTMHM], a
	ret

INCLUDE "data/moves/tmhm_moves.asm"
