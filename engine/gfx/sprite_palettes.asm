LoadWeatherPalNoApply:
	ld hl, wPalFlags
	set NO_DYN_PAL_APPLY_ONCE_F, [hl]
LoadWeatherPal::
	ld a, [wOverworldWeatherCooldown]
	and a
	ld a, [wCurWeather]
	jr z, .got_weather
	ld a, [wPrevWeather]
.got_weather
	assert OW_WEATHER_NONE == 0
	and a
	ret z
	; Weather replaces any previous two-color Pokémon palette in this slot.
	ld hl, wLoadedObjPalType
	res PAL_OW_WEATHER, [hl]
	dec a
	call StackJumpTable

.Jumptable:
	table_width 2
	dw .rain
	dw .snow
	dw .rain ; thunderstorm
	dw .sand
	dw .cherry
	assert_table_length NUM_OW_WEATHERS

.rain
	ld a, PAL_OW_RAIN
	jr .use_ow_weather_pal

.sand
	ld a, PAL_OW_SAND
	jr .use_ow_weather_pal

.cherry
	ld a, PAL_OW_PINK
	; fallthrough
.use_ow_weather_pal
	ld hl, wNeededMonPalLight
	ld [hl], NO_PAL_LOADED
	ld [wNeededPalIndex], a
	ld [wLoadedObjPal{d:PAL_OW_WEATHER}], a
	ld de, wOBPals1 palette PAL_OW_WEATHER
	jr CopySpritePalHandler

.snow
	; Snow uses an all-white palette, not an indexed object palette. Update
	; its identity before switching from object WRAM to palette WRAM.
	ld a, NO_PAL_LOADED
	ld [wLoadedObjPal{d:PAL_OW_WEATHER}], a
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
	ld a, NO_PAL_LOADED
	ld hl, wOBPals1 palette PAL_OW_WEATHER
if !DEF(MONOCHROME)
	assert LOW(NO_PAL_LOADED) == $ff
	ld bc, 1 palettes
	rst ByteFill
else
	ld bc, PAL_MONOCHROME_WHITE
	ld a, 4 colors
.loop
	ld [hl], c ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	dec a
	jr nz, .loop
endc
	ld a, [wPalFlags]
	and NO_DYN_PAL_APPLY
	jr nz, .skip_apply
	call ApplyWeatherPal
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.skip_apply
	pop af
	ldh [rWBK], a
	ret

