INCLUDE "engine/gfx/cgb_layouts.asm"

CheckShininess:
; Check if a mon is shiny by personality at bc.
; Return carry if shiny.
	ld a, [bc]
	and SHINY_MASK
	jr z, .NotShiny
	scf
	ret

.NotShiny:
	and a
	ret

LoadPartyMenuPalettes:
	ld de, wBGPals1
	ld hl, GenderAndExpBarPals
	call LoadPalette_White_Col1_Col2_Black
	assert GenderAndExpBarPals + 2 colors == HPBarInteriorPals
rept 3
	call LoadPalette_White_Col1_Col2_Black
endr
	assert HPBarInteriorPals + (3 * 2) colors == StatusIconPals
rept 8 / 2
	call LoadPalette_White_Col1_Col2_Black
endr
	assert StatusIconPals + 8 colors == EndPartyMenuPals
	jmp InitPartyMenuOBPals

InitPartyMenuPalettes:
	call LoadPartyMenuPalettes
	; fallthrough
WipeAttrMap:
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	rst ByteFill
	ret

ApplyHPBarPals:
	ld a, [wWhichHPBar]
	and a
	jr z, .Enemy
	dec a
	jr z, .Player
	dec a
	jr z, .PartyMenu
	ret

.Enemy:
	ld de, wBGPals2 palette PAL_BATTLE_BG_ENEMY_HP + 2
	jr .okay

.Player:
	ld de, wBGPals2 palette PAL_BATTLE_BG_PLAYER_HP + 2

.okay
	ld a, c
	add a
	add a
	add LOW(HPBarInteriorPals)
	ld l, a
	adc HIGH(HPBarInteriorPals)
	sub l
	ld h, a
	ld bc, 4
	call FarCopyColorWRAM
	ld a, $1
	ldh [hCGBPalUpdate], a
	ret

.PartyMenu:
	ld e, c
	inc e
	hlcoord 11, 1, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ld a, [wCurPartyMon]
.loop
	and a
	jr z, .done
	add hl, bc
	dec a
	jr .loop

.done
	lb bc, 2, 8
	ld a, e
	jmp FillBoxWithByte

LoadSummaryStatusIconPalette:
	ld de, wTempMonStatus
	ld hl, wOBPals1 palette 5 color 2
	jr _LoadStatusIconPalette

LoadPlayerStatusIconPalette:
	ld de, wBattleMonStatus
	ld hl, wBGPals1 palette PAL_BATTLE_BG_STATUS + 2
	jr _LoadStatusIconPalette

LoadEnemyStatusIconPalette:
	ld de, wEnemyMonStatus
	ld hl, wBGPals1 palette PAL_BATTLE_BG_STATUS + 4
	; fallthrough
_LoadStatusIconPalette:
	push hl
	farcall GetStatusConditionOrFaintIndex
	pop de
	ld hl, StatusIconPals
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld bc, 2
	jmp FarCopyColorWRAM

LoadBattleCategoryAndTypePals:
	farcall GetPlayerMoveDisplayType
	ld c, a
	farcall GetPlayerMoveDisplayCategory
	ld b, a
	ld de, wBGPals1 palette PAL_BATTLE_BG_TYPE_CAT + 2
LoadCategoryAndTypePals:
	ld hl, CategoryIconPals
	ld a, b
	add a
	add a
	push bc
	ld c, a
	ld b, 0
	add hl, bc
	ld bc, 4
	push de
	call FarCopyColorWRAM
	pop de

	ld hl, TypeIconPals
	pop bc
	ld a, c
	add a
	ld c, a
	ld b, 0
	add hl, bc
	inc de
	inc de
	inc de
	inc de
	ld bc, 2
	jmp FarCopyColorWRAM

CategoryIconPals:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/battle/categories.pal"
	assert_table_length NUM_CATEGORIES

TypeIconPals:
	table_width COLOR_SIZE
INCLUDE "gfx/battle/types.pal"
	assert_table_length NUM_TYPES + 1

LoadKeyItemIconPalette:
	ld a, [wCurKeyItem]
	ld bc, KeyItemIconPalettes - COLOR_SIZE * 2
	jr LoadIconPalette

LoadExpCandyIconPalette:
	ld a, [wCurItem]
	ld hl, ExpCandyIconPalette
	jr LoadIconPaletteFromHL

