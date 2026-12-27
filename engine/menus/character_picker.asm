; The character picker: a grid of the player characters, then their skin tones,
; outfit colors, and Bag colors. Used by the new game intro and by the stylist.

DEF wCustomOutfitRGB EQUS "wStringBuffer4" ; red, green, blue (0-31)
DEF wCustomOutfitCursor EQUS "wStringBuffer4 + 3" ; 0-2
DEF wCustomOutfitHold EQUS "wStringBuffer4 + 4" ; frames left/right was held
DEF wCharacterPickerLocked EQUS "wStringBuffer4 + 5" ; nonzero for the stylist
DEF wCharacterPickerList EQUS "wStringBuffer4 + 6" ; 0 for the boys, 1 for the girls
DEF wCharacterPickerPos EQUS "wStringBuffer4 + 7" ; position in that list
DEF wCharacterPickerScreen EQUS "wStringBuffer4 + 8" ; PICKER_* constant
DEF wOldPlayerLook EQUS "wStringBuffer3" ; the stylist: gender, skin tone, outfit color (2), Bag color

; wCharacterPickerScreen
	const_def
	const PICKER_CHARACTERS ; 0
	const PICKER_SKIN_TONES ; 1
	const PICKER_OUTFITS    ; 2
	const PICKER_BAG        ; 3
	const PICKER_CUSTOM     ; 4 (a custom outfit color)

