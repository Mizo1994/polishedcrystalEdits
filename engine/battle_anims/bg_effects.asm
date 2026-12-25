	const_def
	const BGSQUARE_SIX
	const BGSQUARE_FOUR
	const BGSQUARE_TWO
	const BGSQUARE_SEVEN
	const BGSQUARE_FIVE
	const BGSQUARE_THREE

DEF GREEN_OVERLAY_STRENGTH EQU 8 ; in 32nds
DEF GREEN_OVERLAY_SPEED EQU 2 ; frames per step, must be a power of 2
DEF NIGHT_OVERLAY_STRENGTH EQU 24 ; in 32nds, one step per frame
; "battle turn" arguments
DEF NIGHT_OVERLAY_LIT_TARGET EQU 1
DEF NIGHT_OVERLAY_LIT_USER   EQU 2
; added to one of the above to change the color, which is blue without them
DEF NIGHT_OVERLAY_KEEP_RED_F   EQU 5 ; dim red by half as much
DEF NIGHT_OVERLAY_KEEP_GREEN_F EQU 6 ; dim green by half as much
DEF NIGHT_OVERLAY_DIM_BLUE_F   EQU 7 ; dim blue by twice as much
DEF NIGHT_OVERLAY_COLOR_MASK   EQU %11100000
DEF DUSK_OVERLAY_COLOR EQU 1 << NIGHT_OVERLAY_DIM_BLUE_F ; dark gray
DEF HEAT_OVERLAY_STRENGTH EQU 11 ; in 32nds, one step per frame
DEF BLUE_FLASHES_STRENGTH EQU 16 ; in 32nds, at the brightest point of each flash

; BG effects for use in battle animations.

ExecuteBGEffects:
	ld hl, wActiveBGEffects
	ld e, 5
.loop
	ld a, [hl]
	and a
	jr z, .next
	ld c, l
	ld b, h
	push hl
	push de
	call DoBattleBGEffectFunction
	pop de
	pop hl
.next
	ld bc, 4
	add hl, bc
	dec e
	jr nz, .loop
	ret

QueueBGEffect:
	ld hl, wActiveBGEffects
	ld e, 5
.loop
	ld a, [hl]
	and a
	jr z, .load
	ld bc, 4
	add hl, bc
	dec e
	jr nz, .loop
	scf
	ret

.load
	ld c, l
	ld b, h
	ld hl, BG_EFFECT_STRUCT_FUNCTION
	add hl, bc
	ld a, [wBattleAnimTemp0]
	ld [hli], a
	ld a, [wBattleAnimTemp1]
	ld [hli], a
	ld a, [wBattleAnimTemp2]
	ld [hli], a
	ld a, [wBattleAnimTemp3]
	ld [hl], a
	ret

BattleBGEffect_End:
EndBattleBGEffect:
	ld hl, BG_EFFECT_STRUCT_FUNCTION
	add hl, bc
	ld [hl], 0
	ret

DoBattleBGEffectFunction:
	ld hl, BG_EFFECT_STRUCT_FUNCTION
	add hl, bc
	ld a, [hl]
	call StackJumpTable

.BattleBGEffects:
	dw BattleBGEffect_End
	dw BattleBGEffect_FlashInverted
	dw BattleBGEffect_FlashWhite
	dw BattleBGEffect_WhiteHues
	dw BattleBGEffect_BlackHues
	dw BattleBGEffect_AlternateHues
	dw BattleBGEffect_CycleOBPalsGrayAndYellow
	dw BattleBGEffect_CycleMidOBPalsGrayAndYellow
	dw BattleBGEffect_CycleOBPalsGrayAndYellowFullShift
	dw BattleBGEffect_CycleBGPals_Inverted
	dw BattleBGEffect_HideMon
	dw BattleBGEffect_ShowMon
	dw BattleBGEffect_EnterMon
	dw BattleBGEffect_ReturnMon
	dw BattleBGEffect_Surf
	dw BattleBGEffect_Whirlpool
	dw BattleBGEffect_Teleport
	dw BattleBGEffect_NightShade
	dw BattleBGEffect_BattlerObj_1Row
	dw BattleBGEffect_BattlerObj_2Row
	dw BattleBGEffect_DoubleTeam
	dw BattleBGEffect_AcidArmor
	dw BattleBGEffect_RapidFlash
	dw BattleBGEffect_FadeMonToLight
	dw BattleBGEffect_FadeMonToBlack
	dw BattleBGEffect_FadeMonToLightRepeating
	dw BattleBGEffect_FadeMonToBlackRepeating
	dw BattleBGEffect_CycleMonLightDarkRepeating
	dw BattleBGEffect_FlashMonRepeating
	dw BattleBGEffect_FadeMonsToBlackRepeating
	dw BattleBGEffect_FadeMonToWhiteWaitFadeBack
	dw BattleBGEffect_FadeMonFromWhite
	dw BattleBGEffect_ShakeScreenX
	dw BattleBGEffect_ShakeScreenY
	dw BattleBGEffect_Withdraw
	dw BattleBGEffect_BounceDown
	dw BattleBGEffect_Dig
	dw BattleBGEffect_Tackle
	dw BattleBGEffect_BodySlam
	dw BattleBGEffect_WobbleMon
	dw BattleBGEffect_RemoveMon
	dw BattleBGEffect_WaveDeformMon
	dw BattleBGEffect_Psychic
	dw BattleBGEffect_BetaSendOutMon1
	dw BattleBGEffect_BetaSendOutMon2
	dw BattleBGEffect_Flail
	dw BattleBGEffect_BetaPursuit
	dw BattleBGEffect_Rollout
	dw BattleBGEffect_VitalThrow
	dw BattleBGEffect_StartWater
	dw BattleBGEffect_Water
	dw BattleAnim_ResetLCDStatCustom ; EndWater
	dw BattleBGEffect_VibrateMon
	dw BattleBGEffect_WobblePlayer
	dw BattleBGEffect_WobbleScreen
	dw BattleBGEffect_ShakeMonX
	dw BattleBGEffect_ShakeMonY
	dw BattleBGEffect_SquashMon
	dw BattleBGEffect_GreenOverlay
	dw BattleBGEffect_NightOverlay
	dw BattleBGEffect_HeatOverlay
	dw BattleBGEffect_FloatMon
	dw BattleBGEffect_BreakNeck
	dw BattleBGEffect_BlueFlashes
	dw BattleBGEffect_Dance
	dw BattleBGEffect_DuskOverlay
	dw BattleBGEffect_SpinMon

BattleBGEffects_AnonJumptable:
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	jmp OffsetStackJumpTable

BattleBGEffects_IncrementJumptable:
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	inc [hl]
	ret

BattleBGEffect_FlashInverted_Data:
	dc 3, 2, 1, 0
	dc 0, 1, 2, 3 ; loop invert

BattleBGEffect_FlashWhite_Data:
	dc 3, 2, 1, 0
	dc 0, 0, 0, 0

BattleBGEffect_FlashInverted:
	ld de, BattleBGEffect_FlashInverted_Data
	jr BattleBGEffect_FlashContinue

BattleBGEffect_FlashWhite:
	ld de, BattleBGEffect_FlashWhite_Data
	; fallthrough

BattleBGEffect_FlashContinue:
; current timer, flash duration, number of flashes
	ld a, $1
	ld [wBattleAnimTemp0], a
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld a, [hl]
	and a
	jr z, .init
	dec [hl]
	ret

.init
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld [hl], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jmp z, EndBattleBGEffect

	dec a
	ld [hl], a
	and 1
	ld l, a
	ld h, 0
	add hl, de
	ld a, [hl]
	ld [wBGP], a
	ret

BattleBGEffect_WhiteHues:
	ld de, .Pals
	call BattleBGEffect_GetNthDMGPal
	jr c, .quit
	ld [wBGP], a
	ret

.quit
	jmp EndBattleBGEffect

.Pals:
	dc 3, 2, 1, 0
	dc 3, 2, 0, 0
	dc 3, 1, 0, 0
	db -1

BattleBGEffect_BlackHues:
	ld de, .Pals
	call BattleBGEffect_GetNthDMGPal
	jr c, .quit
	ld [wBGP], a
	ret

.quit
	jmp EndBattleBGEffect

.Pals:
	dc 3, 2, 1, 0
	dc 3, 3, 1, 0
	dc 3, 3, 2, 0
	db -1

BattleBGEffect_AlternateHues:
	ld de, .Pals
	call BattleBGEffect_GetNthDMGPal
	jr c, .quit
	ld [wBGP], a
	ld [wOBP1], a
	ret

.quit
	jmp EndBattleBGEffect

.Pals:
	dc 3, 2, 1, 0
	dc 3, 3, 2, 0
	dc 3, 3, 3, 0
	dc 3, 3, 2, 0
	dc 3, 2, 1, 0
	dc 2, 1, 0, 0
	dc 1, 0, 0, 0
	dc 2, 1, 0, 0
	db -2

BattleBGEffect_CycleOBPalsGrayAndYellow:
	ld de, .PalsCGB
	call BattleBGEffect_GetNthDMGPal
	ld [wOBP0], a
	ret

.PalsCGB:
	dc 3, 2, 1, 0
	dc 2, 1, 0, 0
	db -2

BattleBGEffect_CycleOBPalsGrayAndYellowFullShift:
	ld de, .PalsCGB
	call BattleBGEffect_GetNthDMGPal
	ld [wOBP0], a
	ret

.PalsCGB:
	dc 3, 2, 1, 0
	dc 2, 1, 0, 3
	dc 1, 0, 3, 2
	dc 0, 3, 2, 1
	db -2