ExpCandyIconPalette:
	; Exp Candy
	RGB 18, 29, 31
	RGB 03, 21, 24

LoadItemIconPalette:
	ld a, [wCurItem]
LoadItemIconPaletteFromA:
	ld bc, ItemIconPalettes
LoadIconPalette:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, bc
LoadIconPaletteFromHL:
	ld de, wBGPals1 palette 7 + 2
	ld bc, 4
	call FarCopyColorWRAM
	ld hl, BlackColor
	ld bc, 2
	jmp FarCopyColorWRAM

LoadTMHMIconPalette:
	ld a, [wTempTMHM]
	ld hl, Moves + MOVE_TYPE
	call GetMoveProperty
	ld hl, TMHMTypeIconPals
	ld c, a
	ld b, 0
rept 4
	add hl, bc
endr
	jr LoadIconPaletteFromHL

LoadSpecialItemIconPalette:
	ld a, [wCurSpecialItem]
	ld bc, SpecialItemIconPalettes
	assert POKEGEAR + 1 == NUM_SPECIAL_ITEMS
	cp POKEGEAR
	jr nz, LoadIconPalette
	ld h, a
	ld a, [wPlayerGender]
	add h
	jr LoadIconPalette

ItemIconPalettes:
CaughtBallPals:
ParkBallIconPalette:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/items/items.pal"
	assert_table_length NUM_ITEMS + 1

KeyItemIconPalettes:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/items/key_items.pal"
	assert_table_length NUM_KEY_ITEMS

TMHMTypeIconPals:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/items/tm_hm_types.pal"
	assert_table_length NUM_TYPES

ApricornIconPalettes:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/items/apricorns.pal"
	assert_table_length NUM_APRICORNS

WingIconPalettes:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/items/wings.pal"
	assert_table_length NUM_WINGS

SpecialItemIconPalettes:
	table_width COLOR_SIZE * 2
INCLUDE "gfx/items/special_items.pal"
	assert_table_length NUM_SPECIAL_ITEMS + NUM_PLAYER_GENDERS - 1

LoadOneColor:
	ld c, 2
LoadColorBytes:
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, LoadColorBytes
	ret

LoadOnePalette:
; Loads a single palette from hl to de in GBC Video WRAMX
	ld c, 1 palettes
	; fallthrough
LoadPalettes:
; Load c palette bytes from hl to de in GBC Video WRAMX
	ldh a, [rWBK]
	push af
	ld a, BANK("GBC Video")
	ldh [rWBK], a
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	pop af
	ldh [rWBK], a
	ret

LoadPalette_White_Col1_Col2_Black:
	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a

if !DEF(MONOCHROME)
	ld a, $ff ; RGB 31,31,31
rept 2
	ld [de], a
	inc de
endr
else
	ld a, LOW(PAL_MONOCHROME_WHITE)
	ld [de], a
	inc de
	ld a, HIGH(PAL_MONOCHROME_WHITE)
	ld [de], a
	inc de
endc

	ld c, 2 * 2
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop

if !DEF(MONOCHROME)
	xor a ; RGB 00, 00, 00
rept 2
	ld [de], a
	inc de
endr
else
	ld a, LOW(PAL_MONOCHROME_BLACK)
	ld [de], a
	inc de
	ld a, HIGH(PAL_MONOCHROME_BLACK)
	ld [de], a
	inc de
endc

	pop af
	ldh [rWBK], a
	ret

ResetBGPals:
	push hl
	push de
	push bc
	push af

	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a

	ld hl, wBGPals1
	ld c, 8
.loop
if !DEF(MONOCHROME)
	ld a, $ff ; RGB 31, 31, 31
rept 4
	ld [hli], a
endr
	xor a ; RGB 00, 00, 00
rept 4
	ld [hli], a
endr
else
rept 2
	ld a, LOW(PAL_MONOCHROME_WHITE)
	ld [hli], a
	ld a, HIGH(PAL_MONOCHROME_WHITE)
	ld [hli], a
endr
rept 2
	ld a, LOW(PAL_MONOCHROME_BLACK)
	ld [hli], a
	ld a, HIGH(PAL_MONOCHROME_BLACK)
	ld [hli], a
endr
endc
	dec c
	jr nz, .loop

	pop af
	ldh [rWBK], a

	jmp PopAFBCDEHL

