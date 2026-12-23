; Pikachu Belle uses black, yellow and blue, which leaves no room for its red
; cheeks. In battle, the tiles with its cheeks use the text palette instead,
; whose middle two colors are otherwise unused. Elsewhere, its cheeks are black.

; Position of the cheeks within the 7x7 frontpic and the 6x6 backpic
DEF BELLE_FRONT_CHEEKS_X EQU 1
DEF BELLE_FRONT_CHEEKS_Y EQU 3
DEF BELLE_FRONT_CHEEKS_WIDTH EQU 3
DEF BELLE_BACK_CHEEK_X EQU 4
DEF BELLE_BACK_CHEEK_Y EQU 4

LoadBelleFrontCheeks::
; Overwrite the cheek tiles of the enemy frontpic if it's Pikachu Belle.
	call CheckCurPartyMonBelle
	ret nz
	; The frontpic animation uses a copy of the pic in VRAM bank 1.
	ld a, 1
	ldh [rVBK], a
	call .LoadTiles
	xor a
	ldh [rVBK], a
	; fallthrough
.LoadTiles:
for x, BELLE_FRONT_CHEEKS_WIDTH
	ld de, BelleCheeksGFX tile x
	ld hl, vTiles2 tile ((BELLE_FRONT_CHEEKS_X + x) * 7 + BELLE_FRONT_CHEEKS_Y)
	lb bc, BANK(BelleCheeksGFX), 1
	call Get2bpp
endr
	ret

LoadBelleBackCheek::
; Overwrite the cheek tile of the player backpic if it's Pikachu Belle.
	call CheckCurPartyMonBelle
	ret nz
	ld de, BelleCheeksGFX tile BELLE_FRONT_CHEEKS_WIDTH
	ld hl, vTiles2 tile ($31 + BELLE_BACK_CHEEK_X * 6 + BELLE_BACK_CHEEK_Y)
	lb bc, BANK(BelleCheeksGFX), 1
	jmp Get2bpp

CheckCurPartyMonBelle:
; Return z if wCurPartySpecies and wCurForm are Pikachu Belle.
	ld a, [wCurPartySpecies]
	cp LOW(PIKACHU)
	ret nz
	assert !HIGH(PIKACHU)
	ld a, [wCurForm]
	and SPECIESFORM_MASK
	cp PIKACHU_BELLE_FORM
	ret

SetBelleCheekAttributes::
; Make the cheeks of any Pikachu Belle in battle use the text palette.
	call CheckEnemyBelle
	jr nz, .no_enemy
	hlcoord 12 + BELLE_FRONT_CHEEKS_X, BELLE_FRONT_CHEEKS_Y, wAttrmap
	ld a, PAL_BATTLE_BG_TEXT
rept BELLE_FRONT_CHEEKS_WIDTH - 1
	ld [hli], a
endr
	ld [hl], a
.no_enemy
	call CheckPlayerBelle
	ret nz
	ld a, PAL_BATTLE_BG_TEXT
	ldcoord_a 2 + BELLE_BACK_CHEEK_X, 6 + BELLE_BACK_CHEEK_Y, wAttrmap
	ret

SetBelleCheekColors::
; If there's a Pikachu Belle in battle, set the middle two colors of the
; palette at de to its body color and red. Preserves de.
if !DEF(MONOCHROME)
	call CheckEnemyBelle
	ld hl, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 1
	jr z, .belle
	call CheckPlayerBelle
	ld hl, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 1
	ret nz
.belle
	push de
	inc de
	inc de
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
	push de
	ld hl, 2 colors
	add hl, de
	ld d, h
	ld e, l
	ld hl, .CheekColor
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
endc
	ret

if !DEF(MONOCHROME)
.CheekColor:
	RGB 29, 05, 05
endc

CheckEnemyBelle:
; Return z if the enemy is Pikachu Belle. Preserves de.
	ld a, [wTempEnemyMonSpecies]
	cp LOW(PIKACHU)
	ret nz
	push de
	farcall GetEnemyMonPersonality
	pop de
	jr _CheckBelleForm

CheckPlayerBelle:
; Return z if the player's mon is Pikachu Belle. Preserves de.
	ld a, [wTempBattleMonSpecies]
	cp LOW(PIKACHU)
	ret nz
	push de
	farcall GetPartyMonPersonality
	pop de
	; fallthrough
_CheckBelleForm:
	assert !HIGH(PIKACHU)
	assert MON_FORM == MON_PERSONALITY + 1
	inc hl
	ld a, [hl]
	and SPECIESFORM_MASK
	cp PIKACHU_BELLE_FORM
	ret

BelleCheeksGFX: INCBIN "gfx/battle/belle_cheeks.2bpp"
