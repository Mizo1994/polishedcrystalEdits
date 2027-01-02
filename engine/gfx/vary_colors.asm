CopyDVsToColorVaryDVs:
; e = HPAtkDV
	ld a, [hli]
	ld e, a
; d = DefSpeDV
	ld a, [hli]
	ld d, a
; c = SatSdfDV
	push bc
	ld a, [hli]
	ld c, a
; b = Shiny
	ld a, [hl]
	ld b, a

	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a

	ld hl, wColorVaryDVs
; wColorVaryDVs = HPAtkDV
	ld a, e
	ld [hli], a
; wColorVaryDVs+1 = DefSpeDV
	ld a, d
	ld [hli], a
; wColorVaryDVs+2 = SatSdfDV
	ld a, c
	ld [hli], a
	inc hl
	inc hl
	assert wColorVaryDVs + 5 == wColorVaryShiny
; wColorVaryShiny = Shiny
	ld a, b
	ld [hld], a
	pop af
	ld d, a
	pop bc
	assert wColorVaryShiny - 1 == wColorVaryForm
; wColorVaryForm = Form
	ld a, b
	ld [hld], a
	assert wColorVaryForm - 1 == wColorVarySpecies
; wColorVarySpecies = Species
	ld [hl], c

	ld a, d
	ldh [rWBK], a
	ret

GetColorChannelVariedByDV:
; d = color, e = DV
; a <- d + (e & %11) - (e & %1100 >> 2), ±5 if not in [0, 31]
	ld a, e
	cp %0010 ; override a +2
	jr z, .plus4
	cp %1000 ; override a -2
	jr z, .minus4
	and %11
	add d
	srl e
	srl e
	sub e
.floor
	jr c, .up
.ceil
	cp 32
	ret c
	sub 5
	ret

.up
	add 5
	ret

.plus4
	ld a, d
	add 4
	jr .ceil

.minus4
	ld a, d
	sub 4
	jr .floor

VaryRedByDV:
;;; e = DV
;;; [hl+0] = gggr:rrrr
;;; [hl+1] = 0bbb:bbgg
; store red in d
	ld a, [hl]
	and %00011111
	ld d, a
; vary d according to e
	call GetColorChannelVariedByDV
; store a back in red
	ld d, a
	ld a, [hl]
	and %11100000
	or d
	ld [hl], a
	ret

VaryGreenByDV:
;;; e = DV
;;; [hl+0] = gggr:rrrr
;;; [hl+1] = 0bbb:bbgg
; store green in d
	ld a, [hli]
	and %11100000
	srl a
	swap a
	ld d, a ; d = 00000ggg
	ld a, [hld]
	and %00000011
	swap a
	srl a
	or d
	ld d, a
; vary d according to e
	call GetColorChannelVariedByDV
; store a back in green
	add a
	swap a
	ld d, a
	and %11100000
	ld e, a
	ld a, d
	and %00000011
	ld d, a
	ld a, [hl]
	and %00011111
	or e
	ld [hli], a
	ld a, [hl]
	and %11111100
	or d
	ld [hld], a
	ret

VaryBlueByDV:
;;; e = DV
;;; [hl+0] = gggr:rrrr
;;; [hl+1] = 0bbb:bbgg
; store blue in d
	inc hl
	ld a, [hl]
	and %01111100
	srl a
	srl a
	ld d, a
; vary d according to e
	call GetColorChannelVariedByDV
; store a back in blue
	ld d, a
	sla d
	sla d
	ld a, [hl]
	and %10000011
	or d
	ld [hld], a
	ret

VaryBGPal0ByTempMonDVs:
	ld hl, wBGPals1 palette 0 + 2
	jr VaryBGPalByTempMonDVs
VaryBGPal1ByTempMonDVs:
	ld hl, wBGPals1 palette 1 + 2
VaryBGPalByTempMonDVs:
	push hl
	ld hl, wTempMonDVs
	ld a, [wTempMonSpecies]
	ld c, a
	ld a, [wTempMonForm]
	ld b, a
	call CopyDVsToColorVaryDVs
	pop hl
VaryColorsByDVs::
; hl = colors
; [hl+0] = gggr:rrrr
; [hl+1] = 0bbb:bbgg
; [hl+2] = GGGR:RRRR
; [hl+3] = 0BBB:BBGG
; returns with hl += 4