ApplyWhiteTransparency:
; Apply transparency for colors in bc towards white.
	res 7, b ; make sure the unused 16th color bit is unset
if !DEF(MONOCHROME)
	res 2, b
	ld a, c
	and LOW(palred 30 + palgreen 30 + palblue 30)
	srl b
	rra
	add LOW(palred 16 + palgreen 16 + palblue 16)
	ld c, a
	adc HIGH(palred 16 + palgreen 16 + palblue 16)
	add b
	sub c
	ld b, a
	ret
else
	assert HIGH(PAL_MONOCHROME_WHITE) != HIGH(PAL_MONOCHROME_LIGHT) && \
		HIGH(PAL_MONOCHROME_WHITE) != HIGH(PAL_MONOCHROME_DARK) && \
		HIGH(PAL_MONOCHROME_WHITE) != HIGH(PAL_MONOCHROME_BLACK) && \
		HIGH(PAL_MONOCHROME_LIGHT) != HIGH(PAL_MONOCHROME_DARK) && \
		HIGH(PAL_MONOCHROME_LIGHT) != HIGH(PAL_MONOCHROME_BLACK) && \
		HIGH(PAL_MONOCHROME_DARK) != HIGH(PAL_MONOCHROME_BLACK)
	ld a, b
	cp HIGH(PAL_MONOCHROME_BLACK)
	jr z, .dark
	cp HIGH(PAL_MONOCHROME_DARK)
	jr z, .light
	ld bc, PAL_MONOCHROME_WHITE
	ret
.light
	ld bc, PAL_MONOCHROME_LIGHT
	ret
.dark
	ld bc, PAL_MONOCHROME_DARK
	ret
endc

ApplyPals:
	ld hl, wBGPals1
	ld de, wBGPals2
	ld bc, 16 palettes
	jmp FarCopyColorWRAM

ApplyAttrMap:
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr nz, ApplyAttrMapVBank0
	hlcoord 0, 0, wAttrmap
	debgcoord 0, 0
	ld b, SCREEN_HEIGHT
	ld a, 1
	ldh [rVBK], a
.row
	ld c, SCREEN_WIDTH
.col
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .col
	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	dec b
	jr nz, .row
	xor a
	ldh [rVBK], a
	ret

ApplyAttrMapVBank0::
	ldh a, [hBGMapMode]
	push af
	ld a, TRANSFER_ATTRMAP
	ldh [hBGMapMode], a
	call Delay2
	pop af
	ldh [hBGMapMode], a
	ret

ApplyPartyMenuHPPals:
	ld a, [wHPPalIndex]
	add LOW(wHPPals)
	ld l, a
	adc HIGH(wHPPals)
	sub l
	ld h, a
	ld e, [hl]
	inc e
	hlcoord 11, 2, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ld a, [wHPPalIndex]
.loop
	and a
	jr z, .done
	add hl, bc
	dec a
	jr .loop
.done
	lb bc, 2, 8
	ld a, e
	jmp FillBoxWithByte

InitPartyMenuOBPals:
	ld hl, PartyMenuOBPals
	ld de, wOBPals1
	ld bc, 8 palettes
	call FarCopyColorWRAM

	ld a, [wPartyCount]
	ld hl, wPartyMon1Species
	ld de, wOBPals1 palette 2 + 2
.loop
	push af
	push hl
	push de
	; a = species
	ld a, [hl]
	; bc = personality
	push hl
	ld bc, MON_PERSONALITY - MON_SPECIES
	add hl, bc
	ld b, h
	ld c, l
	; a = EGG if is egg
	inc hl
	bit MON_IS_EGG_F, [hl]
	jr z, .not_egg
	ld a, EGG
.not_egg
	; hl = palette
	call GetMonNormalOrShinyPalettePointer
	call UseMiniPalettePointer
	; load palette
	ld bc, 4
	call FarCopyColorWRAM
	; c = species
	pop hl
	ld c, [hl]
	; b = form
	ld de, MON_FORM - MON_SPECIES
	add hl, de
	ld b, [hl]
	; hl = DVs
	ld de, MON_DVS - MON_FORM
	add hl, de
	; vary colors by DVs
	call CopyDVsToColorVaryDVs ; clobbers hl but not bc
	pop de
	ld h, d
	ld l, e
	call VaryColorsByDVs
	; skip this black and next white to next colors
