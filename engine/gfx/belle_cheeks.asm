; Pikachu Belle uses black, yellow and blue, which leaves no room for its red
; cheeks and gray hood. In battle, the hood tiles use the text palette instead,
; whose middle two colors are otherwise unused. The cheek tiles use the palette
; of the gender icons and exp bar, which already has red, with yellow in place
; of blue. So the exp bar and the male icon are yellow while Belle is in battle.
; On other screens, the hood is white, and the cheeks are red if a palette can
; be borrowed, or black.

; Female Eevee does the same for its flower, and the heart in its animation:
; its pics use brown and dark brown, and these tiles have no dark brown in them.
; Elsewhere, the flower is dark brown. Only one side can use the text palette
; at a time, so Belle goes first, then the enemy.

; The species in ExtraColorPics do the same, but on their own tiles.

; Primarina does the same for its pink star and nose, unless it's shiny. Its
; pics use light blue and dark blue, and its star tiles are replaced in battle
; with ones that only use light blue where it should be pink. Elsewhere, the
; star and nose are light blue.

; Position of the cheeks within the 7x7 frontpic and the 6x6 backpic
DEF BELLE_FRONT_CHEEKS_X EQU 1
DEF BELLE_FRONT_CHEEKS_Y EQU 3
DEF BELLE_FRONT_CHEEKS_WIDTH EQU 3
DEF BELLE_BACK_CHEEK_X EQU 4
DEF BELLE_BACK_CHEEK_Y EQU 4

; Position of the hood within the 6x6 backpic
DEF BELLE_BACK_HOOD_X EQU 3
DEF BELLE_BACK_HOOD_Y EQU 1

; Indexes in BelleBattleGFX. The cheek tiles have red as color 1 and the body
; color as color 2. The substitute doll has its own versions of the cheek tiles,
; which only use the body color.
	const_def
	const BELLEGFX_FRONT ; see PatchMenuFrontpic.BelleBattleTiles
	const_skip 13 - 1
	const BELLEGFX_BACK_HOOD ; 2x2
	const_skip 2 * 2 - 1
	const BELLEGFX_BACK_CHEEK
	const BELLEGFX_SUBSTITUTE_FRONT
	const_skip BELLE_FRONT_CHEEKS_WIDTH - 1
	const BELLEGFX_SUBSTITUTE_BACK
DEF NUM_BELLE_BATTLE_TILES EQU const_value

MACRO load_belle_tile
; tile in BelleBattleGFX, tile in vTiles2
	ld de, BelleBattleGFX tile (\1)
	ld hl, vTiles2 tile (\2)
	lb bc, BANK(BelleBattleGFX), 1
	call Get2bpp
ENDM

MACRO load_belle_front_tile
; tile in BelleBattleGFX, x, y
	load_belle_tile \1, (\2) * 7 + (\3)
ENDM

MACRO load_belle_back_tile
; tile in BelleBattleGFX, x, y
	load_belle_tile \1, $31 + (\2) * 6 + (\3)
ENDM

; Position of the flower and heart within the 7x7 frontpic and the 6x6 backpic
DEF EEVEE_FRONT_FLOWER_X EQU 4
DEF EEVEE_FRONT_FLOWER_Y EQU 1
DEF EEVEE_FRONT_HEART_X EQU 2
DEF EEVEE_FRONT_HEART_Y EQU 0
DEF EEVEE_BACK_FLOWER_X EQU 3
DEF EEVEE_BACK_FLOWER_Y EQU 2

; Shiny Metagross does the same for its red eyes, but it has a separate pic for
; battle which avoids its body color in the eye tiles. Elsewhere, its eyes are
; white.

; Position of the eyes within the 7x7 frontpic
DEF METAGROSS_SMALL_EYE_X EQU 1
DEF METAGROSS_SMALL_EYE_Y EQU 2
DEF METAGROSS_BIG_EYE_X EQU 2
DEF METAGROSS_BIG_EYE_Y EQU 3