BattleBGEffect_CycleMidOBPalsGrayAndYellow:
	ld de, .PalsCGB
	call BattleBGEffect_GetNthDMGPal
	ld [wOBP0], a
	ret

.PalsCGB:
	dc 3, 2, 1, 0
	dc 3, 1, 2, 0
	db -2

BattleBGEffect_CycleBGPals_Inverted:
	ld de, .Pals
	call BattleBGEffect_GetNthDMGPal
	ld [wBGP], a
	ret

.Pals:
	dc 0, 1, 2, 3
	dc 1, 2, 0, 3
	dc 2, 0, 1, 3
	db -2

BattleBGEffect_HideMon:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw .four

.zero
	call BattleBGEffects_IncrementJumptable
	push bc
	call BGEffect_CheckBattleTurn
	jr nz, .player_side
	hlcoord 12, 0
	lb bc, 7, 7
	jr .got_pointer

.player_side
	hlcoord 2, 6
	lb bc, 6, 6
.got_pointer
	call ClearBox
	pop bc
	xor a
	ldh [hBGMapHalf], a
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ret

.four
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	jmp EndBattleBGEffect

BattleBGEffect_ShowMon:
	call BGEffect_CheckMonVisible
	jmp nz, EndBattleBGEffect

	call BGEffect_CheckBattleTurn
	jr nz, .player_side
	ld de, .EnemyData
	jr .got_pointer

.player_side
	ld de, .PlayerData
.got_pointer
	ld a, e
	ld [wBattleAnimTemp1], a
	ld a, d
	ld [wBattleAnimTemp2], a
	jmp BattleBGEffect_RunPicResizeScript

.PlayerData:
	db  0, $31, 0
	db -1
.EnemyData:
	db  3, $00, 3
	db -1

BattleBGEffect_BattlerObj_1Row:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw .five

.zero
	call BGEffect_CheckMonVisible
	jr z, .not_flying_digging
	ld hl, wLastAnimObjectIndex
	inc [hl]
	jmp EndBattleBGEffect

.not_flying_digging
	call BattleBGEffects_IncrementJumptable
	push bc
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn
	ld a, ANIM_OBJ_ENEMYFEET_1ROW
	assert !HIGH(ANIM_OBJ_ENEMYFEET_1ROW)
	ld [wBattleAnimTemp0], a
	ld a, 16 * 8 + 4
	jr .okay

.player_turn
	ld a, ANIM_OBJ_PLAYERHEAD_1ROW
	assert !HIGH(ANIM_OBJ_PLAYERHEAD_1ROW)
	ld [wBattleAnimTemp0], a
	ld a, 6 * 8
.okay
	ld [wBattleAnimTemp1], a
	ld a, 8 * 8
	ld [wBattleAnimTemp2], a
	xor a
	ld [wBattleAnimTemp3], a
	call _QueueBattleAnimation
	pop bc
	ret

.one
	call BattleBGEffects_IncrementJumptable
	push bc
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn_2
	hlcoord 12, 6
	lb bc, 1, 7
	jr .okay2

.player_turn_2
	hlcoord 2, 6
	lb bc, 1, 6
.okay2
	call ClearBox
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	pop bc
	ret

.five
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	jmp EndBattleBGEffect

BattleBGEffect_BattlerObj_2Row:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw .five

.zero
	call BGEffect_CheckMonVisible
	jr z, .not_flying_digging
	ld hl, wLastAnimObjectIndex
	inc [hl]
	jmp EndBattleBGEffect

.not_flying_digging
	call BattleBGEffects_IncrementJumptable
	push bc
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn
	ld a, ANIM_OBJ_ENEMYFEET_2ROW
	assert !HIGH(ANIM_OBJ_ENEMYFEET_2ROW)
	ld [wBattleAnimTemp0], a
	ld a, 16 * 8 + 4
	jr .okay

.player_turn
	ld a, ANIM_OBJ_PLAYERHEAD_2ROW
	assert !HIGH(ANIM_OBJ_PLAYERHEAD_2ROW)
	ld [wBattleAnimTemp0], a
	ld a, 6 * 8
.okay
	ld [wBattleAnimTemp1], a
	ld a, 8 * 8
	ld [wBattleAnimTemp2], a
	xor a
	ld [wBattleAnimTemp3], a
	call _QueueBattleAnimation
	pop bc
	ret

.one
	call BattleBGEffects_IncrementJumptable
	push bc
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn_2
	hlcoord 12, 5
	lb bc, 2, 7
	jr .okay2

.player_turn_2
	hlcoord 2, 6
	lb bc, 2, 6
.okay2
	call ClearBox
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	pop bc
	ret

.five
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	jmp EndBattleBGEffect

_QueueBattleAnimation:
	ld d, 0 ; playerhead+enemyfeet stuff is $0xx
	farjp QueueBattleAnimation

BattleBGEffect_RemoveMon:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw .four

.zero
	call BattleBGEffects_IncrementJumptable
	call BGEffect_CheckBattleTurn
	ld [hl], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and a
	ld a, $9
	jr nz, .okay
	dec a ; ld a, $8
.okay
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], a
	ret

.one
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and a
	jr z, .user
	hlcoord 0, 6
	lb de, 8, 6
.row1
	push de
	push hl
.col1
	inc hl
	ld a, [hld]
	ld [hli], a
	dec d
	jr nz, .col1
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop de
	dec e
	jr nz, .row1
	jr .okay2

.user
	hlcoord 19, 0
	lb de, 8, 7
.row2
	push de
	push hl
.col2
	dec hl
	ld a, [hli]
	ld [hld], a
	dec d
	jr nz, .col2
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop de
	dec e
	jr nz, .row2
.okay2
	xor a
	ldh [hBGMapHalf], a
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	call BattleBGEffects_IncrementJumptable
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	dec [hl]
	ret

.four
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr z, .done
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld [hl], $1
	ret

.done
	jmp EndBattleBGEffect

BattleBGEffect_EnterMon_PlayerData:
	db  2, $31, 2
	db  1, $31, 1
	db  0, $31, 0
	db -1

BattleBGEffect_EnterMon_EnemyData:
	db  5, $00, 5
	db  4, $00, 4
	db  3, $00, 3
	db -1

BattleBGEffect_ReturnMon_PlayerData:
	db  0, $31, 0
	db -2, $66, 0
	db  1, $31, 1
	db -2, $44, 1
	db  2, $31, 2
	db -2, $22, 2
	db -3, $00, 0
	db -1

BattleBGEffect_ReturnMon_EnemyData:
	db  3, $00, 3
	db -2, $77, 3
	db  4, $00, 4
	db -2, $55, 4
	db  5, $00, 5
	db -2, $33, 5
	db -3, $00, 0
	db -1

BattleBGEffect_EnterMon:
	call BGEffect_CheckBattleTurn
	ld de, BattleBGEffect_EnterMon_PlayerData
	jr nz, .okay
	ld de, BattleBGEffect_EnterMon_EnemyData
.okay
	ld a, e
	ld [wBattleAnimTemp1], a
	ld a, d
	ld [wBattleAnimTemp2], a
	jr BattleBGEffect_RunPicResizeScript

BattleBGEffect_ReturnMon:
	call BGEffect_CheckBattleTurn
	ld de, BattleBGEffect_ReturnMon_PlayerData
	jr nz, .okay
	ld de, BattleBGEffect_ReturnMon_EnemyData
.okay
	ld a, e
	ld [wBattleAnimTemp1], a
	ld a, d
	ld [wBattleAnimTemp2], a
	; fallthrough

BattleBGEffect_RunPicResizeScript:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw BattleBGEffects_IncrementJumptable
	dw BattleBGEffects_IncrementJumptable
	dw .restart
	dw .end

.zero
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld d, $0
	inc [hl]
	ld hl, wBattleAnimTemp1
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	add hl, de
	add hl, de
	ld a, [hl]
	cp -1
	jr z, .end
	cp -2
	jr z, .clear
	cp -3
	call nz, .PlaceGraphic
	call BattleBGEffects_IncrementJumptable
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ret

.clear
	call .ClearBox
	jr .zero

.restart
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld [hl], $0
	ret

.end
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	jmp EndBattleBGEffect

.ClearBox:
; get dims
	push bc
	inc hl
	ld a, [hli]
	ld b, a
	and $f
	ld c, a
	ld a, b
	swap a
	and $f
	ld b, a
; get coords
	ld e, [hl]
	ld d, 0
	ld hl, .Coords
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call ClearBox
	pop bc
	ret

.PlaceGraphic:
; get dims
	push bc
	push hl
	ld e, [hl]
	ld d, 0
	ld hl, .BGSquares
	add hl, de
	add hl, de
	add hl, de
	ld a, [hli]
	ld b, a
	and $f
	ld c, a
	ld a, b
	swap a
	and $f
	ld b, a
; store pointer
	ld a, [hli]
	ld d, [hl]
	ld e, a
; get byte
	pop hl
	inc hl
	ld a, [hli]
	ld [wBattleAnimTemp0], a
; get coord
	push de
	ld e, [hl]
	ld d, 0
	ld hl, .Coords
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop de
; fill box
.row
	push bc
	push hl
	ld a, [wBattleAnimTemp0]
	ld b, a
.col
	ld a, [de]
	add b
	ld [hli], a
	inc de
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	pop bc

	; reset ability overlay if applicable
	ld a, [wInAbility]
	and a
	ret z
	push hl
	push de
	push bc
	farcall ResetAbilityTilemap
	pop bc
	pop de
	pop hl
	ret

.Coords:
	dwcoord  2,  6
	dwcoord  3,  8
	dwcoord  4, 10
	dwcoord 12,  0
	dwcoord 13,  2
	dwcoord 14,  4

.BGSquares:
MACRO bgsquare
	dn \1,\2
	dw \3