rept 4
	inc hl
endr
	ld d, h
	ld e, l
	pop hl
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop af
	dec a
	jr nz, .loop
	ret

PartyMenuOBPals:
INCLUDE "gfx/stats/party_menu_ob.pal"

InitPokegearPalettes:
; This is needed because the regular palette is dark at night.
	ld hl, PokegearOBPals
	ld de, wOBPals1
	ld bc, POKEGEAR_FLY_OBJ_PAL palettes
	call FarCopyColorWRAM

	; some icons use the pink icon palette
	ld hl, PokegearOBPals + PAL_OW_PINK palettes
	ld de, wOBPals1 palette PAL_OW_PINK
	ld bc, 1 palettes
	call FarCopyColorWRAM

	ld hl, PokegearFlyPalette
	ld de, wOBPals1 palette POKEGEAR_FLY_OBJ_PAL
	ld bc, 1 palettes
	jmp FarCopyColorWRAM

LoadPokegearPhonePalettes:
; Load the BG palettes used by the phone card, for a portrait of trainer class e.
	ld a, e
	and a
	jr z, .no_portrait
	call GetTrainerPalettePointer
	ld de, wBGPals1 palette PAL_PHONE_PORTRAIT
	call LoadPalette_White_Col1_Col2_Black
.no_portrait
	ld hl, .PanelColor
	ld de, wBGPals1 palette PAL_PHONE_PORTRAIT
	ld c, 1 colors
	call LoadPalettes
	ld hl, .MarkPalettes
	ld de, wBGPals1 palette PAL_PHONE_READY_MARK
	ld c, 2 palettes
	call LoadPalettes

	; the highlight is white text on the Pokégear's dark color
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1 palette 0 + 2 colors
	ld a, [hli]
	ld d, [hl]
	ld hl, wBGPals1 palette PAL_PHONE_HIGHLIGHT
	ld [hli], a
	ld [hl], d
	ld a, [wBGPals1 palette 0]
	ld [wBGPals1 palette PAL_PHONE_HIGHLIGHT + 3 colors], a
	ld a, [wBGPals1 palette 0 + 1]
	ld [wBGPals1 palette PAL_PHONE_HIGHLIGHT + 3 colors + 1], a
	pop af
	ldh [rWBK], a

	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

if !DEF(MONOCHROME)
.PanelColor:
	RGB 27, 30, 31
.MarkPalettes:
; ready
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 28, 03, 03
	RGB 28, 03, 03
; preferred day
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 27, 16, 00
	RGB 27, 16, 00
else
.PanelColor:
	RGB_MONOCHROME_WHITE
.MarkPalettes:
	MONOCHROME_RGB_FOUR
	MONOCHROME_RGB_FOUR
endc

PokegearOBPals:
INCLUDE "gfx/icons/icons.pal"

PokegearFlyPalette:
INCLUDE "gfx/pokegear/fly.pal"

GetBattlemonBackpicPalettePointer:
	push de
	farcall GetPartyMonPersonality
	ld c, l
	ld b, h
	ld a, [wTempBattleMonSpecies]
	call GetMonBackpicPalettePointer
	pop de
	ret

GetMonBackpicPalettePointer:
; Same as GetPlayerOrMonPalettePointer, but for back pics. A few species use
; different colors on their back pic than on their front pic.
	call GetPlayerOrMonPalettePointer
if !DEF(MONOCHROME)
	push de
	ld d, h
	ld e, l
	ld hl, .BackpicPalettePointers
.loop
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .no_override
	ld a, c
	cp e
	jr nz, .next
	ld a, b
	cp d
	jr nz, .next
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
	ret

.next
	inc hl
	inc hl
	jr .loop

.no_override
	ld h, d
	ld l, e
	pop de
	ret

MACRO backpic_palette
; front pic palettes, back pic palettes (normal, then shiny)
	dw \1, \2
	dw \1 + 2 colors, \2 + 2 colors
ENDM

.BackpicPalettePointers:
	backpic_palette LittenPalettes, LittenBackpicPalettes
	backpic_palette MetagrossPalettes, MetagrossBackpicPalettes
	backpic_palette DrampaPalettes, DrampaBackpicPalettes
	dw 0
else
	ret ; no-optimize stub function
endc