GetShinyFrontpicPointer::
; If wCurPartySpecies and wCurForm have a separate shiny frontpic and
; wTempMonPersonality is shiny, point b:hl to it. Otherwise, preserve b:hl.
	assert HIGH(METAGROSS) == 1 && HIGH(TURTONATOR) == 1 && HIGH(DRAMPA) == 1
	ld a, [wCurForm]
	and EXTSPECIES_MASK
	ret z
	ld a, [wTempMonPersonality]
	and SHINY_MASK
	ret z
	ld a, [wCurPartySpecies]
	cp LOW(METAGROSS)
	jr z, .metagross
	assert BANK(TurtonatorShinyFrontpic) == BANK(DrampaShinyFrontpic)
	cp LOW(TURTONATOR)
	ld de, TurtonatorShinyFrontpic
	jr z, .got_pic
	cp LOW(DRAMPA)
	ret nz
	ld de, DrampaShinyFrontpic
.got_pic
	ld b, BANK(DrampaShinyFrontpic)
	ld h, d
	ld l, e
	ret

.metagross
	assert BANK(MetagrossShinyFrontpic) == BANK(MetagrossShinyBattleFrontpic)
	ld b, BANK(MetagrossShinyFrontpic)
	ld hl, MetagrossShinyFrontpic
	ld a, [wLoadingEnemyFrontpic]
	and a
	ret z
	ld hl, MetagrossShinyBattleFrontpic
	ret

; Position of the star and nose within the 7x7 frontpic and the 6x6 backpic
DEF PRIMARINA_FRONT_STAR_X EQU 2
DEF PRIMARINA_FRONT_STAR_Y EQU 1
DEF PRIMARINA_FRONT_NOSE_X EQU 4
DEF PRIMARINA_FRONT_NOSE_Y EQU 3
DEF PRIMARINA_BACK_STAR_X EQU 3
DEF PRIMARINA_BACK_STAR_Y EQU 3

MACRO load_primarina_tile
; tile in PrimarinaStarGFX, tile in vTiles2
	ld de, PrimarinaStarGFX tile (\1)
	ld hl, vTiles2 tile (\2)
	lb bc, BANK(PrimarinaStarGFX), 1
	call Get2bpp
ENDM

LoadPrimarinaFrontStar::
; Overwrite the star and nose tiles of the enemy frontpic if it's a Primarina
; that isn't shiny.
	ld a, [wCurPartySpecies]
	cp LOW(PRIMARINA)
	ret nz
	farcall GetEnemyMonPersonality
	call _CheckPinkPrimarina
	ret nz
	; The frontpic animation uses a copy of the pic in VRAM bank 1.
	ld a, 1
	ldh [rVBK], a
	call .LoadTiles
	xor a
	ldh [rVBK], a
	; fallthrough
.LoadTiles:
	load_primarina_tile 0, PRIMARINA_FRONT_STAR_X * 7 + PRIMARINA_FRONT_STAR_Y
	load_primarina_tile 1, (PRIMARINA_FRONT_STAR_X + 1) * 7 + PRIMARINA_FRONT_STAR_Y
	load_primarina_tile 2, PRIMARINA_FRONT_NOSE_X * 7 + PRIMARINA_FRONT_NOSE_Y
	ret

LoadPrimarinaBackStar:
; Overwrite the star tiles of the player backpic if it's a Primarina that isn't
; shiny.
	ld a, [wCurPartySpecies]
	cp LOW(PRIMARINA)
	ret nz
	farcall GetPartyMonPersonality
	call _CheckPinkPrimarina
	ret nz
for y, 2
for x, 2
	load_primarina_tile 3 + y * 2 + x, $31 + (PRIMARINA_BACK_STAR_X + x) * 6 + PRIMARINA_BACK_STAR_Y + y
endr
endr
	ret

LoadBelleBackCheek::
; Overwrite the hood and cheek tiles of the player backpic if it's Pikachu Belle.
	call CheckCurPartyMonBelle
	jmp nz, LoadPrimarinaBackStar
if !DEF(MONOCHROME)
	call CheckPlayerBelle
	ret nz
	load_belle_back_tile BELLEGFX_BACK_CHEEK, BELLE_BACK_CHEEK_X, BELLE_BACK_CHEEK_Y
for y, 2
for x, 2
	load_belle_back_tile BELLEGFX_BACK_HOOD + y * 2 + x, BELLE_BACK_HOOD_X + x, BELLE_BACK_HOOD_Y + y
endr
endr
endc
	ret

if !DEF(MONOCHROME)
LoadBelleSubstituteTiles:
; Overwrite the tiles of the turn user's substitute doll which use the cheeks'
; palette if the doll belongs to Pikachu Belle.
	ldh a, [hBattleTurn]
	and a
	jr z, .player
	call CheckEnemyBelle
	ret nz
