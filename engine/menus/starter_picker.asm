; The starter picker in Elm's Lab and Oak's Lab: a grid of a Poke Ball's starters, in the
; style of the character picker (see engine/menus/character_picker.asm).

DEF wStarterPickerType EQUS "wStringBuffer4" ; STARTERS_* constant
DEF wStarterPickerPos EQUS "wStringBuffer4 + 1" ; 0 to [wExtraStarterCount] - 1
DEF wStarterPickerTimer EQUS "wStringBuffer4 + 2" ; for the chosen mini's animation

DEF PAL_PICKER_PORTRAIT_EXTRA EQU PAL_PICKER_CELLS + 1 ; see SetMenuPicAttributes

DEF STARTER_PICKER_COLUMNS EQU 3
DEF MINI_TILES EQU 8 ; two frames of 2x2 tiles
DEF MINI_FRAME_LENGTH_F EQU 4 ; 16 frames
	; one OBJ palette for each mini, and at most one of them in the third row
	assert NUM_EXTRA_STARTER_CHOICES <= 7
	assert NUM_TYPE_STARTER_CHOICES + 1 <= 7

ExtraStarterMenu:
; Show the choices of the ball given by hScriptVar (a STARTERS_* constant).
; Return hScriptVar = TRUE, hScriptVar+1 = table index and wStringBuffer3 = name
; if one was chosen, or hScriptVar = FALSE if cancelled.
	ldh a, [hScriptVar]
	ld [wStarterPickerType], a
	and a
	assert STARTERS_EXTRA == 0
	push af
	call z, ExtraStarter_BuildList
	pop af
	call nz, TypeStarter_BuildList
	; fallthrough

RunStarterPicker:
; Show the choices in wExtraStarterItems in the style of [wStarterPickerType].
; Returns like ExtraStarterMenu, with [wStarterPickerPos] = the choice.
	xor a
	ld [wStarterPickerPos], a
	ld [wStarterPickerTimer], a

	call FadeToMenu_BackupSprites
	call ClearTileMap
	call LoadStarterPickerGFX
	call DrawPickerFrame
	call DrawStarterPickerTab
	call DrawStarterPickerCells
	call DrawStarterPortrait
	call LoadStarterPickerPals
	ld a, [wStarterPickerType]
	cp PRIZES_GOLDENROD
	call nc, InitPrizePicker
	call PlaceStarterMinis
	call ApplyAttrAndTilemapInVBlank
	ld c, 6
	call FadePalettes

.loop
	call DelayFrame
	call AnimateStarterMini
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	bit B_PAD_A, b
	jr nz, .choose
	bit B_PAD_B, b
	jr nz, .cancel
	call MoveStarterPickerCursor
	jr nc, .loop
	ld a, e
	ld [wStarterPickerPos], a
	xor a
	ld [wStarterPickerTimer], a
	call PlayPickerSFX
	; move the cursor before loading the next picture, so it feels quick
	call DrawStarterPickerCells
	hlcoord 0, 5
	lb bc, 7, 7
	call ClearBox
	call PlaceStarterMinis
	call ApplyTilemapInVBlank
	call DrawStarterPortrait
	call LoadStarterPortraitPal
	call SetDefaultBGPAndOBP
	call ApplyAttrAndTilemapInVBlank
	jr .loop

.choose
	call GetPickedStarter
	call PlayMonCry
	call GetPickedStarterIndex
	push af
	call ClearSprites
	call ExitAllMenus
	pop af
	ldh [hScriptVar+1], a
	call ExtraStarter_GetMon
	call ExtraStarter_GetName
	ld hl, wStringBuffer3
	call CopyName2
	ld a, TRUE
	ldh [hScriptVar], a
	ret

.cancel
	call PlayPickerSFX
	call ClearSprites
	call ExitAllMenus
	xor a
	ldh [hScriptVar], a
	ret

GetPickedStarterIndex:
	ld a, [wStarterPickerPos]
GetStarterPickerIndex:
; a = the ExtraStarterMons index of choice a. Preserves bc.
	ld e, a
	ld d, 0
	ld hl, wExtraStarterItems
	add hl, de
	ld a, [hl]
	dec a
	ret

GetPickedStarter:
; Return species c and form b of the current choice.
	call GetPickedStarterIndex
	jmp ExtraStarter_GetMon

