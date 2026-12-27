; The Game Corners' prize Pokemon: a list with prices, using the starter picker
; (see engine/menus/starter_picker.asm).

DEF wPrizePickerPage EQUS "wStringBuffer4 + 3" ; after wStarterPickerTimer

DEF PRIZES_PER_PAGE EQU 3
DEF NUM_PRIZE_PAGES EQU NUM_PRIZE_MONS / PRIZES_PER_PAGE
	assert NUM_PRIZE_MONS % PRIZES_PER_PAGE == 0

DEF PRIZE_COIN_TILE EQU PRIZES_PER_PAGE * MINI_TILES ; in vTiles0, after the minis
DEF PRIZE_COIN_PAL EQU PRIZES_PER_PAGE ; OBJ palette, after the minis' own
DEF PRIZE_COIN_FIRST_OAM EQU PRIZES_PER_PAGE * 4

PrizeMonMenu:
; Show the prizes of the shop given by hScriptVar (a PRIZES_* constant).
; Return hScriptVar = 1 to NUM_PRIZE_MONS, or 0 if cancelled.
	ldh a, [hScriptVar]
	ld [wStarterPickerType], a
	xor a
	ld [wPrizePickerPage], a
	call BuildPrizePage
	call RunStarterPicker
	ldh a, [hScriptVar]
	and a
	ret z
	ld a, [wPrizePickerPage]
	assert PRIZES_PER_PAGE == 3
	ld b, a
	add a
	add b
	ld b, a
	ld a, [wStarterPickerPos]
	add b
	inc a
	ldh [hScriptVar], a
	ret

BuildPrizePage:
; Fill wExtraStarterCount/wExtraStarterItems with this page's prizes.
	call GetFirstPrize
	add (PrizeMons - ExtraStarterMons) / 2 + 1
	ld hl, wExtraStarterCount
	ld c, PRIZES_PER_PAGE
	ld [hl], c ; no-optimize *hl++|*hl-- = b|c|d|e (a is the first index)
	inc hl
.loop
	ld [hli], a
	inc a
	dec c
	jr nz, .loop
	ld [hl], -1
	ret

GetFirstPrize:
; a = the index of this page's first prize. Clobbers b.
	ld a, [wPrizePickerPage]
	ld b, a
	ld a, [wStarterPickerType]
	sub PRIZES_GOLDENROD
	assert NUM_PRIZE_PAGES == 2
	add a
	add b
	assert PRIZES_PER_PAGE == 3
	ld b, a
	add a
	add b
	ret

InitPrizePicker:
; Draw what stays the same: the page, the level, the coins, and the coin icons.
	hlcoord 12, 0
	ld c, 7
	ld de, .PageString
	ld a, TRUE ; inactive
	call DrawPickerTabs.DrawTab
	hlcoord 14, 1
	ld a, [wPrizePickerPage]
	add '1'
	ld [hl], a

	hlcoord 1, 13
	ld de, .LevelString
	rst PlaceString
	ld a, [wStarterPickerType]
	sub PRIZES_GOLDENROD
	ld e, a
	ld d, 0
	ld hl, PrizeMonLevels
	add hl, de
	ld de, wStringBuffer1 ; PrintNum can't read this bank
	ld a, [hl]
	ld [de], a
	hlcoord 4, 13
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	call PrintNum

	hlcoord 1, 16
	ld de, .CoinsString
	rst PlaceString
	hlcoord 14, 16
	ld de, wCoins
	lb bc, 2, 5
	call PrintNum

	ld de, PrizeCoinGFX
	ld hl, vTiles0 tile PRIZE_COIN_TILE
	lb bc, BANK(PrizeCoinGFX), 1
	call Request2bpp
	ld hl, .CoinPal
	ld de, wOBPals1 palette PRIZE_COIN_PAL
	ld bc, 1 palettes
	call FarCopyColorWRAM

	ld hl, wShadowOAM + PRIZE_COIN_FIRST_OAM * OBJ_SIZE
	ld de, .CoinCoords
	ld c, PRIZES_PER_PAGE + 1