CopyLeafGreenToOBPal7:
; Fly leaves should use standard green if PAL_BG_GREEN has been "swapped" to
; other colors like purple. (We can assume that if PAL_BG_GREEN is *not* swapped,
; then it's still appropriate for use as a leaf/tree color.)
	ld a, [wPaletteSwapStates]
	and a
	ld a, PAL_OW_LEAF_GREEN
	jr nz, CopySpritePalToOBPal7
	; fallthrough
CopyBGGreenToOBPal7:
; Some overworld effects (Fly leaves, Cut leaves, Cut trees, Headbutt trees)
; have hard-coded OB palette 7 in their OAM data.
	ld a, PAL_OW_COPY_BG_GREEN
	; fallthrough
CopySpritePalToOBPal7:
	ld hl, wNeededMonPalLight
	ld [hl], NO_PAL_LOADED
	ld [wNeededPalIndex], a
	ld [wLoadedObjPal7], a
	ld de, wOBPals1 palette 7
	; fallthrough
CopySpritePalHandler::
	; Non-object users of this routine always request an unmodified palette.
	xor a
	ld [wNeededObjPalGlow], a
	ld [wPrevNeededObjPalGlow], a
	push hl
	push bc
	ld a, e
	sub LOW(wOBPals1)
	rrca
	rrca
	rrca
	and %00011111
	ld c, a
	ld b, 0
	ld hl, wLoadedObjPalGlows
	add hl, bc
	ld [hl], OBJ_GLOW_NONE
	ld hl, wLoadedObjPalPrevGlows
	add hl, bc
	ld [hl], OBJ_GLOW_NONE
	pop bc
	pop hl
	; fallthrough
CopyObjectSpritePalHandler::
	; check if we are fading palettes
	ldh a, [rWBK]
	push af
	ld a, BANK(wPalFadeDelayFrames)
	ldh [rWBK], a
	ld a, [wPalFadeDelayFrames]
	and a
	jr z, .not_fading
	; we are fading, time for fancy stuff.
	; assume we already already have previous pal states saved.
	pop af
	ldh [rWBK], a
	xor a
	assert PREV_PALSTATE == 0
	ld [wPalState], a
	ld a, [wPalFlags]
	push af
	and ~NO_DYN_PAL_APPLY
	ld [wPalFlags], a
	push de
	push hl
	ld a, [wPalWhiteState]
	and a
	jr z, .copy_sprite_pal
	; fading from white
	ld hl, wOBPals2 - wOBPals1
	add hl, de
	ld d, h
	ld e, l
	call CopyWhitePal
	jr .copied_pal
.copy_sprite_pal
	call CopySpritePal
.copied_pal
	pop hl
	pop de
	ld a, [wPalFlags]
	or NO_DYN_PAL_APPLY
	ld [wPalFlags], a
	ld a, CURR_PALSTATE
	ld [wPalState], a
	call CalculateStates
	call CopySpritePal
	; An ordinary copy-BG palette sourced its active color from the matching,
	; already partially faded BG palette. Replaying the elapsed fade steps would
	; put it ahead of the BG palette it is meant to match. Fades from white still
	; need the normal catch-up path because their active palette started as white;
	; Special copy-BG palettes (WHITE and GRASS) also need it because they are
	; built from target colors.
	ld a, [wPalWhiteState]
	and a
	jr nz, .catch_up
	ld a, [wNeededPalIndex]
	cp FIRST_COPY_SPECIAL_BG_PAL
	jr nc, .catch_up
	cp FIRST_COPY_BG_PAL
	jr nc, .caught_up
.catch_up
	push de
	push bc
	ld c, 1 palettes
	ld a, e
	sub LOW(wOBPals1)
	call SimpleDivide
	ld a, b
	push hl
	farcall CatchUpObjPaletteFade
	pop hl
	pop bc
	pop de
.caught_up
	pop af
	ld [wPalFlags], a
	ret

.not_fading
	pop af
	ldh [rWBK], a
	ld a, CURR_PALSTATE
	ld [wPalState], a
	call CalculateStates
; fallthrough
CopySpritePal::
	push af
	push bc
	push hl
	push de
	ld a, [wNeededPalIndex]
	sub FIRST_COPY_BG_PAL
	jr c, .not_copy_bg

	cp PAL_OW_COPY_BG_WHITE - FIRST_COPY_BG_PAL
	jr z, .copy_white
	cp PAL_OW_COPY_BG_GRASS - FIRST_COPY_BG_PAL
	jr z, .copy_grass

.copy_bg
	; Copy-BG palettes use the corresponding buffer for the requested state.
	; wBGPals2 is the active, possibly partially faded palette; wBGPals1 is the
	; destination palette.
	push af
	ld a, [wPalState]
	assert PREV_PALSTATE == 0
	and a
	ld hl, wBGPals2
	jr z, .got_copy_bg_source
	assert HIGH(wBGPals2) == HIGH(wBGPals1)
	ld l, LOW(wBGPals1)
.got_copy_bg_source
	pop af
	ld bc, 1 palettes
	rst AddNTimes
	jr .got_pal

.copy_grass
	ld hl, wBGPals1 palette PAL_BG_GREEN
	jr .copy_special_bg
.copy_white
	ld hl, wBGPals1 palette PAL_BG_GRAY
.copy_special_bg
	pop de
	push de ; push wOBPals1 palette *
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
; color 0 = BG color 0
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hld]
	ld [de], a
	inc de
; color 1 = BG color 0
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
; color 2 = BG color 1
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
; color 3 = BG color 2
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	pop af
	ldh [rWBK], a
	jr .copied_pal

