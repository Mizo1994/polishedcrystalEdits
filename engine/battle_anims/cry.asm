PlayBattleAnimCry:
; Play the user's cry with the pitch and length in entry e of .CryData
	ld d, 0
	ld hl, .CryData
rept 4
	add hl, de
endr

	ldh a, [rWBK]
	push af
	ld a, 1
	ldh [rWBK], a

	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy

	ld a, $f0
	ld [wCryTracks], a
	ld a, [wBattleMonSpecies]
	ld c, a
	ld a, [wBattleMonForm]
	ld b, a
	jr .done_cry_tracks

.enemy
	ld a, $f
	ld [wCryTracks], a
	ld a, [wEnemyMonSpecies]
	ld c, a
	ld a, [wEnemyMonForm]
	ld b, a

.done_cry_tracks
	push hl
	call LoadCry
	pop hl
	jr c, .done

	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a

	push hl
	ld hl, wCryPitch
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, bc
	ld a, l
	ld [wCryPitch], a
	ld a, h
	ld [wCryPitch + 1], a
	pop hl

	ld a, [hli]
	ld c, a
	ld b, [hl]
	ld hl, wCryLength
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, bc

	ld a, l
	ld [wCryLength], a
	ld a, h
	ld [wCryLength + 1], a
	ld a, 1
	ld [wStereoPanningMask], a

	farcall _PlayCry

.done
	pop af
	ldh [rWBK], a
	ret

.CryData:
; +pitch, +length
	dw $0000, $00c0
	dw $0000, $0040
	dw $0000, $0000
	dw $0000, $0000