for x, BELLE_FRONT_CHEEKS_WIDTH
	load_belle_front_tile BELLEGFX_SUBSTITUTE_FRONT + x, BELLE_FRONT_CHEEKS_X + x, BELLE_FRONT_CHEEKS_Y
endr
	ret

.player
	call CheckPlayerBelle
	ret nz
	load_belle_back_tile BELLEGFX_SUBSTITUTE_BACK, BELLE_BACK_CHEEK_X, BELLE_BACK_CHEEK_Y
	ret
endc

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

if !DEF(MONOCHROME)
CheckCurPartyMonEnemyBelle:
; Return z if wCurPartySpecies and wCurForm are Pikachu Belle, and so is the
; enemy. A mon that transformed into Belle isn't, and keeps its own palette.
	ld a, BANK(wCurPartySpecies)
	call StackCallInWRAMBankA
.Function:
	call CheckCurPartyMonBelle
	ret nz
	jmp CheckEnemyBelle
endc

SetBelleCheekAttributes::
; Make the hood and cheeks of any Pikachu Belle in battle use other palettes.
	call GetBattleExtraColorPic
	jr nz, .no_extra_color_pic
	ld d, h
	ld e, l
	hlcoord 12, 0, wAttrmap
	lb bc, 7, PAL_BATTLE_BG_TEXT
	jr nc, .got_extra_color_pic
	hlcoord 2, 6, wAttrmap
	ld b, 6
.got_extra_color_pic
	jmp SetExtraColorAttributes

.no_extra_color_pic
	call CheckEnemyBelle
	jr nz, .no_enemy
if !DEF(MONOCHROME)
	ld a, PAL_BATTLE_BG_TEXT
	ldcoord_a 12 + 2, 0, wAttrmap
	ldcoord_a 12 + 3, 0, wAttrmap
	hlcoord 12 + 1, 1, wAttrmap
	lb bc, 2, 4
	call FillBoxWithByte
	hlcoord 12 + BELLE_FRONT_CHEEKS_X, BELLE_FRONT_CHEEKS_Y, wAttrmap
	ld a, PAL_BATTLE_BG_EXP_GENDER
rept BELLE_FRONT_CHEEKS_WIDTH - 1
	ld [hli], a
endr
	ld [hl], a
endc
.no_enemy
	call CheckPlayerBelle
	jr nz, .no_player
if !DEF(MONOCHROME)
	ld a, PAL_BATTLE_BG_TEXT
	hlcoord 2 + BELLE_BACK_HOOD_X, 6 + BELLE_BACK_HOOD_Y, wAttrmap
	lb bc, 2, 2
	call FillBoxWithByte
	ld a, PAL_BATTLE_BG_EXP_GENDER
	ldcoord_a 2 + BELLE_BACK_CHEEK_X, 6 + BELLE_BACK_CHEEK_Y, wAttrmap
endc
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
	call CheckEnemyPinkPrimarina
	jr nz, .no_enemy_primarina
	ld a, PAL_BATTLE_BG_TEXT
	ldcoord_a 12 + PRIMARINA_FRONT_NOSE_X, PRIMARINA_FRONT_NOSE_Y, wAttrmap
	hlcoord 12 + PRIMARINA_FRONT_STAR_X, PRIMARINA_FRONT_STAR_Y, wAttrmap
	lb bc, 2, 2
	jmp FillBoxWithByte

.no_enemy_primarina
	call CheckEnemyShinyMetagross
	jr nz, .no_enemy_metagross
	ld a, PAL_BATTLE_BG_TEXT
	ldcoord_a 12 + METAGROSS_SMALL_EYE_X, METAGROSS_SMALL_EYE_Y, wAttrmap
	ldcoord_a 12 + METAGROSS_BIG_EYE_X, METAGROSS_BIG_EYE_Y, wAttrmap
	ret

.no_enemy_metagross
	call CheckPlayerPinkPrimarina
	hlcoord 2 + PRIMARINA_BACK_STAR_X, 6 + PRIMARINA_BACK_STAR_Y, wAttrmap
	jr z, .fill_backpic
	call CheckPlayerFemaleEevee
	ret nz
	hlcoord 2 + EEVEE_BACK_FLOWER_X, 6 + EEVEE_BACK_FLOWER_Y, wAttrmap