LoadStarterPickerGFX:
	ld de, CharacterPickerGFX
	ld hl, vTiles2 tile PICKER_TILE_CURSOR_TOP
	lb bc, BANK(CharacterPickerGFX), NUM_PICKER_TILES
	call Request2bpp

	; both frames of each mini
	ld de, vTiles0
	xor a
.loop
	push af
	push de
	call GetStarterPickerIndex
	call ExtraStarter_GetMon
	farcall LoadMiniForSpeciesAndForm
	ld h, d
	ld l, e
	pop de
	push de
	ld c, MINI_TILES
	call DecompressRequest2bpp
	pop de
	ld hl, MINI_TILES tiles
	add hl, de
	ld d, h
	ld e, l
	pop af
	inc a
	ld hl, wExtraStarterCount
	cp [hl]
	jr c, .loop
	ret

DrawStarterPickerTab:
; the name of the ball's type
	ld a, [wStarterPickerType]
	ld hl, .Names
	ld bc, 9
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord 1, 0
	ld c, 10
	xor a ; active
	jmp DrawPickerTabs.DrawTab

.Names:
	table_width 9
	db " Special@" ; STARTERS_EXTRA
	db "  Fire@@@" ; STARTERS_FIRE
	db "  Water@@" ; STARTERS_WATER
	db "  Grass@@" ; STARTERS_GRASS
	db " Prizes@@" ; PRIZES_GOLDENROD
	db " Prizes@@" ; PRIZES_CELADON
	assert_table_length NUM_STARTER_TYPES + 1 + NUM_PRIZE_SHOPS

DrawStarterPickerCells:
; Draw the minis' cells, the cursor, and the chosen Pokemon's name.
	call ClearPickerPanel
	; the cells are blank tiles with their own palette
	xor a
.loop
	push af
	call GetStarterPickerCell
	ld bc, wAttrmap - wTilemap
	add hl, bc
	lb bc, 2, 2
	ld a, PAL_PICKER_CELLS
	call FillBoxWithByte
	pop af
	inc a
	ld hl, wExtraStarterCount
	cp [hl]
	jr c, .loop

	ld a, [wStarterPickerType]
	cp PRIZES_GOLDENROD
	jmp nc, DrawPrizePickerText

	ld a, [wStarterPickerPos]
	call GetStarterPickerCell
	ld bc, -SCREEN_WIDTH - 1
	add hl, bc
	lb bc, 2, 2
	ld d, PICKER_TILE_CURSOR_BOTTOM
	call DrawPickerCursor.draw

	; "Galarian Farfetch'd" is the longest name
	hlcoord 0, 16
	lb bc, 1, SCREEN_WIDTH
	call ClearBox
	call GetPickedStarter
	push bc
	ld a, b
	and FORM_MASK
	ld de, .Alolan
	cp ALOLAN_FORM
	jr z, .region
	ld de, .Galarian
	cp GALARIAN_FORM
	jr z, .region
	ld de, .Hisuian
	cp HISUIAN_FORM
	jr z, .region
	ld de, .Paldean
	cp PALDEAN_FORM
	jr z, .region
	ld de, .NoRegion
.region
	hlcoord 1, 16
	rst PlaceString
	ld h, b
	ld l, c
	pop bc
	push hl
	call ExtraStarter_GetName
	pop hl
	rst PlaceString
	ret

.Alolan:   db "Alolan @"
.Galarian: db "Galarian @"
.Hisuian:  db "Hisuian @"
.Paldean:  db "Paldean "
.NoRegion: db "@"

DrawStarterPortrait:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld [wTempMonPersonality], a ; not shiny
	ld [wBoxAlignment], a
	call SetPickedStarterSpecies
	ld de, vTiles2
	farcall GetFrontpic
	xor a
	ldh [hGraphicStartTile], a
	hlcoord 0, 5
	lb bc, 7, 7
	farcall PlaceGraphic

	; Undo the last pic's extra colors, and set this one's.
	hlcoord 0, 5, wAttrmap
	lb bc, 7, 7
	xor a
	assert PAL_PICKER_PORTRAIT == 0
	call FillBoxWithByte
	hlcoord 0, 5, wAttrmap
	ld e, PAL_PICKER_PORTRAIT_EXTRA
	farjp SetMenuPicAttributes

