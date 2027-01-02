SkinTonePalettes::
; Pokémon Prism's skin tones (see wPlayerSkinTone)
	table_width 2
	RGB 31, 21, 09
	RGB 31, 27, 17
	RGB 30, 24, 15
	RGB 28, 21, 13
	RGB 24, 16, 08
	RGB 17, 10, 04
	RGB 10, 06, 03
	assert_table_length NUM_SKIN_TONES

GetPlayerCustomColors::
; Output: c = [wPlayerSkinTone], de = [wPlayerOutfitColor];
; nz if the player has a custom skin tone or outfit color
	ldh a, [rWBK]
	push af
	ld a, BANK(wPlayerSkinTone)
	ldh [rWBK], a
	ld a, [wPlayerSkinTone]
	ld c, a
	ld a, [wPlayerOutfitColor]
	ld e, a
	ld a, [wPlayerOutfitColor + 1]
	ld d, a
	pop af
	ldh [rWBK], a
	ld a, c
	and a
	ret nz
	bit OUTFIT_COLOR_SET_F, d
	ret

WritePlayerCustomColors::
; Replace the two colors at hl (skin, then outfit) with skin tone c and
; outfit color de, as GetPlayerCustomColors returns them. hl must be in the
; current WRAM bank.
	ld a, c
	and a
	jr z, .no_skin
	push de
	push hl
	dec a
	add a
	add LOW(SkinTonePalettes)
	ld l, a
	adc HIGH(SkinTonePalettes)
	sub l
	ld h, a
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	ld a, e
	ld [hli], a
	ld a, d
	ld [hld], a
	pop de
.no_skin
	inc hl
	inc hl
	bit OUTFIT_COLOR_SET_F, d
	ret z
	ld a, e
	ld [hli], a
	ld a, d
	and ~(1 << OUTFIT_COLOR_SET_F)
	ld [hl], a
	ret

GetFlowerColorByDVs::
; Return in a the flower color (0 to NUM_FLOWER_COLORS - 1, 0 is the default)
; of a Flabébé, Floette, or Florges with HP and Atk DVs a.
; There used to be a sixth color at index 4. Only the DVs that gave it pick
; again, from the other five, so that the rest keep their color.
	cpl ; perfect DVs keep the default color
	push bc
	ld b, a
.modulo6
	sub NUM_FLOWER_COLORS + 1
	jr nc, .modulo6
	add NUM_FLOWER_COLORS + 1
	cp NUM_FLOWER_COLORS - 1
	jr c, .done
	dec a ; 5 is now 4
	cp NUM_FLOWER_COLORS - 1
	jr z, .done
	ld a, b
.modulo5
	sub NUM_FLOWER_COLORS
	jr nc, .modulo5
	add NUM_FLOWER_COLORS
.done
	pop bc
	ret