.not_copy_bg
	ld a, [wNeededPalIndex]
	call LookupOBPalette
.got_pal
	pop de
	push de ; push wOBPals1 palette *
	ld bc, 1 palettes
	call FarCopyColorWRAM
.copied_pal
	pop hl ; pop wOBPals1 palette *

	; Check if we need to copy a light color from a secondary palette (for SPRITE_MON_ICON)
	ld a, [wNeededMonPalLight]
	cp NO_PAL_LOADED
	; hl = target palette (wOBPals1 palette *)
	; a = light color OW palette index (0–15, raw PAL_OW_* value for LookupOBPalette / CopyMonIconLightColor)
	call nz, CopyMonIconLightColor

	call ApplyObjectGlowToPalette

	ld a, [wPalFlags]
	and NO_DYN_PAL_APPLY
	jr nz, .skip_apply

	push hl
	ld de, wOBPals2 - wOBPals1
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld bc, 1 palettes
	call FarCopyColorWRAM

	ld a, TRUE
	ldh [hCGBPalUpdate], a
.skip_apply
	ld a, NO_PAL_LOADED
	ld [wNeededMonPalLight], a
	pop hl
	pop bc
	pop af
	ret

CopyMonIconLightColor:
; Copy color 2 from the palette at index a into color 1 of the target palette at hl
; Input: a = light color palette index, hl = target palette pointer
	push hl
	push de
	push bc
	; Save target palette pointer in de
	ld d, h
	ld e, l
	; Look up source palette
	call LookupOBPalette
	; Get color 2 (offset 2 colors) from source
	ld bc, 2 colors
	add hl, bc
	; Target color 1 is at offset 1 colors
	inc de
	inc de
	; Copy 1 color
	ld bc, 1 colors
	call FarCopyColorWRAM
	jmp PopBCDEHL

LookupOBPalette:
; Look up a sprite palette by index, accounting for darkness/overcast/time-of-day.
; Input: a = palette index (< FIRST_COPY_BG_PAL)
; Output: hl = pointer to palette data
; Clobbers: a, bc
	cp PAL_OW_PLAYER
	jr z, LookupPlayerOBPalette
	ld c, a
	; skip darkness/overcast if USE_DAYTIME_PAL_F
	ld a, [wPalFlags]
	bit USE_DAYTIME_PAL_F, a
	jr nz, .not_overcast
	; Day/night-lit objects use their non-overcast palette for this fade endpoint.
	call GetNeededObjPalGlow
	cp OBJ_GLOW_DAY
	jr z, .not_overcast
	cp OBJ_GLOW_NITE
	jr z, .not_overcast

	; check darkness
	ld a, PALSTATE_DARKNESS
	call GetPalState
	and a
	jr z, .not_darkness
	ld a, c
	cp NUM_OW_TIME_OF_DAY_PALS
	jr nc, .not_darkness
	ld hl, DarknessOBPalette
	ld bc, 1 palettes
	rst AddNTimes
	ret

.not_darkness
	; check overcast
	ld a, PALSTATE_OVERCAST_INDEX
	call GetPalState
	and a
	jr z, .not_overcast
	ld a, c
	cp NUM_OW_TIME_OF_DAY_PALS
	jr nc, .not_overcast
	ld hl, OvercastOBPalette
	ld bc, 1 palettes
	rst AddNTimes
	jr .check_daytimes

.not_overcast
	ld a, c
	cp NUM_OW_TIME_OF_DAY_PALS
	jr c, .time_of_day_pal
	ld hl, SingleObjectPals - NUM_OW_TIME_OF_DAY_PALS palettes
	ld bc, 1 palettes
	rst AddNTimes
	ret

.time_of_day_pal
	ld hl, MapObjectPals
	ld bc, 1 palettes
	rst AddNTimes
.check_daytimes
	ld a, [wPalFlags]
	bit USE_DAYTIME_PAL_F, a
	ld a, DAY
	jr nz, .got_time
	call GetNeededObjPalGlow
	cp OBJ_GLOW_DAY
	jr z, .daytime
	cp OBJ_GLOW_NITE
	jr nz, .get_time_state
	ld a, NITE
	jr .got_time