; DVs in wColorVaryDVs
; [bc+0] = hhhh:aaaa
; [bc+1] = dddd:ssss
; [bc+2] = pppp:qqqq

; [wColorVarySpecies] = species
; [wColorVaryForm] = form
; [wColorVaryShiny] = shiny

if !DEF(MONOCHROME) && !DEF(NOIR)
	ld a, [wInitialOptions]
	bit COLOR_VARY_OPT, a
	jr nz, .continue
endc
	inc hl
	inc hl
	inc hl
	inc hl
	ret

.continue
	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a

	ld bc, wColorVaryDVs

	ld a, [wColorVaryForm]
	and EXTSPECIES_MASK
	ld a, [wColorVarySpecies]
	jr nz, .extspecies
	assert HIGH(SMEARGLE) << MON_EXTSPECIES_F == 0
	cp LOW(SMEARGLE)
	jr z, .Smeargle
	jr .VaryColors

.extspecies
if !DEF(MONOCHROME) && !DEF(NOIR)
	; Vivillon, Flabébé, Floette, and Florges have several base colors,
	; which then get varied like any other mon's
	assert HIGH(VIVILLON) << MON_EXTSPECIES_F == EXTSPECIES_MASK
	assert VIVILLON + 1 == FLABEBE && FLABEBE + 1 == FLOETTE && FLOETTE + 1 == FLORGES
	assert HIGH(ZIGZAGOON) << MON_EXTSPECIES_F == EXTSPECIES_MASK
	assert ZIGZAGOON + 1 == LINOONE && LINOONE + 1 == OBSTAGOON
	assert HIGH(EMOLGA) << MON_EXTSPECIES_F == EXTSPECIES_MASK
	; Emolga, Zigzagoon, Linoone and Obstagoon stay gray, since varying their
	; colors would tint them (their shiny colors do vary)
	cp LOW(EMOLGA)
	jr z, .gray
	sub LOW(ZIGZAGOON)
	cp OBSTAGOON - ZIGZAGOON + 1
	jr nc, .not_gray
.gray
	ld a, [wColorVaryShiny]
	and SHINY_MASK
	jr nz, .VaryColors
	inc hl
	inc hl
	inc hl
	inc hl
	pop af
	ldh [rWBK], a
	ret

.not_gray
	add LOW(ZIGZAGOON) - LOW(VIVILLON)
	cp FLORGES - VIVILLON + 1
	call c, SetWingOrFlowerColorByDVs
endc

.VaryColors:
;;; LiteRed ~ HPDV, aka, rrrrr ~ hhhh
; store HPDV in e
	ld a, [bc]
	swap a
	and %1111
	ld e, a
; vary LiteRed by e
	call VaryRedByDV

;;; LiteGrn ~ AtkDV, aka, ggggg ~ aaaa
; store AtkDV in e
	ld a, [bc]
	and %1111
	ld e, a
; vary LiteGrn by e
	call VaryGreenByDV

;;; advance from HP/Atk DV to Def/Spe DV
	inc bc

;;; LiteBlu ~ DefDV, aka, bbbbb ~ dddd
; store DefDV in e
	ld a, [bc]
	swap a
	and %1111
	ld e, a
; vary LiteBlu by e
	call VaryBlueByDV

;;; advance from Lite color to Dark color
	inc hl
	inc hl

.Finish:
;;; DarkRed ~ SpeDV, aka, RRRRR ~ ssss
; store SpeDV in e
	ld a, [bc]
	and %1111
	ld e, a
; vary DarkRed by e
	call VaryRedByDV

;;; move from Def/Spe DV to SAt/SDf DV
	inc bc

;;; DarkGrn ~ SAtDV, aka, GGGGG ~ pppp
; store SAtDV in e
	ld a, [bc]
	swap a
	and %1111
	ld e, a
; vary DarkGrn by e
	call VaryGreenByDV

;;; DarkBlu ~ SDfDV, aka, BBBBB ~ qqqq
; store SDfDV in e
	ld a, [bc]
	and %1111
	ld e, a
; vary DarkBlu by e
	call VaryBlueByDV

;;; advance past Dark color
	inc hl
	inc hl

	pop af
	ldh [rWBK], a
	ret