.fill_backpic
	lb bc, 2, 2
	ld a, PAL_BATTLE_BG_TEXT
	jmp FillBoxWithByte

SetBelleCheekColors::
; If there's a Pikachu Belle in battle, set the middle two colors of the
; palette at de to its body color and gray. Preserves de.
if !DEF(MONOCHROME)
	call GetBattleExtraColorPic
	jr nz, .no_extra_color_pic
	push de
	inc de
	inc de
	jr c, .player
	ld bc, EXTRACOLORPIC_FRONT + 7
	add hl, bc
	farcall CheckEnemyActiveSubPic
	ld bc, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 1
	jr .got_pic
.player
	ld bc, 6 ; hl already points to the backpic's data
	add hl, bc
	farcall CheckPlayerActiveSubPic
	ld bc, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 1
.got_pic
	jr z, .no_substitute
	ld hl, SubstituteExtraColors
.no_substitute
	call SetExtraColors
	pop de
	ret

.no_extra_color_pic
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
	ld hl, .HoodColor
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
endc
	ret

if !DEF(MONOCHROME)
.HoodColor:
	RGB 28, 28, 29
.CheekColor:
	RGB 29, 05, 05

SetBelleExpColors::
; If there's a Pikachu Belle in battle, set the middle two colors of the
; palette at de to red and its body color. Preserves de.
	call CheckEnemyBelle
	ld hl, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 1
	jr z, .belle
	call CheckPlayerBelle
	ret nz
	ld hl, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 1
.belle
	push de
	push hl
	inc de
	inc de
	ld hl, SetBelleCheekColors.CheekColor
	ld bc, 1 colors
	call FarCopyColorWRAM ; advances de
	pop hl
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
	ret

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
	call CheckEnemyPinkPrimarina
	ld hl, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 2
	jr z, .primarina
	call CheckEnemyShinyMetagross
	ld hl, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 2
	jr z, .metagross
	call CheckPlayerPinkPrimarina
	ld hl, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 2
	jr z, .primarina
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

.metagross
	ld bc, .EyeColor
	jr .got_first_color

.primarina
	ld bc, .StarColor
.got_first_color
; Unlike Eevee, the extra color comes first, then color 2 of the pic.
	push bc
	push de
rept 2 colors
	inc de
endr
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
	pop hl
	push de
	inc de
	inc de
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop de
	ret

.StarColor:
	RGB 29, 11, 15
.EyeColor:
	RGB 28, 04, 05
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

CheckEnemyPinkPrimarina:
; Return z if the enemy is a Primarina that isn't shiny. Preserves de.
	ld a, [wTempEnemyMonSpecies]
	cp LOW(PRIMARINA)
	ret nz
	push de
	farcall GetEnemyMonPersonality
	pop de
	jr _CheckPinkPrimarina

CheckPlayerPinkPrimarina:
; Return z if the player's mon is a Primarina that isn't shiny. Preserves de.
	ld a, [wTempBattleMonSpecies]
	cp LOW(PRIMARINA)
	ret nz
	push de
	farcall GetPartyMonPersonality
	pop de
	; fallthrough
_CheckPinkPrimarina:
; hl = personality of a mon whose species is LOW(PRIMARINA)
	assert MON_SHINY == MON_PERSONALITY
	ld a, [hli]
	and SHINY_MASK
	ret nz
	assert MON_EXTSPECIES == MON_PERSONALITY + 1
	ld a, [hl]
	and EXTSPECIES_MASK
	cp HIGH(PRIMARINA) << MON_EXTSPECIES_F
	ret

CheckEnemyShinyMetagross:
; Return z if the enemy is a shiny Metagross. Preserves de.
	ld a, [wTempEnemyMonSpecies]
	cp LOW(METAGROSS)
	ret nz
	push de
	farcall GetEnemyMonPersonality
	pop de
	assert MON_SHINY == MON_PERSONALITY
	ld a, [hli]
	cpl
	and SHINY_MASK
	ret nz
	ld a, [hl]
	and EXTSPECIES_MASK
	cp HIGH(METAGROSS) << MON_EXTSPECIES_F
	ret

; The Pokédex and summary screen also show these colors, by borrowing a palette
; that isn't used beside the pic. Their pics are loaded with
; wLoadingEnemyFrontpic set to LOADING_MENU_FRONTPIC.

	const_def 1
	const MENUPIC_BELLE
	const MENUPIC_EEVEE
	const MENUPIC_SHINY_EEVEE
	const MENUPIC_PRIMARINA
	const MENUPIC_METAGROSS