GetEnemyFrontpicPalettePointer:
	push de
	farcall GetEnemyMonPersonality
	ld c, l
	ld b, h
	ld a, [wTempEnemyMonSpecies]
	call GetFrontpicPalettePointer
	pop de
	ret

GetPlayerOrMonPalettePointer:
	and a
	jmp nz, GetMonNormalOrShinyPalettePointer

	ld hl, TrainerPalettes + (LYRA1 - 1) * 2 colors
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	ret z

	; fallthrough

GetPlayerPicPalettePointer:
; hl = the player's trainer pic palette, with their custom colors
	ld a, [wPlayerGender]
	player_gender_to_trainer_class
	push bc
	call GetTrainerPalettePointer
	pop bc
	; fallthrough

ApplyPlayerColorsToPicPal:
; Copy the 2-color pic palette at hl to wPlayerPicPalBuffer with the player's
; skin tone and outfit color (or DEFAULT_OUTFIT_COLOR), and point hl there.
	push bc
	push de
	push hl
	call GetPlayerCustomColors
	pop hl
	bit OUTFIT_COLOR_SET_F, d
	jr nz, .got_outfit
	ld de, DEFAULT_OUTFIT_COLOR | (1 << OUTFIT_COLOR_SET_F) << 8
.got_outfit
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlayerPicPalBuffer)
	ldh [rWBK], a
	push de
	ld de, wPlayerPicPalBuffer
	ld b, 2 colors
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy
	pop de
	ld hl, wPlayerPicPalBuffer
	call WritePlayerCustomColors
	pop af
	ldh [rWBK], a
	ld hl, wPlayerPicPalBuffer
	pop de
	pop bc
	ret

GetFrontpicPalettePointer:
	and a
	jmp nz, GetMonNormalOrShinyPalettePointer
	ld a, [wTrainerPal]
	and a
	jr nz, GetCustomTrainerPalettePointer
	; outside of battle, the player's own trainer class is the player
	; (the "So this is you?" pic, the Hall of Fame)
	ld a, [wBattleMode]
	and a
	ld a, [wTrainerClass]
	jr nz, GetTrainerPalettePointer
	push bc
	ld b, a
	ld a, [wPlayerGender]
	player_gender_to_trainer_class
	cp b
	ld a, b
	pop bc
	jr z, GetPlayerPicPalettePointer
	; fallthrough
GetTrainerPalettePointer:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, TrainerPalettes - 2 colors
	add hl, bc
	ret

GetCustomTrainerPalettePointer:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, CustomTrainerPalettes - 2 colors
	add hl, bc
	ret

GetPaintingPalettePointer:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PaintingPalettes
	add hl, bc
	ret

GetMonPalettePointer:
	push af
	ld h, b
	ld l, c
	; c = species
	ld c, a
	; b = form
	inc hl ; Form is in the byte after Shiny
	ld a, [hl]
	and SPECIESFORM_MASK
	ld b, a
	pop af
_GetMonPalettePointer:
	; bc = index
	push af
	call GetSpeciesAndFormIndex
	ld h, b
	ld l, c
	inc hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PokemonPalettes
	add hl, bc
	pop af
	ret

GetMonPalInBCDE:
; Returns (non-shiny) mini palette for species+form bc in bcde.
	call _GetMonPalettePointer
	and SHINY_MASK
	jr z, .shiny_done
	; Shiny is the pal right below.
	inc hl
	inc hl
	inc hl
	inc hl
.shiny_done
	call UseMiniPalettePointer
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ret

UseMiniPalettePointer:
; If hl points to the palette of a mon whose mini has its own colors,
; point hl to those instead. Preserves bc and de.
if !DEF(MONOCHROME)
	push de
	ld a, l
	sub LOW(TurtonatorPalettes)
	ld e, a
	ld a, h
	sbc HIGH(TurtonatorPalettes)
	jr nz, .not_in_table ; below or far above
	ld a, e
	cp MiniPalettes.End - MiniPalettes
	jr nc, .not_in_table
	ld hl, MiniPalettes
.got_table
	ld d, 0
	add hl, de
.done
	pop de
	ret

.not_in_table
; Mawile's mini has its own colors too.
	ld a, l
	sub LOW(MawilePalettes)
	ld e, a
	ld a, h
	sbc HIGH(MawilePalettes)
	jr nz, .not_mawile
	ld a, e
	cp 2 * 2 colors ; normal and shiny
	jr nc, .not_mawile
	ld hl, MawileMiniPalettes
	jr .got_table