ENDM

	bgsquare 6, 6, .SixBySix
	bgsquare 4, 4, .FourByFour
	bgsquare 2, 2, .TwoByTwo
	bgsquare 7, 7, .SevenBySeven
	bgsquare 5, 5, .FiveByFive
	bgsquare 3, 3, .ThreeByThree

.SixBySix:
	db $00, $06, $0c, $12, $18, $1e
	db $01, $07, $0d, $13, $19, $1f
	db $02, $08, $0e, $14, $1a, $20
	db $03, $09, $0f, $15, $1b, $21
	db $04, $0a, $10, $16, $1c, $22
	db $05, $0b, $11, $17, $1d, $23

.FourByFour:
	db $00, $0c, $12, $1e
	db $02, $0e, $14, $20
	db $03, $0f, $15, $21
	db $05, $11, $17, $23

.TwoByTwo:
	db $00, $1e
	db $05, $23

.SevenBySeven:
	db $00, $07, $0e, $15, $1c, $23, $2a
	db $01, $08, $0f, $16, $1d, $24, $2b
	db $02, $09, $10, $17, $1e, $25, $2c
	db $03, $0a, $11, $18, $1f, $26, $2d
	db $04, $0b, $12, $19, $20, $27, $2e
	db $05, $0c, $13, $1a, $21, $28, $2f
	db $06, $0d, $14, $1b, $22, $29, $30

.FiveByFive:
	db $00, $07, $15, $23, $2a
	db $01, $08, $16, $24, $2b
	db $03, $0a, $18, $26, $2d
	db $05, $0c, $1a, $28, $2f
	db $06, $0d, $1b, $29, $30

.ThreeByThree:
	db $00, $15, $2a
	db $03, $18, $2d
	db $06, $1b, $30

BattleBGEffect_Surf:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	lb de, 2, 2
	call InitSurfWaves
.one
	ldh a, [hLCDCPointer]
	and a
	ret z
	push bc
	call .RotatewSurfWaveBGEffect
	pop bc
	ret

.RotatewSurfWaveBGEffect:
	ld hl, wSurfWaveBGEffect
	ld de, wSurfWaveBGEffect + 1
	ld c, wSurfWaveBGEffectEnd - wSurfWaveBGEffect - 1
	ld a, [hl]
	push af
.loop
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .loop
	pop af
	ld [hl], a
	ld de, wLYOverridesBackup
	ld hl, wSurfWaveBGEffect
	ld bc, $0
.loop2
	ldh a, [hLYOverrideStart]
	cp e
	jr nc, .load_zero
	push hl
	add hl, bc
	ld a, [hl]
	pop hl
	jr .okay

.load_zero
	xor a
.okay
	ld [de], a
	ld a, c
	inc a
	and $3f
	ld c, a
	inc de
	ld a, e
	cp $5f
	jr c, .loop2
	ret

BattleBGEffect_Whirlpool:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw BattleBGEffect_WavyScreenFX
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCY)
	ldh [hLCDCPointer], a
	xor a
	ldh [hLYOverrideStart], a
	ld a, $5e
	ldh [hLYOverrideEnd], a
	lb de, 2, 2
	jmp BattleBGEffect_SineWave

BattleBGEffect_StartWater:
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $42
	call BattleBGEffect_SetLCDStatCustoms1
	jmp EndBattleBGEffect

BattleBGEffect_Water:
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld e, a
	add $4
	ld [hl], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and $f0
	swap a
	cpl
	add $4
	ld d, a
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld a, [hl]
	ld [wBattleAnimTemp0], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	cp $20
	jr nc, .done
	inc [hl]
	inc [hl]
	jmp DeformWater

.done
	call BattleBGEffects_ClearLYOverrides
	jmp EndBattleBGEffect

BattleBGEffect_Psychic:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	ldh [hLCDCPointer], a
	xor a
	ldh [hLYOverrideStart], a
	ld a, $5f
	ldh [hLYOverrideEnd], a
	lb de, 6, 5
	call BattleBGEffect_SineWave
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	and $3
	ret nz
	jmp BattleBGEffect_WavyScreenFX

BattleBGEffect_Teleport:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw BattleBGEffect_WavyScreenFX
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	lb de, 6, 5
	jmp BattleBGEffect_SineWave

BattleBGEffect_NightShade:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw BattleBGEffect_WavyScreenFX
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $42
	call BattleBGEffect_SetLCDStatCustoms1
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld d, 2
	jmp BattleBGEffect_SineWave

BattleBGEffect_DoubleTeam:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw .three
	dw DoNothing
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], $0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp $10
	jr nc, .next
	inc [hl]
	jr .UpdateLYOverrides

.three
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp $ff
	jr z, .next
	dec [hl]
	jr .UpdateLYOverrides

.next
	jmp BattleBGEffects_IncrementJumptable

.two
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	ld d, $2
	farcall Sine
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	add [hl]
	call .UpdateLYOverrides
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	add $4
	ld [hl], a
	ret

.UpdateLYOverrides:
	ld e, a
	cpl
	inc a
	ld d, a
	ld h, HIGH(wLYOverridesBackup)
	ldh a, [hLYOverrideStart]
	ld l, a
	ldh a, [hLYOverrideEnd]
	sub l
	srl a
	push af
.loop
	ld [hl], e ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	ld [hl], d ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	dec a
	jr nz, .loop
	pop af
	ret nc
	ld [hl], e
	ret

BattleBGEffect_AcidArmor:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $42
	call BattleBGEffect_SetLCDStatCustoms1
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld e, [hl]
	ld d, 2
	call BattleBGEffect_SineWave
	ld h, HIGH(wLYOverridesBackup)
	ldh a, [hLYOverrideEnd]
	ld l, a
	ld [hl], $0
	dec l
	ld [hl], $0
	ret

.one
	ldh a, [hLYOverrideEnd]
	ld l, a
	ld h, HIGH(wLYOverridesBackup)
	ld e, l
	ld d, h
	dec de
.loop
	ld a, [de]
	dec de
	ld [hld], a
	ldh a, [hLYOverrideStart]
	cp l
	jr nz, .loop
	ld [hl], $90
	ldh a, [hLYOverrideEnd]
	ld l, a
	ld a, [hl]
	and a
	jr z, .okay
	cp $90
	jr z, .okay
	ld [hl], $0
.okay
	dec l
	ld a, [hl]
	cp $2
	ret c
	cp $90
	ret z
	ld [hl], $0
	ret

BattleBGEffect_Withdraw:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $42
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], $1
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $3f
	ld d, a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	cp d
	ret nc
	call BGEffect_DisplaceLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	rlca
	rlca
	and $3
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	add [hl]
	ld [hl], a
	ret

BattleBGEffect_Dig:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $42
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], $2
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr z, .next
	dec [hl]
	ret

.next
	ld [hl], $10
	call BattleBGEffects_IncrementJumptable
.two
	ldh a, [hLYOverrideStart]
	ld l, a
	ldh a, [hLYOverrideEnd]
	sub l
	dec a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	cp [hl]
	ret c
	ld a, [hl]
	push af
	and $7
	jr nz, .skip
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	dec [hl]
.skip
	pop af
	call BGEffect_DisplaceLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	inc [hl]
	inc [hl]
	ret

BattleBGEffect_Tackle:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw Tackle_BGEffect25_2d_one
	dw Tackle_BGEffect25_2d_two
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	call BGEffect_CheckBattleTurn
	ld a, 2
	jr z, .okay
	ld a, -2
.okay
	ld [hl], a
	ret

BattleBGEffect_BodySlam:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw Tackle_BGEffect25_2d_one
	dw Tackle_BGEffect25_2d_two
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms2
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	call BGEffect_CheckBattleTurn
	ld a, 2
	jr z, .okay
	ld a, -2
.okay
	ld [hl], a
	ret

Tackle_BGEffect25_2d_one:
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp -8
	jr z, .reached_limit
	cp 8
.reached_limit
	call z, BattleBGEffects_IncrementJumptable
	call Rollout_FillLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	add [hl]
	ld [hl], a
	ret

Tackle_BGEffect25_2d_two:
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	call z, BattleBGEffects_IncrementJumptable
	call Rollout_FillLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	add [hl]
	ld [hl], a
	ret

Rollout_FillLYOverridesBackup:
	push af
	ld a, [wFXAnimIDHi]
	or a
	jr nz, .not_rollout
	ld a, [wFXAnimIDLo]
	cp ROLLOUT
	jr z, .rollout
.not_rollout
	pop af
	jmp BGEffect_FillLYOverridesBackup

.rollout
	ldh a, [hLYOverrideStart]
	ld d, a
	ldh a, [hLYOverrideEnd]
	sub d
	ld d, a
	ld h, HIGH(wLYOverridesBackup)
	ldh a, [hSCY]
	or a
	jr nz, .skip1
	ldh a, [hLYOverrideStart]
	or a
	jr z, .skip2
	dec a
	ld l, a
	ld [hl], $0
	jr .skip2

.skip1
	ldh a, [hLYOverrideEnd]
	dec a
	ld l, a
	ld [hl], $0
.skip2
	ldh a, [hSCY]
	ld l, a
	ldh a, [hLYOverrideStart]
	sub l
	jr nc, .skip3
	xor a
	dec d
.skip3
	ld l, a
	pop af
.loop
	ld [hli], a
	dec d
	jr nz, .loop
	ret

BattleBGEffect_BetaPursuit:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw BGEffect2d_2f_zero
	dw Tackle_BGEffect25_2d_one
	dw Tackle_BGEffect25_2d_two
	dw BattleAnim_ResetLCDStatCustom

BGEffect2d_2f_zero:
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	call BGEffect_CheckBattleTurn
	ld a, -2
	jr z, .okay
	ld a, 2