DEF NUM_MENUPICS EQU const_value - 1

_SetMenuExtraColorAttributes:
; hl = ExtraColorPics data, e = palette, bc = function to call
; The attributes of the pic's top left tile are on the stack.
	ld a, e
	ld d, h
	ld e, l
	pop hl
	push bc
	lb bc, 7, 0
	ld c, a
	ret

GetMenuPicType:
; Return a = MENUPIC_* constant for wCurPartySpecies, wCurForm and
; wTempMonPersonality, or z if it has no extra colors. Preserves hl and de.
	ld a, BANK(wCurPartySpecies)
	call StackCallInWRAMBankA
.Function:
	call CheckCurPartyMonBelle
	ld a, MENUPIC_BELLE
	jr z, .found
	ld a, [wCurForm]
	ld b, a
	ld a, [wCurPartySpecies]
	ld c, a
	cp EEVEE
	jr z, .eevee
	cp LOW(PRIMARINA)
	jr z, .primarina
	cp LOW(METAGROSS)
	jr nz, .none

	; Metagross needs to be shiny.
	ld a, b
	and EXTSPECIES_MASK
	cp HIGH(METAGROSS) << MON_EXTSPECIES_F
	jr nz, .none
	ld a, [wTempMonPersonality]
	and SHINY_MASK
	ret z
	ld a, MENUPIC_METAGROSS
	jr .found

.primarina
; Primarina needs to not be shiny.
	ld a, b
	and EXTSPECIES_MASK
	cp HIGH(PRIMARINA) << MON_EXTSPECIES_F
	jr nz, .none
	ld a, [wTempMonPersonality]
	and SHINY_MASK
	jr nz, .none
	ld a, MENUPIC_PRIMARINA
	jr .found

.eevee
	call ApplyGenderCosmeticForm
	ld a, b
	and SPECIESFORM_MASK
	cp EEVEE_FEMALE_FORM ; also checks for extspecies 0
	jr nz, .none
	ld a, [wTempMonPersonality]
	and SHINY_MASK
	ld a, MENUPIC_EEVEE
	jr z, .found
	assert MENUPIC_EEVEE + 1 == MENUPIC_SHINY_EEVEE
	inc a
.found
	and a
	ret

.none
	xor a
	ret

SetMirroredMenuPicAttributes::
; Same as SetMenuPicAttributes, but for a pic loaded with wBoxAlignment set.
	push hl
	call GetMenuExtraColorPic
	ld bc, SetMirroredExtraColorAttributes
	jr z, _SetMenuExtraColorAttributes
	pop hl
	ld d, NUM_MENUPICS
	jr _SetMenuPicAttributes

SetMenuPicAttributes::
; Make the tiles with extra colors use palette e. hl = attributes of the pic's
; top left tile.
	push hl
	call GetMenuExtraColorPic
	ld bc, SetExtraColorAttributes
	jr z, _SetMenuExtraColorAttributes
	pop hl
	ld d, 0
	; fallthrough
_SetMenuPicAttributes:
	call GetMenuPicType
	ret z
	push hl
	add d
	add a
	add LOW(.Tiles - 2)
	ld l, a
	adc HIGH(.Tiles - 2)
	sub l
	ld h, a
	ld a, [hli]
	ld b, [hl]
	ld c, a
	pop hl
.loop
	ld a, [bc]
	inc bc
	cp -1
	ret z
	push hl
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	and ~BG_PALETTE
	or e
	ld [hl], a
	pop hl
	jr .loop

.Tiles:
	table_width 2
	dw .Belle
	dw .Eevee
	dw .Eevee ; shiny
	dw .Primarina
	dw .Metagross
	assert_table_length NUM_MENUPICS
	dw .MirroredBelle
	dw .MirroredEevee
	dw .MirroredEevee ; shiny
	dw .MirroredPrimarina
	dw .MirroredMetagross
	assert_table_length NUM_MENUPICS * 2

MACRO menu_pic_tiles
; x, y, width, height
for y, \4
for x, \3
if MIRRORED
	db (\2 + y) * SCREEN_WIDTH + 6 - (\1 + x)
