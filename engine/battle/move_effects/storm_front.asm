; Here rather than with the other move effects because the Effect Commands bank
; is full.

_BattleCommand_roar:
; Drives the target out, then raises the user's Attack and Sp. Atk by 1 stage. The
; stats go up even if the target stays, but not if the battle ends.
	ld a, [wAttackMissed]
	and a
	jr nz, .fail
	call CanForceTargetOut
	jr c, .stays
	call GetOpponentIgnorableAbility
	cp SUCTION_CUPS
	ld a, ATKFAIL_ABILITY
	jr z, .fail
	ld a, [wBattleMode]
	dec a
	jr z, .wild
	farcall AnimateCurrentMove
	call .RaiseStats
	jr ForceTrainerTargetOut

.fail
	ld [wAttackMissed], a
	farcall AnimateFailedMove
	farcall FailText_CheckOpponentProtect
	jr .RaiseStats

.stays
	farcall AnimateCurrentMove
.RaiseStats:
	lb bc, ATTACK, SP_ATTACK
	farjp RaiseTwoStats

.wild
	call EndWildBattle
	ld a, 1 ; the target disappears
	ld [wBattleAnimParam], a
	farcall AnimateCurrentMove
	ld c, 20
	call DelayFrames
	ld hl, FledInFearText
	jmp StdBattleTextbox

StormFrontForceOut:
; Forces the target out after it was hit, if it can be. Otherwise, does nothing.
	ld a, [wAttackMissed]
	and a
	ret nz
	call HasUserFainted
	ret z
	call HasOpponentFainted
	ret z
	farcall CheckSubHit
	ret nz
	call CanForceTargetOut
	ret c
	call GetOpponentIgnorableAbility
	cp SUCTION_CUPS
	jr z, .suction_cups
	ld a, [wBattleMode]
	dec a
	jr nz, ForceTrainerTargetOut

	call EndWildBattle
	call SwitchTurn
	farcall SlideUserPicOut
	call SwitchTurn
	ld hl, BlownAwayText
	jmp StdBattleTextbox

.suction_cups
	call SwitchTurn
	farcall BeginAndShowUserAbility
	ld hl, StayedPutText
	call StdBattleTextbox
	farcall EndAbility
	jmp SwitchTurn

ForceTrainerTargetOut:
	ld c, 20
	call DelayFrames
	ld a, 1 << SWITCH_DEFERRED | 1 << SWITCH_TARGET | 1 << SWITCH_FORCED
	farjp SetDeferredSwitch

EndWildBattle:
	call UpdateBattleMonInParty
	xor a
	ld [wNumHits], a
	inc a
	ld [wBattleEnded], a
	farjp SetBattleDraw

CanForceTargetOut:
; Returns carry if the target can't be forced out because of the kind of battle, its
; level, or a lack of replacements.
	ld a, [wBattleType]
	cp BATTLETYPE_TRAP ; or BATTLETYPE_FORCEITEM, BATTLETYPE_NEVER_SHINY, BATTLETYPE_LEGENDARY
	ccf
	ret c
	ld a, [wBattleMode]
	dec a
	jr z, .wild
	farcall CheckAnyOtherAliveOpponentMons
	jr z, .no
.yes
	and a
	ret
.no
	scf
	ret

.wild
	; The user's level must be at least the target's
	ldh a, [hBattleTurn]
	and a
	jr nz, .wild_user
	ld a, [wEnemyMonLevel]
	ld b, a
	ld a, [wBattleMonLevel]
	cp b
	ret
.wild_user
	; Roamers succeed no matter the level
	ld a, [wBattleType]
	cp BATTLETYPE_ROAMING
	jr z, .yes
	ld a, [wBattleMonLevel]
	ld b, a
	ld a, [wEnemyMonLevel]
	cp b
	ret

StormFrontRain:
; Starts rain if the added effect triggered, unless it's raining already.
	ld a, [wEffectFailed]
	and a
	ret nz
	ld a, [wBattleWeather]
	cp WEATHER_RAIN
	ret z
	ld a, WEATHER_RAIN
	ld [wBattleWeather], a
	ld a, HELD_PROLONG_RAIN
	farcall GetItemBoostedDuration
	ld [wWeatherCount], a
	xor a
	ld [wNumHits], a
	ld de, RAIN_DANCE
	farcall PlayBattleAnimDE
	ld hl, DownpourText
	jmp StdBattleTextbox