.loop
	ld a, [de]
	inc de
	ld [hli], a ; y
	ld a, [de]
	inc de
	ld [hli], a ; x
	ld a, PRIZE_COIN_TILE
	ld [hli], a
	ld a, PRIZE_COIN_PAL
	ld [hli], a
	dec c
	jr nz, .loop
	ret

.PageString:  db " ◀1/2▶@"
.LevelString: db "Lv.@"
.CoinsString: db "Your coins:@"

.CoinCoords:
	db  5 * TILE_WIDTH + OAM_Y_OFS, 12 * TILE_WIDTH + OAM_X_OFS
	db  9 * TILE_WIDTH + OAM_Y_OFS, 12 * TILE_WIDTH + OAM_X_OFS
	db 13 * TILE_WIDTH + OAM_Y_OFS, 12 * TILE_WIDTH + OAM_X_OFS
	db 16 * TILE_WIDTH + OAM_Y_OFS, 13 * TILE_WIDTH + OAM_X_OFS

.CoinPal:
	RGB 31, 31, 31
	RGB 31, 31, 15
	RGB 31, 22, 02
	RGB 13, 06, 00

PrizeCoinGFX: INCBIN "gfx/new_game/prize_coin.2bpp"

DrawPrizePickerText:
; Draw the name and price of each prize, and the cursor around the chosen one.
	xor a
.loop
	push af
	call GetStarterPickerCell
	ld bc, 3
	add hl, bc
	pop af
	push af
	push hl
	call GetStarterPickerIndex
	call ExtraStarter_GetMon
	call ExtraStarter_GetName
	pop hl
	push hl
	rst PlaceString
	call GetFirstPrize
	ld c, a
	pop hl
	pop af
	push af
	push hl
	add c
	add a
	ld c, a
	ld b, 0
	ld hl, PrizeMonCosts
	add hl, bc
	ld de, wStringBuffer1 ; PrintNum can't read this bank
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	dec de
	pop hl
	ld bc, SCREEN_WIDTH + 2
	add hl, bc
	lb bc, PRINTNUM_LEFTALIGN | 2, 5
	call PrintNum
	pop af
	inc a
	cp PRIZES_PER_PAGE
	jr c, .loop

	ld a, [wStarterPickerPos]
	call GetStarterPickerCell
	ld bc, -SCREEN_WIDTH - 1
	add hl, bc
	lb bc, 2, 11
	ld d, PICKER_TILE_CURSOR_BOTTOM
	jmp DrawPickerCursor.draw

MovePrizePickerCursor:
; Return e = the new position for the pressed buttons b, and carry if it moved.
; Moving past the top or bottom of the list, or left or right, turns the page.
	ld a, [wPrizePickerPage]
	ld d, a
	ld a, [wStarterPickerPos]
	ld e, a
	bit B_PAD_UP, b
	jr nz, .up
	bit B_PAD_DOWN, b
	jr nz, .down
	bit B_PAD_LEFT, b
	jr nz, .previous_page
	bit B_PAD_RIGHT, b
	jr nz, .next_page
.no_move
	and a
	ret

.up
	dec e
	and a
	scf
	ret nz
	ld e, PRIZES_PER_PAGE - 1
.previous_page
	ld a, d
	and a
	ret z
	dec d
	jr .turn_page

.down
	inc e
	ld a, e
	cp PRIZES_PER_PAGE ; carry if it is valid
	ret c
	ld e, 0
.next_page
	ld a, d
	cp NUM_PRIZE_PAGES - 1
	jr z, .no_move
	inc d
.turn_page
	ld a, d
	ld [wPrizePickerPage], a
	ld a, e
	ld [wStarterPickerPos], a
	push de
	; hide the old page while the new one loads
	call ClearSprites
	call ClearPickerPanel
	hlcoord 0, 5
	lb bc, 7, 7
	call ClearBox
	call ApplyTilemapInVBlank
	call BuildPrizePage
	call LoadStarterPickerGFX
	call LoadStarterPickerPals
	call InitPrizePicker
	call SetDefaultBGPAndOBP
	pop de
	scf
	ret