else
	db (\2 + y) * SCREEN_WIDTH + \1 + x
endc
endr
endr
ENDM

for MIRRORED, 2
if MIRRORED
	DEF menu_pic_prefix EQUS "Mirrored"
else
	DEF menu_pic_prefix EQUS ""
endc
.{menu_pic_prefix}Belle:
	menu_pic_tiles BELLE_FRONT_CHEEKS_X, BELLE_FRONT_CHEEKS_Y, BELLE_FRONT_CHEEKS_WIDTH, 1
	db -1
.{menu_pic_prefix}Eevee:
	menu_pic_tiles EEVEE_FRONT_FLOWER_X, EEVEE_FRONT_FLOWER_Y, 3, 2
	menu_pic_tiles EEVEE_FRONT_HEART_X, EEVEE_FRONT_HEART_Y, 2, 2
	db -1
.{menu_pic_prefix}Primarina:
	menu_pic_tiles PRIMARINA_FRONT_STAR_X, PRIMARINA_FRONT_STAR_Y, 2, 2
	menu_pic_tiles PRIMARINA_FRONT_NOSE_X, PRIMARINA_FRONT_NOSE_Y, 1, 1
	db -1
.{menu_pic_prefix}Metagross:
	menu_pic_tiles METAGROSS_SMALL_EYE_X, METAGROSS_SMALL_EYE_Y, 1, 1
	menu_pic_tiles METAGROSS_BIG_EYE_X, METAGROSS_BIG_EYE_Y, 1, 1
	db -1
	PURGE menu_pic_prefix
endr

SetMenuPicColors::
; If the pic has extra colors, write the two colors for its tiles which use them
; to de. hl = the pic's own two colors. Both are in WRAM0 or color WRAM.
if !DEF(MONOCHROME)
	push hl
	call GetMenuExtraColorPic
	jr nz, .no_extra_color_pic
	ld bc, EXTRACOLORPIC_FRONT + 7
	add hl, bc
	pop bc
	jmp SetExtraColors

.no_extra_color_pic
	pop hl
endc
	call GetMenuPicType
	ret z
	ld b, a
	ld a, BANK("GBC Video")
	call StackCallInWRAMBankA
.Function:
	; First, use the pic's own colors.
	push de
	push bc
	ld bc, 2 colors
	rst CopyBytes
	pop bc
	pop de
if !DEF(MONOCHROME)
	; Then, replace one with the extra color.
	ld a, b
	ld hl, SetEeveeFlowerColors.StarColor
	cp MENUPIC_PRIMARINA
	jr z, .got_color
	ld hl, SetEeveeFlowerColors.EyeColor
	cp MENUPIC_METAGROSS
	jr z, .got_color
	inc de
	inc de
	ld hl, SetBelleCheekColors.CheekColor
	cp MENUPIC_BELLE
	jr z, .got_color
	ld hl, SetEeveeFlowerColors.FlowerColor
	cp MENUPIC_EEVEE
	jr z, .got_color
	ld hl, SetEeveeFlowerColors.ShinyFlowerColor
.got_color
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
endc
	ret

PatchMenuFrontpic::
; Replace tiles in a decompressed frontpic with their battle versions if it's
; loaded for a menu that supports extra colors, or if it's Pikachu Belle's and
; loaded for battle.
	ld a, [wLoadingEnemyFrontpic]
	and a
	ret z
	cp LOADING_MENU_FRONTPIC
	jr nz, .battle
	call GetMenuPicType
	ret z
	call GetPaddedFrontpicAddress ; preserves b and hl
	ld h, d
	ld l, e
	call GetMenuPicType
	cp MENUPIC_BELLE
	jr z, .belle
	cp MENUPIC_PRIMARINA
	ret nz

	push hl
	ld de, (PRIMARINA_FRONT_STAR_X * 7 + PRIMARINA_FRONT_STAR_Y) tiles
	ld bc, PrimarinaStarGFX
	call .CopyTile
	pop hl
	push hl
	ld de, ((PRIMARINA_FRONT_STAR_X * 7 + PRIMARINA_FRONT_STAR_Y) + 7) tiles
	call .CopyTile
	pop hl
	ld de, (PRIMARINA_FRONT_NOSE_X * 7 + PRIMARINA_FRONT_NOSE_Y) tiles
	jr .CopyTile

.battle
if DEF(MONOCHROME)
	ret
