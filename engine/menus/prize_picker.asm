; The Game Corners' prize Pokemon: a list with prices, using the starter picker
; (see engine/menus/starter_picker.asm).

DEF PRIZE_COIN_TILE EQU NUM_PRIZE_MONS * MINI_TILES ; in vTiles0, after the minis
DEF PRIZE_COIN_PAL EQU NUM_PRIZE_MONS ; OBJ palette, after the minis' own
DEF PRIZE_COIN_FIRST_OAM EQU NUM_PRIZE_MONS * 4

PrizeMonMenu:
; Show the prizes of the shop given by hScriptVar (a PRIZES_* constant).
; Return hScriptVar = 1 to NUM_PRIZE_MONS, or 0 if cancelled.
	ldh a, [hScriptVar]
	ld [wStarterPickerType], a
	call GetFirstPrize
	add (PrizeMons - ExtraStarterMons) / 2 + 1
	ld hl, wExtraStarterCount
	ld c, NUM_PRIZE_MONS
	ld [hl], c ; no-optimize *hl++|*hl-- = b|c|d|e (a is the first index)
	inc hl
.loop
	ld [hli], a
	inc a
	dec c
	jr nz, .loop
	ld [hl], -1
	call RunStarterPicker
	ldh a, [hScriptVar]
	and a
	ret z
	ld a, [wStarterPickerPos]
	inc a
	ldh [hScriptVar], a
	ret

GetFirstPrize:
; a = the index of this shop's first prize. Clobbers b.
	ld a, [wStarterPickerType]
	sub PRIZES_GOLDENROD
	assert NUM_PRIZE_MONS == 3
	ld b, a
	add a
	add b
	ret

InitPrizePicker:
; Draw what stays the same: the level, the coins, and the coin icons.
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
	ld c, NUM_PRIZE_MONS + 1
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
	cp NUM_PRIZE_MONS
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
	ld a, [wStarterPickerPos]
	ld e, a
	bit B_PAD_UP, b
	jr nz, .up
	bit B_PAD_DOWN, b
	jr z, .no_move
	inc e
	ld a, e
	cp NUM_PRIZE_MONS ; carry if it is valid
	ret

.up
	and a
	jr z, .no_move
	dec e
	scf
	ret

.no_move
	and a
	ret