.okay
	ld [hl], a
	ret

BattleBGEffect_VitalThrow:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw BGEffect2d_2f_zero
	dw Tackle_BGEffect25_2d_one
	dw DoNothing
	dw Tackle_BGEffect25_2d_two
	dw BattleAnim_ResetLCDStatCustom

BattleBGEffect_WobbleMon:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $8
	farcall Sine
	call WobbleMon_MoveBattlerObj
	call BGEffect_FillLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add $4
	ld [hl], a
	ret

WobbleMon_MoveBattlerObj:
; Victory Dance: the rows of the user that share scanlines with the other
; Pokemon are drawn as a sprite copy (see BattleBGEffect_BattlerObj_1Row),
; which the scanline wobble can't move. Shift that copy by the same amount
; so the whole Pokemon sways together.
; input: a = this frame's scroll offset. Preserves a and bc.
	push af
	push bc
	ld e, a
	ld a, [wFXAnimIDHi]
	cp HIGH(ANIM_VICTORY_DANCE)
	jr nz, .done
	ld a, [wFXAnimIDLo]
	cp LOW(ANIM_VICTORY_DANCE)
	jr nz, .done
	ld a, e
	cpl
	inc a
	ld e, a ; scrolling the background right moves the picture left
	ld a, BATTLEANIMSTRUCT_XOFFSET
	call SetBattlerObjOffset
.done
	pop bc
	pop af
	ret

SetBattlerObjOffset:
; Sets the X or Y offset (a = BATTLEANIMSTRUCT_XOFFSET or _YOFFSET) of the sprite
; copy of a Pokemon's rows (see BattleBGEffect_BattlerObj_1Row) to e.
; Clobbers everything but e.
	ld [wBattleAnimTemp0], a
	ld hl, wActiveAnimObjects
	ld d, NUM_ANIM_OBJECTS
.loop
	ld a, [hl] ; BATTLEANIMSTRUCT_INDEX
	and a
	jr z, .next
	push hl
	ld bc, BATTLEANIMSTRUCT_FRAMESET_ID
	add hl, bc
	ld a, [hl]
	pop hl
	cp BATTLEANIMFRAMESET_B5
	jr c, .next
	cp BATTLEANIMFRAMESET_B8 + 1
	jr nc, .next
	push hl
	ld a, [wBattleAnimTemp0]
	ld c, a
	ld b, 0
	add hl, bc
	ld [hl], e
	pop hl
.next
	ld bc, BATTLEANIMSTRUCT_LENGTH
	add hl, bc
	dec d
	jr nz, .loop
	ret

BattleBGEffect_FloatMon:
; Bobs the user slowly up and down (one bob every 64 frames) until
; anim_incbgeffect. First, turn the row of the user that shares scanlines with
; the other Pokemon into a sprite copy (see BattleAnim2_UserObj_1Row), so that
; only the user moves: the copy bobs along with the rest of it.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.two
	ld e, 0
	call .MoveCopy
	jmp BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCY)
	ldh [hLCDCPointer], a
	; the user's rows, without the shared one
	call BGEffect_CheckBattleTurn
	lb de, $37, $5f
	jr nz, .got_rows
	lb de, $00, $2f
.got_rows
	ld a, d
	ldh [hLYOverrideStart], a
	ld a, e
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], 0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld d, 5
	farcall Cosine
	cpl
	add 5 + 1 ; a = 5 - a
	ld e, a ; 0 to 10 pixels
	call BGEffect_CheckBattleTurn
	jr z, .foe

	; the player's back sprite dips behind the text box
	call .MoveCopy
	xor a
	sub e
	call BGEffect_FillLYOverridesBackup
	; leave the rows that it sank from blank
	ld a, e
	and a
	ret z
	ldh a, [hLYOverrideStart]
	ld l, a
	ld a, $90
.blank_top
	ld [hli], a
	dec e
	jr nz, .blank_top
	ret

.foe
	; the foe has no text box to dip behind, so it rises instead
	ld a, e
	push af
	xor a
	sub e
	ld e, a
	call .MoveCopy
	pop af
	ld e, a
	call BGEffect_FillLYOverridesBackup
	; leave the rows that it rose from blank
	ld a, e
	and a
	ret z
	ld a, $90
.blank_bottom
	dec l
	ld [hl], a
	dec e
	jr nz, .blank_bottom
	ret

.MoveCopy:
	push bc
	ld a, BATTLEANIMSTRUCT_YOFFSET
	call SetBattlerObjOffset
	pop bc
	ret

BattleBGEffect_Dance:
; Sways the user's hips slowly from side to side (one sway every 64 frames) until
; anim_incbgeffect. Its feet stay put, and so do the rows that share scanlines with
; the other Pokemon, so neither of them has to be drawn as a sprite copy.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCX)
	ldh [hLCDCPointer], a
	; the user's rows, without the shared one
	call BGEffect_CheckBattleTurn
	lb de, $37, $5f
	jr nz, .got_rows
	lb de, $00, $2f
.got_rows
	ld a, d
	ldh [hLYOverrideStart], a
	ld a, e
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], 0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	push bc
	push af
	call BGEffect_CheckBattleTurn
	ld de, .PlayerAngles
	jr nz, .got_angles
	ld de, .FoeAngles
.got_angles
	pop af
	push de
	ld d, 6 ; pixels to each side
	farcall Sine
	pop de
	ld c, a ; how far the hips are out this frame
	ld h, HIGH(wLYOverridesBackup)
	ldh a, [hLYOverrideStart]
	ld l, a
.row
	ld a, [de]
	inc de
	cp -1
	jr z, .done
	push hl
	push de
	push bc
	bit 7, c
	jr z, .got_side
	; sway to the other side: half a turn further, with a positive amplitude
	add $20
	ld b, a
	xor a
	sub c
	ld c, a
	ld a, b
.got_side
	ld d, c
	farcall Sine
	pop bc
	pop de
	pop hl
rept 4
	ld [hli], a
endr
	jr .row

.done
	pop bc
	ret

; for every four scanlines, how far along half a sine wave ($00-$20) they are
.PlayerAngles:
	db 2, 5, 8, 11, 14, 18, 21, 24, 27, 30, -1
.FoeAngles:
	db 1, 4, 7, 9, 12, 15, 17, 20, 23, 25, 28, 31, -1

DEF SPIN_MON_MIN_FRAMES EQU 3

BattleBGEffect_SpinMon:
; Spins a mon in place by mirroring it over and over, faster and faster, until
; anim_incbgeffect. It then stops as soon as it faces the right way again.
; The parameter is $x0, with x = how many frames the first turn lasts.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .spin
	dw .stop

.stop
	push bc
	call .GetPosition
	ld bc, wAttrmap - wTilemap
	add hl, bc
	pop bc
	bit B_BG_XFLIP, [hl]
	jmp z, EndBattleBGEffect
.spin
	; low nybble = frames left before the next turn, high nybble = how many that
	; turn lasts
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	jr z, .turn
	dec [hl]
	ret

.turn
	ld a, [hl]
	swap a
	ld d, a
	dec d ; this frame is part of the turn
	; the turn after it is a frame shorter, down to the minimum
	cp SPIN_MON_MIN_FRAMES + 1
	adc -1 ; dec a if not carry
	swap a
	or d
	ld [hl], a

	push bc
	call .GetPosition
	push hl
	push de
	push bc
	push hl
	ld e, 0
	call .Mirror
	pop hl
	pop bc
	push bc
	ld de, wAttrmap - wTilemap
	add hl, de
	ld e, BG_XFLIP
	call .Mirror
	pop bc
	pop de
	pop hl

	; Write the tiles and the attributes straight to the BG map, while the mon's
	; lines aren't being drawn, so that both change in the same frame. hBGMapMode
	; would need a frame for each, and show garbage in between.
	call .WaitForLines
.row
	push bc
	push hl
	push de
	xor a
	call .CopyRow
	pop de
	pop hl
	push hl
	push de
	push bc
	ld bc, wAttrmap - wTilemap
	add hl, bc
	pop bc
	ld a, 1
	call .CopyRow
	pop de
	ld hl, TILEMAP_WIDTH
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	pop bc
	ret

.GetPosition:
; output: hl = the mon's top left corner in wTilemap, de = in the BG map,
; b = height, c = width
	call BGEffect_CheckBattleTurn
	jr nz, .player_side
	hlcoord 12, 0
	debgcoord 12, 0
	lb bc, 7, 7
	ret

.player_side
	hlcoord 2, 6
	debgcoord 2, 6
	lb bc, 6, 6
	ret

.WaitForLines:
; Wait until there is enough time (under 28 lines) to update the mon with height b
; before its lines are drawn again. Preserves bc, de and hl.
	ldh a, [rLY]
	cp LY_VBLANK - 28
	jr nc, .WaitForLines
	bit 0, b
	jr z, .player_lines
	cp 7 * TILE_HEIGHT ; the foe's mon is at the top of the screen
	jr c, .WaitForLines
	ret

.player_lines
	cp 6 * TILE_HEIGHT - 28
	ret c
	cp 12 * TILE_HEIGHT
	jr c, .WaitForLines
	ret

.CopyRow:
; Copy c bytes from hl to de in VRAM bank a, in a single HBlank.
	di
	ldh [rVBK], a
	ld b, c
.wait_no_hblank
	ldh a, [rSTAT]
	and STAT_MODE
	jr z, .wait_no_hblank
.wait_hblank
	ldh a, [rSTAT]
	and STAT_MODE
	jr nz, .wait_hblank
.copy
	ld a, [hli]
	ld [de], a
	inc e
	dec b
	jr nz, .copy
	xor a
	ldh [rVBK], a
	reti