SetPickedStarterSpecies:
	call GetPickedStarter
SetStarterPickerSpecies:
	ld a, c
	ld [wCurPartySpecies], a
	ld a, b
	ld [wCurForm], a
	ret

LoadStarterPickerPals:
; This doesn't apply the palettes, so that they can fade in.
	; BG palettes 1 to 3 are the panel, tab, and prompt bar;
	; the first color of palette 4 is the cells' background
	ld a, [wStarterPickerType]
	ld hl, StarterPickerPals
	ld bc, StarterPickerPals.End - StarterPickerPals.Water
	rst AddNTimes
	ld de, wBGPals1 palette PAL_PICKER_PANEL
	ld bc, 3 palettes + 1 colors
	call FarCopyColorWRAM

	; the OBJ palettes are the minis' own
	ld de, wOBPals1
	xor a
.loop
	push af
	push de
	ld hl, StarterPicBasePal
	ld bc, 1 palettes
	call FarCopyColorWRAM
	pop de
	pop af
	push af
	push de
	call GetStarterPickerIndex
	call ExtraStarter_GetMon
	call SetStarterPickerSpecies
	pop de
	push de
	inc de
	inc de
	farcall LoadPokemonMiniPalette
	pop de
	ld hl, 1 palettes
	add hl, de
	ld d, h
	ld e, l
	pop af
	inc a
	ld hl, wExtraStarterCount
	cp [hl]
	jr c, .loop
	; fallthrough

LoadStarterPortraitPal:
; BG palette 0 is the chosen Pokemon's picture
	ld hl, StarterPicBasePal
	ld de, wBGPals1 palette PAL_PICKER_PORTRAIT
	ld bc, 1 palettes
	call FarCopyColorWRAM
	ld hl, StarterPicBasePal
	ld de, wBGPals1 palette PAL_PICKER_PORTRAIT_EXTRA
	ld bc, 1 palettes
	call FarCopyColorWRAM
	call SetPickedStarterSpecies
	ld de, wBGPals1 palette PAL_PICKER_PORTRAIT + 1 colors
	farcall LoadPokemonPalette
	ld hl, wBGPals1 palette PAL_PICKER_PORTRAIT + 1 colors
	ld de, wBGPals1 palette PAL_PICKER_PORTRAIT_EXTRA + 1 colors
	farjp SetMenuPicColors

StarterPicBasePal:
; the second and third colors are the Pokemon's
	RGB 31, 31, 31
	RGB 31, 31, 31
	RGB 00, 00, 00
	RGB 00, 00, 00

StarterPickerPals:
; panel, dark panel, stripes, cells
	character_picker_pals 19, 10, 27, 10, 04, 16, 07, 02, 12, 29, 25, 31 ; STARTERS_EXTRA
	character_picker_pals 28, 09, 04, 16, 04, 02, 12, 02, 01, 31, 27, 23 ; STARTERS_FIRE
.Water:
	character_picker_pals 06, 13, 29, 03, 06, 17, 02, 05, 14, 24, 28, 31 ; STARTERS_WATER
.End:
	character_picker_pals 05, 17, 08, 02, 09, 04, 01, 07, 03, 26, 31, 25 ; STARTERS_GRASS
	character_picker_pals 27, 07, 14, 15, 02, 07, 11, 01, 05, 31, 25, 27 ; PRIZES_GOLDENROD
	character_picker_pals 04, 18, 16, 01, 09, 08, 01, 07, 06, 24, 31, 29 ; PRIZES_CELADON

AnimateStarterMini:
; Switch the chosen mini's frame every 2^MINI_FRAME_LENGTH_F frames.
	ld hl, wStarterPickerTimer
	inc [hl]
	ld a, [hl]
	and (1 << MINI_FRAME_LENGTH_F) - 1
	ret nz
	; fallthrough

PlaceStarterMinis:
; Place each mini over its cell. Only the chosen one uses its second frame.
	ld hl, wShadowOAM
	ld e, 0