.daytime
	ld a, DAY
	jr .got_time
.get_time_state
	ld a, PALSTATE_TIME_OF_DAY
	call GetPalState
.got_time
	maskbits NUM_DAYTIMES
	ld bc, NUM_OW_TIME_OF_DAY_PALS palettes
	rst AddNTimes
	ret

LookupPlayerOBPalette:
; PAL_OW_PLAYER is the player character's own overworld palette, with the
; skin tone and outfit color they picked, dimmed like the other palettes
; at night and in overcast weather.
; Output: hl = wPlayerOBPalBuffer (in the "GBC Video" WRAM bank)
	push de
	; hl = the character's usual palette, for the current time and weather
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlayerGender)
	ldh [rWBK], a
	ld a, [wPlayerGender]
	ld c, a
	pop af
	ldh [rWBK], a
	ld a, c
	player_gender_to_ow_pal
	call LookupOBPalette

	; b = how to dim the custom colors
	ld b, PLAYER_OBPAL_DIM_NONE
	push hl
	ld de, -DarknessOBPalette
	add hl, de
	pop hl
	jr nc, .got_dimming ; MapObjectPals
	ld b, PLAYER_OBPAL_DIM_DARKNESS
	push hl
	ld de, -OvercastOBPalette
	add hl, de
	pop hl
	jr nc, .got_dimming
	ld b, PLAYER_OBPAL_DIM_OVERCAST
.got_dimming
	ld a, b
	cp PLAYER_OBPAL_DIM_NONE
	jr nz, .not_nite
	; MapObjectPals: is this the NITE block?
	push hl
	ld de, -(MapObjectPals + NITE * NUM_OW_TIME_OF_DAY_PALS palettes)
	add hl, de
	jr nc, .not_nite_pop ; before the NITE block
	ld de, -(NUM_OW_TIME_OF_DAY_PALS palettes)
	add hl, de
	jr c, .not_nite_pop ; after the NITE block
	ld b, PLAYER_OBPAL_DIM_NITE
.not_nite_pop
	pop hl