.Mirror:
; Reverse the b rows of c bytes at hl, and flip the bits of e in each byte.
.mirror_row
	push bc
	push hl
	ld b, 0
	push hl
	add hl, bc
	dec hl
	ld b, h
	ld c, l
	pop hl
	; hl = left end, bc = right end; stop once they meet
.byte
	ld a, [bc]
	xor e
	ld d, a
	ld a, [hl]
	xor e
	ld [bc], a
	ld a, d
	ld [hli], a
	dec bc
	ld a, c
	sub l
	; -1 after the middle two bytes and -2 after a lone middle byte
	inc a
	jr z, .next_row
	inc a
	jr nz, .byte
.next_row
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .mirror_row
	ret

BattleBGEffect_Flail:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	xor a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hli], a
	ld [hl], a
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $6
	farcall Sine
	push af
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	ld d, $2
	farcall Sine
	ld e, a
	pop af
	add e
	call BGEffect_FillLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	add $8
	ld [hl], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add $2
	ld [hl], a
	ret

BattleBGEffect_WaveDeformMon:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw .two

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	jmp BattleBGEffect_SetLCDStatCustoms1

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp $20
	ret nc
	inc [hl]
	ld d, a
	ld e, 4
	jmp BattleBGEffect_SineWave

.two
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jmp z, BattleAnim_ResetLCDStatCustom
	dec [hl]
	ld d, a
	ld e, 4
	jmp BattleBGEffect_SineWave

BattleBGEffect_BounceDown:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $42
	call BattleBGEffect_SetLCDStatCustoms2
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $20
	ret

.one
	push af
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld d, $10
	farcall Cosine
	add $10
	ld d, a
	pop af
	ld a, 1
	add d
	call BGEffect_DisplaceLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	inc [hl]
	inc [hl]
	ret

BattleBGEffect_BetaSendOutMon1:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw DoNothing
	dw .two
	dw .three
	dw DoNothing
	dw BattleBGEffects_ResetVideoHRAM

.zero
	call BattleBGEffects_IncrementJumptable
	ld a, $e4
	call BattleBGEffects_SetLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $47
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ldh a, [hLYOverrideStart]
	ld l, a
	ld h, HIGH(wLYOverridesBackup)
.loop
	ldh a, [hLYOverrideEnd]
	cp l
	jr z, .done
	xor a
	ld [hli], a
	jr .loop

.done
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ret

.two
	call .GetLYOverride
	jr c, .SetLYOverridesBackup

	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ldh a, [hLYOverrideStart]
	inc a
	ldh [hLYOverrideStart], a
	jmp BattleBGEffects_IncrementJumptable

.three
	call .GetLYOverride
	jmp nc, BattleBGEffects_IncrementJumptable
	call .SetLYOverridesBackup
	ldh a, [hLYOverrideEnd]
	dec a
	ld l, a
	ld [hl], e
	ret

.SetLYOverridesBackup:
	ld e, a
	ldh a, [hLYOverrideStart]
	ld l, a
	ldh a, [hLYOverrideEnd]
	sub l
	srl a
	ld h, HIGH(wLYOverridesBackup)
.loop2
	ld [hl], e ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	inc hl
	dec a
	jr nz, .loop2
	ret

.GetLYOverride:
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	rrca
	rrca
	rrca
	and %00011111
	ld e, a
	ld d, 0
	ld hl, .data
	add hl, de
	ld a, [hl]
	cp -1
	ret

.data
	db $00, $40, $90, $e4
	db -1

BattleBGEffect_BetaSendOutMon2:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], $40
	ret

.one
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and a
	jmp z, BattleAnim_ResetLCDStatCustom
	dec [hl]
	rrca
	rrca
	rrca
	and $f
	ld d, a
	ld e, a
	jmp BattleBGEffect_SineWave

BattleBGEffect_FadeMonsToBlackRepeating:
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld a, [hl]
	call StackJumpTable
.Jumptable:
	dw .cgb_zero
	dw .cgb_one
	dw .cgb_two

.cgb_zero
	call BattleBGEffects_IncrementJumptable
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ret

.cgb_one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
	ld e, a
	and $7
	ret nz
	ld a, e
	and $18
	rrca
	rrca
	ld e, a
	ld d, 0
	call BGEffect_CheckBattleTurn
	jr nz, .player_2
	ld hl, .CGB_DMGEnemyData
	add hl, de
	ld a, [hli]
	push hl
	call BGEffects_LoadBGPal1_OBPal0
	pop hl
	ld a, [hl]
	jmp BGEffects_LoadBGPal0_OBPal1

.player_2
	ld hl, .CGB_DMGEnemyData
	add hl, de
	ld a, [hli]
	push hl
	call BGEffects_LoadBGPal0_OBPal1
	pop hl
	ld a, [hl]
	jmp BGEffects_LoadBGPal1_OBPal0

.cgb_two
	ld a, $e4
	call BGEffects_LoadBGPal0_OBPal1
	ld a, $e4
	call BGEffects_LoadBGPal1_OBPal0
	jmp EndBattleBGEffect

.CGB_DMGEnemyData:
	db $e4, $e4
	db $f8, $90
	db $fc, $40
	db $f8, $90

BattleBGEffect_VibrateMon:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	call BattleBGEffect_SetLCDStatCustoms1
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], $1
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $20
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jmp z, BattleAnim_ResetLCDStatCustom
	dec [hl]
	and $1
	ret nz
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	jmp BGEffect_FillLYOverridesBackup

BattleBGEffect_WobblePlayer:
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, $43
	ldh [hLCDCPointer], a
	xor a
	ldh [hLYOverrideStart], a
	ld a, $37
	ldh [hLYOverrideEnd], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp $40
	jmp nc, BattleAnim_ResetLCDStatCustom
	ld d, $6
	farcall Sine
	call BGEffect_FillLYOverridesBackup
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add $2
	ld [hl], a
	ret

BattleBGEffect_Rollout:
	call BattleBGEffects_GetShakeAmount
	jr c, .xor_a
	bit 7, a
	jr z, .okay
.xor_a
	xor a
.okay
	push af
	call DelayFrame
	pop af
	ldh [hSCY], a
	cpl
	inc a
	ld [wAnimObject01_YOffset], a
	ret

BattleBGEffect_ShakeScreenX:
	call BattleBGEffects_GetShakeAmount
	jr nc, .skip
	xor a
.skip
	ldh [hSCX], a
	ret

BattleBGEffect_ShakeMonY:
; Oscillates a mon between +1 and +x+1 pixels in the Y axis, where x is
; the argument given to BG_EFFEECT_STRUCT_PARAM.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCY)
	call BattleBGEffect_SetLCDStatCustoms2
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	jr .reset_duration

.reload_distance
	; Toggles between distances.
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, $80
	xor [hl]
	ld [hl], a
.reset_duration
	; (Re)set shake duration.
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and $f0
	ld [hl], a
	swap a
	or [hl]
	ld [hl], a
	ret

.one
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	dec [hl]
	ld a, [hl]
	and $f
	call z, .reload_distance

	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	bit 7, a
	jr z, .got_distance
	xor a
.got_distance
	jmp BGEffect_DisplaceLYOverridesBackup

BattleBGEffect_BreakNeck:
; Knocks a mon's head sideways off its neck (Throat Chop). It stays like that for
; a moment, then drops to the side and hangs there, twitching, until
; anim_incbgeffect ends it.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCX)
	ldh [hLCDCPointer], a
	; only the lines above the neck move
	call BGEffect_CheckBattleTurn
	lb de, $2f, $47
	jr nz, .got_rows
	lb de, $00, $1b
.got_rows
	ld a, d
	ldh [hLYOverrideStart], a
	ld a, e
	ldh [hLYOverrideEnd], a
	; hide a HUD cleared by anim_clearopponenthud (it shares the moved lines)
	xor a
	ldh [hBGMapHalf], a
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	; from now on, BG_EFFECT_STRUCT_PARAM counts frames
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], 0
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp (.StepsEnd - .Steps) / 2 * 4 - 1
	jr nc, .got_frame
	inc [hl]
	cp 8
	jr nz, .got_frame
	; the tilemap has been sent by now
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	pop af
.got_frame
	; each step lasts 4 frames
	and %11111100
	rrca
	push bc
	push af
	call BGEffect_CheckBattleTurn
	ld b, a ; 0 = foe's head, knocked to the left
	pop af
	ld e, a
	ld d, 0
	ld hl, .Steps
	add hl, de
	ld a, [hli]
	ld c, [hl]
	ld d, a
	ld e, 0 ; de = pixels to move the current line by, in 256ths
	ldh a, [hLYOverrideEnd]
	ld l, a
	ld h, HIGH(wLYOverridesBackup)
.loop
	ld a, b
	and a
	ld a, d
	jr z, .got_offset
	cpl
	inc a
.got_offset
	ld [hl], a
	ldh a, [hLYOverrideStart]
	cp l
	jr z, .done
	dec l
	ld a, e
	add c
	ld e, a
	jr nc, .loop
	inc d
	jr .loop

.done
	pop bc
	ret

.Steps:
; pixels to move the head by, 256ths of a pixel more for each line above the neck
	db 9, 0 ; the neck snaps
	db 5, 0
	db 6, 0
	db 6, 0
	db 6, 0
	db 6, 0
	db 6, 0
	db 6, 0
	db 6, 0
	db 6, 48 ; the head drops to the side
	db 6, 104
	db 6, 136
	db 6, 112
	db 6, 120
	db 6, 120
	db 6, 120
	db 6, 120
	db 6, 136 ; twitches
	db 6, 116
	db 6, 120
	db 6, 120
	db 6, 120
	db 6, 120
	db 6, 120
	db 6, 132
	db 6, 120