.not_mawile
; So do Rockruff's and Midday Lycanroc's.
	ld a, l
	sub LOW(RockruffPalettes)
	ld e, a
	ld a, h
	sbc HIGH(RockruffPalettes)
	jr nz, .not_rockruff
	ld a, e
	cp RockruffMiniPalettes.End - RockruffMiniPalettes
	jr nc, .not_rockruff
	ld hl, RockruffMiniPalettes
	jr .got_table

.not_rockruff
; So do Vivillon's and the Flabébé line's.
	ld a, l
	sub LOW(VivillonPalettes)
	ld e, a
	ld a, h
	sbc HIGH(VivillonPalettes)
	jr nz, .done
	ld a, e
	cp VivillonMiniPalettes.End - VivillonMiniPalettes
	jr nc, .done
	ld hl, VivillonMiniPalettes
	jr .got_table
else
	ret ; no-optimize stub function
endc

GetMonNormalOrShinyPalettePointer:
	push bc
	call GetMonPalettePointer
	pop bc
	push hl
	call CheckShininess
	pop hl
	ret nc
rept 4
	inc hl
endr
	ret

LoadPokemonPalette:
	; a = species
	ld a, [wCurPartySpecies]

	; This allows us to use the same function as with
	; GetMonNormalOrShinyPalettePointer.
	ld bc, wCurForm - 1

	; hl = palette
	call GetMonPalettePointer
	; load palette into de (set by caller)
	ld bc, 4
	jmp FarCopyColorWRAM

LoadPokemonMiniPalette:
; LoadPokemonPalette, but for the mini of a non-shiny Pokemon.
	ld a, [wCurPartySpecies]
	ld bc, wCurForm - 1
	call GetMonPalettePointer
	call UseMiniPalettePointer
	ld bc, 4
	jmp FarCopyColorWRAM

LoadPartyMiniPalette:
	scf
	jr _LoadPartyMonPalette

LoadPartyMonPalette:
	and a
	; fallthrough
_LoadPartyMonPalette:
; carry: use the mini's palette
	push de
	push af
	; bc = personality
	ld hl, wPartyMon1Personality
	ld a, [wCurPartyMon]
	call GetPartyLocation
	ld c, l
	ld b, h
	; a = species
	ld a, [wCurPartySpecies]
	; hl = palette
	call GetMonNormalOrShinyPalettePointer
	pop af
	call c, UseMiniPalettePointer
	; load palette in de (set by caller)
	ld bc, 4
	call FarCopyColorWRAM
	; hl = DVs
	ld hl, wPartyMon1DVs
	ld a, [wCurPartyMon]
	call GetPartyLocation
	; fallthrough
_FinishLoadNicknamedMonPalette:
	; c = species, b = extspecies+form
	ld a, [wCurPartySpecies]
	ld c, a
	ld a, [wCurForm]
	ld b, a
	; vary colors by DVs
	call CopyDVsToColorVaryDVs
	pop hl
	jmp VaryColorsByDVs

LoadTempMiniPalette:
	push de
	; bc = personality
	ld bc, wTempMonPersonality
	; a = species
	ld a, [wCurPartySpecies]
	; hl = palette
	call GetMonNormalOrShinyPalettePointer
	call UseMiniPalettePointer
	; load palette in de (set by caller)
	ld bc, 4
	call FarCopyColorWRAM
	; hl = DVs
	ld hl, wTempMonDVs
	jr _FinishLoadNicknamedMonPalette

LoadTrainerPalette:
	ld a, [wTrainerPal]
	and a
	jr nz, .use_custom_pal
	ld a, [wTrainerClass]
	call GetTrainerPalettePointer
.got_pal
	ld de, wBGPals1 palette PAL_BG_TEXT + 2
	ld bc, 4
	jmp FarCopyColorWRAM

.use_custom_pal
	call GetCustomTrainerPalettePointer
	jr .got_pal

LoadPaintingPalette:
	; a = class
	ld a, [wTrainerClass]
	; hl = palette
	call GetPaintingPalettePointer
	; load palette in BG 7
	ld de, wBGPals1 palette PAL_BG_TEXT
	ld bc, 8
	jmp FarCopyColorWRAM