; BG palettes (see _CGB_IntroGenderPals)
	const_def
	const PAL_PICKER_PORTRAIT ; 0 (or the Bag's background)
	const PAL_PICKER_PANEL    ; 1
	const PAL_PICKER_TABS     ; 2
	const PAL_PICKER_BAR      ; 3
	const PAL_PICKER_CELLS    ; 4 (the outfit colors use 4 to 7)

MACRO character_picker_pals
; BG palettes 1 to 3 and the first color of palette 4
; panel, dark panel, stripes, cells (each three RGB values)
	; panel, cursor, prompt bar, text
	RGB \1, \2, \3
	RGB 31, 29, 04
	RGB 00, 00, 00
	RGB 31, 31, 31
	; inactive tab, stripes, text
	RGB 00, 00, 00
	RGB \4, \5, \6
	RGB \7, \8, \9
	RGB \1, \2, \3
	; prompt bar
	RGB 00, 00, 00
	RGB 10, 10, 10
	RGB 20, 20, 20
	RGB 31, 31, 31
	; the cells' background
	RGB \<10>, \<11>, \<12>
ENDM

; vTiles2 tiles, after the 7x7 trainer pic (see gfx/new_game/character_picker.png)
	const_def $31
	const PICKER_TILE_CURSOR_TOP         ; $31
	const_skip 3
	const PICKER_TILE_CURSOR_SIDES_UPPER ; $35
	const_skip
	const PICKER_TILE_CURSOR_SIDES_LOWER ; $37
	const_skip
	const PICKER_TILE_CURSOR_SIDES_FULL  ; $39
	const_skip
	const PICKER_TILE_CURSOR_BOTTOM      ; $3b
	const_skip 3
	const PICKER_TILE_CURSOR_BOTTOM_EDGE ; $3f
	const_skip 3
	const PICKER_TILE_PANEL_EDGE         ; $43
	const PICKER_TILE_PORTRAIT_EDGE      ; $44
	const PICKER_TILE_COLOR_0            ; $45
	const PICKER_TILE_COLOR_1            ; $46
	const_skip 2
	const PICKER_TILE_STRIPES            ; $49
	const_skip
; outlines around the outfit colors (first, middle, or last row or column)
	const PICKER_TILE_OUTLINE_ROWS       ; $4b
	const_skip 2
	const PICKER_TILE_OUTLINE_COLUMNS    ; $4e
	const_skip 2
; the same with the cursor
	const PICKER_TILE_OUTLINE_CURSOR_TOP ; $51 (first or other row; left, then right)
	const_skip 3
	const PICKER_TILE_OUTLINE_CURSOR_BOTTOM ; $55 (other or last row; left, then right)
	const_skip 3
	const PICKER_TILE_OUTLINE_CURSOR_LEFT ; $59 (first or other column)
	const_skip
	const PICKER_TILE_OUTLINE_CURSOR_RIGHT ; $5b (other or last column)
	const_skip
	const PICKER_TILE_BAG_EDGE           ; $5d
DEF NUM_PICKER_TILES EQU const_value - PICKER_TILE_CURSOR_TOP
	const COLOR_SLIDER_BAR_TILE          ; $5e
DEF COLOR_SLIDER_KNOB_TILE EQU 4 ; in vTiles0, after the 4 overworld sprite tiles
DEF COLOR_SLIDER_FIRST_OAM EQU 4 ; after the 4 overworld sprite entries

DEF PICKER_BAG_OBJ_TILE EQU 5 ; in vTiles0, after the slider knob tile

DEF PICKER_COLUMNS EQU 4
DEF PICKER_CELLS EQU 4 * PICKER_COLUMNS
DEF NUM_PICKER_SKIN_TONES EQU NUM_SKIN_TONES + 1 ; including "Default"
DEF CUSTOM_OUTFIT_COLOR EQU 16 ; "Default", 15 presets, then "Custom"
DEF NUM_OUTFIT_COLOR_ENTRIES EQU CUSTOM_OUTFIT_COLOR + 1

PickPlayerLook::
; The new game intro: pick wPlayerGender, wPlayerSkinTone, wPlayerOutfitColor
; and wPlayerBagColor.
	xor a
	ld [wCharacterPickerLocked], a
	; fallthrough

_PickPlayerLook:
; Returns carry if B was pressed on the character grid (only for the stylist).
	call LoadCharacterPickerGFX
	call InitCharacterPickerPosition
.pick_character
	call CharacterPicker
	ret c
.pick_skin_tone
	call SkinTonePicker
	jr c, .pick_character
.pick_outfit
	call OutfitColorPicker
	jr c, .pick_skin_tone
	call BagColorPicker
	jr c, .pick_outfit
	and a
	ret

ChangePlayerLook::
; The stylist: pick a new character from your own Boy or Girl list, then a
; skin tone, outfit color and Bag color. B on the character grid keeps your old look.
	ld hl, wOldPlayerLook
	ld a, [wPlayerGender]
	ld [hli], a
	ld a, [wPlayerSkinTone]
	ld [hli], a
	ld a, [wPlayerOutfitColor]
	ld [hli], a
	ld a, [wPlayerOutfitColor + 1]
	ld [hli], a
	ld a, [wPlayerBagColor]
	ld [hl], a
	ld a, TRUE
	ld [wCharacterPickerLocked], a

	call ClearTileMap
	call ClearSprites
	call _PickPlayerLook
	jr nc, .done

	ld hl, wOldPlayerLook
	ld a, [hli]
	ld [wPlayerGender], a
	ld a, [hli]
	ld [wPlayerSkinTone], a
	ld a, [hli]
	ld [wPlayerOutfitColor], a
	ld a, [hli]
	ld [wPlayerOutfitColor + 1], a
	ld a, [hl]
	ld [wPlayerBagColor], a
.done
	xor a
	ld [wCharacterPickerLocked], a
	jmp ClearSprites

LoadCharacterPickerGFX:
	ld de, CharacterPickerGFX
	ld hl, vTiles2 tile PICKER_TILE_CURSOR_TOP
	lb bc, BANK(CharacterPickerGFX), NUM_PICKER_TILES
	call Request2bpp
	; slider bar (BG) and knob (OBJ) tiles
	ld de, ColorSliderGFX
	ld hl, vTiles2 tile COLOR_SLIDER_BAR_TILE
	lb bc, BANK(ColorSliderGFX), 1
	call Request2bpp
	ld de, ColorSliderGFX + 1 tiles
	ld hl, vTiles0 tile COLOR_SLIDER_KNOB_TILE
	lb bc, BANK(ColorSliderGFX), 1
	call Request2bpp

	; the overworld sprites of both lists, in VRAM bank 1
	ld a, [wPlayerGender]
	push af
	ld de, CharacterPickerBoys
	ld hl, vTiles5 tile 0
	ld b, NUM_PLAYER_GENDERS
.loop
	push bc
	ld a, [de]
	inc de
	push de
	ld [wPlayerGender], a
	push hl
	farcall GetPlayerIcon
	pop hl
	push hl
	ld a, 1
	ldh [rVBK], a
	ld c, 4
	call Request2bppInWRA6
	xor a
	ldh [rVBK], a
	pop hl
	ld bc, 4 tiles
	add hl, bc
	pop de
	pop bc
	dec b
	jr nz, .loop
	pop af
	ld [wPlayerGender], a
	ret

CharacterPickerGFX: INCBIN "gfx/new_game/character_picker.2bpp"
ColorSliderGFX: INCBIN "gfx/new_game/color_slider.2bpp"

; The girls must follow the boys (see LoadCharacterPickerGFX).
CharacterPickerBoys:
	db PLAYER_MALE
	db PLAYER_ENBY
	db PLAYER_MODEL_BOY1
	db PLAYER_MODEL_BOY2
	db PLAYER_MODEL_BOY3
	db PLAYER_MODEL_BOY4
	db PLAYER_MODEL_BOY5
	db PLAYER_MODEL_BOY6
	db PLAYER_MODEL_BOY7
	db PLAYER_MODEL_BOY8
	db PLAYER_MODEL_BOY10
	db PLAYER_MODEL_BOY11
	db PLAYER_MODEL_BOY12
CharacterPickerGirls:
	db PLAYER_FEMALE
	db PLAYER_BETA
	db PLAYER_TWINTAILS
	db PLAYER_MODEL_GIRL1
	db PLAYER_MODEL_GIRL2
	db PLAYER_MODEL_GIRL3
	db PLAYER_MODEL_GIRL4
	db PLAYER_MODEL_GIRL5
	db PLAYER_MODEL_GIRL6
	db PLAYER_MODEL_GIRL7
	db PLAYER_MODEL_GIRL8
	db PLAYER_MODEL_GIRL9
	db PLAYER_MODEL_GIRL10
CharacterPickerListsEnd:

DEF PICKER_LIST_LENGTH EQU NUM_PLAYER_GENDERS / 2
	assert CharacterPickerGirls - CharacterPickerBoys == PICKER_LIST_LENGTH
	assert CharacterPickerListsEnd - CharacterPickerGirls == PICKER_LIST_LENGTH
	assert PICKER_LIST_LENGTH <= PICKER_CELLS

InitCharacterPickerPosition:
; Find [wPlayerGender] in the lists.
	ld a, [wPlayerGender]
	ld b, a
	ld hl, CharacterPickerBoys
	ld c, 0
.loop
	ld a, [hli]
	cp b
	jr z, .found
	inc c
	ld a, c
	cp NUM_PLAYER_GENDERS
	jr c, .loop
	ld c, 0
.found
	ld a, c
	ld b, 0
	sub PICKER_LIST_LENGTH
	jr nc, .girl
	ld a, c
	jr .got_list
.girl
	inc b
.got_list
	ld [wCharacterPickerPos], a
	ld a, b
	ld [wCharacterPickerList], a
	ret

SetPickedCharacter:
; wPlayerGender = entry [wCharacterPickerPos] of list [wCharacterPickerList]
	ld hl, CharacterPickerBoys
	ld a, [wCharacterPickerList]
	and a
	jr z, .got_list
	ld hl, CharacterPickerGirls
.got_list
	ld a, [wCharacterPickerPos]
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	ld [wPlayerGender], a
	ret


CharacterPicker:
; The D-pad moves through the grid. Moving past its side, or pressing Select,
; switches between the Boys and Girls tabs. Returns carry if B was pressed
; (only for the stylist, who can't switch tabs).
	xor a ; PICKER_CHARACTERS
	ld [wCharacterPickerScreen], a
.redraw
	call StartPickerScreen
	call DrawPickerPortrait
	call .DrawGrid
	ld de, .WhoAreYouString
	ld a, [wCharacterPickerLocked]
	and a
	jr z, .got_prompt
	ld de, .NewLookString
.got_prompt
	call PlacePickerPrompt
	call ShowPickerScreen

.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	bit B_PAD_A, b
	jr nz, .done
	ld a, [wCharacterPickerPos]
	ld e, a
	ld a, [wCharacterPickerLocked]
	and a
	jr nz, .locked
	bit B_PAD_SELECT, b
	jr nz, .switch
	; moving past the side of the grid goes to the tab on that side
	ld a, [wCharacterPickerList]
	and a
	jr nz, .check_left
	bit B_PAD_RIGHT, b
	jr z, .move
	ld a, e
	cp PICKER_LIST_LENGTH - 1
	jr z, .to_girls
	or ~(PICKER_COLUMNS - 1)
	inc a ; last column?
	jr nz, .move
.to_girls
	ld a, e
	and ~(PICKER_COLUMNS - 1)
	jr .switch_to_a

.check_left
	bit B_PAD_LEFT, b
	jr z, .move
	ld a, e
	and PICKER_COLUMNS - 1
	jr nz, .move
	ld a, e
	add PICKER_COLUMNS - 1
	cp PICKER_LIST_LENGTH
	jr c, .switch_to_a
	ld a, PICKER_LIST_LENGTH - 1
	jr .switch_to_a

.switch
	ld a, e
.switch_to_a
	ld [wCharacterPickerPos], a
	ld a, [wCharacterPickerList]
	xor 1
	ld [wCharacterPickerList], a
	call SetPickedCharacter
	call PlayPickerSFX
	jr .redraw

.locked
	bit B_PAD_B, b
	jr nz, .cancel
.move
	ld d, PICKER_LIST_LENGTH
	call MovePickerCursor
	jr nc, .loop
	ld a, e
	ld [wCharacterPickerPos], a
	call SetPickedCharacter
	call PlayPickerSFX
	call DrawPickerPortrait
	call .DrawGrid
	call ApplyTilemapInVBlank
	jr .loop

.done
	call PlayPickerSFX
	and a
	ret

.cancel
	call PlayPickerSFX
	scf
	ret

.WhoAreYouString: db "Who are you?@"
.NewLookString:   db "Pick a new look.@"

.DrawGrid:
	call ClearPickerPanel
	; the first tile of this list's overworld sprites
	ld a, [wCharacterPickerList]
	and a
	jr z, .got_tile
	ld a, PICKER_LIST_LENGTH * 4
.got_tile
	ld d, a
	ld e, 0
.cell_loop
	push de
	ld a, e
	call GetPickerCell
	pop de
	ld a, e
	cp PICKER_LIST_LENGTH
	jr nc, .empty
	push hl
	ld a, d
	ld [hli], a
	inc a
	ld [hld], a
	inc a
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld [hli], a
	inc a
	ld [hl], a
	inc a
	ld d, a
	pop hl
	ld a, PAL_PICKER_CELLS | BG_BANK1
	jr .got_attr
.empty
	push hl
	lb bc, 2, 2
	ld a, PICKER_TILE_COLOR_1
	call FillBoxWithByte
	pop hl
	ld a, PAL_PICKER_TABS
.got_attr
	ld bc, wAttrmap - wTilemap
	add hl, bc
	lb bc, 2, 2
	call FillBoxWithByte
	inc e
	ld a, e
	cp PICKER_CELLS
	jr c, .cell_loop
	ld a, [wCharacterPickerPos]
	jmp DrawPickerCursor


SkinTonePicker:
; Pick wPlayerSkinTone: "Default", then Prism's skin tones.
; Returns carry if B was pressed.
	ld a, PICKER_SKIN_TONES
	ld [wCharacterPickerScreen], a
	call StartPickerScreen
	call DrawPickerPortrait
	call LoadPickerSprite
	call .DrawCells
	call .PlaceSprites
	call ShowPickerScreen
.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	bit B_PAD_A, b
	jr nz, .done
	bit B_PAD_B, b
	jr nz, .cancel
	ld a, [wPlayerSkinTone]
	ld e, a
	ld d, NUM_PICKER_SKIN_TONES
	call MovePickerCursor
	jr nc, .loop
	ld a, e
	ld [wPlayerSkinTone], a
	call PlayPickerSFX
	call .DrawCells
	call UpdatePickerScreen
	jr .loop

.done
	call PlayPickerSFX
	and a
	ret

.cancel
	call PlayPickerSFX
	scf
	ret

.DrawCells:
	call ClearPickerPanel
	ld e, 0
.cell_loop
	push de
	ld a, e
	call GetPickerCell
	pop de
	ld bc, wAttrmap - wTilemap
	add hl, bc
	lb bc, 2, 2
	ld a, PAL_PICKER_CELLS
	call FillBoxWithByte
	inc e
	ld a, e
	cp NUM_PICKER_SKIN_TONES
	jr c, .cell_loop
	ld a, [wPlayerSkinTone]
	call DrawPickerCursor
	ld de, .Prompt
	call PlacePickerPrompt
	ld a, [wPlayerSkinTone]
	ld hl, SkinToneNames
	jmp PlacePickerName

.PlaceSprites:
; the character in each skin tone, one for each OBJ palette
	ld hl, wShadowOAM
	lb bc, 6 * TILE_WIDTH + OAM_Y_OFS, 8 * TILE_WIDTH + OAM_X_OFS
	ld d, 0
.sprite_loop
	call PlacePickerSprite
	ld a, c
	add 3 * TILE_WIDTH
	ld c, a
	inc d
	ld a, d
	cp PICKER_COLUMNS
	jr nz, .same_row
	lb bc, 10 * TILE_WIDTH + OAM_Y_OFS, 8 * TILE_WIDTH + OAM_X_OFS
.same_row
	cp NUM_PICKER_SKIN_TONES
	jr c, .sprite_loop
	ret

.Prompt: db "Skin:@"

SkinToneNames:
	table_width 8
	db "Default@"
for n, 1, NUM_SKIN_TONES + 1
	db "Tone {d:n}@@"
endr
	assert_table_length NUM_PICKER_SKIN_TONES


OutfitColorPicker:
; Pick wPlayerOutfitColor: "Default", Prism's 15 colors, or a custom RGB
; color. Returns carry if B was pressed.
	; the entry and custom color for the current wPlayerOutfitColor
	xor a
	ld [wMenuSelection], a
	ld hl, wCustomOutfitRGB
	ld a, 16
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld a, [wPlayerOutfitColor]
	ld e, a
	ld a, [wPlayerOutfitColor + 1]
	ld d, a
	bit OUTFIT_COLOR_SET_F, d
	jr z, .redraw
	call SplitOutfitColor
	res OUTFIT_COLOR_SET_F, d
	ld c, 1
.find
	ld a, c
	call GetOutfitPreset
	ld a, l
	cp e
	jr nz, .next
	ld a, h
	cp d
	jr z, .got_entry
.next
	inc c
	ld a, c
	cp CUSTOM_OUTFIT_COLOR
	jr c, .find
.got_entry
	ld a, c
	ld [wMenuSelection], a

.redraw
	ld a, PICKER_OUTFITS
	ld [wCharacterPickerScreen], a
	call StartPickerScreen
	call DrawPickerPortrait
	call LoadPickerSprite
	call PlacePlayerPickerSprite
	call .DrawCells
	call ShowPickerScreen
.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	bit B_PAD_A, b
	jr nz, .a_button
	bit B_PAD_B, b
	jr nz, .cancel
	ld a, [wMenuSelection]
	ld e, a
	ld d, NUM_OUTFIT_COLOR_ENTRIES
	call MovePickerCursor
	jr nc, .loop
	ld a, e
	ld [wMenuSelection], a
	call PlayPickerSFX
	call .SetColor
	call .DrawCells
	call UpdatePickerScreen
	jr .loop

.a_button
	call PlayPickerSFX
	ld a, [wMenuSelection]
	cp CUSTOM_OUTFIT_COLOR
	jr c, .done
	call CustomOutfitColorEditor
	jr c, .redraw
.done
	and a
	ret

.cancel
	call PlayPickerSFX
	scf
	ret

.SetColor:
; wPlayerOutfitColor = the color of entry [wMenuSelection]
	ld a, [wMenuSelection]
	and a
	ld de, 0
	jr z, .got_color
	cp CUSTOM_OUTFIT_COLOR
	jr z, .custom
	call GetOutfitPreset
	ld d, h
	ld e, l
	set OUTFIT_COLOR_SET_F, d
	jr .got_color
.custom
	call JoinOutfitColor
.got_color
	ld a, e
	ld [wPlayerOutfitColor], a
	ld a, d
	ld [wPlayerOutfitColor + 1], a
	ret

.DrawCells:
	ld a, [wMenuSelection]
	call DrawPickerSwatches
	hlcoord 10, 13
	ld de, .CustomString
	rst PlaceString
	ld de, .Prompt
	call PlacePickerPrompt
	ld a, [wMenuSelection]
	ld hl, OutfitColorNames
	jmp PlacePickerName

.CustomString: db "Custom…@"
.Prompt: db "Outfit:@"

DrawPickerSwatches:
; Draw the default and preset colors, and black for the Bag, with the cursor
; around entry a.
	push af
	call ClearPickerPanel
	ld e, 0
.cell_loop
	push de
	ld a, e
	call GetPickerCell
	pop de
	; four colors for each palette
	ld a, e
	and %11
	add PICKER_TILE_COLOR_0
	ld [hli], a
	ld [hld], a
	ld bc, wAttrmap - wTilemap
	add hl, bc
	ld a, e
	rrca
	rrca
	and %11
	add PAL_PICKER_CELLS
	ld [hli], a
	ld [hl], a
	inc e
	ld a, e
	cp CUSTOM_OUTFIT_COLOR
	jr c, .cell_loop
	; outline the colors in the blank tiles around them
	xor a
	call GetPickerCell
	ld bc, -SCREEN_WIDTH - 1
	add hl, bc
	ld a, PICKER_TILE_OUTLINE_ROWS
	call .OutlineRow
	ld b, CUSTOM_OUTFIT_COLOR / PICKER_COLUMNS - 1
.outline_loop
	call .OutlineColumns
	ld a, PICKER_TILE_OUTLINE_ROWS + 1
	call .OutlineRow
	dec b
	jr nz, .outline_loop
	call .OutlineColumns
	ld a, PICKER_TILE_OUTLINE_ROWS + 2
	call .OutlineRow
	ld a, [wCharacterPickerScreen]
	cp PICKER_BAG
	call z, .DrawBlack
	pop af
	push af
	call DrawPickerCursor
	pop af
	ld e, a
	cp CUSTOM_OUTFIT_COLOR
	jr c, .combine_cursor
	ld a, [wCharacterPickerScreen]
	cp PICKER_BAG
	ret nz ; "Custom" has no outline
	ld a, e
.combine_cursor

	; combine the cursor with the outlines
	push af
	call GetPickerCell
	pop af
	ld e, a
	ld bc, -SCREEN_WIDTH
	add hl, bc
	; above
	cp PICKER_COLUMNS ; first row?
	ld a, PICKER_TILE_OUTLINE_CURSOR_TOP + 1
	sbc 0
	ld [hli], a
	add 2
	ld [hld], a
	; left
	ld bc, SCREEN_WIDTH - 1
	add hl, bc
	ld a, e
	and PICKER_COLUMNS - 1
	ld d, a
	add -1 ; not the first column?
	ld a, PICKER_TILE_OUTLINE_CURSOR_LEFT
	adc 0
	ld [hli], a
	; right
	inc hl
	inc hl
	ld a, e
	cp BAG_COLOR_BLACK
	ld a, PICKER_COLUMNS - 1 ; alone in its row
	jr z, .got_column
	ld a, d
.got_column
	cp PICKER_COLUMNS - 1 ; not the last column?
	ld a, PICKER_TILE_OUTLINE_CURSOR_RIGHT + 1
	sbc 0
	ld [hl], a
	; below
	ld bc, SCREEN_WIDTH - 2
	add hl, bc
	ld a, [wCharacterPickerScreen]
	cp PICKER_BAG
	ld a, e
	jr nz, .got_row
	cp BAG_COLOR_BLACK - PICKER_COLUMNS ; above black?
	jr nz, .got_row
	dec a
.got_row
	cp CUSTOM_OUTFIT_COLOR - PICKER_COLUMNS ; not the last row?
	ld a, PICKER_TILE_OUTLINE_CURSOR_BOTTOM + 1
	sbc 0
	ld [hli], a
	add 2
	ld [hl], a
	ret

.DrawBlack:
; Below the first column. The prompt bar's palette has the dark gray.
	ld a, BAG_COLOR_BLACK
	call GetPickerCell
	push hl
	ld bc, wAttrmap - wTilemap
	add hl, bc
	ld a, PAL_PICKER_BAR
	ld [hli], a
	ld [hl], a
	pop hl
	push hl
	ld bc, -SCREEN_WIDTH
	add hl, bc
	ld a, PICKER_TILE_OUTLINE_ROWS + 1
	ld [hli], a
	ld [hl], a
	pop hl
	dec hl
	ld a, PICKER_TILE_OUTLINE_COLUMNS
	ld [hli], a
	ld a, PICKER_TILE_COLOR_1
	ld [hli], a
	ld [hli], a
	ld [hl], PICKER_TILE_OUTLINE_COLUMNS + 2
	ld bc, SCREEN_WIDTH - 2
	add hl, bc
	ld a, PICKER_TILE_OUTLINE_ROWS + 2
	ld [hli], a
	ld [hl], a
	ret

.OutlineRow:
; Place tile a above or below each color.
	ld c, PICKER_COLUMNS
.row_loop
	inc hl
	ld [hli], a
	ld [hli], a
	dec c
	jr nz, .row_loop
	jr .next_outline

.OutlineColumns:
; Place the tiles beside each color.
	ld a, PICKER_TILE_OUTLINE_COLUMNS
	ld de, 3
	ld [hl], a
	inc a
	ld c, PICKER_COLUMNS - 1
.column_loop
	add hl, de
	ld [hl], a
	dec c
	jr nz, .column_loop
	add hl, de
	inc a
	ld [hl], a
.next_outline
	ld de, SCREEN_WIDTH - 3 * PICKER_COLUMNS
	add hl, de
	ret

GetOutfitPreset:
; hl = the color of outfit entry a (1 to 15). Preserves bc and de.
	add a
	add LOW(OutfitColorPresets)
	ld l, a
	adc HIGH(OutfitColorPresets)
	sub l
	ld h, a
	ld a, BANK(OutfitColorPresets)
	jmp GetFarWord

OutfitColorNames:
	table_width 8
	db "Default@"
	db "Blue@@@@"
	db "Coral@@@"
	db "Sky@@@@@"
	db "Mint@@@@"
	db "Lime@@@@"
	db "Green@@@"
	db "Orange@@"
	db "Red@@@@@"
	db "Gold@@@@"
	db "Pink@@@@"
	db "Teal@@@@"
	db "Sea@@@@@"
	db "Brown@@@"
	db "Violet@@"
	db "Crimson@"
	db "Custom@@"
	assert_table_length NUM_OUTFIT_COLOR_ENTRIES
	db "Black@@@" ; for the Bag


BagColorPicker:
; Pick wPlayerBagColor: "Default", one of the 15 preset colors, or
; "Black", with a preview of the Bag. Returns carry if B was pressed.
	ld a, PICKER_BAG
	ld [wCharacterPickerScreen], a
	call StartPickerScreen
	farcall LoadBagPreviewGFX
	call LoadPickerSprite
	call .DrawPreview
	call .DrawCells
	call ShowPickerScreen
.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	ld b, a
	bit B_PAD_A, b
	jr nz, .done
	bit B_PAD_B, b
	jr nz, .cancel
	ld a, [wPlayerBagColor]
	ld e, a
	ld d, NUM_BAG_COLORS + 1
	call MovePickerCursor
	jr nc, .loop
	ld a, e
	ld [wPlayerBagColor], a
	call PlayPickerSFX
	call .DrawCells
	call UpdatePickerScreen
	jr .loop

.done
	call PlayPickerSFX
	and a
	ret

.cancel
	call PlayPickerSFX
	scf
	ret

.DrawCells:
	ld a, [wPlayerBagColor]
	call DrawPickerSwatches
	ld de, .Prompt
	call PlacePickerPrompt
	ld a, [wPlayerBagColor]
	cp BAG_COLOR_BLACK
	jr nz, .got_name
	inc a ; skip "Custom"
.got_name
	ld hl, OutfitColorNames
	jmp PlacePickerName

.DrawPreview:
; the left side of the Bag, one tile wider on both sides
	hlcoord 0, 3
	ld de, .Tilemap
	ld b, 13
.row
	ld c, 7
.column
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .column
	push bc
	ld bc, SCREEN_WIDTH - 7
	add hl, bc
	pop bc
	dec b
	jr nz, .row

	; the player's overworld sprite in the item box
	ld hl, wShadowOAM
	lb bc, 11 * TILE_WIDTH + 4 + OAM_Y_OFS, 2 * TILE_WIDTH + 4 + OAM_X_OFS
	ld d, 0
	call PlacePickerSprite
	; the picture of the pack
	lb de, 5 * TILE_WIDTH + OAM_Y_OFS, PICKER_BAG_OBJ_TILE ; y, tile
.pack_row
	ld c, 1 * TILE_WIDTH + OAM_X_OFS
.pack_column
	ld a, d
	ld [hli], a ; y
	ld a, c
	ld [hli], a ; x
	ld a, e
	inc e
	ld [hli], a ; tile
	ld a, 1 ; OBJ palette
	ld [hli], a
	ld a, c
	add TILE_WIDTH
	ld c, a
	cp 6 * TILE_WIDTH + OAM_X_OFS
	jr c, .pack_column
	ld a, d
	add TILE_WIDTH
	ld d, a
	cp 10 * TILE_WIDTH + OAM_Y_OFS
	jr c, .pack_row
	ret

.Prompt: db "Bag:@"

.Tilemap:
; PackInterfaceGFX tiles (see Pack_InitGFX.PackLeftColumnTilemapString)
	table_width 7
	db $15, $15, $15, $15, $15, $15, $15
	db $15, $18, $19, $19, $19, $1a, $15
rept 5
	db $15, ' ', ' ', ' ', ' ', ' ', $15 ; the pack is drawn with sprites
endr
	db $15, $1b, $27, $27, $27, $1d, $15
rept 3
	db $15, $16, ' ', ' ', ' ', $17, $15 ; item box
endr
	db $15, $15, $1c, $1c, $1c, $15, $15
rept 7
	db PICKER_TILE_BAG_EDGE
endr
	assert_table_length 13

CustomOutfitColorEditor:
; Up/Down picks red, green or blue; Left/Right changes it.
; Returns carry if B was pressed.
	xor a
	ld [wCustomOutfitCursor], a
	ld [wCustomOutfitHold], a
	ld a, PICKER_CUSTOM
	ld [wCharacterPickerScreen], a
	call .SetColor
	call StartPickerScreen
	call DrawPickerPortrait
	call PlacePlayerPickerSprite
	ld de, .Prompt
	call PlacePickerPrompt
	call .Draw
	call ShowPickerScreen
.loop
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .done
	bit B_PAD_B, a
	jr nz, .cancel
	ld hl, wCustomOutfitCursor
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	; Left/Right: one step when pressed, then repeat while held
	ld b, a
	ldh a, [hJoyDown]
	and PAD_LEFT | PAD_RIGHT
	ld c, a
	ld hl, wCustomOutfitHold
	jr nz, .held
	ld [hl], a
	jr .loop
.held
	ld a, b
	and PAD_LEFT | PAD_RIGHT
	jr nz, .pressed
	inc [hl]
	ld a, [hl]
	cp 12
	jr c, .loop
	dec [hl] ; then every frame
	ld a, c
	jr .step
.pressed
	ld [hl], 0
.step
	ld c, a
	ld a, [wCustomOutfitCursor]
	ld e, a
	ld d, 0
	ld hl, wCustomOutfitRGB
	add hl, de
	bit B_PAD_LEFT, c
	jr nz, .left
	ld a, [hl]
	cp 31
	jr nc, .loop
	inc [hl]
	jr .changed
.left
	ld a, [hl]
	and a
	jr z, .loop
	dec [hl]
.changed
	call .SetColor
	call .Draw
	call UpdatePickerScreen
	jr .loop

.up
	ld a, [hl]
	and a
	jr z, .loop
	dec [hl]
	jr .moved
.down
	ld a, [hl]
	cp 2
	jr nc, .loop
	inc [hl]
.moved
	call PlayPickerSFX
	call .Draw
	call ApplyTilemapInVBlank
	jr .loop

.done
	call PlayPickerSFX
	and a
	ret

.cancel
	call PlayPickerSFX
	scf
	ret

.SetColor:
	call JoinOutfitColor
	ld a, e
	ld [wPlayerOutfitColor], a
	ld a, d
	ld [wPlayerOutfitColor + 1], a
	ret

.Draw:
	call ClearPickerPanel
	ld de, .Red
	hlcoord 10, 4
	rst PlaceString
	ld de, .Green
	hlcoord 10, 8
	rst PlaceString
	ld de, .Blue
	hlcoord 10, 12
	rst PlaceString
	ld de, wCustomOutfitRGB
	hlcoord 16, 4
	call .PrintValue
	hlcoord 16, 8
	call .PrintValue
	hlcoord 16, 12
	call .PrintValue

	; a slider for each color: a 64-pixel bar and a knob at the value
	hlcoord 10, 5
	call .PlaceBar
	hlcoord 10, 9
	call .PlaceBar
	hlcoord 10, 13
	call .PlaceBar
	ld hl, wShadowOAM + COLOR_SLIDER_FIRST_OAM * OBJ_SIZE
	ld de, wCustomOutfitRGB
	lb bc, 5 * TILE_WIDTH + OAM_Y_OFS, 1 ; y, OBJ palette (red)
.knob_loop
	ld a, b
	ld [hli], a ; y
	ld a, [de]
	inc de
	add a
	add 10 * TILE_WIDTH + OAM_X_OFS - 3 ; the knob's middle is 3 pixels in
	ld [hli], a ; x
	ld a, COLOR_SLIDER_KNOB_TILE
	ld [hli], a
	ld a, c
	ld [hli], a ; attributes
	ld a, b
	add 4 * TILE_WIDTH
	ld b, a
	inc c
	ld a, c
	cp 4
	jr c, .knob_loop
	; cursor
	hlcoord 8, 4
	ld bc, 4 * SCREEN_WIDTH
	ld a, [wCustomOutfitCursor]
	rst AddNTimes
	ld [hl], '▶'
	ret

.PlaceBar:
	lb bc, 1, 8
	ld a, COLOR_SLIDER_BAR_TILE
	jmp FillBoxWithByte

.PrintValue:
	push de
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2
	call PrintNum
	pop de
	inc de
	ret

.Red:    db "Red@"
.Green:  db "Green@"
.Blue:   db "Blue@"
.Prompt: db "◀▶ Change color.@"

SplitOutfitColor:
; Split RGB color de into wCustomOutfitRGB (bit 15 is ignored).
	ld hl, wCustomOutfitRGB
	ld a, e
	and %11111
	ld [hli], a
	ld a, d
	xor e
	and %11
	xor e
	and %11100011
	swap a
	rrca
	ld [hli], a
	ld a, d
	rrca
	rrca
	and %11111
	ld [hl], a
	ret

JoinOutfitColor:
; de = the color in wCustomOutfitRGB, with OUTFIT_COLOR_SET_F set
	ld hl, wCustomOutfitRGB
	ld a, [hli]
	ld e, a
	ld a, [hl]
	and %111
	swap a
	add a
	or e
	ld e, a
	ld a, [hli]
	rrca
	rrca
	rrca
	and %00011111
	ld d, a
	ld a, [hl]
	add a
	add a
	or d
	set OUTFIT_COLOR_SET_F, a
	ld d, a
	ret


PlayPickerSFX:
	ld de, SFX_READ_TEXT_2
	jmp PlaySFX

StartPickerScreen:
; Fade out, then draw everything around the panel.
	ld c, 6
	call FadeToWhite
	call ClearSprites
	call DrawPickerFrame
	jr DrawPickerTabs

DrawPickerFrame:
; Draw everything but the tabs. The starter picker uses this too.
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a

	; tab row
	hlcoord 0, 0, wAttrmap
	lb bc, 3, SCREEN_WIDTH
	ld a, PAL_PICKER_TABS
	call FillBoxWithByte
	hlcoord 0, 0
	lb de, 3, PICKER_TILE_STRIPES
.stripe_row
	ld c, SCREEN_WIDTH / 2
.stripe_loop
	ld a, e
	ld [hli], a
	xor PICKER_TILE_STRIPES ^ (PICKER_TILE_STRIPES + 1)
	ld [hli], a
	dec c
	jr nz, .stripe_loop
	ld e, a
	dec d
	jr nz, .stripe_row

	; portrait on the left, panel on the right, prompt bar below
	hlcoord 0, 3
	lb bc, 12, 7
	call ClearBox
	hlcoord 0, 15
	lb bc, 1, 7
	ld a, PICKER_TILE_PORTRAIT_EDGE
	call FillBoxWithByte
	hlcoord 0, 3, wAttrmap
	lb bc, 13, 7
	xor a
	assert PAL_PICKER_PORTRAIT == 0
	call FillBoxWithByte
	hlcoord 7, 3, wAttrmap
	lb bc, 13, 13
	ld a, PAL_PICKER_PANEL
	call FillBoxWithByte
	hlcoord 0, 16
	lb bc, 2, SCREEN_WIDTH
	call ClearBox
	hlcoord 0, 16, wAttrmap
	lb bc, 2, SCREEN_WIDTH
	ld a, PAL_PICKER_BAR
	jmp FillBoxWithByte

DrawPickerTabs:
	ld a, [wCharacterPickerScreen]
	and a ; PICKER_CHARACTERS?
	jr z, .characters

	; b = the active tab
	ld b, 0
	assert PICKER_SKIN_TONES == 1
	dec a
	jr z, .got_step
	inc b
	cp PICKER_BAG - 1
	jr nz, .got_step
	inc b
.got_step
	push bc
	ld a, b
	hlcoord 0, 0
	ld c, 6
	ld de, .SkinString
	call .DrawTab
	pop bc
	push bc
	ld a, b
	dec a
	hlcoord 6, 0
	ld c, 8
	ld de, .OutfitString
	call .DrawTab
	pop bc
	ld a, b
	sub 2
	hlcoord 14, 0
	ld c, 6
	ld de, .BagString
	jr .DrawTab

.characters
	ld a, [wCharacterPickerList]
	push af
	hlcoord 1, 0
	ld de, .BoysString
	call .DrawListTab
	pop af
	xor 1
	hlcoord 11, 0
	ld de, .GirlsString
	; fallthrough

.DrawListTab:
; The stylist only shows the active list.
	ld c, 8
	and a
	jr z, .DrawTab
	ld b, a
	ld a, [wCharacterPickerLocked]
	and a
	ret nz
	ld a, b
	; fallthrough

.DrawTab:
; Draw tab de at hl, c tiles wide, active if a = 0.
	and a
	ld a, PAL_PICKER_PANEL
	jr z, .got_pal
	ld a, PAL_PICKER_TABS
.got_pal
	ld b, 3
	push de
	push hl
	push hl
	push bc
	ld de, wAttrmap - wTilemap
	add hl, de
	call FillBoxWithByte
	pop bc
	pop hl
	call ClearBox
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop de
	rst PlaceString
	ret

.BoysString:   db "  Boys@"
.GirlsString:  db "  Girls@"
.SkinString:   db " Skin@"
.OutfitString: db " Outfit@"
.BagString:    db "  Bag@"

DrawPickerPortrait:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld [wCurPartySpecies], a
	ld a, [wPlayerGender]
	player_gender_to_trainer_class
	ld [wTrainerClass], a
	ld de, vTiles2
	farcall GetTrainerPic
	xor a
	ldh [hGraphicStartTile], a
	hlcoord 0, 5
	lb bc, 7, 7
	farcall PlaceGraphic

	; the outfit screens have the overworld sprite here instead
	ld a, [wCharacterPickerScreen]
	cp PICKER_OUTFITS
	ret nc
	hlcoord 2, 13
	ld a, '№'
	ld [hli], a
	ld a, [wCharacterPickerPos]
	inc a
	ld [hl], '0'
	cp 10
	jr c, .got_tens
	inc [hl]
	sub 10
.got_tens
	assert PICKER_LIST_LENGTH < 20
	inc hl
	add '0'
	ld [hl], a
	ret

ClearPickerPanel:
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	hlcoord 7, 3
	lb bc, 12, 13
	call ClearBox
	hlcoord 7, 15
	lb bc, 1, 13
	ld a, PICKER_TILE_PANEL_EDGE
	jmp FillBoxWithByte

ShowPickerScreen:
	call ApplyAttrAndTilemapInVBlank
	ld a, CGB_INTRO_GENDER_PALS
	call GetCGBLayout
	ld c, 6
	jmp FadePalettes

UpdatePickerScreen:
	ld a, CGB_INTRO_GENDER_PALS
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	jmp ApplyTilemapInVBlank

PlacePickerPrompt:
; Show string de in the bar at the bottom.
	push de
	hlcoord 0, 16
	lb bc, 1, SCREEN_WIDTH
	call ClearBox
	pop de
	hlcoord 1, 16
	rst PlaceString
	ret

PlacePickerName:
; Show 8-byte name a from the list at hl after the prompt.
	ld bc, 8
	rst AddNTimes
	ld d, h
	ld e, l
	hlcoord 9, 16
	rst PlaceString
	ret

LoadPickerSprite:
	farcall GetPlayerIcon
	ld c, 4
	ld hl, vTiles0
	jmp Request2bppInWRA6

PlacePlayerPickerSprite:
; below the portrait
	ld hl, wShadowOAM
	lb bc, 12 * TILE_WIDTH + 4 + OAM_Y_OFS, 2 * TILE_WIDTH + 4 + OAM_X_OFS
	ld d, 0
	; fallthrough

PlacePickerSprite:
; Place the 16x16 overworld sprite with OBJ palette d and OAM position
; y = b, x = c into the shadow OAM at hl, which is advanced past it.
	ld e, 0
.loop
	ld a, e
	and %10
	add a
	add a
	add b
	ld [hli], a ; y
	ld a, e
	and %01
	add a
	add a
	add a
	add c
	ld [hli], a ; x
	ld a, e
	ld [hli], a ; tile
	ld a, d
	ld [hli], a ; attributes
	inc e
	ld a, e
	cp 4
	jr c, .loop
	ret

MovePickerCursor:
; Move position e in a grid of d entries by the pressed buttons b.
; Returns carry if e changed.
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
	ld a, e
	and PICKER_COLUMNS - 1
	ret z
	dec e
	scf
	ret

.right
	ld a, e
	inc a
	cp d
	jr nc, .no_move
	and PICKER_COLUMNS - 1
	ret z
	inc e
	scf
	ret

.up
	ld a, e
	sub PICKER_COLUMNS
	jr c, .no_move
	ld e, a
	scf
	ret

.down
	ld a, e
	add PICKER_COLUMNS
	cp d
	jr c, .got_down
	; go to the last entry if it is in a lower row
	ld a, e
	or PICKER_COLUMNS - 1
	ld c, a
	ld a, d
	dec a
	cp c
	jr z, .no_move
	jr c, .no_move
.got_down
	ld e, a
	scf
	ret

GetPickerCell:
; hl = the top left tile of entry a on this screen
	ld c, a
	ld hl, .Layouts
	ld a, [wCharacterPickerScreen]
	add a
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	push de
	ld e, a ; row pitch
	; column
	ld a, c
	and PICKER_COLUMNS - 1
	ld b, a
	add a
	add b
	pop hl
	ld b, 0
	push bc
	ld c, a
	add hl, bc
	pop bc
	; row
	ld a, c
	rrca
	rrca
	and %111111
	ld c, e
	rst AddNTimes
	ret

.Layouts:
; first entry, row pitch
	table_width 4
	dwcoord 8, 4 ; PICKER_CHARACTERS
	dw 3 * SCREEN_WIDTH
	dwcoord 8, 6 ; PICKER_SKIN_TONES
	dw 4 * SCREEN_WIDTH
	dwcoord 8, 4 ; PICKER_OUTFITS
	dw 2 * SCREEN_WIDTH
	dwcoord 8, 4 ; PICKER_BAG
	dw 2 * SCREEN_WIDTH
	assert_table_length PICKER_CUSTOM

DrawPickerCursor:
; Draw the corners around entry a. Its surroundings must be blank.
	lb bc, 2, 2 ; height, width
	ld d, PICKER_TILE_CURSOR_BOTTOM
	ld e, a
	ld a, [wCharacterPickerScreen]
	assert PICKER_CHARACTERS == 0
	and a
	jr z, .characters
	cp PICKER_SKIN_TONES
	jr z, .got_size
	dec b
	cp PICKER_OUTFITS
	jr nz, .got_size
	ld a, e
	cp CUSTOM_OUTFIT_COLOR
	jr nz, .got_size
	hlcoord 7, 12
	ld c, 11
	jr .draw

.characters
	ld a, e
	cp PICKER_CELLS - PICKER_COLUMNS
	jr c, .got_size
	; the bottom row is against the edge of the panel
	ld d, PICKER_TILE_CURSOR_BOTTOM_EDGE
.got_size
	push bc
	push de
	ld a, e
	call GetPickerCell
	ld bc, -SCREEN_WIDTH - 1
	add hl, bc
	pop de
	pop bc

.draw
	ld a, PICKER_TILE_CURSOR_TOP
	call .PlaceRow
	dec b
	ld a, PICKER_TILE_CURSOR_SIDES_FULL
	jr z, .last_side
	ld a, PICKER_TILE_CURSOR_SIDES_UPPER
	call .PlaceSides
	ld a, PICKER_TILE_CURSOR_SIDES_LOWER
.last_side
	call .PlaceSides
	ld a, d
	; fallthrough

.PlaceRow:
; Place corner tiles a and a + 3, with a + 1 and a + 2 next to them.
	push bc
	push hl
	ld [hli], a
	inc a
	ld [hl], a
	inc a
	dec c
	ld b, 0
	add hl, bc
	ld [hli], a
	inc a
	ld [hl], a
	jr .next_row

.PlaceSides:
; Place tiles a and a + 1 on both sides.
	push bc
	push hl
	ld [hli], a
	inc a
	ld b, 0
	add hl, bc
	ld [hl], a
.next_row
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	ret