else
	call CheckCurPartyMonEnemyBelle
	ret nz
	call GetPaddedFrontpicAddress
	ld h, d
	ld l, e
	ld bc, BelleBattleGFX tile BELLEGFX_FRONT
	ld de, .BelleBattleTiles
.battle_loop
	ld a, [de]
	cp -1
	ret z
	inc de
	push de
	push hl
	; de = a tiles
	swap a
	ld e, a
	and $f
	ld d, a
	xor e
	ld e, a
	call .CopyTile
	pop hl
	pop de
	jr .battle_loop

.BelleBattleTiles:
; x * 7 + y of each tile in BelleBattleGFX from BELLEGFX_FRONT
	; hood
	db 2 * 7 + 0, 3 * 7 + 0
	db 1 * 7 + 1, 2 * 7 + 1, 3 * 7 + 1, 4 * 7 + 1
	db 1 * 7 + 2, 3 * 7 + 2, 4 * 7 + 2
	; cheeks
for x, BELLE_FRONT_CHEEKS_WIDTH
	db (BELLE_FRONT_CHEEKS_X + x) * 7 + BELLE_FRONT_CHEEKS_Y
endr
	; hood tile in the blinking frame, which is stored after the base pic
	db 7 * 7 + 1
	assert @ - .BelleBattleTiles == BELLEGFX_BACK_HOOD - BELLEGFX_FRONT
	db -1
endc

.belle
	ld bc, BelleCheeksGFX
for x, BELLE_FRONT_CHEEKS_WIDTH
	push hl
	ld de, ((BELLE_FRONT_CHEEKS_X + x) * 7 + BELLE_FRONT_CHEEKS_Y) tiles
	call .CopyTile
	pop hl
endr
	ret

.CopyTile:
; Copy a tile from bc to hl + de, and advance bc. Mirror it like the pic.
	add hl, de
	ld e, TILE_SIZE
.loop
	ld a, [wBoxAlignment]
	and a
	ld a, [bc]
	inc bc
	jr z, .got_byte
; https://github.com/pret/pokecrystal/wiki/Optimizing-assembly-code#reverse-the-bits-of-a
	ld d, a
	rlca
	rlca
	xor d
	and $aa
	xor d
	ld d, a
	swap d
	xor d
	and $33
	xor d
	rrca
.got_byte
	ld [hli], a
	dec e
	jr nz, .loop
	ret

PrimarinaStarGFX: INCBIN "gfx/battle/primarina_star.2bpp"
BelleCheeksGFX: INCBIN "gfx/battle/belle_cheeks.2bpp"
BelleBattleGFX: INCBIN "gfx/battle/belle_battle.2bpp"
	assert @ - BelleBattleGFX == NUM_BELLE_BATTLE_TILES tiles

INCLUDE "data/pokemon/extra_color_pics.asm"

GetExtraColorPic:
; input: c = species, b = form byte, a = personality byte
; output: z and hl = its ExtraColorPics data, or nz. Preserves bc and de.
	push de
	and SHINY_MASK
	ld e, a
	bit MON_EXTSPECIES_F, b
	jr z, .none
	ld hl, ExtraColorPics
.loop
	ld a, [hli]
	and a
	jr z, .none
	cp c
	jr z, .found
rept 4
	inc hl
endr
	jr .loop

.found
	ld a, e
	and a
	jr z, .got_pointer
	inc hl
	inc hl
.got_pointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	xor a
	pop de
	ret

.none
	or 1
	pop de
	ret

GetBattleExtraColorPic:
; If the mon which gets to use the text palette for its extra colors has data in
; ExtraColorPics, return z and hl = data for its pic in battle, and carry if
; it's the player's. Preserves de.
	call CheckEnemyBelle
	jr z, .none
	call CheckPlayerBelle
	jr z, .none
	push de
	farcall GetEnemyMonPersonality
	ld a, [wTempEnemyMonSpecies]
	call .GetPic
	pop de
	ret z ; carry isn't set
	call CheckEnemyFemaleEevee
	jr z, .none
	call CheckEnemyPinkPrimarina
	jr z, .none
	call CheckEnemyShinyMetagross
	jr z, .none
	push de
	farcall GetPartyMonPersonality
	ld a, [wTempBattleMonSpecies]
	call .GetPic
	jr nz, .no_player
	ld de, EXTRACOLORPIC_BACK
	add hl, de
	xor a
	scf