LoadSingleBadgePalette:
	; a = badge
	ld a, [wCurBadge]
	assert JOHTO_REGION == 0 && KANTO_REGION == 1
	cp NUM_JOHTO_BADGES
	; hl = palette
	ld hl, JohtoBadgePalettes
	jr c, .got_region
	ld hl, KantoBadgePalettes
	sub NUM_JOHTO_BADGES
	cp RAINBOWBADGE
	call z, .RainbowBadge
.got_region
	ld bc, 1 palettes
	push bc
	rst AddNTimes
	pop bc
	ld de, wBGPals1 palette PAL_BG_TEXT
	jmp FarCopyColorWRAM

.RainbowBadge
; Special case: Rainbow Badge uses Volcano Badge, Thunder Badge, Cascade Badge and its own palette
; BG pals 1, 4, 6 and 7 are safe to overwrite at present in Celadon Gym when the badge is received
	push af
	push hl
	ld a, CASCADEBADGE
	ld bc, 1 palettes
	push bc
	rst AddNTimes
	pop bc
	push bc
	ld de, wBGPals1 palette 1
	call FarCopyColorWRAM
	assert CASCADEBADGE + 1 == THUNDERBADGE
	pop bc
	push bc
	ld de, wBGPals1 palette 4
	call FarCopyColorWRAM
	assert THUNDERBADGE + 1 == RAINBOWBADGE
	assert VOLCANOBADGE > RAINBOWBADGE
	ld a, VOLCANOBADGE - RAINBOWBADGE
	pop bc
	push bc
	rst AddNTimes
	pop bc
	ld de, wBGPals1 palette 6
	call FarCopyColorWRAM
	hlcoord 17, 13, wAttrmap
	ld a, 6
	ld [hli], a
	ld [hl], 4
	hlcoord 17, 14, wAttrmap
	ld [hl], 1
	pop hl
	pop af
	ret

InitCGBPals::
	ld a, $1
	ldh [rVBK], a
	ld hl, vTiles0
	ld bc, $200 tiles
	xor a
	rst ByteFill
	xor a
	ldh [rVBK], a
	ld a, BGPI_AUTOINC
	ldh [rBGPI], a
	ld c, 4 * 8
if !DEF(MONOCHROME)
	ld a, $ff ; RGB 31, 31, 31
endc
.bgpals_loop
if !DEF(MONOCHROME)
	ldh [rBGPD], a
	ldh [rBGPD], a
else
	ld a, LOW(PAL_MONOCHROME_WHITE)
	ldh [rBGPD], a
	ld a, HIGH(PAL_MONOCHROME_WHITE)
	ldh [rBGPD], a
endc
	dec c
	jr nz, .bgpals_loop
	ld a, OBPI_AUTOINC
	ldh [rOBPI], a
	ld c, 4 * 8
if !DEF(MONOCHROME)
	ld a, $ff ; RGB 31, 31, 31
endc
.obpals_loop
if !DEF(MONOCHROME)
	ldh [rOBPD], a
	ldh [rOBPD], a
else
	ld a, LOW(PAL_MONOCHROME_WHITE)
	ldh [rOBPD], a
	ld a, HIGH(PAL_MONOCHROME_WHITE)
	ldh [rOBPD], a
endc
	dec c
	jr nz, .obpals_loop
	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a
	ld hl, wBGPals1
	call .LoadWhitePals
	ld hl, wBGPals2
	call .LoadWhitePals
	pop af
	ldh [rWBK], a
	ret

.LoadWhitePals:
if !DEF(MONOCHROME)
	ld bc, 16 palettes
	ld a, $ff ; RGB 31, 31, 31
	rst ByteFill
else
	ld c, 4 * 16
.mono_loop
	ld a, LOW(PAL_MONOCHROME_WHITE)
	ld [hli], a
	ld a, HIGH(PAL_MONOCHROME_WHITE)
	ld [hli], a
	dec c
	jr nz, .mono_loop
endc
	ret

INCLUDE "data/pokemon/palettes.asm"

INCLUDE "data/trainers/palettes.asm"

INCLUDE "data/events/paintings/palettes.asm"

INCLUDE "engine/gfx/sgb_border.asm"

INCLUDE "engine/gfx/vary_colors.asm"