.not_nite

	; copy the usual palette to wPlayerOBPalBuffer
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlayerOBPalBuffer)
	ldh [rWBK], a
	ld de, wPlayerOBPalBuffer
	ld c, 1 palettes
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .copy

	; replace colors 1 and 2 with the custom ones (except in darkness)
	ld a, b
	cp PLAYER_OBPAL_DIM_DARKNESS
	jr z, .done
	push bc
	call GetPlayerCustomColors
	ld a, c ; skin tone
	pop bc ; b = how to dim
	ld c, a
	jr z, .done
	push bc
	ld hl, wPlayerOBPalBuffer color 1
	call WritePlayerCustomColors
	pop bc
	; dim the colors that were replaced
	ld a, b
	cp PLAYER_OBPAL_DIM_NONE
	jr z, .done
	ld hl, wPlayerOBPalBuffer color 2
	call .DimColor
	; the skin tone: light ones get slightly darker, dark ones stay as they are
	; (and the character's own skin color was already dimmed)
	call GetPlayerCustomColors
	ld a, c
	and a
	jr z, .done
	cp FIRST_DARK_SKIN_TONE
	jr nc, .done
	ld b, PLAYER_OBPAL_DIM_SLIGHT
	ld hl, wPlayerOBPalBuffer color 1
	call .DimColor

.done
	pop af
	ldh [rWBK], a
	ld hl, wPlayerOBPalBuffer
	pop de
	ret

.DimColor:
; Dim the color at hl: at night red and green are halved and blue is 3/4,
; in overcast weather all three are 3/4, and "slight" makes all three 7/8.
; (b = PLAYER_OBPAL_DIM_*)
	push bc
	ld a, [hli]
	ld e, a
	ld d, [hl]
	; c = red
	and %11111
	ld c, a
	; e = green
	ld a, e
	and %11100000
	ld e, a
	ld a, d
	and %11
	or e
	rlca
	rlca
	rlca
	ld e, a
	; d = blue
	ld a, d
	and %1111100
	rrca
	rrca
	ld d, a
	; dim them
	ld a, b
	cp PLAYER_OBPAL_DIM_NITE
	jr z, .nite
	cp PLAYER_OBPAL_DIM_SLIGHT
	jr nz, .overcast
	ld a, c
	call .SevenEighths
	ld c, a
	ld a, e
	call .SevenEighths
	ld e, a
	ld a, d
	call .SevenEighths
	ld d, a
	jr .join
.nite
	srl c
	srl e
	jr .dim_blue
.overcast
	ld a, c
	call .ThreeQuarters
	ld c, a
	ld a, e
	call .ThreeQuarters
	ld e, a
.dim_blue
	ld a, d
	call .ThreeQuarters
	ld d, a
.join
	; hl = ((blue << 10) | (green << 5) | red)
	ld a, e
	rrca
	rrca
	rrca
	ld b, a ; green << 5, rotated
	and %11100000
	or c
	dec hl
	ld [hli], a
	ld a, b
	and %11
	ld b, a
	ld a, d
	add a
	add a
	or b
	ld [hl], a
	pop bc
	ret

.SevenEighths:
; a = a - a / 8
	push bc
	ld b, a
	srl a
	srl a
	srl a
	cpl
	inc a
	add b
	pop bc
	ret

.ThreeQuarters:
; a = a * 3 / 4
	push bc
	srl a
	ld c, a
	srl a
	add c
	pop bc
	ret

ApplyWeatherPal:
	ld hl, wOBPals1 palette PAL_OW_WEATHER
	ld de, wOBPals2 palette PAL_OW_WEATHER
	ld bc, 1 palettes
	jmp FarCopyColorWRAM

ApplyOBPals:
	ld hl, wOBPals1
	ld de, wOBPals2
	ld bc, 8 palettes
	jmp FarCopyColorWRAM

GetPalState:
; input: a = state index
; output: a = state value
	push hl
	push de
	add LOW(wPalStates)
	ld l, a
	adc HIGH(wPalStates)
	sub l
	ld h, a
	ld a, [wPalState]
	and a ; prev
	assert PREV_PALSTATE == 0
	jr z, .got_state
	ld de, PALSTATE_SIZE
	add hl, de
.got_state
	ld a, [hl]
	pop de
	pop hl
	ret

SavePrevPalStates:
	xor a
; fallthrough
CalculateStates:
; input: a = 0 (previous), 1 (current)
	push hl
	ld hl, wPrevPalStates
	and a
	jr z, .got_state
	ld hl, wCurPalStates
.got_state
	ld a, [wCurWeather]
	ld [hli], a
	push de
	call GetMapTimeOfDay
	pop de
	or ~IN_DARKNESS
	inc a
	jr nz, .not_darkness
	ld a, [wStatusFlags]
	bit 2, a ; Flash
	ld a, 1
	jr z, .got_darkness
.not_darkness
	xor a
.got_darkness
	ld [hli], a
	push hl
	push de
	farcall GetOvercastIndex
	pop de
	pop hl
	ld [hli], a
	ld a, [wTimeOfDayPal]
	ld [hl], a
	pop hl
	ret

GetNeededObjPalGlow:
; Return the glow associated with the palette endpoint being constructed.
	ld a, [wPalState]
	and a
	ld a, [wPrevNeededObjPalGlow]
	ret z
	ld a, [wNeededObjPalGlow]
	ret

ApplyObjectGlowToPalette:
; Add cool aquarium light to one dynamically loaded object palette. Campfire
; glow is handled by selecting the daytime source palette in LookupOBPalette.
	call GetNeededObjPalGlow
	and a ; OBJ_GLOW_NONE?
	ret z
	cp NUM_OBJ_GLOW_TYPES + 1 ; no adjustments?
	ret nc

	ld d, a

	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a

	push hl
	dec d
	ld a, d
	add d
	add d
	add LOW(PaletteGlowAdjustments)
	ld l, a
	adc HIGH(PaletteGlowAdjustments)
	sub l
	ld h, a
	ld de, wPalGlowAdjustments
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	pop hl

	push hl
rept PAL_COLORS - 1 ; leave black color 3 unchanged
	call .apply_to_color
endr
	pop hl

	pop af
	ldh [rWBK], a
	ret

.apply_to_color
; Input: hl = pointer to current little-endian CGB color.
; Output: hl = pointer to next CGB color, after adjusting the current one.

	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a

	ld a, e
	and COLOR_RED
	ld b, a
	ld a, [wPalGlowRedAdjustment]
	add b
	cp COLOR_CH_MAX + 1
	jr c, .red_ok
	ld a, COLOR_CH_MAX
.red_ok
	ld b, a

	ld a, e
rept 8 - B_COLOR_GREEN
	rlca
endr
	and (1 << (8 - B_COLOR_GREEN)) - 1
	ld c, a
	ld a, d
	and COLOR_GREEN_HIGH
rept COLOR_CH_WIDTH - 2
	add a
endr
	or c
	ld c, a
	ld a, [wPalGlowGreenAdjustment]
	add c
	cp COLOR_CH_MAX + 1
	jr c, .green_ok
	ld a, COLOR_CH_MAX
.green_ok
	ld c, a

	ld a, d
rept B_COLOR_BLUE - 8
	rrca
endr
	and COLOR_CH_MAX
	ld d, a
	ld a, [wPalGlowBlueAdjustment]
	add d
	cp COLOR_CH_MAX + 1
	jr c, .blue_ok
	ld a, COLOR_CH_MAX
.blue_ok
rept B_COLOR_BLUE - 8
	add a
endr
	and COLOR_BLUE
	ld d, a

	ld a, c
	and (1 << (COLOR_CH_WIDTH - 2)) - 1
rept 8 - B_COLOR_GREEN
	rrca
endr
	and COLOR_GREEN_LOW
	ld e, a
	ld a, c
rept COLOR_CH_WIDTH - 2
	rrca
endr
	and COLOR_GREEN_HIGH
	or d
	ld d, a
	ld a, b
	or e
	ld e, a

	dec hl
	ld a, d
	ld [hld], a
	ld a, e
	ld [hli], a
	inc hl
	ret

CopyWhitePal:
; target palette in de
	push hl
	push bc
	ld h, d
	ld l, e
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
	; we are not loading an official palette,
	; so this tells dynamic pals to not associate this
	; palette with a sprite.
if !DEF(MONOCHROME)
	ld a, $ff
	ld bc, 1 palettes
	rst ByteFill
else
	ld bc, PAL_MONOCHROME_WHITE
	ld a, 4 colors
.loop
	ld [hl], c ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	dec a
	jr nz, .loop
endc
	pop af
	ldh [rWBK], a
	pop bc
	pop hl
	ret

MapObjectPals:
	table_width 1 palettes
INCLUDE "gfx/overworld/npc_sprites.pal"
	assert_table_length NUM_OW_TIME_OF_DAY_PALS * NUM_DAYTIMES ; morn, day, nite, eve

SingleObjectPals:
	table_width 1 palettes
INCLUDE "gfx/overworld/npc_single_object.pal"
	assert_table_length NUM_OW_INDIVIDUAL_PALS

DarknessOBPalette:
	table_width 1 palettes
INCLUDE "gfx/overworld/npc_sprites_darkness.pal"
	assert_table_length NUM_OW_TIME_OF_DAY_PALS + NUM_OW_INDIVIDUAL_PALS

OvercastOBPalette:
	table_width 1 palettes
INCLUDE "gfx/overworld/npc_sprites_overcast.pal"
	assert_table_length NUM_OW_TIME_OF_DAY_PALS * NUM_DAYTIMES

INCLUDE "data/collision/glow_adjustments.asm"
