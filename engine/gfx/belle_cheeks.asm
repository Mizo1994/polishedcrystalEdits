; Pikachu Belle uses black, yellow and blue, which leaves no room for its red
; cheeks. In battle, the tiles with its cheeks use the text palette instead,
; whose middle two colors are otherwise unused. Elsewhere, its cheeks are black.

; Female Eevee does the same for its flower, and the heart in its animation:
; its pics use brown and dark brown, and these tiles have no dark brown in them.
; Elsewhere, the flower is dark brown. Only one side can use the text palette
; at a time, so Belle goes first, then the enemy.

; Position of the cheeks within the 7x7 frontpic and the 6x6 backpic
DEF BELLE_FRONT_CHEEKS_X EQU 1
DEF BELLE_FRONT_CHEEKS_Y EQU 3
DEF BELLE_FRONT_CHEEKS_WIDTH EQU 3
DEF BELLE_BACK_CHEEK_X EQU 4
DEF BELLE_BACK_CHEEK_Y EQU 4

; Position of the flower and heart within the 7x7 frontpic and the 6x6 backpic
DEF EEVEE_FRONT_FLOWER_X EQU 4
DEF EEVEE_FRONT_FLOWER_Y EQU 1
DEF EEVEE_FRONT_HEART_X EQU 2
DEF EEVEE_FRONT_HEART_Y EQU 0
DEF EEVEE_BACK_FLOWER_X EQU 3
DEF EEVEE_BACK_FLOWER_Y EQU 2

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
	jr nz, .no_player
	ld a, PAL_BATTLE_BG_TEXT
	ldcoord_a 2 + BELLE_BACK_CHEEK_X, 6 + BELLE_BACK_CHEEK_Y, wAttrmap
	ret

.no_player
	call CheckEnemyBelle
	ret z
	; fallthrough

SetEeveeFlowerAttributes:
; Make the flower of a female Eevee in battle use the text palette.
	call CheckEnemyFemaleEevee
	jr nz, .no_enemy
	ld a, PAL_BATTLE_BG_TEXT
	hlcoord 12 + EEVEE_FRONT_FLOWER_X, EEVEE_FRONT_FLOWER_Y, wAttrmap
	lb bc, 2, 3
	call FillBoxWithByte
	hlcoord 12 + EEVEE_FRONT_HEART_X, EEVEE_FRONT_HEART_Y, wAttrmap
	lb bc, 2, 2
	jmp FillBoxWithByte

.no_enemy
	call CheckPlayerFemaleEevee
	ret nz
	hlcoord 2 + EEVEE_BACK_FLOWER_X, 6 + EEVEE_BACK_FLOWER_Y, wAttrmap
	lb bc, 2, 2
	ld a, PAL_BATTLE_BG_TEXT
	jmp FillBoxWithByte

SetBelleCheekColors::
; If there's a Pikachu Belle in battle, set the middle two colors of the
; palette at de to its body color and red. Preserves de.
if !DEF(MONOCHROME)
	call CheckEnemyBelle
	ld hl, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 1
	jr z, .belle
	call CheckPlayerBelle
	ld hl, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 1
	jr nz, SetEeveeFlowerColors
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

SetEeveeFlowerColors:
; If there's a female Eevee in battle, set the middle two colors of the
; palette at de to its body color and its flower color. Preserves de.
	call CheckEnemyFemaleEevee
	jr nz, .no_enemy
	dec hl
	ld a, [hl]
	ld hl, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 1
	jr .got_eevee
.no_enemy
	call CheckPlayerFemaleEevee
	ret nz
	dec hl
	ld a, [hl]
	ld hl, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 1
.got_eevee
	push de
	push af
	inc de
	inc de
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop af
	pop de
	push de
	assert MON_SHINY == MON_PERSONALITY
	and SHINY_MASK
	ld hl, .FlowerColor
	jr z, .got_color
	ld hl, .ShinyFlowerColor
.got_color
rept 2 colors
	inc de
endr
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
	ret

.FlowerColor:
	RGB 30, 13, 10
.ShinyFlowerColor:
	RGB 08, 16, 30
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

CheckEnemyFemaleEevee:
; Return z and hl = its form if the enemy is a female Eevee. Preserves de.
	ld a, [wTempEnemyMonSpecies]
	cp EEVEE
	ret nz
	push de
	farcall GetEnemyMonPersonality
	pop de
	jr _CheckFemaleEevee

CheckPlayerFemaleEevee:
; Return z and hl = its form if the player's mon is a female Eevee. Preserves de.
	ld a, [wTempBattleMonSpecies]
	cp EEVEE
	ret nz
	push de
	farcall GetPartyMonPersonality
	pop de
	; fallthrough
_CheckFemaleEevee:
	assert MON_FORM == MON_PERSONALITY + 1
	inc hl
	ld b, [hl]
	ld c, EEVEE
	call ApplyGenderCosmeticForm
	ld a, b
	and SPECIESFORM_MASK
	cp EEVEE_FEMALE_FORM ; also checks for extspecies 0
	ret

BelleCheeksGFX: INCBIN "gfx/battle/belle_cheeks.2bpp"