.StepsEnd:

BattleBGEffect_SquashMon:
; Flattens a mon against the ground, as if crushed from above (Gigaton Hammer):
; each line of the mon's area shows a line further up, keeping the bottom in
; place. It squashes quickly, overshoots, then holds at half height until
; anim_incbgeffect ends it.
; With a nonzero BG_EFFECT_STRUCT_PARAM, it is pressed down slowly instead (Body
; Press): each frame adds that many 256ths of a line to skip per line shown.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCY)
	call BattleBGEffect_SetLCDStatCustoms2
	; the player's area starts two lines early, on the enemy's pic: skip them
	ldh a, [hLYOverrideStart]
	and a
	jr z, .got_start
	add 2
	ldh [hLYOverrideStart], a
.got_start
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	; from now on, BG_EFFECT_STRUCT_BATTLE_TURN counts frames
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], 0
	; show a HUD cleared by anim_clearopponenthud (it shares the squashed lines)
	xor a
	ldh [hBGMapHalf], a
	ld a, TRANSFER_TILEMAP
	ldh [hBGMapMode], a
	ret

.one
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .slow
	; get this frame's squash step (in half lines per line)
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	cp .StepsEnd - .Steps - 1
	jr nc, .got_frame
	inc [hl]
	cp .StepsEnd - .Steps - 2
	jr nz, .got_frame
	; the tilemap has been sent by now
	push af
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
	pop af
.got_frame
	push bc
	ld c, a
	ld b, 0
	ld hl, .Steps
	add hl, bc
	ld b, [hl]
	; e = height of the area above its bottom line
	ldh a, [hLYOverrideStart]
	ld e, a
	ldh a, [hLYOverrideEnd]
	dec a
	ld l, a
	sub e
	ld e, a
	ld h, HIGH(wLYOverridesBackup)
	ld c, 0 ; source distance above the bottom, in half lines
	ld d, 0 ; screen distance above the bottom
.loop
	ld a, c
	srl a
	cp e
	jr z, .in_range
	jr c, .in_range
	ld a, $90 ; above the squashed mon: show a blank part of the BG map
	jr .write
.in_range
	cpl
	inc a
	add d ; SCY = screen distance - source distance
.write
	ld [hl], a
	ldh a, [hLYOverrideStart]
	cp l
	jr z, .done
	dec l
	inc d
	ld a, c
	add b
	ld c, a
	jr .loop

.done
	pop bc
	ret

.slow
	; BG_EFFECT_STRUCT_BATTLE_TURN = lines skipped per line shown, in 256ths
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	add [hl]
	jr c, .pressed ; fully pressed down
	ld [hl], a
.pressed
	ld a, [hl]
	cp $40
	jr c, .got_skip ; the tilemap is still being sent
	xor a
	assert NO_BG_MAP_TRANSFER == 0
	ldh [hBGMapMode], a
.got_skip
	push bc
	ld b, [hl]
	ld c, 0 ; fraction of a line skipped
	ld d, 0 ; SCY = -(lines skipped so far)
	ldh a, [hLYOverrideStart]
	ld e, a
	ldh a, [hLYOverrideEnd]
	dec a
	ld l, a
	ld h, HIGH(wLYOverridesBackup)
.slow_loop
	ld a, l
	add d ; source line
	cp $90
	jr nc, .slow_blank ; went past the top of the screen
	cp e
	ld a, d
	jr nc, .slow_write
.slow_blank
	ld a, $90 ; above the squashed mon: show a blank part of the BG map
.slow_write
	ld [hl], a
	ld a, l
	cp e
	jr z, .slow_done
	dec l
	ld a, c
	add b
	ld c, a
	jr nc, .slow_loop
	dec d
	jr .slow_loop

.slow_done
	pop bc
	ret

.Steps:
	db 3, 4, 5, 5, 4
.StepsEnd:

BattleBGEffect_GreenOverlay:
; Fades a light green tint in over the whole screen, and holds it until
; anim_incbgeffect fades it back out. Only the displayed palettes (wBGPals2) are
; tinted, so everything keeps its own colors underneath.
; The BG effect's "battle turn" argument is the strength in 32nds, or 0 for
; GREEN_OVERLAY_STRENGTH.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .fade_in
	dw DoNothing
	dw .fade_out

.fade_in
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	inc [hl]
	ld e, [hl]
	; the strength defaults to GREEN_OVERLAY_STRENGTH
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .got_strength
	ld a, GREEN_OVERLAY_STRENGTH
.got_strength
	assert GREEN_OVERLAY_SPEED == 2
	add a
	dec a
	cp e
	call c, BattleBGEffects_IncrementJumptable
	jr .apply

.fade_out
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	dec [hl]
	call z, EndBattleBGEffect
.apply
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld c, a
	and GREEN_OVERLAY_SPEED - 1
	ret nz
	ld a, c
	rept TZCOUNT(GREEN_OVERLAY_SPEED)
		srl a
	endr
	ld c, a

	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld de, wBGPals1
	ld hl, wBGPals2
	ld b, 8 palettes / 2
.color
	push bc
	push hl
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	; dim red by up to 1/4
	ld a, l
	and %11111
	call .GetShare
	ld a, l
	sub b
	ld l, a
	; dim blue by up to 3/8
	ld a, h
	rrca
	rrca
	and %11111
	call .GetShare
	ld a, b
	srl a
	add b
	add a
	add a
	ld b, a
	ld a, h
	sub b
	ld b, l
	pop hl
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e (a is the high byte)
	inc hl
	ld [hli], a
	pop bc
	dec b
	jr nz, .color
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.GetShare:
; b = a * c / 32
	push de
	ld d, a
	ld e, c
	inc e
	xor a
.multiply
	dec e
	jr z, .multiplied
	add d
	jr .multiply
.multiplied
	swap a
	and $f
	srl a
	ld b, a
	pop de
	ret

BattleBGEffect_NightOverlay:
; Like BattleBGEffect_GreenOverlay, but darkens the whole screen to a midnight
; blue, so that objects seem to glow.
; If the BG effect's "battle turn" argument is NIGHT_OVERLAY_LIT_TARGET, the
; target keeps its own colors, except for the background color. The same goes for
; the user with NIGHT_OVERLAY_LIT_USER.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .fade_in
	dw DoNothing
	dw .fade_out

.fade_in
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp NIGHT_OVERLAY_STRENGTH
	call nc, BattleBGEffects_IncrementJumptable
	jr .apply

.fade_out
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	dec [hl]
	call z, EndBattleBGEffect
.apply
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	ld [wBattleAnimTemp0], a
	push af
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld c, [hl]

	ldh a, [rWBK]
	push af
	assert BANK(wBattleAnimTemp0) == BANK(wBGPals1)
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld de, wBGPals1
	ld hl, wBGPals2
	ld b, 8 palettes / 2
.color
	push bc
	push hl
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	; dim blue by up to 3/8, or 3/4 with NIGHT_OVERLAY_DIM_BLUE_F
	rrca
	rrca
	and %11111
	call .GetShare
	ld a, [wBattleAnimTemp0]
	bit NIGHT_OVERLAY_DIM_BLUE_F, a
	jr nz, .got_blue_share
	srl b
.got_blue_share
	ld a, h
	rrca
	rrca
	and %11111
	sub b
	push af
	; dim green by up to 3/4, or 3/8 with NIGHT_OVERLAY_KEEP_GREEN_F
	ld a, l
	xor h
	and %11100000
	xor h
	and %11100011
	swap a
	rrca
	ld h, a ; green
	call .GetShare
	ld a, [wBattleAnimTemp0]
	bit NIGHT_OVERLAY_KEEP_GREEN_F, a
	jr z, .got_green_share
	srl b
.got_green_share
	ld a, h
	sub b
	ld h, a
	; dim red by up to 3/4, or 3/8 with NIGHT_OVERLAY_KEEP_RED_F
	ld a, l
	and %11111
	ld l, a
	call .GetShare
	ld a, [wBattleAnimTemp0]
	bit NIGHT_OVERLAY_KEEP_RED_F, a
	jr z, .got_red_share
	srl b
.got_red_share
	ld a, l
	sub b
	ld l, a
	; put the color back together
	ld a, h
	swap a
	rlca
	ld h, a
	and %11100000
	or l
	ld l, a
	ld a, h
	and %11
	ld h, a
	pop af
	add a
	add a
	or h
	ld b, l
	pop hl
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e (a is the high byte)
	inc hl
	ld [hli], a
	pop bc
	dec b
	jr nz, .color
	pop af
	ld d, a
	pop af ; "battle turn" argument
	assert NIGHT_OVERLAY_LIT_TARGET == 1
	assert NIGHT_OVERLAY_LIT_USER == 2
	and ~NIGHT_OVERLAY_COLOR_MASK & $ff
	call nz, .LightMon
	ld a, d
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.LightMon:
	push de
	dec a
	ld b, a ; 0 for the target, 1 for the user
	ld de, wBGPals1 palette PAL_BATTLE_BG_ENEMY + 2
	ld hl, wBGPals2 palette PAL_BATTLE_BG_ENEMY + 2
	ldh a, [hBattleTurn]
	xor b
	jr z, .copy
	; part of the backpic uses the move info's palette
	ld de, wBGPals1 palette PAL_BATTLE_BG_TYPE_CAT + 2
	ld hl, wBGPals2 palette PAL_BATTLE_BG_TYPE_CAT + 2
	call .copy_colors
	ld de, wBGPals1 palette PAL_BATTLE_BG_PLAYER + 2
	ld hl, wBGPals2 palette PAL_BATTLE_BG_PLAYER + 2
.copy
	call .copy_colors
	pop de
	ret