; TODO: vary paint color with unused DV bits
; * DarkRed' = DarkRed + (HPDV & %0100 >> 2) - (HPDV & %1000 >> 3)
; * DarkGrn' = DarkGrn + (AtkDV & %0100 >> 2) - (AtkDV & %1000 >> 3)
; * DarkBlu' = DarkBlu + (DefDV & %0100 >> 2) - (DefDV & %1000 >> 3)
.Smeargle:
; a = (AtkDV & %11) << 2 | (DefDV & %11)
	ld a, [bc]
	and %11
	add a
	add a
	ld d, a
	inc bc
	ld a, [bc]
	swap a
	and %11
	or d
; d, e = base paint color
	ld e, a
	ld d, 0
	push hl
	ld hl, .SmearglePals
	ld a, [wColorVaryShiny]
	and SHINY_MASK
	jr z, .not_shiny
	ld hl, .SmeargleShinyPals
.not_shiny
	add hl, de
	add hl, de
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld e, a
	pop hl
;;; DarkRGB = base paint color
	inc hl
	inc hl
	inc hl
	ld a, e
	ld [hld], a
	ld a, d
	ld [hl], a
;;; LiteRGB ~ Spe,SAt,SDfDVs
	jr .Finish

; red and blue channels: no 0 or 31
; green channel: no 0, 7, 8, 15, 16, 23, 24, or 31
; need to be able to add or subtract 1 without overflow/underflow

.SmearglePals:
INCLUDE "gfx/pokemon/smeargle.pal"

.SmeargleShinyPals: ; TODO
INCLUDE "gfx/pokemon/smeargle_shiny.pal"

if !DEF(MONOCHROME) && !DEF(NOIR)
SetWingOrFlowerColorByDVs:
; Replace the wing or flower color of the palette at hl with one of
; NUM_WING_COLORS or NUM_FLOWER_COLORS, picked by the HP and Atk DVs at bc.
; Evolving keeps the DVs, so it also keeps the flower's color.
; a = species - VIVILLON
; Preserves hl and bc.
	push hl
	ld de, FlowerColors
	and a
	jr z, .vivillon
	dec a
	jr z, .dark_color ; Flabébé
	dec a
	jr nz, .check_mini ; Florges
	; the Eternal Flower only has one color
	ld a, [wColorVaryForm]
	and FORM_MASK
	cp FLOETTE_ETERNAL_FORM
	jr z, .done
	jr .check_mini

.vivillon
	ld de, VivillonWingColors
	ld a, [wColorVaryShiny]
	and SHINY_MASK
	jr z, .check_mini
	ld de, VivillonShinyWingColors

.check_mini
	; The wings or flower are the light color in pics (except Flabébé's),
	; but the dark color in minis, which all have the same low byte in their
	; light color (see VivillonMiniPalettes).
	ld a, [hl]
	cp WING_FLOWER_MINI_LIGHT_COLOR_LOW
	jr nz, .got_color
.dark_color
	inc hl
	inc hl
.got_color
	ld a, e
	cp LOW(FlowerColors)
	ld a, [bc]
	jr nz, .wings
	call GetFlowerColorByDVs
	jr .got_index
.wings
	; a = ~(HP and Atk DVs) % NUM_WING_COLORS
	cpl ; perfect DVs keep the default color
.modulo
	sub NUM_WING_COLORS
	jr nc, .modulo
	add NUM_WING_COLORS
.got_index
	and a
	jr z, .done ; 0 is the default color, from the mon's own palette
	dec a
	add a
	add e
	ld e, a
	adc d
	sub e
	ld d, a
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hl], a
.done
	pop hl
	ret

FlowerColors:
	table_width COLOR_SIZE
INCLUDE "gfx/pokemon/flabebe/flowers.pal"
	assert_table_length NUM_FLOWER_COLORS - 1
	assert LOW(FlowerColors) != LOW(VivillonWingColors)
	assert LOW(FlowerColors) != LOW(VivillonShinyWingColors)

VivillonWingColors:
	table_width COLOR_SIZE
INCLUDE "gfx/pokemon/vivillon/wings.pal"
	assert_table_length NUM_WING_COLORS - 1

VivillonShinyWingColors:
	table_width COLOR_SIZE
INCLUDE "gfx/pokemon/vivillon/wings_shiny.pal"
	assert_table_length NUM_WING_COLORS - 1
endc