.loop
	push hl
	ld a, e
	push de
	call GetStarterPickerCoords
	pop de
	pop hl
	; first tile
	ld a, e
	add a
	add a
	add a
	assert MINI_TILES == 8
	ld d, a
	ld a, [wStarterPickerPos]
	cp e
	jr nz, .got_tile
	ld a, [wStarterPickerTimer]
	bit MINI_FRAME_LENGTH_F, a
	jr z, .got_tile
	set 2, d
.got_tile
	call .PlaceRow
	ld a, b
	add TILE_WIDTH
	ld b, a
	call .PlaceRow
	inc e
	ld a, [wExtraStarterCount]
	cp e
	jr nz, .loop
	ret

.PlaceRow:
; Place tiles d and d + 1 at y = b, x = c with palette e.
	push bc
	call .PlaceTile
	ld a, c
	add TILE_WIDTH
	ld c, a
	call .PlaceTile
	pop bc
	ret

.PlaceTile:
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, d
	inc d
	ld [hli], a
	ld a, e
	ld [hli], a
	ret

GetStarterPickerCoords:
; Return OAM position y = b, x = c of choice a.
	call GetStarterPickerCellYX
	ld a, b
	add a
	add a
	add a
	add OAM_Y_OFS
	ld b, a
	ld a, c
	add a
	add a
	add a
	add OAM_X_OFS
	ld c, a
	ret

GetStarterPickerCell:
; hl = the top left tile of choice a
	call GetStarterPickerCellYX
	hlcoord 0, 0
	ld a, b
	ld b, 0
	add hl, bc
	ld bc, SCREEN_WIDTH
	rst AddNTimes
	ret

GetStarterPickerCellYX:
; Return tile position y = b, x = c of choice a. Clobbers de and hl.
	add a
	ld e, a
	ld d, 0
	ld hl, .Prizes
	ld a, [wStarterPickerType]
	cp PRIZES_GOLDENROD
	jr nc, .got_layout
	ld hl, .TwoRows
	ld a, [wExtraStarterCount]
	cp 2 * STARTER_PICKER_COLUMNS + 1
	jr c, .got_layout
	ld hl, .ThreeRows
.got_layout
	add hl, de
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ret

.TwoRows:
	db  5,  8
	db  5, 12
	db  5, 16
	db 10,  8
	db 10, 12
	db 10, 16

.ThreeRows:
	db  4,  8
	db  4, 12
	db  4, 16
	db  8,  8
	db  8, 12
	db  8, 16
	db 12, 12

.Prizes:
	db  4,  8
	db  8,  8
	db 12,  8

MoveStarterPickerCursor:
; Return e = the new position for the pressed buttons b, and carry if it moved.
; The seventh choice is alone in the third row, below the middle column.
	ld a, [wStarterPickerType]
	cp PRIZES_GOLDENROD
	jmp nc, MovePrizePickerCursor
	ld a, [wExtraStarterCount]
	ld d, a
	ld a, [wStarterPickerPos]
	ld e, a
	ld c, a
	cp STARTER_PICKER_COLUMNS
	jr c, .got_column
	sub STARTER_PICKER_COLUMNS
	cp STARTER_PICKER_COLUMNS
	jr c, .got_column
	; the third row
	bit B_PAD_UP, b
	jr z, .no_move
	ld e, STARTER_PICKER_COLUMNS + 1
	scf
	ret

.got_column
	ld c, a
	bit B_PAD_LEFT, b
	jr nz, .left
	bit B_PAD_RIGHT, b
	jr nz, .right
	bit B_PAD_UP, b
	jr nz, .up
	bit B_PAD_DOWN, b
	jr nz, .down
.no_move
	and a
	ret

.left
	ld a, c
	and a
	ret z
	dec e
	scf
	ret

.right
	ld a, c
	cp STARTER_PICKER_COLUMNS - 1
	jr z, .no_move
	inc e
	scf
	ret

.up
	ld a, e
	sub STARTER_PICKER_COLUMNS
	jr c, .no_move
	ld e, a
	scf
	ret

.down
	ld a, e
	add STARTER_PICKER_COLUMNS
	cp d
	jr c, .got_down
	; from anywhere in the second row to the seventh choice
	ld a, d
	cp 2 * STARTER_PICKER_COLUMNS + 1
	jr c, .no_move
	ld a, 2 * STARTER_PICKER_COLUMNS
.got_down
	ld e, a
	scf
	ret