.copy_colors
	ld b, 1 palettes - 2
.copy_loop
	ld a, [de]
	inc de
	ld [hli], a
	dec b
	jr nz, .copy_loop
	ret

.GetShare:
; b = a * c / 32 (unlike the one above, a * c can be more than 255)
	push hl
	push de
	ld h, 0
	ld l, h
	ld d, h
	ld e, a
	ld a, c
	and a
	jr z, .multiplied
.multiply
	add hl, de
	dec a
	jr nz, .multiply
.multiplied
	; hl / 32 = the high byte of hl * 8
	add hl, hl
	add hl, hl
	add hl, hl
	ld b, h
	pop de
	pop hl
	ret

BattleBGEffect_DuskOverlay:
; Like BattleBGEffect_NightOverlay with NIGHT_OVERLAY_LIT_USER, but dark gray, so
; that nothing on either Pokemon clashes with it. The first
; anim_incbgeffect darkens the user along with everything else, and the second one
; fades the overlay out.
; White parts of a Pokemon are see-through and always take on the overlay's color, so
; a lit user needs a light behind it, such as a spotlight.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw BattleBGEffect_NightOverlay.fade_in
	dw DoNothing
	dw .darken_user
	dw DoNothing
	dw BattleBGEffect_NightOverlay.fade_out

.zero
	call BattleBGEffects_IncrementJumptable
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], DUSK_OVERLAY_COLOR | NIGHT_OVERLAY_LIT_USER
	jmp BattleBGEffect_NightOverlay.fade_in

.darken_user
	call BattleBGEffects_IncrementJumptable
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], DUSK_OVERLAY_COLOR
	jmp BattleBGEffect_NightOverlay.apply

BattleBGEffect_HeatOverlay:
; Like BattleBGEffect_GreenOverlay, but reddens the whole screen.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .fade_in
	dw DoNothing
	dw .fade_out

.fade_in
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	inc [hl]
	ld a, [hl]
	cp HEAT_OVERLAY_STRENGTH
	call nc, BattleBGEffects_IncrementJumptable
	jr .apply

.fade_out
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	dec [hl]
	call z, EndBattleBGEffect
.apply
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld c, [hl]

	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld de, wBGPals1
	ld hl, wBGPals2
	ld b, 8 palettes / 2
.color
	push bc
	push hl
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	; dim blue
	rrca
	rrca
	and %11111
	push af
	call BattleBGEffect_NightOverlay.GetShare
	pop af
	sub b
	add a
	add a
	push af
	; dim green just as much, and leave red alone
	ld a, l
	xor h
	and %11100000
	xor h
	and %11100011
	swap a
	rrca
	ld h, a ; green
	call BattleBGEffect_NightOverlay.GetShare
	ld a, h
	sub b
	; put the color back together
	swap a
	rlca
	ld h, a
	xor l
	and %11100000
	xor l
	ld b, a
	ld a, h
	and %11
	ld h, a
	pop af
	or h
	pop hl
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e (a is the high byte)
	inc hl
	ld [hli], a
	pop bc
	dec b
	jr nz, .color
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

BattleBGEffect_BlueFlashes:
; Like BattleBGEffect_HeatOverlay, but keeps pulsing the whole screen between its
; own colors and blue, until anim_incbgeffect ends it.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .pulse
	dw .stop

.stop
	call EndBattleBGEffect
	ld c, 0
	jr .apply

.pulse
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	inc [hl]
	ld a, [hl]
	; update every other frame
	rra
	ret c
	assert BLUE_FLASHES_STRENGTH == 16
	; go up for 8 frames, then down for 8 frames
	and %111
	cp %100
	jr c, .got_step
	cpl
	add %1000 + 1
.got_step
	add a
	add a
	ld c, a
.apply
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld de, wBGPals1
	ld hl, wBGPals2
	ld b, 8 palettes / 2