.no_player
	pop de
	ret

.none
	or 1
	ret

.GetPic:
	and a
	jr z, .none
	ld c, a
	assert MON_FORM == MON_PERSONALITY + 1
	ld a, [hli]
	ld b, [hl]
	jr GetExtraColorPic

SetExtraColorAttributes:
; Make b rows of tiles from hl use palette c, if they have a bit set in the rows
; at de. The highest bit is the leftmost tile.
.row
	ld a, [de]
	inc de
	push de
	push hl
	ld d, a
.col
	sla d
	jr nc, .next
	ld a, [hl]
	and ~BG_PALETTE
	or c
	ld [hl], a
.next
	inc hl
	; d is still nonzero if there are more tiles
	ld a, d
	and a
	jr nz, .col
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop de
	dec b
	jr nz, .row
	ret

SetMirroredExtraColorAttributes:
; Same as SetExtraColorAttributes for a 7x7 pic, but mirrored.
.row
	ld a, [de]
	inc de
	push de
	push hl
	srl a ; the lowest bit is unused
	ld d, a
.col
	srl d
	jr nc, .next
	ld a, [hl]
	and ~BG_PALETTE
	or c
	ld [hl], a
.next
	inc hl
	ld a, d
	and a
	jr nz, .col
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop de
	dec b
	jr nz, .row
	ret

SetExtraColors:
; Write the two extra colors at hl to de. bc = the pic's own two colors. Each is
; in WRAM0 or color WRAM.
	call .Color
.Color:
	push bc
	ld a, [hli]
	push hl
	bit 7, [hl]
	jr nz, .pic_color
	dec hl
	jr .got_color
.pic_color
	ld h, b
	add c
	ld l, a
	adc h
	sub l
	ld h, a
.got_color
	ld bc, 1 colors
	call FarCopyColorWRAM
	pop hl
	inc hl
	pop bc
	ret

SubstituteExtraColors:
; The substitute doll only uses the colors of the pic it replaces.
	pic_color 1
	pic_color 2

RaiseSubstituteExtraColors::
if !DEF(MONOCHROME)
	call .LoadTiles
endc
	ld e, TRUE
	jr _UpdateSubstituteExtraColors

if !DEF(MONOCHROME)
.LoadTiles:
	ld a, BANK(wTempEnemyMonSpecies)
	call StackCallInWRAMBankA
.Function:
	jmp LoadBelleSubstituteTiles
endc

DropSubstituteExtraColors::
	ld e, FALSE
	; fallthrough
_UpdateSubstituteExtraColors:
; Update the text palette when the substitute doll of the turn user appears
; (e = TRUE) or makes way for the mon (e = FALSE).
if !DEF(MONOCHROME)
	ld a, BANK(wTempEnemyMonSpecies)
	call StackCallInWRAMBankA
.Function:
	call GetBattleExtraColorPic
	ret nz
	ldh a, [hBattleTurn]
	jr c, .player
	and a
	ret z
	ld bc, EXTRACOLORPIC_FRONT + 7
	add hl, bc
	ld bc, wBGPals1 palette PAL_BATTLE_BG_ENEMY color 1
	jr .got_pic
.player
	and a
	ret nz
	ld bc, 6
	add hl, bc
	ld bc, wBGPals1 palette PAL_BATTLE_BG_PLAYER color 1
.got_pic
	ld a, e
	and a
	jr z, .no_substitute
	ld hl, SubstituteExtraColors
.no_substitute
	ld de, wBGPals1 palette PAL_BATTLE_BG_TEXT color 1
	call SetExtraColors
	ld hl, wBGPals1 palette PAL_BATTLE_BG_TEXT color 1
	ld de, wBGPals2 palette PAL_BATTLE_BG_TEXT color 1
	ld bc, 2 colors
	call FarCopyColorWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
endc
	ret

GetMenuExtraColorPic:
; Return z and hl = ExtraColorPics data for wCurPartySpecies, wCurForm and
; wTempMonPersonality, or nz. Preserves de.
	push de
	ldh a, [rWBK]
	ld d, a
	ld a, BANK(wCurPartySpecies)
	ldh [rWBK], a
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	ld a, [wTempMonPersonality]
	ld e, a
	ld a, d
	ldh [rWBK], a
	ld a, e
	call GetExtraColorPic
	pop de
	ret
