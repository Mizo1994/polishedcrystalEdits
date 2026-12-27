LoadBattleAnimGFX::
	push hl
	ld b, BANK("Battle Anim Graphics")
	ld hl, AnimObjGFX
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	add hl, de
	ld a, BANK(AnimObjGFX)
	call GetFarByte
	ld c, a
	inc hl
	ld a, BANK(AnimObjGFX)
	call GetFarWord
	ld a, l
	or h ; NULL means it's a poke ball or the user's mini
	call z, .GetSpecialGFX
	bit 7, h ; marks the second bank
	jr z, .got_bank
	res 7, h
	ld b, BANK("Battle Anim Graphics 2")
.got_bank
	pop de
	push bc
	call DecompressRequest2bpp
	pop bc
	ret

.GetSpecialGFX:
	ld a, c
	cp USER_MINI_TILES
	jr nz, .GetBall
	; fallthrough

.GetUserMini:
	ldh a, [rWBK]
	push af
	ld a, BANK(wEnemyMonSpecies)
	ldh [rWBK], a
	ldh a, [hBattleTurn]
	and a
	ld a, [wBattleMonSpecies]
	ld c, a
	ld a, [wBattleMonForm]
	jr z, .got_user
	ld a, [wEnemyMonSpecies]
	ld c, a
	ld a, [wEnemyMonForm]
.got_user
	and SPECIESFORM_MASK | GENDER_MASK
	ld b, a
	pop af
	ldh [rWBK], a
	farcall LoadMiniForSpeciesAndForm
	ld h, d
	ld l, e
	ret

.GetBall:
	ldh a, [rWBK]
	push af

	; which ball?
	ld a, BANK(wCurItem)
	ldh [rWBK], a
	ld a, [wCurItem]
	ld e, a
	ld d, 0

	; get the palette
	push bc
	push de
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
	ld hl, CaughtBallPals
rept 4
	add hl, de
endr
	; copy the palette
	ld de, wOBPals1 palette PAL_BATTLE_OB_RED + 2 ; see GetBallAnimPal
	ld bc, 4
	ld a, BANK(CaughtBallPals)
	call FarCopyBytes
	; copy the bg palette
	ld hl, wOBPals1 palette PAL_BATTLE_OB_GREEN + 2 ; see GetBallAnimBGPal
if !DEF(MONOCHROME)
	ld a, LOW(palred 31 + palgreen 31 + palblue 31)
	ld [hli], a
	ld [hl], HIGH(palred 31 + palgreen 31 + palblue 31)
else
	ld a, LOW(PAL_MONOCHROME_WHITE)
	ld [hli], a
	ld [hl], HIGH(PAL_MONOCHROME_WHITE)
endc
	ld b, MAPS_COPY_SET_DEFAULT_PALS
	call SafeCopyTilemapAtOnce
	pop de
	pop bc

	pop af
	ldh [rWBK], a

	; get the gfx pointer
	ld b, BANK("Battle Ball Icons")
	ld hl, AnimBallObjGFX
	add hl, de
	add hl, de
	ld a, BANK(AnimBallObjGFX)
	jmp GetFarWord