.color
	push bc
	push hl
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	; dim green by up to 1/4, and leave blue alone
	and %1111100
	push af
	ld a, l
	xor h
	and %11100000
	xor h
	and %11100011
	swap a
	rrca
	ld h, a ; green
	call BattleBGEffect_NightOverlay.GetShare
	srl b
	ld a, h
	sub b
	ld h, a
	; dim red by up to 1/2
	ld a, l
	and %11111
	ld l, a
	call BattleBGEffect_NightOverlay.GetShare
	ld a, l
	sub b
	ld l, a
	; put the color back together
	ld a, h
	swap a
	rlca
	ld h, a
	and %11100000
	or l
	ld b, a
	ld a, h
	and %11
	ld h, a
	pop af
	or h
	pop hl
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e (a is the high byte)
	inc hl
	ld [hli], a
	pop bc
	dec b
	jr nz, .color
	pop af
	ldh [rWBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

BattleBGEffect_ShakeMonX:
; Oscillates a mon between -x and +x pixels in the X axis, where x is
; the argument given to BG_EFFEECT_STRUCT_PARAM.
; Note that the oscillation distance is different from ShakeMonY.
	call BattleBGEffects_AnonJumptable
.anon_dw
	dw .zero
	dw .one
	dw BattleAnim_ResetLCDStatCustom

.zero
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	set B_IE_STAT, [hl]
	ld a, LOW(rSCX)
	call BattleBGEffect_SetLCDStatCustoms2
	ldh a, [hLYOverrideEnd]
	inc a
	ldh [hLYOverrideEnd], a
	jr .reset_duration

.reload_distance
	; Toggles between sides.
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
.reset_duration
	; (Re)set shake duration.
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and $f0
	ld [hl], a
	swap a
	or [hl]
	ld [hl], a
	ret

.one
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	dec [hl]
	ld a, [hli]
	and $f
	call z, .reload_distance

	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld e, a
	ldh a, [hLYOverrideStart]
	ld l, a
	ldh a, [hLYOverrideEnd]
	sub l
	ld h, HIGH(wLYOverridesBackup)
	ld d, a
	ld a, e
.loop
	ld [hli], a
	dec d
	jr nz, .loop
	ret

BattleBGEffect_ShakeScreenY:
	call BattleBGEffects_GetShakeAmount
	jr nc, .skip
	xor a
.skip
	ldh [hSCY], a
	ret

BattleBGEffects_GetShakeAmount:
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .okay
	call EndBattleBGEffect
	scf
	ret

.okay
	dec [hl]
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	and $f
	jr z, .every_16_frames
	dec [hl]
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and a
	ret

.every_16_frames
	ld a, [hl]
	swap a
	or [hl]
	ld [hl], a
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	cpl
	inc a
	ld [hl], a
	and a
	ret

BattleBGEffect_WobbleScreen:
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	cp $40
	jr nc, .finish
	ld d, $6
	farcall Sine
	ldh [hSCX], a
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	add $2
	ld [hl], a
	ret

.finish
	xor a
	ldh [hSCX], a
	ret

BattleBGEffect_GetNthDMGPal:
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld a, [hl]
	and a
	jr z, .zero
	dec [hl]
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	jmp BattleBGEffect_GetNextDMGPal

.zero
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld [hl], a
	jmp BattleBGEffect_GetFirstDMGPal

BattleBGEffect_RapidFlash:
	ld de, .FlashPals
	jr BGEffect_RapidCyclePals

.FlashPals
	db $e4, $6c, $fe

BattleBGEffect_FadeMonToLight:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $90, $40, $ff

BattleBGEffect_FadeMonToBlack:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $f8, $fc, $ff

BattleBGEffect_FadeMonToLightRepeating:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $90, $40, $90, $fe

BattleBGEffect_FadeMonToBlackRepeating:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $f8, $fc, $f8, $fe

BattleBGEffect_CycleMonLightDarkRepeating:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $f8, $fc, $f8, $e4, $90, $40, $90, $fe

BattleBGEffect_FlashMonRepeating:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $fc, $e4, $00, $fe

BattleBGEffect_FadeMonToWhiteWaitFadeBack:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $e4, $90, $40, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $40, $90, $e4, $ff

BattleBGEffect_FadeMonFromWhite:
	ld de, .Pals
	jr BGEffect_RapidCyclePals

.Pals
	db $00, $40, $90, $e4, $ff

BGEffect_RapidCyclePals:
	ld hl, BG_EFFECT_STRUCT_JT_INDEX
	add hl, bc
	ld a, [hl]
	call StackJumpTable

.Jumptable:
	dw .zero_cgb
	dw .one_cgb
	dw .two_cgb
	dw .three_cgb
	dw .four_cgb

.zero_cgb
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn_cgb
	call BattleBGEffects_IncrementJumptable
	call BattleBGEffects_IncrementJumptable
.player_turn_cgb
	call BattleBGEffects_IncrementJumptable
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	ld [hl], $0
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld [hl], a
	ret

.one_cgb
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and $f
	jr z, .okay_1_cgb
	dec [hl]
	ret

.okay_1_cgb
	ld a, [hl]
	swap a
	or [hl]
	ld [hl], a
	call BattleBGEffect_GetFirstDMGPal
	jr nc, BGEffects_LoadBGPal0_OBPal1

	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	dec [hl]
	ret

.two_cgb
	ld a, $e4
	call BGEffects_LoadBGPal0_OBPal1
	jmp EndBattleBGEffect

.three_cgb
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ld a, [hl]
	and $f
	jr z, .okay_3_cgb
	dec [hl]
	ret

.okay_3_cgb
	ld a, [hl]
	swap a
	or [hl]
	ld [hl], a
	call BattleBGEffect_GetFirstDMGPal
	jr nc, BGEffects_LoadBGPal1_OBPal0

	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	dec [hl]
	ret

.four_cgb
	ld a, $e4
	call BGEffects_LoadBGPal1_OBPal0
	jmp EndBattleBGEffect

BGEffects_LoadBGPal0_OBPal1:
	ld h, a
	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a
	ld a, h
	push bc
	push af
	ld hl, wBGPals2 palette PAL_BATTLE_BG_PLAYER
	ld de, wBGPals1 palette PAL_BATTLE_BG_PLAYER
	ld b, a
	ld c, $1
	call CopyPals
	ld hl, wBGPals2 palette PAL_BATTLE_BG_TYPE_CAT
	ld de, wBGPals1 palette PAL_BATTLE_BG_TYPE_CAT
	pop af
	ld b, a
	push af
	ld c, $1
	call CopyPals
	ld hl, wOBPals2 palette PAL_BATTLE_OB_PLAYER
	ld de, wOBPals1 palette PAL_BATTLE_OB_PLAYER
	pop af
	ld b, a
	ld c, $1
	call CopyPals
	pop bc
	pop af
	ldh [rWBK], a
	ld a, $1
	ldh [hCGBPalUpdate], a
	ret

BGEffects_LoadBGPal1_OBPal0:
	ld h, a
	ldh a, [rWBK]
	push af
	ld a, $5
	ldh [rWBK], a
	ld a, h
	push bc
	push af
	ld hl, wBGPals2 palette PAL_BATTLE_BG_ENEMY
	ld de, wBGPals1 palette PAL_BATTLE_BG_ENEMY
	ld b, a
	ld c, $1
	call CopyPals
	ld hl, wOBPals2 palette PAL_BATTLE_OB_ENEMY
	ld de, wOBPals1 palette PAL_BATTLE_OB_ENEMY
	pop af
	ld b, a
	ld c, $1
	call CopyPals
	pop bc
	pop af
	ldh [rWBK], a
	ld a, $1
	ldh [hCGBPalUpdate], a
	ret

BattleBGEffect_GetFirstDMGPal:
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld a, [hl]
	inc [hl]
BattleBGEffect_GetNextDMGPal:
	ld l, a
	ld h, $0
	add hl, de
	ld a, [hl]
	cp -1
	jr z, .quit
	cp -2
	jr nz, .cont
	; repeat
	ld a, [de]
	ld hl, BG_EFFECT_STRUCT_PARAM
	add hl, bc
	ld [hl], $0
.cont
	and a
	ret

.quit
	scf
	ret

BattleBGEffects_ResetVideoHRAM:
	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a
	ld a, %11100100
	ldh [rBGP], a
	ld [wBGP], a
	ld [wOBP1], a
	ldh [hLYOverrideStart], a
	ldh [hLYOverrideEnd], a
	; fallthrough

BattleBGEffects_ClearLYOverrides:
	xor a
BattleBGEffects_SetLYOverrides:
	ld hl, wLYOverrides
	ld e, $99
.loop1
	ld [hli], a
	dec e
	jr nz, .loop1
	ld hl, wLYOverridesBackup
	ld e, $91
.loop2
	ld [hli], a
	dec e
	jr nz, .loop2
	ret

BattleBGEffect_SetLCDStatCustoms1:
	ldh [hLCDCPointer], a
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn
	lb de, $00, $36
	jr .okay

.player_turn
	lb de, $2f, $5e
.okay
	ld a, d
	ldh [hLYOverrideStart], a
	ld a, e
	ldh [hLYOverrideEnd], a
	ret

BattleBGEffect_SetLCDStatCustoms2:
	ldh [hLCDCPointer], a
	call BGEffect_CheckBattleTurn
	jr nz, .player_turn
	lb de, $00, $36
	jr .okay

.player_turn
	lb de, $2d, $5e
.okay
	ld a, d
	ldh [hLYOverrideStart], a
	ld a, e
	ldh [hLYOverrideEnd], a
	ret

BattleAnim_ResetLCDStatCustom:
	xor a
	ldh [hLYOverrideStart], a
	ldh [hLYOverrideEnd], a
	call BattleBGEffects_ClearLYOverrides
	ld hl, rIE
	res B_IE_STAT, [hl]
	xor a
	ldh [hLCDCPointer], a
	jmp EndBattleBGEffect

BattleBGEffect_SineWave:
	push bc
	xor a
	ld [wBattleAnimTemp0], a
	ld a, e
	ld [wBattleAnimTemp1], a
	ld a, d
	ld [wBattleAnimTemp2], a
	ld a, $80
	ld [wBattleAnimTemp3], a
	ld bc, wLYOverridesBackup
.loop
	ldh a, [hLYOverrideStart]
	cp c
	jr nc, .next
	ldh a, [hLYOverrideEnd]
	cp c
	jr c, .next

	; If ability slideouts are up, don't sinewave them.
	ld a, [wInAbility]
	ld d, a
	bit ABIL_PLAYER_VISIBLE, d
	jr z, .no_player_slideout
	ld a, c
	cp $3f
	jr c, .no_player_slideout
	cp $4f
	jr c, .next

.no_player_slideout
	bit ABIL_ENEMY_VISIBLE, d
	jr z, .no_enemy_slideout
	ld a, c
	cp $17
	jr c, .no_enemy_slideout
	cp $27
	jr c, .next

.no_enemy_slideout
	ld a, [wBattleAnimTemp2]
	ld d, a
	ld a, [wBattleAnimTemp0]
	farcall Sine
	ld [bc], a
.next
	inc bc
	ld a, [wBattleAnimTemp1]
	ld hl, wBattleAnimTemp0
	add [hl]
	ld [hl], a
	ld hl, wBattleAnimTemp3
	dec [hl]
	jr nz, .loop
	pop bc
	ret

InitSurfWaves:
	push bc
	xor a
	ld [wBattleAnimTemp0], a
	ld a, e
	ld [wBattleAnimTemp1], a
	ld a, d
	ld [wBattleAnimTemp2], a
	ld a, $40
	ld [wBattleAnimTemp3], a
	ld bc, wSurfWaveBGEffect
.loop
	ld a, [wBattleAnimTemp2]
	ld d, a
	ld a, [wBattleAnimTemp0]
	farcall Sine
	ld [bc], a
	inc bc
	ld a, [wBattleAnimTemp1]
	ld hl, wBattleAnimTemp0
	add [hl]
	ld [hl], a
	ld hl, wBattleAnimTemp3
	dec [hl]
	jr nz, .loop
	pop bc
	ret

DeformWater:
	push bc
	ld [wBattleAnimTemp3], a
	ld a, e
	ld [wBattleAnimTemp1], a
	ld a, d
	ld [wBattleAnimTemp2], a
	call .GetLYOverrideBackupAddrOffset
	ld hl, wLYOverridesBackup
	add hl, de
	ld c, l
	ld b, h
.loop
	ld a, [wBattleAnimTemp3]
	and a
	jr z, .done
	dec a
	ld [wBattleAnimTemp3], a
	push af
	ld a, [wBattleAnimTemp2]
	ld d, a
	ld a, [wBattleAnimTemp1]
	push hl
	farcall Sine
	ld e, a
	pop hl
	ldh a, [hLYOverrideEnd]
	cp c
	jr c, .skip1
	ld a, e
	ld [bc], a
	inc bc
.skip1
	ldh a, [hLYOverrideStart]
	cp l
	jr nc, .skip2
	ld a, e
	ld [hld], a
.skip2
	ld a, [wBattleAnimTemp1]
	add $4
	ld [wBattleAnimTemp1], a
	pop af
	jr .loop

.done
	pop bc
	and a
	ret

.GetLYOverrideBackupAddrOffset:
	ldh a, [hLYOverrideStart]
	ld e, a
	ld a, [wBattleAnimTemp0]
	add e
	ld e, a
	ld d, $0
	ret

BattleBGEffect_WavyScreenFX:
	push bc
	ldh a, [hLYOverrideStart]
	ld l, a
	inc a
	ld e, a
	ld h, HIGH(wLYOverridesBackup)
	ld d, h
	ldh a, [hLYOverrideEnd]
	sub l
	and a
	jr z, .done
	ld c, a
	ld a, [hl]
	push af
.loop
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .loop
	pop af
	ld [hl], a
.done
	pop bc
	ret

BGEffect_FillLYOverridesBackup:
	push af
	ld h, HIGH(wLYOverridesBackup)
	ldh a, [hLYOverrideStart]
	ld l, a
	ldh a, [hLYOverrideEnd]
	sub l
	ld d, a
	pop af
.loop
	ld [hli], a
	dec d
	jr nz, .loop
	ret

BGEffect_DisplaceLYOverridesBackup:
	; e = a; d = [hLYOverrideEnd] - [hLYOverrideStart] - a
	push af
	ld e, a
	ldh a, [hLYOverrideStart]
	ld l, a
	ldh a, [hLYOverrideEnd]
	sub l
	sub e
	ld d, a
	ld h, HIGH(wLYOverridesBackup)
	ldh a, [hLYOverrideStart]
	ld l, a
	ld a, $90
	inc e
	jr .first_iteration
.loop
	ld [hli], a
.first_iteration
	dec e
	jr nz, .loop
	pop af
	cpl
.loop2
	ld [hli], a
	dec d
	jr nz, .loop2
	ret

BGEffect_CheckBattleTurn:
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ldh a, [hBattleTurn]
	xor [hl]
	and $1
	ret

BGEffect_CheckMonVisible:
	ld hl, BG_EFFECT_STRUCT_BATTLE_TURN
	add hl, bc
	ldh a, [hBattleTurn]
	and $1
	xor [hl]
	ld hl, wPlayerSubStatus3
	jr nz, .got_substatus
	ld hl, wEnemySubStatus3
.got_substatus
	ld a, [hld]
	and 1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND
	ret nz
	bit SUBSTATUS_FAINTED, [hl]
	ret
