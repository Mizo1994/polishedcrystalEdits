; These are here rather than with the other move effects because the Effect
; Commands bank is full.

_BattleCommand_ward:
; Spell Ward: for SPELL_WARD_TURNS turns, the user's side deals 20% more damage
; with special moves and takes 20% less from them (see ApplySpellWards).
; Aurora Veil: works as both Reflect and Light Screen, but doesn't stack with
; them (see GetOpponentActiveScreens). Can only be set up in hail.
	ld hl, wPlayerWards
	ldh a, [hBattleTurn]
	and a
	jr z, .got_wards
	inc hl
	assert wPlayerWards + 1 == wEnemyWards
.got_wards
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_AURORA_VEIL
	jr z, .aurora_veil

	ld a, [hl]
	and WARDS_SPELL_WARD
	jr nz, .failed
	ld a, [hl]
	or SPELL_WARD_TURNS
	ld [hl], a
	ld hl, SpellWardText
	jr .succeeded

.aurora_veil
	call GetWeatherAfterCloudNine
	cp WEATHER_HAIL
	jr nz, .failed
	ld a, [hl]
	and WARDS_AURORA_VEIL
	jr nz, .failed
	push hl
	ld a, HELD_PROLONG_SCREENS
	farcall GetItemBoostedDuration
	pop hl
	swap a
	or [hl]
	ld [hl], a
	ld hl, AuroraVeilText
.succeeded
	push hl
	farcall AnimateCurrentMove
	farcall GetTurnAndPlacePrefix
	pop hl
	jmp StdBattleTextbox

.failed
	farjp AnimateAndPrintFailedMove

_BattleCommand_brickbreak:
; Breaks Reflect, Light Screen and Aurora Veil on the target's side.
	ldh a, [hBattleTurn]
	and a
	ld hl, wEnemyWards
	ld de, wEnemyScreens
	jr z, .got_screens
	ld hl, wPlayerWards
	ld de, wPlayerScreens
.got_screens
	ld a, [hl]
	and WARDS_AURORA_VEIL
	jr z, .veil_done
	xor [hl] ; leaves Spell Ward up
	ld [hl], a
	push de
	ld hl, BrokeAuroraVeilText
	call StdBattleTextbox
	pop de
.veil_done
	ld a, [de]
	and a
	ret z
	push af
	xor a
	ld [de], a
	pop af
	push af
	and SCREENS_REFLECT
	jr z, .reflect_done
	ld hl, BrokeReflectText
	call StdBattleTextbox
.reflect_done
	pop af
	and SCREENS_LIGHT_SCREEN
	ret z
	ld hl, BrokeLightScreenText
	jmp StdBattleTextbox
