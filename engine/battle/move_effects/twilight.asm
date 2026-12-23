StartTwilightEffect:
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_TWILIGHT_NIGHT
	jr nz, NightDazeTwilight
	; fallthrough
TwilightNightEffect:
; Always starts Twilight, and fails if it's up already.
	ld a, [wBattleWeather]
	cp WEATHER_TWILIGHT
	jr z, .failed
	call SetTwilight
	farcall AnimateCurrentMove
	ld hl, TwilightFellText
	jmp StdBattleTextbox
.failed
	farjp BattleEffect_ButItFailed

NightDazeTwilight:
; Night Daze's second added effect: maybe starts Twilight, unless it's up already.
; Works even if the target fainted, has a Substitute, or is immune to added effects.
	ld a, [wAttackMissed]
	and a
	ret nz
	ld hl, wPlayerMoveStruct + MOVE_CHANCE
	ldh a, [hBattleTurn]
	and a
	jr z, .got_chance
	ld hl, wEnemyMoveStruct + MOVE_CHANCE
.got_chance
	ld a, [hl]
	push af
	push hl
	ld [hl], NIGHT_DAZE_TWILIGHT_CHANCE
	farcall BattleCommand_selfeffectchance
	pop hl
	pop af
	ld [hl], a
	ld a, [wEffectFailed]
	and a
	ret nz
	; fallthrough
StartTwilight:
	ld a, [wBattleWeather]
	cp WEATHER_TWILIGHT
	ret z
	call SetTwilight
	xor a
	ld [wNumHits], a
	ld de, ANIM_TWILIGHT
	farcall PlayBattleAnimDE
	ld hl, TwilightFellText
	jmp StdBattleTextbox

SetTwilight:
	ld a, WEATHER_TWILIGHT
	ld [wBattleWeather], a
	ld a, HELD_PROLONG_TWILIGHT
	farcall GetItemBoostedDuration
	ld [wWeatherCount], a
	ret

CheckTwilightBlocksMove::
; Returns carry if the current move is a Fairy-type attack and Twilight is up.
; Status moves still work.
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp FAIRY
	jr nz, .no
	ld a, BATTLE_VARS_MOVE_CATEGORY
	call GetBattleVar
	cp STATUS
	jr z, .no
	call GetWeatherAfterCloudNine
	cp WEATHER_TWILIGHT
	jr nz, .no
	scf
	ret
.no
	and a
	ret
